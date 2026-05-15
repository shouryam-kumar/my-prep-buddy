-- 1. EXTENSIONS & TYPES
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Global Enums
CREATE TYPE plan_status AS ENUM ('pending', 'completed', 'missed');
CREATE TYPE mistake_category AS ENUM ('concept', 'calculation', 'time_pressure', 'silly_error');

-- 2. AUTOMATION FUNCTIONS
-- Auto-update 'updated_at' timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 3. TABLES

-- Profiles (Linked to Supabase Auth)
CREATE TABLE profiles (
    id UUID PRIMARY KEY REFERENCES auth.users ON DELETE CASCADE,
    target_exam TEXT,
    study_hours_daily INT DEFAULT 2,
    streak_count INT DEFAULT 0,
    total_xp INT DEFAULT 0,
    onboarding_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

-- Topics (Hierarchical)
CREATE TABLE topics (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    parent_id UUID REFERENCES topics(id) ON DELETE RESTRICT,
    subject TEXT, -- Root context
    name TEXT NOT NULL,
    weightage FLOAT DEFAULT 1.0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    CONSTRAINT check_subject_hierarchy CHECK (
        (parent_id IS NULL AND subject IS NOT NULL) OR (parent_id IS NOT NULL AND subject IS NULL)
    ),
    CONSTRAINT topic_no_self_reference CHECK (parent_id != id)
);

-- Questions
CREATE TABLE questions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    topic_id UUID NOT NULL REFERENCES topics(id) ON DELETE RESTRICT,
    question_text TEXT NOT NULL,
    options JSONB NOT NULL,
    correct_option INT NOT NULL,
    explanation TEXT,
    difficulty INT NOT NULL CHECK (difficulty BETWEEN 1 AND 5),
    tags TEXT[] DEFAULT '{}',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    CONSTRAINT questions_options_valid CHECK (
        jsonb_typeof(options) = 'array' AND 
        jsonb_array_length(options) > 0 AND 
        correct_option >= 0 AND 
        correct_option < jsonb_array_length(options)
    )
);

-- Practice Attempts (Raw Data)
CREATE TABLE user_attempts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    question_id UUID NOT NULL REFERENCES questions(id) ON DELETE RESTRICT,
    session_id UUID,
    is_correct BOOLEAN DEFAULT FALSE NOT NULL,
    time_taken_seconds INT DEFAULT 0 CHECK (time_taken_seconds >= 0),
    mistake_category mistake_category,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

-- Aggregate Performance (The Decision Engine's Data Source)
CREATE TABLE user_topic_performance (
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    topic_id UUID NOT NULL REFERENCES topics(id) ON DELETE RESTRICT,
    accuracy FLOAT DEFAULT 0.0,
    avg_time_seconds FLOAT DEFAULT 0.0,
    total_attempts INT DEFAULT 0 CHECK (total_attempts >= 0),
    correct_attempts INT DEFAULT 0,
    level_1_accuracy FLOAT DEFAULT 0.0,
    level_2_accuracy FLOAT DEFAULT 0.0,
    level_3_accuracy FLOAT DEFAULT 0.0,
    level_4_accuracy FLOAT DEFAULT 0.0,
    level_5_accuracy FLOAT DEFAULT 0.0,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    last_updated TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    PRIMARY KEY (user_id, topic_id),
    CONSTRAINT check_correct_leq_total CHECK (correct_attempts <= total_attempts)
);

-- AI Study Plans
CREATE TABLE study_plans (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    topic_id UUID NOT NULL REFERENCES topics(id) ON DELETE RESTRICT,
    scheduled_date DATE NOT NULL,
    status plan_status DEFAULT 'pending' NOT NULL,
    completed_at TIMESTAMPTZ,
    priority INT DEFAULT 1 CHECK (priority BETWEEN 1 AND 5),
    execution_order INT DEFAULT 1 CHECK (execution_order > 0),
    estimated_time_minutes INT,
    target_difficulty_level INT DEFAULT 1,
    generated_by TEXT DEFAULT 'ai_v1',
    ai_reason TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    CONSTRAINT unique_user_topic_date UNIQUE (user_id, topic_id, scheduled_date)
);

-- Retention Engine (Spaced Repetition)
CREATE TABLE topic_revision (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    topic_id UUID NOT NULL REFERENCES topics(id) ON DELETE RESTRICT,
    next_revision_date DATE NOT NULL,
    cycle_count INT DEFAULT 1 CHECK (cycle_count IN (1, 3, 7, 15)),
    last_revised_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    CONSTRAINT unique_user_topic_rev UNIQUE (user_id, topic_id)
);

-- Tests
CREATE TABLE tests (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    score FLOAT DEFAULT 0.0 CHECK (score >= 0),
    total_questions INT NOT NULL,
    time_taken_seconds INT DEFAULT 0 CHECK (time_taken_seconds >= 0),
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

-- Test Attempts (Strategy Analytics)
CREATE TABLE test_attempts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    test_id UUID NOT NULL REFERENCES tests(id) ON DELETE CASCADE,
    question_id UUID NOT NULL REFERENCES questions(id) ON DELETE RESTRICT,
    topic_id UUID REFERENCES topics(id) ON DELETE RESTRICT,
    selected_option INT NOT NULL,
    is_correct BOOLEAN DEFAULT FALSE NOT NULL,
    time_taken_seconds INT DEFAULT 0 CHECK (time_taken_seconds >= 0),
    attempt_order INT CHECK (attempt_order > 0),
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

-- Activity Log
CREATE TABLE user_activity (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    activity_type TEXT NOT NULL,
    metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

-- 4. PERFORMANCE INDEXES
CREATE INDEX idx_user_attempts_user_time ON user_attempts(user_id, created_at DESC);
CREATE INDEX idx_user_attempts_session ON user_attempts(user_id, session_id);
CREATE INDEX idx_performance_user ON user_topic_performance(user_id);
CREATE INDEX idx_study_plans_status ON study_plans(user_id, scheduled_date, status);
CREATE INDEX idx_study_plans_execution ON study_plans(user_id, scheduled_date, execution_order);
CREATE INDEX idx_revision_due_now ON topic_revision(user_id, next_revision_date);
CREATE INDEX idx_tests_user ON tests(user_id);
CREATE INDEX idx_test_attempts_topic ON test_attempts(topic_id);

-- 5. TRIGGERS

-- Auto-update performance metrics on attempt insert
CREATE OR REPLACE FUNCTION update_performance_on_attempt()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO user_topic_performance (user_id, topic_id, total_attempts, correct_attempts, last_updated)
    SELECT 
        NEW.user_id, 
        q.topic_id, 
        1, 
        CASE WHEN NEW.is_correct THEN 1 ELSE 0 END,
        NOW()
    FROM questions q
    WHERE q.id = NEW.question_id
    ON CONFLICT (user_id, topic_id) DO UPDATE SET
        total_attempts = user_topic_performance.total_attempts + 1,
        correct_attempts = user_topic_performance.correct_attempts + (CASE WHEN EXCLUDED.correct_attempts = 1 THEN 1 ELSE 0 END),
        accuracy = (user_topic_performance.correct_attempts + (CASE WHEN EXCLUDED.correct_attempts = 1 THEN 1 ELSE 0 END))::float / (user_topic_performance.total_attempts + 1),
        last_updated = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_performance 
AFTER INSERT ON user_attempts 
FOR EACH ROW EXECUTE FUNCTION update_performance_on_attempt();

-- Update 'updated_at' triggers for all tables
DO $$
DECLARE
    t text;
BEGIN
    FOR t IN SELECT table_name FROM information_schema.columns WHERE column_name = 'updated_at' AND table_schema = 'public'
    LOOP
        EXECUTE format('CREATE TRIGGER trg_update_%I_timestamp BEFORE UPDATE ON %I FOR EACH ROW EXECUTE FUNCTION update_updated_at_column()', t, t);
    END LOOP;
END $$;
