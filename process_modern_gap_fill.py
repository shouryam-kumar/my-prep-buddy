import re
import uuid

with open('/Users/shouryam-kumar/my-prep-buddy/modern-history-seeding/modern_history_cards_production_gap_fill.md') as f:
    text = f.read()

sql_lines = ["BEGIN;\n"]

# We multiply existing sort orders by 10 for the modified subtopics
subtopics_to_shift = [
    "Gandhian Era",
    "Towards Independence and Partition",
    "Governor-Generals and Viceroys"
]

for subtopic in subtopics_to_shift:
    subtopic_esc = subtopic.replace("'", "''")
    sql_lines.append(f"UPDATE knowledge_capsules SET sort_order = sort_order * 10 WHERE topic_id = (SELECT id FROM topics WHERE name = '{subtopic_esc}' LIMIT 1);\n")

cards = text.split('=== CARD START ===')[1:]

for card in cards:
    try:
        subtopic_raw = re.search(r'^Subtopic:\s*(.*)', card, re.MULTILINE).group(1).strip()
        title = re.search(r'^Title:\s*(.*)', card, re.MULTILINE).group(1).strip()
        subtitle = re.search(r'^Subtitle:\s*(.*)', card, re.MULTILINE).group(1).strip()
        formula = re.search(r'^Formula:\s*(.*)', card, re.MULTILINE).group(1).strip()
        tip = re.search(r'^Tip:\s*(.*)', card, re.MULTILINE).group(1).strip()
        glossary_term = re.search(r'^Glossary Term:\s*(.*)', card, re.MULTILINE).group(1).strip()
        glossary_def = re.search(r'^Glossary Definition:\s*(.*)', card, re.MULTILINE).group(1).strip()
        drill_target = re.search(r'^Drill Target:\s*(.*)', card, re.MULTILINE).group(1).strip()
        deep_dive = re.search(r'^Deep Dive:\s*(.*)', card, re.MULTILINE).group(1).strip()
        sort_order_raw = re.search(r'^Sort Order:\s*(.*)', card, re.MULTILINE).group(1).strip()
        
        # Calculate new sort_order based on the pattern (e.g., 12A -> 121, 12B -> 122)
        match = re.match(r'^(\d+)([A-Z])$', sort_order_raw)
        if match:
            int_part = int(match.group(1))
            letter_part = match.group(2)
            sort_order = int_part * 10 + (ord(letter_part) - ord('A') + 1)
        else:
            sort_order = int(sort_order_raw) * 10
        
        img_url = ""
        
        title_esc = title.replace("'", "''")
        subtitle_esc = subtitle.replace("'", "''")
        formula_esc = formula.replace("'", "''") if formula else ""
        tip_esc = tip.replace("'", "''") if tip else ""
        glossary_term_esc = glossary_term.replace("'", "''") if glossary_term else ""
        glossary_def_esc = glossary_def.replace("'", "''") if glossary_def else ""
        drill_target_esc = drill_target.replace("'", "''")
        deep_dive_esc = deep_dive.replace("'", "''")
        img_url_esc = img_url.replace("'", "''") if img_url else ""
        subtopic_esc = subtopic_raw.replace("'", "''")

        sql = f"""
INSERT INTO knowledge_capsules (
    topic_id, title, subtitle, formula_text, tip_text, 
    glossary_term, glossary_definition, deep_dive_text, target_drill_name, image_url, sort_order
) VALUES (
    (SELECT id FROM topics WHERE name = '{subtopic_esc}' LIMIT 1),
    '{title_esc}',
    '{subtitle_esc}',
    NULLIF('{formula_esc}', ''),
    NULLIF('{tip_esc}', ''),
    NULLIF('{glossary_term_esc}', ''),
    NULLIF('{glossary_def_esc}', ''),
    '{deep_dive_esc}',
    '{drill_target_esc}',
    NULLIF('{img_url_esc}', ''),
    {sort_order}
);
"""
        sql_lines.append(sql)
        
        sql_question = f"""
INSERT INTO questions (
    topic_id, question_text, options, correct_option, explanation, difficulty, tags
) VALUES (
    (SELECT id FROM topics WHERE name = '{subtopic_esc}' LIMIT 1),
    '{drill_target_esc}',
    '["Option A", "Option B", "Option C", "Option D"]'::jsonb,
    0,
    '{deep_dive_esc}',
    1,
    ARRAY['history', 'modern', 'gap_fill']
);
"""
        sql_lines.append(sql_question)
        
    except Exception as e:
        print(f"Error parsing a card: {e}")

sql_lines.append("\nCOMMIT;\n")

with open("/Users/shouryam-kumar/my-prep-buddy/modern-history-seeding/seed_modern_history_gap_fill.sql", "w") as f:
    f.writelines(sql_lines)

print("SQL script generated at /Users/shouryam-kumar/my-prep-buddy/modern-history-seeding/seed_modern_history_gap_fill.sql")
