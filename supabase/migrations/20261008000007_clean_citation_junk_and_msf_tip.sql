-- Content fixes found in the batch-15 Economy work:
-- 1. 22 cards had leftover AI citation markup (":contentReference[oaicite:N]{index=N}") in their text.
-- 2. The MSF card's tip ("Borrowing above SLR requirements") was misleading: under MSF banks borrow
--    overnight by pledging securities, and may dip into their SLR holdings up to a limit.
DO $$
DECLARE n int; pat constant text := '\s*:?contentReference\[oaicite:\d+\]\{index=\d+\}';
BEGIN
  UPDATE knowledge_capsules SET
    subtitle            = regexp_replace(subtitle, pat, '', 'g'),
    deep_dive_text      = regexp_replace(deep_dive_text, pat, '', 'g'),
    tip_text            = regexp_replace(tip_text, pat, '', 'g'),
    formula_text        = regexp_replace(formula_text, pat, '', 'g'),
    glossary_definition = regexp_replace(glossary_definition, pat, '', 'g')
  WHERE concat_ws(' ', subtitle, deep_dive_text, tip_text, formula_text, glossary_definition) ~ 'oaicite';
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 22 THEN RAISE EXCEPTION 'expected to clean 22 cards, cleaned %', n; END IF;
  IF EXISTS (SELECT 1 FROM knowledge_capsules WHERE concat_ws(' ', title, subtitle, deep_dive_text, tip_text, formula_text, glossary_definition, target_drill_name) ~ 'oaicite|contentReference') THEN
    RAISE EXCEPTION 'citation markup still present after cleanup';
  END IF;

  UPDATE knowledge_capsules SET
    tip_text     = 'Banks can borrow overnight by pledging securities, even dipping into their SLR holdings up to a limit.',
    formula_text = 'Tip: Banks can borrow overnight by pledging securities, even dipping into their SLR holdings up to a limit.'
  WHERE id = 'a19d7e7b-a97d-445b-a648-e6ae0c4f34c2' AND tip_text = 'Borrowing above SLR requirements.';
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 1 THEN RAISE EXCEPTION 'expected to fix the MSF card, fixed %', n; END IF;
END $$;
