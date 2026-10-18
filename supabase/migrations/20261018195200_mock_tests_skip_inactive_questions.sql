-- Mock tests ignored questions.is_active, so deactivated questions (such as the
-- "Option A".."Option D" placeholders) still appeared in full and sectional mocks.
-- Both generators now only pick active questions. Signatures are unchanged.

CREATE OR REPLACE FUNCTION public.generate_full_mock(p_tag text)
 RETURNS TABLE(id uuid, topic_id uuid, question_text text, options jsonb, correct_option integer, explanation text, difficulty integer, tags text[], is_active boolean, created_at timestamp with time zone, updated_at timestamp with time zone, section_name text, topics json)
 LANGUAGE plpgsql
AS $function$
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
  ),
  ranked_questions AS (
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
      json_build_object('name', t_actual.name, 'subject', t.section_name) as topics,
      ROW_NUMBER() OVER (PARTITION BY t.section_name ORDER BY random()) as rnk
    FROM public.questions q
    JOIN topic_tree t ON q.topic_id = t.id
    JOIN public.topics t_actual ON q.topic_id = t_actual.id
    WHERE q.is_active
      AND (p_tag IS NULL OR p_tag = ANY(q.tags))
  )
  SELECT
    rq.id,
    rq.topic_id,
    rq.question_text,
    rq.options,
    rq.correct_option,
    rq.explanation,
    rq.difficulty,
    rq.tags,
    rq.is_active,
    rq.created_at,
    rq.updated_at,
    rq.section_name,
    rq.topics
  FROM ranked_questions rq
  WHERE rq.rnk <= 25
  ORDER BY rq.section_name ASC, random(); -- Group by section alphabetically, then shuffle the 25 questions within
END;
$function$;

CREATE OR REPLACE FUNCTION public.generate_sectional_mock(p_subject text, p_limit integer, p_tag text)
 RETURNS TABLE(id uuid, topic_id uuid, question_text text, options jsonb, correct_option integer, explanation text, difficulty integer, tags text[], is_active boolean, created_at timestamp with time zone, updated_at timestamp with time zone, section_name text, topics json)
 LANGUAGE plpgsql
AS $function$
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
  WHERE q.is_active
    AND (p_tag IS NULL OR p_tag = ANY(q.tags))
  ORDER BY random()
  LIMIT p_limit;
END;
$function$;
