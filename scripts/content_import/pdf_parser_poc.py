import pdfplumber
import re
import json
import sys
import glob

def determine_topic(q_text, sol_text):
    text = (q_text + " " + sol_text).lower()
    
    # 1. English Comprehension / Language
    english_keywords = ['synonym', 'antonym', 'idiom', 'phrase', 'spelling', 'grammatical', 'substitution', 'sentence', 'comprehension', 'passage', 'active/passive', 'indirect speech']
    if any(k in text for k in english_keywords):
        return 'English Language'
        
    # 2. Quantitative Aptitude / Mathematics
    math_keywords = ['% ', 'profit', 'loss', 'discount', 'ratio', 'proportion', 'average', 'speed', 'distance', 'time', 'work', 'interest', 'triangle', 'circle', 'radius', 'diameter', 'angle', 'polygon', 'algebra', 'equation', 'value of x', 'polynomial', 'sin ', 'cos ', 'tan ', 'theta', 'hemisphere', 'cylinder', 'cone', 'volume', 'area']
    # Check if there are a lot of numbers or math symbols
    if any(k in text for k in math_keywords) or re.search(r'\d+\s*[+\-*/=]\s*\d+', text) or 'cm' in text or 'km/h' in text:
        return 'Quantitative Mathematics'
        
    # 3. Logical Reasoning / Intelligence
    reasoning_keywords = ['blood relation', 'pointing to', 'series', 'replace (?)', 'odd one out', 'syllogism', 'all ', 'some ', 'no ', 'conclusion', 'statement', 'venn diagram', 'mirror image', 'paper folding', 'dice', 'cube', 'coding', 'decoding', 'alphabetically', 'dictionary order', 'pattern used']
    if any(k in text for k in reasoning_keywords):
        return 'Logical Reasoning'
        
    # 4. General Awareness (Fallback if none of the above, but let's add keywords)
    ga_keywords = ['article', 'constitution', 'president', 'river', 'mountain', 'dance', 'festival', 'history', 'war', 'treaty', 'author', 'book', 'award', 'sport', 'biology', 'chemistry', 'physics', 'vitamin', 'disease', 'isro', 'nasa']
    if any(k in text for k in ga_keywords):
        return 'GA & GS'
        
    # Default fallback
    return 'GA & GS'

def clean_text(text):
    text = text.replace('Copyright © 2026 Adda247', '')
    text = text.replace('Copyright © 2025 Adda247', '')
    # Replace multiple spaces with single space
    text = re.sub(r' +', ' ', text)
    # Replace multiple newlines with a single newline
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

    # To avoid matching the massive front-page table, we will only take text after "Q.1 " that doesn't contain "Test Title / ID"
    # Actually, a better approach is to strictly limit the wildcard matching to not cross into another question or a massive table.
    # We use [^Q]*? instead of .*? where appropriate, but since options can have any character, we'll just parse and clean.
    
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
        
        # If Q1 got mangled with the table, we skip it if it's over 1000 characters
        if len(q_text) > 1000 or len(opt_a) > 1000 or len(opt_d) > 1000:
            continue
            
        # Convert letter to 0-indexed integer
        letter_map = {'A': 0, 'B': 1, 'C': 2, 'D': 3}
        correct_index = letter_map.get(ans_letter, 0)
        
        # Determine topic
        topic = determine_topic(q_text, sol_text)
        
        questions.append({
            "question_text": q_text,
            "options": [opt_a, opt_b, opt_c, opt_d],
            "correct_option": correct_index,
            "explanation": sol_text,
            "difficulty": 2, # default medium
            "topic_name": topic,
            "tags": ["SSC CGL 2025", "PYQ"]
        })

    return questions

def process_all_pdfs():
    base_dir = "/Users/shouryam-kumar/my-prep-buddy/questions/pyqs/English/2025"
    pdf_files = glob.glob(f"{base_dir}/*.pdf")
    
    all_questions = []
    for pdf_file in pdf_files:
        print(f"Processing {pdf_file}...")
        qs = parse_pdf(pdf_file)
        all_questions.extend(qs)
        print(f" -> Found {len(qs)} valid questions.")
        
    # Deduplicate based on question_text
    unique_questions = []
    seen = set()
    for q in all_questions:
        if q["question_text"] not in seen:
            seen.add(q["question_text"])
            unique_questions.append(q)
            
    print(f"\nTotal extracted: {len(all_questions)}")
    print(f"After deduplication: {len(unique_questions)}")
    
    with open("poc_parsed.json", "w") as f:
        json.dump(unique_questions, f, indent=4)
        
if __name__ == "__main__":
    process_all_pdfs()
