-- Drop existing functions to allow replacing return types
DROP FUNCTION IF EXISTS generate_sectional_mock;
DROP FUNCTION IF EXISTS generate_full_mock;

-- 1. Sectional Mock Test Generator
CREATE OR REPLACE FUNCTION generate_sectional_mock(p_subject text, p_limit int, p_tag text)
RETURNS TABLE (
  id uuid,
  topic_id uuid,
  question_text text,
  options jsonb,
  correct_option int,
  explanation text,
  difficulty int,
  tags text[],
  is_active boolean,
  created_at timestamptz,
  updated_at timestamptz,
  section_name text,
  topics json
) AS $$
BEGIN
  RETURN QUERY
  WITH RECURSIVE topic_tree AS (
    -- Base case: Find the root topic that matches the requested subject
    SELECT t.id, t.name AS section_name
    FROM public.topics t
    WHERE t.name = p_subject OR t.subject = p_subject
    
    UNION ALL
    
    -- Recursive case: Find all child topics
    SELECT t.id, tt.section_name
    FROM public.topics t
    INNER JOIN topic_tree tt ON t.parent_id = tt.id
  )
  SELECT 
    q.id,
    q.topic_id,
    q.question_text,
    q.options,
    q.correct_option,
    q.explanation,
    q.difficulty,
    q.tags,
    q.is_active,
    q.created_at,
    q.updated_at,
    t.section_name,
    json_build_object('name', t_actual.name, 'subject', t.section_name) as topics
  FROM public.questions q
  JOIN topic_tree t ON q.topic_id = t.id
  JOIN public.topics t_actual ON q.topic_id = t_actual.id
  WHERE (p_tag IS NULL OR p_tag = ANY(q.tags))
  ORDER BY random()
  LIMIT p_limit;
END;
$$ LANGUAGE plpgsql;

-- 2. Full Mock Test Generator
CREATE OR REPLACE FUNCTION generate_full_mock(p_tag text)
RETURNS TABLE (
  id uuid,
  topic_id uuid,
  question_text text,
  options jsonb,
  correct_option int,
  explanation text,
  difficulty int,
  tags text[],
  is_active boolean,
  created_at timestamptz,
  updated_at timestamptz,
  section_name text,
  topics json
) AS $$
BEGIN
  RETURN QUERY
  WITH RECURSIVE topic_tree AS (
    -- Base case: Get all Root topics (Sections/Subjects)
    SELECT t.id, t.name AS section_name
    FROM public.topics t
    WHERE t.parent_id IS NULL
    
    UNION ALL
    
    -- Recursive case: Find all child topics down the tree
    SELECT t.id, tt.section_name
    FROM public.topics t
    INNER JOIN topic_tree tt ON t.parent_id = tt.id
  )
  SELECT 
    q.id,
    q.topic_id,
    q.question_text,
    q.options,
    q.correct_option,
    q.explanation,
    q.difficulty,
    q.tags,
    q.is_active,
    q.created_at,
    q.updated_at,
    t.section_name,
    json_build_object('name', t_actual.name, 'subject', t.section_name) as topics
  FROM public.questions q
  JOIN topic_tree t ON q.topic_id = t.id
  JOIN public.topics t_actual ON q.topic_id = t_actual.id
  WHERE (p_tag IS NULL OR p_tag = ANY(q.tags))
  ORDER BY random()
  LIMIT 100;
END;
$$ LANGUAGE plpgsql;
