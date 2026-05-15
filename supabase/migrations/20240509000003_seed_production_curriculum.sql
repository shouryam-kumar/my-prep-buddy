-- ====================================================================
-- EXAM PREP OS - PRODUCTION CURRICULUM SEED MIGRATION
-- ====================================================================
-- Automatically populates core Subject root nodes and relational Subtopics
-- upon database initialization or schema migration.

-- 1. Insert Core Root Subjects
INSERT INTO topics (name, subject, weightage, is_active) VALUES 
('Quantitative Aptitude', 'Mathematics', 1.0, true),
('Logical Reasoning', 'Reasoning', 1.0, true),
('English Language', 'English', 0.8, true)
ON CONFLICT DO NOTHING;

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
