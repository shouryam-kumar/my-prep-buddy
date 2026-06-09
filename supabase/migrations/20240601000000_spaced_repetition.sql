-- 1. Create the Spaced Repetition calculation function
CREATE OR REPLACE FUNCTION process_topic_revision()
RETURNS TRIGGER AS $$
DECLARE
    v_current_cycle INT;
    v_next_cycle INT;
    v_is_due BOOLEAN;
    v_accuracy FLOAT;
    v_threshold FLOAT := 0.70; -- 70% accuracy required to advance
BEGIN
    -- Only process if there are actual attempts
    IF NEW.total_attempts = 0 THEN
        RETURN NEW;
    END IF;

    -- Calculate session accuracy
    v_accuracy := NEW.accuracy;

    -- Check if a revision record already exists
    SELECT cycle_count, (next_revision_date <= CURRENT_DATE)
    INTO v_current_cycle, v_is_due
    FROM topic_revision
    WHERE user_id = NEW.user_id AND topic_id = NEW.topic_id;

    IF NOT FOUND THEN
        -- Case 1: First time practicing this topic. Schedule for Tomorrow.
        INSERT INTO topic_revision (user_id, topic_id, next_revision_date, cycle_count, last_revised_at)
        VALUES (NEW.user_id, NEW.topic_id, CURRENT_DATE + INTERVAL '1 day', 1, NOW());
        
    ELSIF v_is_due THEN
        -- Case 2: Topic was due for revision and user practiced it.
        IF v_accuracy >= v_threshold THEN
            -- Promote to next cycle (1 -> 3 -> 7 -> 15)
            CASE v_current_cycle
                WHEN 1 THEN v_next_cycle := 3;
                WHEN 3 THEN v_next_cycle := 7;
                WHEN 7 THEN v_next_cycle := 15;
                ELSE v_next_cycle := 15; -- Cap at 15
            END CASE;
        ELSE
            -- Demote back to 1 day due to poor performance
            v_next_cycle := 1;
        END IF;

        UPDATE topic_revision
        SET 
            cycle_count = v_next_cycle,
            next_revision_date = CURRENT_DATE + (v_next_cycle || ' days')::interval,
            last_revised_at = NOW()
        WHERE user_id = NEW.user_id AND topic_id = NEW.topic_id;
        
    ELSE
        -- Case 4: User practiced early (not due yet). 
        UPDATE topic_revision
        SET last_revised_at = NOW()
        WHERE user_id = NEW.user_id AND topic_id = NEW.topic_id;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 2. Attach the trigger to the performance table
DROP TRIGGER IF EXISTS trg_topic_revision ON user_topic_performance;
CREATE TRIGGER trg_topic_revision
AFTER INSERT OR UPDATE OF total_attempts, accuracy ON user_topic_performance
FOR EACH ROW EXECUTE FUNCTION process_topic_revision();

-- 3. Update study_plans unique constraint to support multiple tasks per topic per day (Revision, Theory, Practice)
ALTER TABLE study_plans DROP CONSTRAINT IF EXISTS unique_user_topic_date;
ALTER TABLE study_plans ADD CONSTRAINT unique_user_topic_date_order UNIQUE (user_id, topic_id, scheduled_date, execution_order);
