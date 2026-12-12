import json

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

def main():
    with open("poc_parsed.json", "r") as f:
        questions = json.load(f)
        
    sql = "BEGIN;\n\nDO $$\nBEGIN\n\n"
    sql += "    -- 1. Reclassify Questions\n"
    
    count = 0
    for q in questions:
        topic_name = q.get('topic_name')
        if not topic_name:
            continue
            
        topic_id = TOPIC_MAP.get(topic_name)
        if not topic_id and topic_name == 'Quantitative Mathematics':
            topic_id = TOPIC_MAP['Quantitative Aptitude']
        elif not topic_id:
            topic_id = TOPIC_MAP['GA & GS']
            
        q_text = escape_sql(q['question_text'])
        
        sql += f"    UPDATE questions SET topic_id = '{topic_id}' WHERE question_text = '{q_text}';\n"
        count += 1
        
    sql += "\n    -- 2. Delete Invalid Nodes\n"
    sql += "    -- Delete 'SSC CGL 2025 Tier I'\n"
    sql += "    DELETE FROM topics WHERE id IN ('0ef8ccf7-6e62-4622-bd41-44413dfc5e11', '6c55a2a1-4369-4dc9-a060-8552d61f0ee3', '178cde28-8210-42b6-9644-e9352e4f16ee');\n"
    sql += "    -- Delete 'Previous Year Papers'\n"
    sql += "    DELETE FROM topics WHERE id IN ('052ce849-97f9-41c4-9c44-ba7fb70a97d0', '9da1081b-9194-40ee-b27a-f306cd18db46', '787d3b29-98e4-4133-808c-7a3c072d8015');\n\n"
    
    sql += "END $$;\n\nCOMMIT;\n"
    
    with open("supabase/migrations/20260529162001_fix_mock_taxonomy_all.sql", "w") as f:
        f.write(sql)
        
    print(f"Generated migration with {count} update statements.")

if __name__ == '__main__':
    main()
