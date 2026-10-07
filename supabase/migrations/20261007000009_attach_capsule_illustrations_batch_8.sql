-- Attach batch-8 illustrations (final gap-closing batch, Geography) to their 12 cards, per
-- capsule_graphics/README.md. Only image-less Geography cards; aborts without changing
-- anything unless every title matches exactly one such card and 12 rows are updated.
DO $$
DECLARE bad text; n int;
BEGIN
  CREATE TEMP TABLE _b8(file text, title text) ON COMMIT DROP;
  INSERT INTO _b8 VALUES
    ('northern_plains_divisions_map.png', 'Ganga Plains'),
    ('northern_plains_divisions_map.png', 'Punjab-Haryana Plains'),
    ('loktak_lake_phumdis_diagram.png', 'Loktak Lake'),
    ('monsoon_break_iod_diagram.png', 'Break in Monsoon'),
    ('monsoon_break_iod_diagram.png', 'Indian Ocean Dipole'),
    ('ocean_temperature_resources_diagram.png', 'Ocean Temperature'),
    ('ocean_temperature_resources_diagram.png', 'Ocean Resources'),
    ('constellations_stars_diagram.png', 'Major Constellations and Stars'),
    ('landlocked_island_countries_map.png', 'Landlocked Countries'),
    ('landlocked_island_countries_map.png', 'Island Countries'),
    ('fertilizer_npk_flowchart.png', 'Fertilizer Industry'),
    ('national_highways_links_diagram.png', 'National Highways');

  CREATE TEMP TABLE _geo ON COMMIT DROP AS
  WITH RECURSIVE g AS (
    SELECT id FROM topics WHERE name = 'Geography'
    UNION ALL SELECT t.id FROM topics t JOIN g ON t.parent_id = g.id
  ) SELECT id FROM g;

  SELECT string_agg(title || '=' || c, ', ') INTO bad FROM (
    SELECT b.title, count(k.id) AS c FROM _b8 b
    LEFT JOIN knowledge_capsules k ON k.title = b.title
      AND k.topic_id IN (SELECT id FROM _geo) AND COALESCE(k.image_url, '') = ''
    GROUP BY b.title) x WHERE c <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 8 aborted, titles not matching exactly one card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = b.file FROM _b8 b
  WHERE k.title = b.title AND k.topic_id IN (SELECT id FROM _geo) AND COALESCE(k.image_url, '') = '';
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 12 THEN RAISE EXCEPTION 'batch 8 aborted, expected 12 rows, got %', n; END IF;
END $$;
