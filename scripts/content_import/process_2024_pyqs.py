import pdfplumber
import re
import json
import hashlib
import glob

TOPIC_MAP = {
    'Quantitative Mathematics': 'ebcf0f4f-1a02-496c-b379-351a3a7b9715',
    'Quantitative Aptitude': 'ebcf0f4f-1a02-496c-b379-351a3a7b9715',
    'Logical Reasoning': '09a446a1-dc37-4f48-9fa3-0fb6633abdbc',
    'English Language': '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8',
    'GA & GS': 'c969517b-9203-4790-a06b-ce74b6885cf9'
}

def escape_sql(text):
    if text is None:
        return ""
    return text.replace("'", "''")

def compute_hash(text):
    normalized = re.sub(r'[^a-z0-9]', '', text.lower())
    return hashlib.md5(normalized.encode('utf-8')).hexdigest()

def determine_topic(q_text, sol_text):
    text = (q_text + " " + sol_text).lower()
    
    english_keywords = ['synonym', 'antonym', 'idiom', 'phrase', 'spelling', 'grammatical', 'substitution', 'sentence', 'comprehension', 'passage', 'active/passive', 'indirect speech']
    if any(k in text for k in english_keywords):
        return 'English Language'
        
    math_keywords = ['% ', 'profit', 'loss', 'discount', 'ratio', 'proportion', 'average', 'speed', 'distance', 'time', 'work', 'interest', 'triangle', 'circle', 'radius', 'diameter', 'angle', 'polygon', 'algebra', 'equation', 'value of x', 'polynomial', 'sin ', 'cos ', 'tan ', 'theta', 'hemisphere', 'cylinder', 'cone', 'volume', 'area']
    if any(k in text for k in math_keywords) or re.search(r'\d+\s*[+\-*/=]\s*\d+', text) or 'cm' in text or 'km/h' in text:
        return 'Quantitative Aptitude'
        
    reasoning_keywords = ['blood relation', 'pointing to', 'series', 'replace (?)', 'odd one out', 'syllogism', 'all ', 'some ', 'no ', 'conclusion', 'statement', 'venn diagram', 'mirror image', 'paper folding', 'dice', 'cube', 'coding', 'decoding', 'alphabetically', 'dictionary order', 'pattern used']
    if any(k in text for k in reasoning_keywords):
        return 'Logical Reasoning'
        
    ga_keywords = ['article', 'constitution', 'president', 'river', 'mountain', 'dance', 'festival', 'history', 'war', 'treaty', 'author', 'book', 'award', 'sport', 'biology', 'chemistry', 'physics', 'vitamin', 'disease', 'isro', 'nasa']
    if any(k in text for k in ga_keywords):
        return 'GA & GS'
        
    return 'GA & GS'

def clean_text(text):
    text = text.replace('Copyright © 2026 Adda247', '')
    text = text.replace('Copyright © 2025 Adda247', '')
    text = text.replace('Copyright © 2024 Adda247', '')
    text = re.sub(r' +', ' ', text)
    text = re.sub(r'\n\s*\n+', '\n', text)
    return text.strip()

def parse_pdf(pdf_path):
    extracted_text = ""
    try:
        with pdfplumber.open(pdf_path) as pdf:
            for page in pdf.pages:
                text = page.extract_text(layout=True)
                if text:
                    extracted_text += text + "\n"
    except Exception as e:
        print(f"Error reading PDF: {e}")
        return []

    extracted_text = clean_text(extracted_text)
    
    pattern = re.compile(
        r'Q\.\d+\s+(.*?)\s+'
        r'A\.\s*(.*?)\s+'
        r'B\.\s*(.*?)\s+'
        r'C\.\s*(.*?)\s+'
        r'D\.\s*(.*?)\s+'
        r'Answer:\s*([A-D])\s+'
        r'Sol:\s*(.*?)(?=\s*Q\.\d+|$)',
        re.DOTALL
    )

    questions = []
    matches = pattern.finditer(extracted_text)
    
    for match in matches:
        q_text = match.group(1).strip()
        opt_a = match.group(2).strip()
        opt_b = match.group(3).strip()
        opt_c = match.group(4).strip()
        opt_d = match.group(5).strip()
        ans_letter = match.group(6).strip()
        sol_text = match.group(7).strip()
        
        if len(q_text) > 1000 or len(opt_a) > 1000 or len(opt_d) > 1000:
            continue
            
        letter_map = {'A': 0, 'B': 1, 'C': 2, 'D': 3}
        correct_index = letter_map.get(ans_letter, 0)
        
        topic_name = determine_topic(q_text, sol_text)
        topic_id = TOPIC_MAP[topic_name]
        
        questions.append({
            "topic_id": topic_id,
            "question_text": q_text,
            "options": [opt_a, opt_b, opt_c, opt_d],
            "correct_option": correct_index,
            "explanation": sol_text,
            "difficulty": 2,
            "tags": ["SSC CGL 2024", "PYQ"]
        })

    return questions

def process_all_pdfs():
    try:
        with open("existing_questions.json", "r") as f:
            existing_texts = json.load(f)
            if not existing_texts:
                existing_texts = []
    except Exception:
        existing_texts = []
        
    seen_hashes = set()
    for text in existing_texts:
        if text:
            seen_hashes.add(compute_hash(text))
        
    print(f"Loaded {len(seen_hashes)} existing unique question hashes from database.")

    base_dir = "/Users/shouryam-kumar/my-prep-buddy/questions/pyqs/English/2024"
    pdf_files = glob.glob(f"{base_dir}/*.pdf")
    
    all_questions = []
    duplicates = 0
    new_hashes = set()
    
    for pdf_file in pdf_files:
        print(f"Processing {pdf_file}...")
        qs = parse_pdf(pdf_file)
        print(f" -> Found {len(qs)} valid questions.")
        for q in qs:
            q_hash = compute_hash(q["question_text"])
            if q_hash in seen_hashes or q_hash in new_hashes:
                duplicates += 1
            else:
                new_hashes.add(q_hash)
                all_questions.append(q)
                
    print(f"Finished parsing. Found {len(all_questions)} NEW unique questions.")
    print(f"Skipped {duplicates} duplicate questions.")
    
    if len(all_questions) == 0:
        print("No new questions to insert.")
        return
        
    chunk_size = 500
    file_count = 1
    statement_count = 0
    
    sql = "BEGIN;\n\nDO $$\nBEGIN\n\n"
    
    for i, q in enumerate(all_questions):
        topic_id = q['topic_id']
        q_text = escape_sql(q['question_text'])
        options_json = json.dumps(q['options'])
        options_json_escaped = escape_sql(options_json)
        expl = escape_sql(q['explanation'])
        ans = q['correct_option']
        
        sql += f"    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '{q_text}') THEN\n"
        sql += f"        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)\n"
        sql += f"        VALUES ('{topic_id}', '{q_text}', '{options_json_escaped}'::jsonb, {ans}, '{expl}', 2, ARRAY['SSC CGL 2024', 'PYQ']);\n"
        sql += f"    END IF;\n\n"
        
        statement_count += 1
        
        if statement_count >= chunk_size or i == len(all_questions) - 1:
            sql += "END $$;\n\nCOMMIT;\n"
            with open(f"supabase/migrations/2026053121430{file_count}_seed_2024_pyqs.sql", "w") as f:
                f.write(sql)
            file_count += 1
            statement_count = 0
            sql = "BEGIN;\n\nDO $$\nBEGIN\n\n"
            
    print(f"Generated {file_count - 1} SQL migration files.")

if __name__ == "__main__":
    process_all_pdfs()
