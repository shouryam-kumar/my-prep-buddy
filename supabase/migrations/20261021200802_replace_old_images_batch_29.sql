-- Batch 29: replace 23 older Geography images from the small-image audit (the last 8 files of
-- drawing group 8, India physical geography, and the 16 Geography IMPROVE files; see
-- capsule_graphics/README.md "Batch 29") with 22 new diagrams and two reuses (the farming-types and
-- sustainable-development diagrams). Each card on an old image is matched to the row naming its old
-- file and listing its title (optionally with "[topic]"). Aborts without changing anything unless
-- every target file is in storage, every card matches exactly one row, every row is used, and every
-- card on the old files is moved.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('himalaya_tethys_collision_folding_diagram.png', 'Formation of Himalayas', 'himalayas_formation.png'),
    ('himalayan_passes_13_west_east_map.png', 'Himalayan Passes', 'himalayas_passes.png'),
    ('india_extent_3214_2933_km_map.png', 'India’s North-South and East-West Extent', 'india_extent_map.png'),
    ('india_island_groups_andaman_lakshadweep_comparison.png', 'Islands of India', 'india_islands_comparison_1779310856602.png'),
    ('peninsular_plateau_old_stable_gondwana_map.png', 'Peninsular Plateau [Peninsular Plateau — Central Highlands and Plateau Divisions]', 'peninsular_plateau_divisions.png'),
    ('northern_plains_indus_ganga_brahmaputra_map.png', 'Northern Plains of India', 'northern_plains.png'),
    ('biosphere_reserve_core_buffer_transition_diagram.png', 'Biosphere Reserves', 'biosphere_reserves_india.png'),
    ('india_eight_soil_types_map.png', 'Soil Classification in India', 'indian_soils_map.png'),
    ('atmospheric_pressure_altitude_temperature_diagram.png', 'Atmospheric Pressure', 'global_pressure_belts.png'),
    ('halleys_comet_76_year_orbit_diagram.png', 'Halley’s Comet', 'halleys_comet_graphic_1778681941241.png'),
    ('india_lake_types_by_origin_diagram.png', 'Lakes of India [Major Lakes of India Part 1]', 'major_lakes_india.png'),
    ('hydroelectric_turbine_potential_regions_diagram.png', 'Hydroelectric Power [Indian Energy Resources — Conventional Sources]', 'hydro_nuclear_power.png'),
    ('hydroelectric_turbine_potential_regions_diagram.png', 'Hydroelectric Power [Mineral Resources]', 'hydro_nuclear_power_1779440884198.png'),
    ('nuclear_fission_plants_thorium_india_diagram.png', 'Nuclear Energy [Mineral Resources]', 'hydro_nuclear_power_1779440884198.png'),
    ('non_conventional_energy_seven_sources_diagram.png', 'Non-Conventional Energy Sources', 'renewable_energy_india.png'),
    ('cotton_textile_mumbai_ahmedabad_factors_map.png', 'Cotton Textile Industry', 'cotton_textile_industry_india.png'),
    ('iron_steel_plants_raw_materials_map.png', 'Iron and Steel Industry', 'iron_and_steel_industry_india.png'),
    ('resource_conservation_renewable_nonrenewable_diagram.png', 'Conservation of Resources', 'sustainable_resource_management_1779440900638.png'),
    ('coral_reef_growth_conditions_cross_section.png', 'Conditions for Coral Growth, Coral Reefs', 'coral_reef.png'),
    ('igneous_intrusive_extrusive_cooling_cross_section.png', 'Extrusive Igneous Rocks, Igneous Rocks', 'igneous_extrusive.png'),
    ('indian_agriculture_monsoon_factors_diagram.png', 'Agriculture in India [Agriculture Basics]', 'indian_agriculture_overview_1779388405147.png'),
    ('aai_airports_atc_regional_connectivity_diagram.png', 'Airports Authority of India', 'aai_india.png'),
    ('iwai_waterways_dredging_terminals_diagram.png', 'Inland Waterways Authority of India', 'iwai_india.png'),
    ('farming_types_purpose_input_diagram.png', 'Commercial Farming [Indian Agriculture — Basics and Farming Types]', 'farming_types_diagram.png'),
    ('sustainable_development.png', 'Sustainable Resource Use', 'sustainable_resource_management_1779440900638.png');

  SELECT string_agg(DISTINCT b.new_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM storage.objects o WHERE o.bucket_id = 'capsule_graphics' AND o.name = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 29 aborted, files missing from storage: %', bad; END IF;

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 27 THEN RAISE EXCEPTION 'batch 29 aborted, expected 27 cards on the old files, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 29 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(b.new_file || ' <- ' || b.old_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM _match m JOIN _cards c ON c.id = m.id WHERE m.new_file = b.new_file AND c.old_file = b.old_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 29 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 29 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 29: % cards moved to new images', n;
END $$;
