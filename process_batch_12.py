import re

with open('/Users/shouryam-kumar/my-prep-buddy/Geography-seeding batched/geography_cards_production_batch_12_population_settlements.md') as f:
    text = f.read()

sql_lines = ['BEGIN;\n']

# Create the new L3 topic 'Population and Human Geography' under 'Geography'
sql_lines.append("""
DO $$
DECLARE
    p_geo UUID;
    p_pop UUID;
BEGIN
    SELECT id INTO p_geo FROM topics WHERE name = 'Geography' LIMIT 1;
    
    IF NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Population and Human Geography' AND parent_id = p_geo) THEN
        INSERT INTO topics (name, parent_id) VALUES ('Population and Human Geography', p_geo) RETURNING id INTO p_pop;
    ELSE
        SELECT id INTO p_pop FROM topics WHERE name = 'Population and Human Geography' AND parent_id = p_geo LIMIT 1;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Population and Human Geography of India Part 1' AND parent_id = p_pop) THEN
        INSERT INTO topics (name, parent_id) VALUES ('Population and Human Geography of India Part 1', p_pop);
    END IF;
    IF NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Population and Human Geography of India Part 2' AND parent_id = p_pop) THEN
        INSERT INTO topics (name, parent_id) VALUES ('Population and Human Geography of India Part 2', p_pop);
    END IF;
    IF NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Migration and Demographic Terms' AND parent_id = p_pop) THEN
        INSERT INTO topics (name, parent_id) VALUES ('Migration and Demographic Terms', p_pop);
    END IF;
    IF NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Settlements and Urbanization' AND parent_id = p_pop) THEN
        INSERT INTO topics (name, parent_id) VALUES ('Settlements and Urbanization', p_pop);
    END IF;
END $$;
""")

cards = text.split('=== CARD START ===')[1:]

for card in cards:
    try:
        subtopic_raw = re.search(r'^Subtopic:\s*(.*)', card, re.MULTILINE).group(1).strip()
        title = re.search(r'^Title:\s*(.*)', card, re.MULTILINE).group(1).strip()
        subtitle = re.search(r'^Subtitle:\s*(.*)', card, re.MULTILINE).group(1).strip()
        
        formula = re.search(r'^Formula:\s*(.*)', card, re.MULTILINE)
        formula = formula.group(1).strip() if formula else ""
        
        tip = re.search(r'^Tip:\s*(.*)', card, re.MULTILINE)
        tip = tip.group(1).strip() if tip else ""
        
        glossary_term = re.search(r'^Glossary Term:\s*(.*)', card, re.MULTILINE)
        glossary_term = glossary_term.group(1).strip() if glossary_term else ""
        
        glossary_def = re.search(r'^Glossary Definition:\s*(.*)', card, re.MULTILINE)
        glossary_def = glossary_def.group(1).strip() if glossary_def else ""
        
        drill_target = re.search(r'^Drill Target:\s*(.*)', card, re.MULTILINE).group(1).strip()
        deep_dive = re.search(r'^Deep Dive:\s*(.*)', card, re.MULTILINE).group(1).strip()
        sort_order = re.search(r'^Sort Order:\s*(.*)', card, re.MULTILINE).group(1).strip()
        
        # Escape quotes for SQL
        title_esc = title.replace("'", "''")
        subtitle_esc = subtitle.replace("'", "''")
        formula_esc = formula.replace("'", "''") if formula else ""
        tip_esc = tip.replace("'", "''") if tip else ""
        glossary_term_esc = glossary_term.replace("'", "''") if glossary_term else ""
        glossary_def_esc = glossary_def.replace("'", "''") if glossary_def else ""
        drill_target_esc = drill_target.replace("'", "''")
        deep_dive_esc = deep_dive.replace("'", "''")
        db_subtopic_esc = subtopic_raw.replace("'", "''")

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
    NULL,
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
    ARRAY['geography']
);
"""
        sql_lines.append(sql_question)
        
    except Exception as e:
        print(f"Error parsing a card: {e}")

sql_lines.append("\nCOMMIT;\n")

with open('/Users/shouryam-kumar/my-prep-buddy/seed_geography_batch_12.sql', 'w') as f:
    f.writelines(sql_lines)

print('SQL script generated for batch 12.')
