-- ====================================================================
-- FORUM COMMENTS ARCHITECTURE
-- ====================================================================

-- 1. Forum Comments Table
CREATE TABLE forum_comments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    post_id UUID NOT NULL REFERENCES forum_posts(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    content TEXT NOT NULL,
    is_accepted_answer BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Index for quickly fetching comments for a post, ordered by time
CREATE INDEX idx_forum_comments_post_id ON forum_comments(post_id, created_at ASC);

-- 2. Trigger Function to sync comment_count in forum_posts
CREATE OR REPLACE FUNCTION sync_forum_comment_count()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        UPDATE forum_posts SET comment_count = comment_count + 1 WHERE id = NEW.post_id;
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        UPDATE forum_posts SET comment_count = comment_count - 1 WHERE id = OLD.post_id;
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- 3. Attach Trigger
DROP TRIGGER IF EXISTS trg_forum_comment_sync ON forum_comments;
CREATE TRIGGER trg_forum_comment_sync
AFTER INSERT OR DELETE ON forum_comments
FOR EACH ROW EXECUTE FUNCTION sync_forum_comment_count();


-- ====================================================================
-- ROW LEVEL SECURITY (RLS)
-- ====================================================================

ALTER TABLE forum_comments ENABLE ROW LEVEL SECURITY;

-- Comments: Anyone can read
CREATE POLICY "Public forum comments viewable by everyone" ON forum_comments FOR SELECT TO authenticated USING (true);

-- Comments: Users can insert their own
CREATE POLICY "Users can insert own forum comments" ON forum_comments FOR INSERT TO authenticated WITH CHECK (auth.uid() = user_id);

-- Comments: Users can update their own
CREATE POLICY "Users can update own forum comments" ON forum_comments FOR UPDATE TO authenticated USING (auth.uid() = user_id);

-- Comments: Users can delete their own
CREATE POLICY "Users can delete own forum comments" ON forum_comments FOR DELETE TO authenticated USING (auth.uid() = user_id);
