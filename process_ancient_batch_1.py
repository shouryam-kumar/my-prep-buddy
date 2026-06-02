import re
import uuid

# Base URL for the images
IMAGE_BASE_URL = "https://fztlqohksjodpxtnjfcz.supabase.co/storage/v1/object/public/capsule_graphics/"

image_map = {
    "Division of History": IMAGE_BASE_URL + "history_division_infographic.png",
    "Bhimbetka Caves": IMAGE_BASE_URL + "bhimbetka_paintings.png",
    "Stone Age": IMAGE_BASE_URL + "stone_tools.png",
    "Neolithic Age": IMAGE_BASE_URL + "neolithic_settlement.png",
    "Mehrgarh": IMAGE_BASE_URL + "mehrgarh_village.png",
}

with open('/Users/shouryam-kumar/my-prep-buddy/ancient-history-seeding/ancient_history_cards_production_batch_1_stone_age.md') as f:
    text = f.read()

sql_lines = ["BEGIN;\n"]

# Create Ancient History (under GA & GS) and Stone Age (under Ancient History)
sql_lines.append("""
DO $$
DECLARE
    p_ga_gs UUID;
    p_ancient UUID;
    p_stone UUID;
BEGIN
    SELECT id INTO p_ga_gs FROM topics WHERE name = 'GA & GS' LIMIT 1;
    
    SELECT id INTO p_ancient FROM topics WHERE name = 'Ancient History' AND parent_id = p_ga_gs LIMIT 1;
    IF p_ancient IS NULL THEN
        INSERT INTO topics (name, parent_id) VALUES ('Ancient History', p_ga_gs) RETURNING id INTO p_ancient;
    END IF;

    SELECT id INTO p_stone FROM topics WHERE name = 'Stone Age and Prehistoric India' AND parent_id = p_ancient LIMIT 1;
    IF p_stone IS NULL THEN
        INSERT INTO topics (name, parent_id) VALUES ('Stone Age and Prehistoric India', p_ancient) RETURNING id INTO p_stone;
    END IF;
END $$;
""")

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
        sort_order = re.search(r'^Sort Order:\s*(.*)', card, re.MULTILINE).group(1).strip()
        
        db_subtopic = subtopic_raw
        
        img_url = image_map.get(title, "")
        
        # Escape quotes for SQL
        title_esc = title.replace("'", "''")
        subtitle_esc = subtitle.replace("'", "''")
        formula_esc = formula.replace("'", "''") if formula else ""
        tip_esc = tip.replace("'", "''") if tip else ""
        glossary_term_esc = glossary_term.replace("'", "''") if glossary_term else ""
        glossary_def_esc = glossary_def.replace("'", "''") if glossary_def else ""
        drill_target_esc = drill_target.replace("'", "''")
        deep_dive_esc = deep_dive.replace("'", "''")
        img_url_esc = img_url.replace("'", "''") if img_url else ""
        db_subtopic_esc = db_subtopic.replace("'", "''")

        sql = f"""
INSERT INTO knowledge_capsules (
    topic_id, title, subtitle, formula_text, tip_text, 
    glossary_term, glossary_definition, deep_dive_text, target_drill_name, image_url, sort_order
) VALUES (
    (SELECT id FROM topics WHERE name = '{db_subtopic_esc}' LIMIT 1),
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
        
        # Generate a question for the drill target
        sql_question = f"""
INSERT INTO questions (
    topic_id, question_text, options, correct_option, explanation, difficulty, tags
) VALUES (
    (SELECT id FROM topics WHERE name = '{db_subtopic_esc}' LIMIT 1),
    '{drill_target_esc}',
    '["Option A", "Option B", "Option C", "Option D"]'::jsonb,
    0,
    '{deep_dive_esc}',
    1,
    ARRAY['history']
);
"""
        sql_lines.append(sql_question)
        
    except Exception as e:
        print(f"Error parsing a card: {e}")

sql_lines.append("\nCOMMIT;\n")

with open("/Users/shouryam-kumar/my-prep-buddy/seed_ancient_history_batch_1.sql", "w") as f:
    f.writelines(sql_lines)

print("SQL script generated at /Users/shouryam-kumar/my-prep-buddy/seed_ancient_history_batch_1.sql")
