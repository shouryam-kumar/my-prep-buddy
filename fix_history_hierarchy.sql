BEGIN;

DO $$
DECLARE
    p_gs UUID;
    p_history UUID;
BEGIN
    -- Get GA & GS
    SELECT id INTO p_gs FROM topics WHERE name = 'GA & GS' LIMIT 1;
    
    -- Try to find History under GA & GS
    SELECT id INTO p_history FROM topics WHERE name = 'History' AND parent_id = p_gs LIMIT 1;
    
    -- If not found, insert it
    IF p_history IS NULL THEN
        INSERT INTO topics (name, parent_id, is_active) VALUES ('History', p_gs, true) RETURNING id INTO p_history;
    END IF;
    
    -- Update Ancient History to point to History
    UPDATE topics SET parent_id = p_history WHERE name = 'Ancient History';
    
END $$;

COMMIT;
