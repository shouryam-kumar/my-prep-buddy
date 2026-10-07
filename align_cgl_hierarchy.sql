BEGIN;

DO $$
DECLARE
    -- Subject IDs
    p_quant UUID := 'ebcf0f4f-1a02-496c-b379-351a3a7b9715';
    p_reasoning UUID := '09a446a1-dc37-4f48-9fa3-0fb6633abdbc';
    p_english UUID := '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8';
    p_gs UUID := 'c969517b-9203-4790-a06b-ce74b6885cf9';
    
    -- Level 3 IDs (Macro Topics)
    l3_quant UUID;
    l3_reasoning UUID;
    l3_english UUID;
    l3_gs UUID;
    
    -- Level 4 IDs (Terminal Topics)
    l4_quant UUID;
    l4_reasoning UUID;
    l4_english UUID;
    l4_gs UUID;
BEGIN
    -- 1. Create Level 3 (Macro Topic: Previous Year Papers)
    INSERT INTO topics (name, parent_id, is_active) VALUES ('Previous Year Papers', p_quant, true) RETURNING id INTO l3_quant;
    INSERT INTO topics (name, parent_id, is_active) VALUES ('Previous Year Papers', p_reasoning, true) RETURNING id INTO l3_reasoning;
    INSERT INTO topics (name, parent_id, is_active) VALUES ('Previous Year Papers', p_english, true) RETURNING id INTO l3_english;
    -- GS already has children, but let's just make one directly under GA & GS or History? Wait, GA & GS is Level 1. 
    -- Let's just create 'Previous Year Papers' under GA & GS.
    INSERT INTO topics (name, parent_id, is_active) VALUES ('Previous Year Papers', p_gs, true) RETURNING id INTO l3_gs;

    -- 2. Create Level 4 (Terminal Topic: SSC CGL 2025 Tier I)
    INSERT INTO topics (name, parent_id, is_active) VALUES ('SSC CGL 2025 Tier I', l3_quant, true) RETURNING id INTO l4_quant;
    INSERT INTO topics (name, parent_id, is_active) VALUES ('SSC CGL 2025 Tier I', l3_reasoning, true) RETURNING id INTO l4_reasoning;
    INSERT INTO topics (name, parent_id, is_active) VALUES ('SSC CGL 2025 Tier I', l3_english, true) RETURNING id INTO l4_english;
    INSERT INTO topics (name, parent_id, is_active) VALUES ('SSC CGL 2025 Tier I', l3_gs, true) RETURNING id INTO l4_gs;

    -- 3. Move the questions to the terminal topics so the UI can access them
    UPDATE questions SET topic_id = l4_quant WHERE topic_id = p_quant AND 'SSC CGL 2025' = ANY(tags);
    UPDATE questions SET topic_id = l4_reasoning WHERE topic_id = p_reasoning AND 'SSC CGL 2025' = ANY(tags);
    UPDATE questions SET topic_id = l4_english WHERE topic_id = p_english AND 'SSC CGL 2025' = ANY(tags);
    UPDATE questions SET topic_id = l4_gs WHERE topic_id = p_gs AND 'SSC CGL 2025' = ANY(tags);

END $$;

COMMIT;
