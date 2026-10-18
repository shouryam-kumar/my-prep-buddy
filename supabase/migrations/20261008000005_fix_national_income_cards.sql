-- Content fixes found in the batch-14 Economy audit:
-- 1. "GDP → NDP → GNP → NNP Relationship" implied NDP + NFIA = GNP (it gives NNP).
-- 2. "Gross Domestic Product (GDP)" said "geographical boundaries"; GDP is measured within the
--    domestic (economic) territory, consistent with the Domestic Territory card.
-- 3. "Expenditure Method" called C + I + G + (X − M) national income; that sum is GDP at market price.
DO $$
DECLARE n int; total int := 0;
BEGIN
  UPDATE knowledge_capsules
  SET deep_dive_text = 'GDP − depreciation = NDP. GDP + NFIA = GNP. GNP − depreciation = NNP (equivalently, NDP + NFIA = NNP).'
  WHERE id = 'ecb6d660-2769-4445-b015-fe1581a073be';
  GET DIAGNOSTICS n = ROW_COUNT; total := total + n;

  UPDATE knowledge_capsules
  SET subtitle = replace(subtitle, 'within a country''s borders', 'within a country''s domestic (economic) territory'),
      deep_dive_text = replace(deep_dive_text, 'within a country''s geographical boundaries', 'within a country''s domestic (economic) territory')
  WHERE id = '0114dce7-4b89-4adf-9daf-1cb3a176738d'
    AND deep_dive_text LIKE '%geographical boundaries%';
  GET DIAGNOSTICS n = ROW_COUNT; total := total + n;

  UPDATE knowledge_capsules
  SET deep_dive_text = 'The expenditure method measures GDP at market price by adding consumption, investment, government expenditure and net exports. National income (NNP at factor cost) is then obtained by adding NFIA and subtracting depreciation and net indirect taxes.',
      formula_text = 'GDP at market price = C + I + G + (X − M)'
  WHERE id = '86650a59-4f1e-4fa8-b8fb-ec36bd6c63a4';
  GET DIAGNOSTICS n = ROW_COUNT; total := total + n;

  IF total <> 3 THEN RAISE EXCEPTION 'expected to fix 3 cards, fixed %', total; END IF;
END $$;
