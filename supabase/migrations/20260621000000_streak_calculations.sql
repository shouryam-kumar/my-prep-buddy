-- Create a database function to atomically calculate and increment user study streaks
CREATE OR REPLACE FUNCTION increment_streak(p_user_id UUID)
RETURNS VOID AS $$
DECLARE
    v_today DATE := CURRENT_DATE;
    v_last_active DATE;
    v_current INT;
    v_max INT;
BEGIN
    -- Get existing streak row
    SELECT last_active_date, current_streak, max_streak 
    INTO v_last_active, v_current, v_max
    FROM user_streaks
    WHERE user_id = p_user_id;

    IF NOT FOUND THEN
        -- Insert first streak (default to 1)
        INSERT INTO user_streaks (user_id, current_streak, max_streak, last_active_date)
        VALUES (p_user_id, 1, 1, v_today);
        
        -- Sync with profiles table
        UPDATE profiles 
        SET streak_count = 1 
        WHERE id = p_user_id;
    ELSE
        IF v_last_active = v_today THEN
            -- Already active today, no action needed
            NULL;
        ELSIF v_last_active = v_today - INTERVAL '1 day' THEN
            -- Consecutive day, increment current streak
            v_current := v_current + 1;
            IF v_current > v_max THEN
                v_max := v_current;
            END IF;
            
            UPDATE user_streaks
            SET current_streak = v_current,
                max_streak = v_max,
                last_active_date = v_today
            WHERE user_id = p_user_id;
            
            -- Sync with profiles table
            UPDATE profiles 
            SET streak_count = v_current 
            WHERE id = p_user_id;
        ELSE
            -- Streak broken (inactive for > 1 day), reset to 1
            UPDATE user_streaks
            SET current_streak = 1,
                last_active_date = v_today
            WHERE user_id = p_user_id;
            
            -- Sync with profiles table
            UPDATE profiles 
            SET streak_count = 1 
            WHERE id = p_user_id;
        END IF;
    END IF;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
