-- ====================================================================
-- EXAM PREP OS - COMPREHENSIVE AUDIT REMEDIATION MIGRATION
-- ====================================================================

-- 1. Create missing tables if they do not exist
CREATE TABLE IF NOT EXISTS user_streaks (
    user_id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    current_streak INT DEFAULT 1,
    max_streak INT DEFAULT 1,
    xp_balance INT DEFAULT 0,
    last_active_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS user_item_notes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    capsule_id UUID REFERENCES knowledge_capsules(id) ON DELETE CASCADE,
    note_content TEXT NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(user_id, capsule_id)
);

-- 2. Add missing columns to existing tables
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS exam_date TIMESTAMPTZ;
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS subject_velocity JSONB;

ALTER TABLE user_topic_performance ADD COLUMN IF NOT EXISTS learning_progress DOUBLE PRECISION DEFAULT 0.0;
ALTER TABLE user_topic_performance ADD COLUMN IF NOT EXISTS is_learned BOOLEAN DEFAULT FALSE;
ALTER TABLE user_topic_performance ADD COLUMN IF NOT EXISTS last_studied_at TIMESTAMPTZ;

-- 3. Relax NOT NULL constraint on test_attempts.selected_option to support skipped/unanswered questions
ALTER TABLE test_attempts ALTER COLUMN selected_option DROP NOT NULL;

-- 4. Enable RLS on newly created tables if not enabled
ALTER TABLE user_streaks ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_item_notes ENABLE ROW LEVEL SECURITY;

-- 5. Set up RLS Policies for newly created tables
DROP POLICY IF EXISTS "Users can view own streak stats" ON user_streaks;
CREATE POLICY "Users can view own streak stats" ON user_streaks FOR SELECT USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert/update own streak stats" ON user_streaks;
CREATE POLICY "Users can insert/update own streak stats" ON user_streaks FOR ALL USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can view own attached notes" ON user_item_notes;
CREATE POLICY "Users can view own attached notes" ON user_item_notes FOR SELECT USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert/update own attached notes" ON user_item_notes;
CREATE POLICY "Users can insert/update own attached notes" ON user_item_notes FOR ALL USING (auth.uid() = user_id);

-- 6. Recreate foreign key constraints on topics with ON UPDATE CASCADE to support cascading ID changes
ALTER TABLE topics DROP CONSTRAINT IF EXISTS topics_parent_id_fkey;
ALTER TABLE topics ADD CONSTRAINT topics_parent_id_fkey FOREIGN KEY (parent_id) REFERENCES topics(id) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE questions DROP CONSTRAINT IF EXISTS questions_topic_id_fkey;
ALTER TABLE questions ADD CONSTRAINT questions_topic_id_fkey FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE user_topic_performance DROP CONSTRAINT IF EXISTS user_topic_performance_topic_id_fkey;
ALTER TABLE user_topic_performance ADD CONSTRAINT user_topic_performance_topic_id_fkey FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE topic_revision DROP CONSTRAINT IF EXISTS topic_revision_topic_id_fkey;
ALTER TABLE topic_revision ADD CONSTRAINT topic_revision_topic_id_fkey FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE test_attempts DROP CONSTRAINT IF EXISTS test_attempts_topic_id_fkey;
ALTER TABLE test_attempts ADD CONSTRAINT test_attempts_topic_id_fkey FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE study_plans DROP CONSTRAINT IF EXISTS study_plans_topic_id_fkey;
ALTER TABLE study_plans ADD CONSTRAINT study_plans_topic_id_fkey FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE knowledge_capsules DROP CONSTRAINT IF EXISTS knowledge_capsules_topic_id_fkey;
ALTER TABLE knowledge_capsules ADD CONSTRAINT knowledge_capsules_topic_id_fkey FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE ON UPDATE CASCADE;

-- 7. Perform Cascading Topic ID Standardization to align existing databases with static seeding/migration expectations
DO $$
BEGIN
    -- Update 'Quantitative Aptitude'
    IF EXISTS (SELECT 1 FROM topics WHERE name = 'Quantitative Aptitude' AND id <> 'ebcf0f4f-1a02-496c-b379-351a3a7b9715') THEN
        UPDATE topics SET id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE name = 'Quantitative Aptitude';
    END IF;
    
    -- Update 'Logical Reasoning'
    IF EXISTS (SELECT 1 FROM topics WHERE name = 'Logical Reasoning' AND id <> '09a446a1-dc37-4f48-9fa3-0fb6633abdbc') THEN
        UPDATE topics SET id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE name = 'Logical Reasoning';
    END IF;
    
    -- Update 'English Language'
    IF EXISTS (SELECT 1 FROM topics WHERE name = 'English Language' AND id <> '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8') THEN
        UPDATE topics SET id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE name = 'English Language';
    END IF;
    
    -- Update 'GA & GS'
    IF EXISTS (SELECT 1 FROM topics WHERE name = 'GA & GS' AND id <> 'c969517b-9203-4790-a06b-ce74b6885cf9') THEN
        UPDATE topics SET id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE name = 'GA & GS';
    END IF;
END $$;

-- 8. Add missing RLS DELETE policies for user operations
DROP POLICY IF EXISTS "Users can delete own profile" ON profiles;
CREATE POLICY "Users can delete own profile" ON profiles FOR DELETE USING (auth.uid() = id);

DROP POLICY IF EXISTS "Users can delete own performance" ON user_topic_performance;
CREATE POLICY "Users can delete own performance" ON user_topic_performance FOR DELETE USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own plans" ON study_plans;
CREATE POLICY "Users can delete own plans" ON study_plans FOR DELETE USING (auth.uid() = user_id);

-- Add missing RLS UPDATE policy for tests table
DROP POLICY IF EXISTS "Users can update own tests" ON tests;
CREATE POLICY "Users can update own tests" ON tests FOR UPDATE USING (auth.uid() = user_id);

-- 9. Rectify SELECT RLS restrictions to support leaderboard and public profile lookups
DROP POLICY IF EXISTS "Users can view own performance" ON user_topic_performance;
DROP POLICY IF EXISTS "Authenticated users can view all performance" ON user_topic_performance;
CREATE POLICY "Authenticated users can view all performance" ON user_topic_performance FOR SELECT TO authenticated USING (true);

DROP POLICY IF EXISTS "Users can view own tests" ON tests;
DROP POLICY IF EXISTS "Authenticated users can view all tests" ON tests;
CREATE POLICY "Authenticated users can view all tests" ON tests FOR SELECT TO authenticated USING (true);

-- 10. Drop arbitrary SQL execution backdoor function to ensure security compliance
DROP FUNCTION IF EXISTS debug_query(text);
