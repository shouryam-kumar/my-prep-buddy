-- ====================================================================
-- FORUM ARCHITECTURE
-- ====================================================================

-- 1. Forum Posts Table
CREATE TABLE forum_posts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    tag TEXT NOT NULL CHECK (tag IN ('General', 'Strategy', 'Doubt', 'Exam News')),
    embedded_question_id UUID REFERENCES questions(id) ON DELETE SET NULL,
    upvote_count INT NOT NULL DEFAULT 0,
    comment_count INT NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Index for quick sorting by feed
CREATE INDEX idx_forum_posts_created_at ON forum_posts(created_at DESC);
CREATE INDEX idx_forum_posts_upvotes ON forum_posts(upvote_count DESC);
CREATE INDEX idx_forum_posts_tag ON forum_posts(tag);

-- 2. Forum Upvotes Tracking Table (Prevents multi-voting)
CREATE TABLE forum_post_upvotes (
    post_id UUID NOT NULL REFERENCES forum_posts(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (post_id, user_id)
);

-- 3. Toggle Upvote RPC Function
-- Safely inserts/deletes from the tracking table and updates the counter
CREATE OR REPLACE FUNCTION toggle_forum_upvote(p_post_id UUID)
RETURNS INT AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_exists BOOLEAN;
    v_new_count INT;
BEGIN
    IF v_user_id IS NULL THEN
        RAISE EXCEPTION 'Not authenticated';
    END IF;

    -- Check if vote exists
    SELECT EXISTS (
        SELECT 1 FROM forum_post_upvotes WHERE post_id = p_post_id AND user_id = v_user_id
    ) INTO v_exists;

    IF v_exists THEN
        -- Remove vote
        DELETE FROM forum_post_upvotes WHERE post_id = p_post_id AND user_id = v_user_id;
        UPDATE forum_posts SET upvote_count = upvote_count - 1 WHERE id = p_post_id RETURNING upvote_count INTO v_new_count;
    ELSE
        -- Add vote
        INSERT INTO forum_post_upvotes (post_id, user_id) VALUES (p_post_id, v_user_id);
        UPDATE forum_posts SET upvote_count = upvote_count + 1 WHERE id = p_post_id RETURNING upvote_count INTO v_new_count;
    END IF;

    RETURN v_new_count;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- ====================================================================
-- ROW LEVEL SECURITY (RLS)
-- ====================================================================

ALTER TABLE forum_posts ENABLE ROW LEVEL SECURITY;
ALTER TABLE forum_post_upvotes ENABLE ROW LEVEL SECURITY;

-- Posts: Anyone can read
CREATE POLICY "Public forum posts are viewable by everyone" ON forum_posts FOR SELECT TO authenticated USING (true);

-- Posts: Users can insert their own
CREATE POLICY "Users can insert own forum posts" ON forum_posts FOR INSERT TO authenticated WITH CHECK (auth.uid() = user_id);

-- Posts: Users can update their own
CREATE POLICY "Users can update own forum posts" ON forum_posts FOR UPDATE TO authenticated USING (auth.uid() = user_id);

-- Posts: Users can delete their own
CREATE POLICY "Users can delete own forum posts" ON forum_posts FOR DELETE TO authenticated USING (auth.uid() = user_id);

-- Upvotes: Viewable by all
CREATE POLICY "Public upvotes viewable by everyone" ON forum_post_upvotes FOR SELECT TO authenticated USING (true);

-- Upvotes are managed strictly via the SECURITY DEFINER function to prevent tampering.
-- No direct insert/update/delete policies needed for regular users.
