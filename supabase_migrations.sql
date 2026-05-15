-- ====================================================================
-- EXAM PREP OS - PRODUCTION SUPABASE POSTGRES MIGRATION SCHEMA
-- ====================================================================
-- Execute these SQL scripts directly inside your hosted Supabase Console
-- SQL Editor to mount necessary remote relational models and security rules.

-- Enable UUID Extension if not enabled
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 1. Stateful Knowledge Modules Table
CREATE TABLE IF NOT EXISTS knowledge_capsules (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    topic_id UUID REFERENCES topics(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    subtitle TEXT NOT NULL,
    formula_text TEXT NOT NULL,
    tip_text TEXT,
    figure_caption TEXT,
    glossary_term TEXT,
    glossary_definition TEXT,
    target_drill_name TEXT NOT NULL,
    sort_order INT DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 2. User Progression & Dynamic Streaks Table
CREATE TABLE IF NOT EXISTS user_streaks (
    user_id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    current_streak INT DEFAULT 1,
    max_streak INT DEFAULT 1,
    xp_balance INT DEFAULT 0,
    last_active_date DATE DEFAULT CURRENT_DATE
);

-- 3. Attached User Annotations Table
CREATE TABLE IF NOT EXISTS user_item_notes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    capsule_id UUID REFERENCES knowledge_capsules(id) ON DELETE CASCADE,
    note_content TEXT NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(user_id, capsule_id)
);

-- ====================================================================
-- ROW LEVEL SECURITY (RLS) POLICIES
-- ====================================================================

-- Enable RLS on user notes
ALTER TABLE user_item_notes ENABLE ROW LEVEL SECURITY;

-- Policy: Authenticated users can view only their own notes
CREATE POLICY "Users can view own attached notes" 
ON user_item_notes FOR SELECT 
USING (auth.uid() = user_id);

-- Policy: Authenticated users can insert or update their own notes
CREATE POLICY "Users can insert/update own attached notes" 
ON user_item_notes FOR ALL 
USING (auth.uid() = user_id);

-- Enable RLS on user streaks
ALTER TABLE user_streaks ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own streak stats" 
ON user_streaks FOR SELECT 
USING (auth.uid() = user_id);

CREATE POLICY "Users can insert/update own streak stats" 
ON user_streaks FOR ALL 
USING (auth.uid() = user_id);

-- Knowledge modules are universally readable by all authenticated users
ALTER TABLE knowledge_capsules ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Universally readable capsules" 
ON knowledge_capsules FOR SELECT 
TO authenticated 
USING (true);
