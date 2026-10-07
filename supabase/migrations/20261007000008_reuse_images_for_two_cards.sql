-- Two image-less Geography cards reuse the image already on an older card with the same
-- subject. Aborts unless each card and each source image is found exactly once.
DO $$
DECLARE n int;
BEGIN
  UPDATE knowledge_capsules k SET image_url = src.image_url
  FROM (VALUES
    ('Himalayan Rivers vs Peninsular Rivers', 'Himalayan vs Peninsular Rivers'),
    ('Manganese', 'Manganese')
  ) AS m(target, source)
  JOIN LATERAL (
    SELECT o.image_url FROM knowledge_capsules o
    WHERE o.title = m.source AND COALESCE(o.image_url, '') <> ''
  ) src ON true
  WHERE k.title = m.target AND COALESCE(k.image_url, '') = '';
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 2 THEN RAISE EXCEPTION 'expected 2 cards updated, got %', n; END IF;
END $$;
