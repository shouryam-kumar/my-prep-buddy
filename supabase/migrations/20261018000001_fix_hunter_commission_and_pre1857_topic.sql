-- Content fixes found in the batch-18 Modern History work:
-- 1. Hunter Commission [Gandhian Era]: appointed by the Government of India (Oct 1919), not "the British government".
-- 2. "Pre-1857 Revolts" topic also holds post-1857 movements (Indigo Revolt 1859-60, Deccan Riots 1875,
--    Munda Ulgulan); rename it and correct the significance line that called them background to 1857.
DO $$
DECLARE n int;
BEGIN
  UPDATE knowledge_capsules
  SET tip_text = 'Appointed by the Government of India in 1919.',
      formula_text = 'Tip: Appointed by the Government of India in 1919.'
  WHERE id = 'f812fba9-0b2d-470f-93a0-ca73b85e8583' AND tip_text = 'Appointed by the British government.';
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 1 THEN RAISE EXCEPTION 'Hunter Commission fix: expected 1 row, got %', n; END IF;

  UPDATE topics SET name = 'Early Revolts and Tribal/Peasant Movements'
  WHERE id = 'b7f45fe1-e035-4483-9b2b-213e96d45b84' AND name = 'Pre-1857 Revolts';
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 1 THEN RAISE EXCEPTION 'topic rename: expected 1 row, got %', n; END IF;

  UPDATE knowledge_capsules
  SET title = 'Significance of Early Revolts and Movements',
      deep_dive_text = replace(deep_dive_text,
        'Together, they formed the background to the Revolt of 1857 and the broader freedom movement.',
        'The earlier uprisings formed the background to the Revolt of 1857, while later ones like the Indigo Revolt and Munda Ulgulan fed the broader freedom movement.')
  WHERE id = 'd96b592d-ad4c-4274-97b5-d8a260cb35c4'
    AND deep_dive_text LIKE '%Together, they formed the background to the Revolt of 1857 and the broader freedom movement.%';
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 1 THEN RAISE EXCEPTION 'significance card fix: expected 1 row, got %', n; END IF;
END $$;
