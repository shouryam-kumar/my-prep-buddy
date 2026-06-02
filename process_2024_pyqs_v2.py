import pdfplumber
import re
import json
import hashlib
import glob

TOPIC_MAP = {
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

def determine_topic(q_text):
    text = q_text.lower()
    
    english_keywords = ['synonym', 'antonym', 'idiom', 'phrase', 'spelling', 'grammatical', 'substitution', 'sentence', 'comprehension', 'passage', 'active/passive', 'indirect speech']
    if any(k in text for k in english_keywords):
        return 'English Language'
        
    math_keywords = ['profit', 'loss', 'discount', 'ratio', 'proportion', 'average', 'speed', 'distance', 'time', 'work', 'interest', 'triangle', 'circle', 'radius', 'diameter', 'angle', 'polygon', 'algebra', 'equation', 'value of x', 'polynomial', 'sin ', 'cos ', 'tan ', 'theta', 'hemisphere', 'cylinder', 'cone', 'volume', 'area', 'lcm', 'hcf']
    if any(k in text for k in math_keywords) or re.search(r'\d+\s*[+\-*/=]\s*\d+', text) or 'cm' in text or 'km/h' in text:
        return 'Quantitative Aptitude'
        
    reasoning_keywords = ['blood relation', 'pointing to', 'series', 'replace (?)', 'odd one out', 'syllogism', 'all ', 'some ', 'no ', 'conclusion', 'statement', 'venn diagram', 'mirror image', 'paper folding', 'dice', 'cube', 'coding', 'decoding', 'alphabetically', 'dictionary order', 'pattern used', 'figure', 'embedded']
    if any(k in text for k in reasoning_keywords):
        return 'Logical Reasoning'
        
    ga_keywords = ['article', 'constitution', 'president', 'river', 'mountain', 'dance', 'festival', 'history', 'war', 'treaty', 'author', 'book', 'award', 'sport', 'biology', 'chemistry', 'physics', 'vitamin', 'disease', 'isro', 'nasa', 'minister', 'gdp', 'economy']
    if any(k in text for k in ga_keywords):
        return 'GA & GS'
        
    return 'GA & GS'

def clean_opt(opt_text):
    opt_text = re.sub(r'^(Ans\s*)?[1-4]\.\s*', '', opt_text)
    return opt_text.strip()

def parse_pdf_v2(pdf_path):
    questions = []
    green_color = (0.251, 0.777, 0.294)
    
    try:
        with pdfplumber.open(pdf_path) as pdf:
            for page in pdf.pages:
                words = page.extract_words(extra_attrs=['non_stroking_color'], keep_blank_chars=True)
                
                lines = []
                current_line_words = []
                last_top = None
                
                for w in words:
                    if last_top is None:
                        last_top = w['top']
                    if abs(w['top'] - last_top) > 5:
                        lines.append(current_line_words)
                        current_line_words = []
                    current_line_words.append(w)
                    last_top = w['top']
                    
                if current_line_words:
                    lines.append(current_line_words)
                    
                q_text = ""
                options = ["", "", "", ""]
                correct_opt = -1
                state = 'SEARCHING'
                
                for line_words in lines:
                    line_text = " ".join([w['text'] for w in line_words]).strip()
                    line_text = re.sub(r'\s+', ' ', line_text)
                    
                    is_green_line = any(w.get('non_stroking_color') == green_color for w in line_words)
                    
                    if state == 'SEARCHING':
                        if re.match(r'^Q\.\d+', line_text):
                            state = 'QUESTION'
                            q_text = re.sub(r'^Q\.\d+\s*', '', line_text)
                    elif state == 'QUESTION':
                        if line_text.startswith('Ans 1.') or line_text.startswith('1.'):
                            state = 'OPTIONS'
                            options[0] = line_text
                            if is_green_line: correct_opt = 0
                        else:
                            q_text += " " + line_text
                    elif state == 'OPTIONS':
                        if line_text.startswith('2.'):
                            options[1] = line_text
                            if is_green_line: correct_opt = 1
                        elif line_text.startswith('3.'):
                            options[2] = line_text
                            if is_green_line: correct_opt = 2
                        elif line_text.startswith('4.'):
                            options[3] = line_text
                            if is_green_line: correct_opt = 3
                        elif line_text.startswith('Question ID'):
                            
                            opt1 = clean_opt(options[0])
                            opt2 = clean_opt(options[1])
                            opt3 = clean_opt(options[2])
                            opt4 = clean_opt(options[3])
                            
                            if len(opt1) < 2 and len(opt2) < 2 and len(opt3) < 2 and len(opt4) < 2:
                                pass
                            elif correct_opt != -1:
                                topic_name = determine_topic(q_text)
                                questions.append({
                                    "topic_id": TOPIC_MAP[topic_name],
                                    "question_text": q_text.strip(),
                                    "options": [opt1, opt2, opt3, opt4],
                                    "correct_option": correct_opt,
                                    "explanation": "Previous Year Question (2024)",
                                    "difficulty": 2,
                                    "tags": ["SSC CGL 2024", "PYQ"]
                                })
                            
                            state = 'SEARCHING'
                            q_text = ""
                            options = ["", "", "", ""]
                            correct_opt = -1
    except Exception as e:
        print(f"Error reading {pdf_path}: {e}")
        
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
        qs = parse_pdf_v2(pdf_file)
        print(f" -> Found {len(qs)} valid questions.")
        for q in qs:
            q_hash = compute_hash(q["question_text"])
            if q_hash in seen_hashes or q_hash in new_hashes:
                duplicates += 1
            else:
                new_hashes.add(q_hash)
                all_questions.append(q)
                
    print(f"\nFinished parsing. Found {len(all_questions)} NEW unique questions.")
    print(f"Skipped {duplicates} duplicate questions.")
    
    if len(all_questions) == 0:
        print("No new questions to insert.")
        return
        
    chunk_size = 500
    file_count = 1
    statement_count = 0
    
    sql = "-- Seeding 2024 PYQs\n\n"
    
    for i, q in enumerate(all_questions):
        topic_id = q['topic_id']
        q_text = escape_sql(q['question_text'])
        # clean unicode null bytes which postgres hates
        q_text = q_text.replace('\u0000', '')
        
        options_json = json.dumps(q['options'])
        options_json = options_json.replace('\u0000', '')
        options_json_escaped = escape_sql(options_json)
        
        expl = escape_sql(q['explanation'])
        ans = q['correct_option']
        
        sql += f"INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)\n"
        sql += f"SELECT '{topic_id}', '{q_text}', '{options_json_escaped}'::jsonb, {ans}, '{expl}', 2, ARRAY['SSC CGL 2024', 'PYQ']\n"
        sql += f"WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '{q_text}');\n\n"
        
        statement_count += 1
        
        if statement_count >= chunk_size or i == len(all_questions) - 1:
            with open(f"supabase/migrations/2026053121430{file_count}_seed_2024_pyqs.sql", "w") as f:
                f.write(sql)
            file_count += 1
            statement_count = 0
            sql = "-- Seeding 2024 PYQs\n\n"
            
    print(f"Generated {file_count - 1} SQL migration files.")

if __name__ == "__main__":
    process_all_pdfs()
