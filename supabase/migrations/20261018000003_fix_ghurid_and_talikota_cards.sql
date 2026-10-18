-- Card-text fixes found in batch 19: the Ghurids were not Turks (their Indian commanders largely
-- were), and Berar did not join the 1565 alliance at Talikota. Aborts unless each card changes once.
DO $$
DECLARE n int;
BEGIN
  UPDATE knowledge_capsules
  SET deep_dive_text = replace(deep_dive_text,
        'established Turkish political dominance in northern India.',
        'established Ghurid rule in northern India, largely through Turkish slave commanders such as Qutb-ud-din Aibak.')
  WHERE id = '4c6a97bf-02ea-4626-ae47-f76db4506e0b'
    AND deep_dive_text LIKE '%established Turkish political dominance in northern India.%';
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 1 THEN RAISE EXCEPTION 'Ghurid Empire card not updated'; END IF;

  UPDATE knowledge_capsules
  SET tip_text = 'Four of them (all but Berar) united against Vijayanagara at Talikota in 1565.',
      formula_text = 'Tip: Four of them (all but Berar) united against Vijayanagara at Talikota in 1565.'
  WHERE id = '27a60414-34f1-4511-9ca8-a7665404404b'
    AND tip_text = 'They later united against Vijayanagara at Talikota.';
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 1 THEN RAISE EXCEPTION 'Deccan Sultanates card not updated'; END IF;
END $$;
