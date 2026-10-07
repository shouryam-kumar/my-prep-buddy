-- ============================================================
-- Medha Focus Assistant — Database Schema
-- Migration: 20260725000000_focus_assistant.sql
-- ============================================================

-- 1. TABLES

-- Core focus session records
CREATE TABLE focus_sessions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    start_time TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    end_time TIMESTAMPTZ,
    planned_duration_minutes INT NOT NULL CHECK (planned_duration_minutes > 0),
    actual_duration_seconds INT DEFAULT 0 CHECK (actual_duration_seconds >= 0),
    completed BOOLEAN DEFAULT FALSE,
    interrupted BOOLEAN DEFAULT FALSE,
    distraction_attempts INT DEFAULT 0 CHECK (distraction_attempts >= 0),
    distractions_resisted INT DEFAULT 0 CHECK (distractions_resisted >= 0),
    recovered BOOLEAN DEFAULT FALSE,
    focus_score INT DEFAULT 0 CHECK (focus_score >= 0 AND focus_score <= 100),
    xp_earned INT DEFAULT 0 CHECK (xp_earned >= 0),
    background_sound TEXT DEFAULT 'none',
    exit_reason TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

-- Granular event log per session
CREATE TABLE focus_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    session_id UUID NOT NULL REFERENCES focus_sessions(id) ON DELETE CASCADE,
    event_type TEXT NOT NULL,
    timestamp TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    metadata JSONB DEFAULT '{}'::jsonb
);

-- Per-user focus preferences
CREATE TABLE focus_preferences (
    user_id UUID PRIMARY KEY REFERENCES profiles(id) ON DELETE CASCADE,
    preferred_duration_minutes INT DEFAULT 25 CHECK (preferred_duration_minutes > 0),
    preferred_sound TEXT DEFAULT 'none',
    strict_mode BOOLEAN DEFAULT FALSE,
    notifications_enabled BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

-- Daily aggregated focus stats
CREATE TABLE focus_daily_stats (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    stat_date DATE NOT NULL DEFAULT CURRENT_DATE,
    total_focus_seconds INT DEFAULT 0 CHECK (total_focus_seconds >= 0),
    sessions_completed INT DEFAULT 0 CHECK (sessions_completed >= 0),
    sessions_attempted INT DEFAULT 0 CHECK (sessions_attempted >= 0),
    total_distractions INT DEFAULT 0 CHECK (total_distractions >= 0),
    total_resisted INT DEFAULT 0 CHECK (total_resisted >= 0),
    attention_score INT DEFAULT 0 CHECK (attention_score >= 0 AND attention_score <= 100),
    focus_streak INT DEFAULT 0 CHECK (focus_streak >= 0),
    longest_session_seconds INT DEFAULT 0 CHECK (longest_session_seconds >= 0),
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    CONSTRAINT unique_user_date UNIQUE (user_id, stat_date)
);

-- 2. INDEXES
CREATE INDEX idx_focus_sessions_user_time ON focus_sessions(user_id, created_at DESC);
CREATE INDEX idx_focus_sessions_user_date ON focus_sessions(user_id, start_time);
CREATE INDEX idx_focus_events_session ON focus_events(session_id, timestamp);
CREATE INDEX idx_focus_daily_stats_user_date ON focus_daily_stats(user_id, stat_date DESC);

-- 3. ROW LEVEL SECURITY

ALTER TABLE focus_sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE focus_events ENABLE ROW LEVEL SECURITY;
ALTER TABLE focus_preferences ENABLE ROW LEVEL SECURITY;
ALTER TABLE focus_daily_stats ENABLE ROW LEVEL SECURITY;

-- focus_sessions: users can only access their own sessions
CREATE POLICY "Users can read own focus sessions"
    ON focus_sessions FOR SELECT
    USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own focus sessions"
    ON focus_sessions FOR INSERT
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own focus sessions"
    ON focus_sessions FOR UPDATE
    USING (auth.uid() = user_id);

-- focus_events: users can access events for their own sessions
CREATE POLICY "Users can read own focus events"
    ON focus_events FOR SELECT
    USING (session_id IN (SELECT id FROM focus_sessions WHERE user_id = auth.uid()));

CREATE POLICY "Users can insert own focus events"
    ON focus_events FOR INSERT
    WITH CHECK (session_id IN (SELECT id FROM focus_sessions WHERE user_id = auth.uid()));

-- focus_preferences: users can only access their own preferences
CREATE POLICY "Users can read own focus preferences"
    ON focus_preferences FOR SELECT
    USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own focus preferences"
    ON focus_preferences FOR INSERT
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own focus preferences"
    ON focus_preferences FOR UPDATE
    USING (auth.uid() = user_id);

-- focus_daily_stats: users can only access their own stats
CREATE POLICY "Users can read own focus daily stats"
    ON focus_daily_stats FOR SELECT
    USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own focus daily stats"
    ON focus_daily_stats FOR INSERT
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own focus daily stats"
    ON focus_daily_stats FOR UPDATE
    USING (auth.uid() = user_id);

-- 4. TRIGGERS for updated_at
CREATE TRIGGER trg_update_focus_preferences_timestamp
    BEFORE UPDATE ON focus_preferences
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER trg_update_focus_daily_stats_timestamp
    BEFORE UPDATE ON focus_daily_stats
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- 5. RPC FUNCTIONS

-- Complete a focus session: finalize stats, calculate XP, update daily aggregates
CREATE OR REPLACE FUNCTION complete_focus_session(
    p_session_id UUID,
    p_actual_duration_seconds INT,
    p_completed BOOLEAN,
    p_interrupted BOOLEAN,
    p_distraction_attempts INT,
    p_distractions_resisted INT,
    p_exit_reason TEXT DEFAULT NULL
)
RETURNS JSONB AS $$
DECLARE
    v_user_id UUID;
    v_planned_minutes INT;
    v_base_xp INT;
    v_distraction_xp INT;
    v_completion_bonus INT;
    v_total_xp INT;
    v_focus_score INT;
    v_today DATE := CURRENT_DATE;
    v_prev_streak INT;
    v_prev_date DATE;
BEGIN
    -- Get session info
    SELECT user_id, planned_duration_minutes
    INTO v_user_id, v_planned_minutes
    FROM focus_sessions
    WHERE id = p_session_id AND user_id = auth.uid();

    IF v_user_id IS NULL THEN
        RAISE EXCEPTION 'Session not found or unauthorized';
    END IF;

    -- Calculate XP:
    -- base = actual_minutes * 2
    -- distraction_bonus = distractions_resisted * 3
    -- completion_bonus = 10 if completed without interruption
    v_base_xp := (p_actual_duration_seconds / 60) * 2;
    v_distraction_xp := p_distractions_resisted * 3;
    v_completion_bonus := CASE WHEN p_completed AND NOT p_interrupted THEN 10 ELSE 0 END;
    v_total_xp := v_base_xp + v_distraction_xp + v_completion_bonus;

    -- Calculate focus score (0-100)
    -- Based on: completion ratio (40%), no-interruption bonus (20%), resistance ratio (20%), duration ratio (20%)
    v_focus_score := 0;
    
    -- Completion ratio: actual vs planned
    IF v_planned_minutes > 0 THEN
        v_focus_score := v_focus_score + LEAST(40, (p_actual_duration_seconds::float / (v_planned_minutes * 60) * 40)::int);
    END IF;
    
    -- No-interruption bonus
    IF p_completed AND NOT p_interrupted THEN
        v_focus_score := v_focus_score + 20;
    ELSIF p_completed THEN
        v_focus_score := v_focus_score + 10;
    END IF;
    
    -- Resistance ratio: resisted vs total distractions
    IF p_distraction_attempts > 0 THEN
        v_focus_score := v_focus_score + (p_distractions_resisted::float / p_distraction_attempts * 20)::int;
    ELSE
        v_focus_score := v_focus_score + 20; -- No distractions = perfect
    END IF;
    
    -- Duration bonus: longer sessions score higher (up to 20 for 60+ min)
    v_focus_score := v_focus_score + LEAST(20, (p_actual_duration_seconds / 180)::int);

    v_focus_score := LEAST(100, v_focus_score);

    -- Update the session record
    UPDATE focus_sessions
    SET end_time = NOW(),
        actual_duration_seconds = p_actual_duration_seconds,
        completed = p_completed,
        interrupted = p_interrupted,
        distraction_attempts = p_distraction_attempts,
        distractions_resisted = p_distractions_resisted,
        focus_score = v_focus_score,
        xp_earned = v_total_xp,
        exit_reason = p_exit_reason
    WHERE id = p_session_id;

    -- Log completion event
    INSERT INTO focus_events (session_id, event_type, metadata)
    VALUES (p_session_id, 
            CASE WHEN p_completed THEN 'SESSION_COMPLETED' ELSE 'SESSION_ENDED_EARLY' END,
            jsonb_build_object(
                'actual_duration', p_actual_duration_seconds,
                'xp_earned', v_total_xp,
                'focus_score', v_focus_score,
                'exit_reason', p_exit_reason
            ));

    -- Award XP via existing system
    IF v_total_xp > 0 THEN
        UPDATE profiles
        SET total_xp = total_xp + v_total_xp
        WHERE id = v_user_id;
    END IF;

    -- Update daily stats (upsert)
    -- Get previous focus streak
    SELECT focus_streak, stat_date
    INTO v_prev_streak, v_prev_date
    FROM focus_daily_stats
    WHERE user_id = v_user_id
    ORDER BY stat_date DESC
    LIMIT 1;

    INSERT INTO focus_daily_stats (
        user_id, stat_date, total_focus_seconds, sessions_completed,
        sessions_attempted, total_distractions, total_resisted,
        longest_session_seconds, focus_streak
    )
    VALUES (
        v_user_id, v_today, p_actual_duration_seconds,
        CASE WHEN p_completed THEN 1 ELSE 0 END,
        1, p_distraction_attempts, p_distractions_resisted,
        p_actual_duration_seconds,
        CASE
            WHEN v_prev_date = v_today THEN COALESCE(v_prev_streak, 1)
            WHEN v_prev_date = v_today - INTERVAL '1 day' THEN COALESCE(v_prev_streak, 0) + 1
            ELSE 1
        END
    )
    ON CONFLICT (user_id, stat_date) DO UPDATE SET
        total_focus_seconds = focus_daily_stats.total_focus_seconds + p_actual_duration_seconds,
        sessions_completed = focus_daily_stats.sessions_completed + (CASE WHEN p_completed THEN 1 ELSE 0 END),
        sessions_attempted = focus_daily_stats.sessions_attempted + 1,
        total_distractions = focus_daily_stats.total_distractions + p_distraction_attempts,
        total_resisted = focus_daily_stats.total_resisted + p_distractions_resisted,
        longest_session_seconds = GREATEST(focus_daily_stats.longest_session_seconds, p_actual_duration_seconds),
        updated_at = NOW();

    -- Increment study streak (reuse existing system)
    PERFORM increment_streak(v_user_id);

    -- Return results
    RETURN jsonb_build_object(
        'xp_earned', v_total_xp,
        'focus_score', v_focus_score,
        'base_xp', v_base_xp,
        'distraction_xp', v_distraction_xp,
        'completion_bonus', v_completion_bonus
    );
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Calculate attention score for a given date
-- Formula: weighted average of completion rate, recovery rate, consistency, duration, and low-distraction ratio
CREATE OR REPLACE FUNCTION calculate_attention_score(p_user_id UUID, p_date DATE DEFAULT CURRENT_DATE)
RETURNS INT AS $$
DECLARE
    v_completion_rate FLOAT;
    v_recovery_rate FLOAT;
    v_consistency FLOAT;
    v_duration_score FLOAT;
    v_distraction_score FLOAT;
    v_score INT;
    v_days_active INT;
    v_total_sessions INT;
    v_completed_sessions INT;
    v_total_distractions INT;
    v_total_resisted INT;
    v_avg_duration_seconds FLOAT;
BEGIN
    -- Look at last 7 days for rolling score
    SELECT
        COALESCE(SUM(sessions_completed), 0),
        COALESCE(SUM(sessions_attempted), 0),
        COALESCE(SUM(total_distractions), 0),
        COALESCE(SUM(total_resisted), 0),
        COALESCE(AVG(NULLIF(total_focus_seconds, 0)), 0),
        COUNT(*)
    INTO v_completed_sessions, v_total_sessions, v_total_distractions,
         v_total_resisted, v_avg_duration_seconds, v_days_active
    FROM focus_daily_stats
    WHERE user_id = p_user_id
      AND stat_date BETWEEN p_date - INTERVAL '6 days' AND p_date;

    IF v_total_sessions = 0 THEN
        RETURN 0;
    END IF;

    -- Completion rate (0-1): sessions completed / sessions attempted (weight: 30%)
    v_completion_rate := v_completed_sessions::float / GREATEST(v_total_sessions, 1);

    -- Recovery/resistance rate (0-1): distractions resisted / total distractions (weight: 20%)
    v_recovery_rate := CASE
        WHEN v_total_distractions > 0 THEN v_total_resisted::float / v_total_distractions
        ELSE 1.0
    END;

    -- Consistency (0-1): days active in last 7 / 7 (weight: 20%)
    v_consistency := v_days_active::float / 7.0;

    -- Duration score (0-1): avg duration normalized to 45 min = 1.0 (weight: 15%)
    v_duration_score := LEAST(1.0, v_avg_duration_seconds / 2700.0);

    -- Low-distraction score (0-1): fewer distractions per session = better (weight: 15%)
    v_distraction_score := GREATEST(0.0, 1.0 - (v_total_distractions::float / GREATEST(v_total_sessions, 1) / 10.0));

    -- Weighted sum
    v_score := (
        v_completion_rate * 30 +
        v_recovery_rate * 20 +
        v_consistency * 20 +
        v_duration_score * 15 +
        v_distraction_score * 15
    )::int;

    -- Clamp to 0-100
    v_score := LEAST(100, GREATEST(0, v_score));

    -- Update today's daily stats with the new score
    UPDATE focus_daily_stats
    SET attention_score = v_score
    WHERE user_id = p_user_id AND stat_date = p_date;

    RETURN v_score;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Get focus analytics for a date range
CREATE OR REPLACE FUNCTION get_focus_analytics(
    p_user_id UUID,
    p_start_date DATE,
    p_end_date DATE
)
RETURNS JSONB AS $$
DECLARE
    v_result JSONB;
    v_daily_data JSONB;
    v_totals JSONB;
    v_attention_score INT;
BEGIN
    -- Aggregate totals
    SELECT jsonb_build_object(
        'total_focus_seconds', COALESCE(SUM(total_focus_seconds), 0),
        'sessions_completed', COALESCE(SUM(sessions_completed), 0),
        'sessions_attempted', COALESCE(SUM(sessions_attempted), 0),
        'total_distractions', COALESCE(SUM(total_distractions), 0),
        'total_resisted', COALESCE(SUM(total_resisted), 0),
        'longest_session_seconds', COALESCE(MAX(longest_session_seconds), 0),
        'avg_session_seconds', COALESCE(AVG(NULLIF(total_focus_seconds, 0)), 0)::int,
        'days_active', COUNT(*),
        'current_streak', COALESCE(MAX(focus_streak), 0)
    )
    INTO v_totals
    FROM focus_daily_stats
    WHERE user_id = p_user_id
      AND stat_date BETWEEN p_start_date AND p_end_date;

    -- Daily breakdown
    SELECT COALESCE(jsonb_agg(
        jsonb_build_object(
            'date', stat_date,
            'focus_seconds', total_focus_seconds,
            'sessions', sessions_completed,
            'attention_score', attention_score,
            'distractions', total_distractions,
            'resisted', total_resisted
        ) ORDER BY stat_date
    ), '[]'::jsonb)
    INTO v_daily_data
    FROM focus_daily_stats
    WHERE user_id = p_user_id
      AND stat_date BETWEEN p_start_date AND p_end_date;

    -- Current attention score
    v_attention_score := calculate_attention_score(p_user_id, p_end_date);

    v_result := jsonb_build_object(
        'totals', v_totals,
        'daily', v_daily_data,
        'attention_score', v_attention_score
    );

    RETURN v_result;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
