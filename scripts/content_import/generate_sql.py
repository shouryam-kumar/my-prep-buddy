import json
import uuid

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

def generate_sql():
    with open("poc_parsed.json", "r") as f:
        questions = json.load(f)
        
    chunk_size = 200
    file_count = 1
    statement_count = 0
    sql = "BEGIN;\n\nDO $$\nBEGIN\n\n"
    
    for i, q in enumerate(questions):
        topic_name = q.get('topic_name')
        if topic_name == 'Quantitative Mathematics':
            topic_id = TOPIC_MAP['Quantitative Aptitude']
        else:
            topic_id = TOPIC_MAP.get(topic_name, TOPIC_MAP['GA & GS'])
            
        q_text = escape_sql(q['question_text'])
        options_json = json.dumps([q['options'][0], q['options'][1], q['options'][2], q['options'][3]])
        options_json_escaped = escape_sql(options_json)
        expl = escape_sql(q['explanation'])
        ans = q['correct_option']
        
        sql += f"    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '{q_text}') THEN\n"
        sql += f"        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)\n"
        sql += f"        VALUES ('{topic_id}', '{q_text}', '{options_json_escaped}'::jsonb, {ans}, '{expl}', 2, ARRAY['SSC CGL 2025', 'PYQ']);\n"
        sql += f"    END IF;\n\n"
        
        statement_count += 1
        
        if statement_count >= chunk_size or i == len(questions) - 1:
            sql += "END $$;\n\nCOMMIT;\n"
            with open(f"seed_ssc_cgl_2025_part{file_count}.sql", "w") as f:
                f.write(sql)
            file_count += 1
            statement_count = 0
            sql = "BEGIN;\n\nDO $$\nBEGIN\n\n"
            
    print(f"Generated {file_count - 1} SQL files with {len(questions)} statements total.")

if __name__ == "__main__":
    generate_sql()
