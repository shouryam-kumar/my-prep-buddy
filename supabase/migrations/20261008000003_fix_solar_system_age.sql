-- Content fix: the "Formation of the Solar System" card said the Solar System formed 4.8 billion
-- years ago (summary, detail and formula box). The accepted figure is about 4.6 billion years.
DO $$
DECLARE n int;
BEGIN
  UPDATE knowledge_capsules
  SET subtitle       = replace(subtitle, '4.8 billion', '4.6 billion'),
      deep_dive_text = replace(deep_dive_text, '4.8 billion', '4.6 billion'),
      formula_text   = replace(formula_text, '4.8 billion', '4.6 billion')
  WHERE id = '0e536f72-c42d-4ebc-9a57-af3830488e2a'
    AND concat_ws(' ', subtitle, deep_dive_text, formula_text) LIKE '%4.8 billion%';
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 1 THEN RAISE EXCEPTION 'expected to fix 1 card, fixed %', n; END IF;
END $$;
