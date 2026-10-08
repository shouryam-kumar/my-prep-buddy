-- Content fixes found in the batch-16 Economy work:
-- 1. Tax Evasion was summarised as "illegal avoidance" (tax avoidance is the legal one).
-- 2. Money Market's tip said "less than one year" while its text says "up to one year".
-- 3. Bank Rate used the dated "long-term funds" definition; it is now aligned with the MSF rate
--    and works mainly as a penal rate.
DO $$
DECLARE n int; total int := 0;
BEGIN
  UPDATE knowledge_capsules SET subtitle = 'Illegal non-payment or under-reporting of tax.'
  WHERE id = '080576f4-904a-4292-b8dd-3b3640f1d0f2' AND subtitle = 'Illegal avoidance of tax payments.';
  GET DIAGNOSTICS n = ROW_COUNT; total := total + n;

  UPDATE knowledge_capsules SET tip_text = 'Maturity up to one year.', formula_text = 'Tip: Maturity up to one year.'
  WHERE id = 'e15fe418-abd2-456a-99c4-2d94e6c3d743' AND tip_text = 'Maturity less than one year.';
  GET DIAGNOSTICS n = ROW_COUNT; total := total + n;

  UPDATE knowledge_capsules SET
    subtitle = 'Rate at which RBI lends to banks without collateral; now aligned with the MSF rate.',
    deep_dive_text = 'The bank rate is the rate at which the RBI lends to commercial banks without repurchase agreements. Today it is aligned with the Marginal Standing Facility rate and serves mainly as a penal rate.'
  WHERE id = '8f551ce4-16ae-4e0e-9c30-3b6dc89b26f7' AND subtitle = 'Rate at which RBI lends long-term funds to banks.';
  GET DIAGNOSTICS n = ROW_COUNT; total := total + n;

  IF total <> 3 THEN RAISE EXCEPTION 'expected to fix 3 cards, fixed %', total; END IF;
END $$;
