import pdfplumber
import re

pdf_path = '/Users/shouryam-kumar/my-prep-buddy/questions/pyqs/English/2024/SSC-CGL-Tier-1-Question-Paper-English_26.09.2024_12.30-PM-01.30-PM.pdf'
pdf_path = '/Users/shouryam-kumar/my-prep-buddy/questions/pyqs/English/2024/SSC-CGL-Tier-1-Question-Paper-English_26.09.2024_12.30-PM-01.30-PM.pdf'
with pdfplumber.open(pdf_path) as pdf:
    for page_num, page in enumerate(pdf.pages):
        green_color = (0.251, 0.777, 0.294)
        green_lines = []
        current_line = ""
        last_top = None
        for char in page.chars:
            if char.get('non_stroking_color') == green_color:
                if last_top is None:
                    last_top = char['top']
                if abs(char['top'] - last_top) > 5:
                    green_lines.append(current_line.strip())
                    current_line = ""
                current_line += char['text']
                last_top = char['top']
        if current_line:
            green_lines.append(current_line.strip())
            
        text = page.extract_text(layout=True)
        text = re.sub(r' +', ' ', text)
        text = re.sub(r'\n\s*\n+', '\n', text)
        
        pattern = re.compile(
            r'Q\.\d+\s+(.*?)\s+'
            r'Ans\s+1\.\s*(.*?)\s+'
            r'2\.\s*(.*?)\s+'
            r'3\.\s*(.*?)\s+'
            r'4\.\s*(.*?)\s+'
            r'(?=Question ID|Q\.\d+|$)',
            re.DOTALL
        )
        matches = list(pattern.finditer(text))
        
        if len(matches) != len(green_lines):
            print(f"Page {page_num}: Mismatch! Matches: {len(matches)}, Green Lines: {len(green_lines)}")
            print("Green Lines:", green_lines)
            
print("Done.")
