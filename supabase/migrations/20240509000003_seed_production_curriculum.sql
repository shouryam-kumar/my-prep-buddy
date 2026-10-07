-- ====================================================================
-- EXAM PREP OS - PRODUCTION CURRICULUM SEED MIGRATION
-- ====================================================================
-- Automatically populates core Subject root nodes and relational Subtopics
-- upon database initialization or schema migration.

-- 1. Insert Core Root Subjects
INSERT INTO topics (id, name, subject, weightage, is_active) VALUES 
('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Quantitative Aptitude', 'Mathematics', 1.0, true),
('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Logical Reasoning', 'Reasoning', 1.0, true),
('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'English Language', 'English', 0.8, true)
ON CONFLICT (id) DO NOTHING;

-- 2. Insert Subtopics Linked to Quantitative Aptitude
INSERT INTO topics (name, parent_id, weightage, is_active) 
SELECT 'Number Systems', id, 1.2, true FROM topics WHERE name = 'Quantitative Aptitude'
ON CONFLICT DO NOTHING;

INSERT INTO topics (name, parent_id, weightage, is_active) 
SELECT 'Percentages', id, 1.0, true FROM topics WHERE name = 'Quantitative Aptitude'
ON CONFLICT DO NOTHING;

INSERT INTO topics (name, parent_id, weightage, is_active) 
SELECT 'Geometry Formulas', id, 1.5, true FROM topics WHERE name = 'Quantitative Aptitude'
ON CONFLICT DO NOTHING;

-- 3. Insert Subtopics Linked to Logical Reasoning
INSERT INTO topics (name, parent_id, weightage, is_active) 
SELECT 'Syllogism Deductions', id, 1.3, true FROM topics WHERE name = 'Logical Reasoning'
ON CONFLICT DO NOTHING;
