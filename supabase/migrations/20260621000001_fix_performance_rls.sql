-- 1. Add missing INSERT policy to user_topic_performance table
CREATE POLICY "Users can insert own performance" 
ON user_topic_performance FOR INSERT 
WITH CHECK (auth.uid() = user_id);

-- 2. Add missing UPDATE policy to tests table (needed to submit mock test scores)
CREATE POLICY "Users can update own tests" 
ON tests FOR UPDATE 
USING (auth.uid() = user_id);
