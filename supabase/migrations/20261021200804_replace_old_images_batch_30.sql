-- Batch 30: replace the last 23 older images from the small-image audit (drawing group 9, economy,
-- human geography, transport and world maps, plus the 3 Economy IMPROVE files; see capsule_graphics/README.md
-- "Batch 30") with 16 new diagrams and one reuse of the mineral resources classification diagram. Each card
-- on an old image is matched to the row naming its old file and listing its title. Aborts without changing
-- anything unless every target file is in storage, every card matches exactly one row, every row is used,
-- and every card on the old files is moved.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('economic_systems_capitalist_socialist_mixed_comparison.png', 'Capitalist Economy', 'capitalist_economy.png'),
    ('economic_systems_capitalist_socialist_mixed_comparison.png', 'Socialist Economy', 'socialist_economy.png'),
    ('micro_macro_individual_aggregate_comparison.png', 'Microeconomics', 'microeconomics.png'),
    ('micro_macro_individual_aggregate_comparison.png', 'Macroeconomics', 'macroeconomics.png'),
    ('micro_macro_individual_aggregate_comparison.png', 'Difference Between Microeconomics and Macroeconomics', 'micro_vs_macro.png'),
    ('five_sectors_primary_to_quinary_ladder.png', 'Sectors of Economy', 'sectors_of_economy.png'),
    ('five_sectors_primary_to_quinary_ladder.png', 'Quaternary Sector', 'quaternary_sector.png'),
    ('five_sectors_primary_to_quinary_ladder.png', 'Quinary Sector', 'quinary_sector.png'),
    ('primary_secondary_nature_to_finished_goods_flow.png', 'Primary Sector', 'primary_sector.png'),
    ('primary_secondary_nature_to_finished_goods_flow.png', 'Secondary Sector', 'secondary_sector.png'),
    ('parallel_economy_unreported_tax_loss_flow.png', 'Parallel Economy', 'parallel_economy.png'),
    ('population_density_formula_high_low_diagram.png', 'Population Density', 'india_population_density.png'),
    ('migration_internal_international_streams_diagram.png', 'Migration', 'migration_patterns.png'),
    ('urban_settlement_traits_functions_problems_diagram.png', 'Urban Settlement', 'rural_urban_settlements.png'),
    ('civil_aviation_india_sector_roles_diagram.png', 'Air India and Civil Aviation', 'civil_aviation_india.png'),
    ('igi_airport_delhi_hub_map.png', 'Indira Gandhi International Airport', 'igi_airport.png'),
    ('udan_regional_connectivity_flow_diagram.png', 'UDAN Scheme', 'udan_scheme.png'),
    ('inland_waterways_rivers_canals_backwaters_diagram.png', 'Inland Waterways of India', 'inland_waterways_india.png'),
    ('national_waterway_1_prayagraj_haldia_map.png', 'National Waterway 1', 'national_waterway_1.png'),
    ('world_straits_five_chokepoints_map.png', 'Important Straits', 'major_straits_world.png'),
    ('world_hot_cold_deserts_map.png', 'Major Deserts', 'global_deserts_map.png'),
    ('world_mountain_ranges_seven_map.png', 'Major Mountain Ranges', 'world_mountain_ranges.png'),
    ('mineral_resources_classification_diagram.png', 'Metallic Minerals', 'metallic_minerals_india.png');

  SELECT string_agg(DISTINCT b.new_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM storage.objects o WHERE o.bucket_id = 'capsule_graphics' AND o.name = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 30 aborted, files missing from storage: %', bad; END IF;

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 23 THEN RAISE EXCEPTION 'batch 30 aborted, expected 23 cards on the old files, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 30 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(b.new_file || ' <- ' || b.old_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM _match m JOIN _cards c ON c.id = m.id WHERE m.new_file = b.new_file AND c.old_file = b.old_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 30 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 30 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 30: % cards moved to new images', n;
END $$;
