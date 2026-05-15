-- 1. ENABLE RLS ON ALL TABLES
-- (Even if enabled automatically, this ensures the migration is explicit)
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE topics ENABLE ROW LEVEL SECURITY;
ALTER TABLE questions ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_attempts ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_topic_performance ENABLE ROW LEVEL SECURITY;
ALTER TABLE study_plans ENABLE ROW LEVEL SECURITY;
ALTER TABLE topic_revision ENABLE ROW LEVEL SECURITY;
ALTER TABLE tests ENABLE ROW LEVEL SECURITY;
ALTER TABLE test_attempts ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_activity ENABLE ROW LEVEL SECURITY;

-- 2. POLICIES

-- Profiles: Users can only see and edit their own profile
CREATE POLICY "Users can view own profile" ON profiles FOR SELECT USING (auth.uid() = id);
CREATE POLICY "Users can update own profile" ON profiles FOR UPDATE USING (auth.uid() = id);
CREATE POLICY "Users can insert own profile" ON profiles FOR INSERT WITH CHECK (auth.uid() = id);

-- Topics: Read-only for all authenticated users
CREATE POLICY "Authenticated users can view topics" ON topics FOR SELECT TO authenticated USING (true);

-- Questions: Read-only for all authenticated users
CREATE POLICY "Authenticated users can view questions" ON questions FOR SELECT TO authenticated USING (true);

-- User Attempts: Users can manage their own practice data
CREATE POLICY "Users can view own attempts" ON user_attempts FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "Users can insert own attempts" ON user_attempts FOR INSERT WITH CHECK (auth.uid() = user_id);

-- User Topic Performance: Users can manage their own analytics
CREATE POLICY "Users can view own performance" ON user_topic_performance FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "Users can update own performance" ON user_topic_performance FOR UPDATE USING (auth.uid() = user_id);

-- Study Plans: Users can manage their own missions
CREATE POLICY "Users can view own plans" ON study_plans FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "Users can update own plans" ON study_plans FOR UPDATE USING (auth.uid() = user_id);
CREATE POLICY "Users can insert own plans" ON study_plans FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Topic Revision: Users can manage their own retention data
CREATE POLICY "Users can view own revisions" ON topic_revision FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "Users can update own revisions" ON topic_revision FOR UPDATE USING (auth.uid() = user_id);
CREATE POLICY "Users can insert own revisions" ON topic_revision FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Tests & Test Attempts
CREATE POLICY "Users can view own tests" ON tests FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "Users can insert own tests" ON tests FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can view own test attempts" ON test_attempts FOR SELECT USING (
    EXISTS (SELECT 1 FROM tests WHERE tests.id = test_attempts.test_id AND tests.user_id = auth.uid())
);
CREATE POLICY "Users can insert own test attempts" ON test_attempts FOR INSERT WITH CHECK (
    EXISTS (SELECT 1 FROM tests WHERE tests.id = test_attempts.test_id AND tests.user_id = auth.uid())
);

-- Activity Log
CREATE POLICY "Users can insert own activity" ON user_activity FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Users can view own activity" ON user_activity FOR SELECT USING (auth.uid() = user_id);
