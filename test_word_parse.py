import pdfplumber
import re

pdf_path = '/Users/shouryam-kumar/my-prep-buddy/questions/pyqs/English/2024/SSC-CGL-Tier-1-Question-Paper-English_26.09.2024_12.30-PM-01.30-PM.pdf'
green_color = (0.251, 0.777, 0.294)

with pdfplumber.open(pdf_path) as pdf:
    for page in pdf.pages[:5]:
        words = page.extract_words(extra_attrs=['non_stroking_color'], keep_blank_chars=True)
        
        # Group words into lines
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
            
        print(f"--- Page ---")
        q_text = ""
        options = ["", "", "", ""]
        correct_opt = -1
        
        state = 'SEARCHING' # SEARCHING -> QUESTION -> OPTIONS
        
        for line_words in lines:
            line_text = " ".join([w['text'] for w in line_words]).strip()
            
            # Check for correct option in this line
            is_green_line = any(w.get('non_stroking_color') == green_color for w in line_words)
            
            if state == 'SEARCHING':
                if re.match(r'^Q\.\d+', line_text):
                    state = 'QUESTION'
                    q_text = line_text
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
                    print(f"Q: {q_text[:40]}...")
                    print(f"Correct: {correct_opt}")
                    state = 'SEARCHING'
                    q_text = ""
                    options = ["", "", "", ""]
                    correct_opt = -1
