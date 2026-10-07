-- ====================================================================
-- TAXONOMY AUDIT & CLEANUP
-- This script ensures data integrity across the curriculum graph.
-- ====================================================================

-- 1. Standardize Subject Names (Trim whitespace and fix casing issues)
UPDATE topics
SET subject = trim(subject)
WHERE subject IS NOT NULL;

-- Fix known casing issues (e.g., 'quantitative aptitude' -> 'Quantitative Aptitude')
UPDATE topics SET subject = 'Quantitative Aptitude' WHERE lower(subject) = 'quantitative aptitude';
UPDATE topics SET subject = 'Logical Reasoning' WHERE lower(subject) = 'logical reasoning';
UPDATE topics SET subject = 'English Language' WHERE lower(subject) = 'english language';
UPDATE topics SET subject = 'General Awareness' WHERE lower(subject) = 'general awareness';
UPDATE topics SET subject = 'General Studies' WHERE lower(subject) = 'general studies';

-- 2. Ensure all leaf topics inherit their parent's subject if they somehow have a mismatch
-- (Although our constraint tries to prevent leaf topics from having a subject, 
--  if there's any data corruption, this fixes it).
-- We actually designed topics so that only root nodes have subjects, 
-- but let's ensure the graph is clean.

-- 3. Deactivate any empty topics (Topics that have no questions and no children)
-- This cleans up "ghost" topics that clutter the UI or analytics.
WITH empty_topics AS (
    SELECT t.id
    FROM topics t
    LEFT JOIN questions q ON q.topic_id = t.id
    LEFT JOIN topics child ON child.parent_id = t.id
    WHERE q.id IS NULL AND child.id IS NULL
)
UPDATE topics
SET is_active = false
WHERE id IN (SELECT id FROM empty_topics);

-- 4. Tag Standardization in Questions
-- Ensure tags don't have leading/trailing spaces
UPDATE questions
SET tags = array(
    SELECT trim(elem) 
    FROM unnest(tags) AS elem
)
WHERE tags IS NOT NULL;
