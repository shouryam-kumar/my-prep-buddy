-- ====================================================================
-- FIXING RLS FOR COMMUNITY & LEADERBOARD
-- Making profiles readable by all authenticated users
-- ====================================================================

-- 1. Drop the restrictive select policy
DROP POLICY IF EXISTS "Users can view own profile" ON profiles;

-- 2. Create a new permissive select policy for authenticated users
-- This allows anyone logged in to see names and XP for the forum/leaderboard
CREATE POLICY "Public profiles are viewable by all authenticated users" 
ON profiles FOR SELECT 
TO authenticated 
USING (true);

-- 3. Ensure forum posts are also readable by all authenticated users (Double checking)
DROP POLICY IF EXISTS "Public forum posts are viewable by everyone" ON forum_posts;
CREATE POLICY "Public forum posts are viewable by all authenticated users" 
ON forum_posts FOR SELECT 
TO authenticated 
USING (true);

-- 4. Ensure forum comments are also readable by all authenticated users (Double checking)
DROP POLICY IF EXISTS "Public forum comments viewable by everyone" ON forum_comments;
CREATE POLICY "Public forum comments are viewable by all authenticated users" 
ON forum_comments FOR SELECT 
TO authenticated 
USING (true);
