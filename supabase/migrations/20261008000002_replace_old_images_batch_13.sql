-- Batch 13: replace the last 7 Polity IMPROVE images and 25 older Geography images (15 REPLACE incl.
-- duplicated planets, wrong latitudes, Everest in Kashmir; 10 IMPROVE) with 25 new + 5 reused diagrams.
-- Each card still on one of the old images is matched to the row naming its old file and
-- listing its title (optionally with "[topic]"). Aborts without changing anything unless
-- every such card matches exactly one row, every row is used, and no card is left behind.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('president_election_54_55_stv_diagram.png', 'Composition of Electoral College, Election of the President, Method of Election, Value of Votes', 'presidential_electoral_college.png'),
    ('presidents_rule_art356_diagram.png', 'President''s Rule, Grounds for President''s Rule, Duration of President''s Rule, Effects of President''s Rule', 'presidents_rule_illustration.png'),
    ('citizenship_part2_arts5_11_oci_diagram.png', 'Citizenship, Constitutional Provisions on Citizenship, Article 5', 'citizenship_india.png'),
    ('citizenship_part2_arts5_11_oci_diagram.png', 'Article 8, Overseas Citizen of India (OCI)', 'overseas_citizen_of_india.png'),
    ('right_to_equality_arts14_18_diagram.png', 'Article 14, Right to Equality, Significance of the Right to Equality', 'fundamental_rights_equality.png'),
    ('article_21a_rte_6_14_diagram.png', 'Right to Education', 'article_21a_right_to_education.png'),
    ('preamble_secular_fraternity_diagram.png', 'Fraternity, Secular', 'secularism_india.png'),
    ('solar_system_eight_planets_diagram.png', 'Solar System Overview, Terrestrial and Jovian Planets, The Sun', 'solar_dynamics_diagram_1778681678972.png'),
    ('universe_cosmology_big_bang_diagram.png', 'Big Bang Theory, Constellations and Asterisms, Universe, Cosmology and Astronomy', 'cosmic_origin_illustration_1778681637766.png'),
    ('planetary_winds_pressure_belts_diagram.png', 'Planetary Winds, Polar Easterlies, Trade Winds, Westerlies, Winds', 'global_winds.png'),
    ('conventional_energy_sources_india_diagram.png', 'Coal [Mineral Resources], Conventional Energy Resources, Natural Gas [Mineral Resources], Petroleum [Mineral Resources]', 'conventional_energy_resources_1779440853678.png'),
    ('intrusive_igneous_bodies_diagram.png', 'Batholith, Dyke, Laccolith, Lopolith, Plutonic Bodies, Sill', 'plutonic_bodies.png'),
    ('volcano_active_dormant_extinct_diagram.png', 'Active Volcano, Dormant Volcano, Extinct Volcano, Volcano', 'volcano_types.png'),
    ('himalayan_three_river_systems_map.png', 'Brahmaputra River System [Himalayan Drainage System], Ganga River System [Himalayan Drainage System], Himalayan Rivers [Himalayan Drainage System], Indus River System [Himalayan Drainage System]', 'himalayan_rivers_map_1779361993379.png'),
    ('metamorphic_thermal_dynamic_diagram.png', 'Dynamic Metamorphism, Metamorphic Rocks, Thermal Metamorphism', 'metamorphic_rocks.png'),
    ('continental_drift_pangaea_diagram.png', 'Continental Drift Theory, Evidence of Continental Drift, Pangaea and Panthalassa', 'continental_drift.png'),
    ('humidity_condensation_clouds_diagram.png', 'Clouds, Condensation, Humidity', 'cloud_formation.png'),
    ('india_four_seasons_diagram.png', 'Cold Weather Season, Hot Weather Season, Seasons of India', 'india_seasons_cycle_1779362685943.png'),
    ('weather_climate_lapse_rate_diagram.png', 'Lapse Rate, Temperature, Weather and Climate', 'weather_vs_climate.png'),
    ('mineral_resources_classification_diagram.png', 'Metallic and Non-Metallic Minerals, Mineral Resources [Mineral Resources], Natural Resources', 'mineral_resources_overview_1779440821172.png'),
    ('enso_el_nino_la_nina_diagram.png', 'El Niño, El Niño and Indian Monsoon, ENSO, La Niña', 'el_nino_pacific_1779276518487.png'),
    ('monsoon_mechanism_breaks_diagram.png', 'Indian Climate, Mechanism of Indian Monsoon, Monsoon Breaks, Monsoon Type of Climate', 'india_monsoon_mechanism_1779362597556.png'),
    ('ocean_floor_relief_profile_diagram.png', 'Abyssal Plain, Continental Shelf, Continental Slope, Ocean Trenches', 'ocean_relief.png'),
    ('farming_types_purpose_input_diagram.png', 'Commercial Farming [Agriculture Basics], Intensive and Extensive Farming, Subsistence Farming [Agriculture Basics], Types of Farming', 'farming_types_diagram_1779388421192.png'),
    ('sedimentary_rock_types_fossils_diagram.png', 'Fossils in Sedimentary Rocks, Sedimentary Rocks, Types of Sedimentary Rocks', 'sedimentary_fossils.png'),
    ('monsoon_sw_branches_ne_map.png', 'Arabian Sea Branch, Bay of Bengal Branch, Southwest Monsoon [Monsoon Branches and Rainfall]', 'india_southwest_monsoon_1779362634731.png'),
    ('monsoon_sw_branches_ne_map.png', 'Monsoon, Northeast Monsoon [Cyclone Comparison], Southwest Monsoon [Cyclone Comparison]', 'southwest_northeast_monsoon_1779276483160.png'),
    ('solar_system_origin_theories.png', 'Formation of the Solar System', 'solar_dynamics_diagram_1778681678972.png'),
    ('renewable_energy_india_map.png', 'Non-Conventional Energy Resources, Solar Energy [Mineral Resources], Wind Energy [Mineral Resources]', 'renewable_energy_india_1779440869895.png'),
    ('peninsular_rivers_system.png', 'East-Flowing and West-Flowing Rivers, Narmada River System, Tapi River System', 'west_flowing_rivers_map_1779362051633.png'),
    ('peninsular_rivers_system.png', 'Godavari River System, Kaveri River System, Krishna River System, Peninsular Rivers [Drainage Systems]', 'peninsular_rivers_map_1779362009041.png'),
    ('cropping_seasons_calendar.png', 'Cropping Seasons in India [Agriculture Basics], Kharif Crops [Agriculture Basics], Rabi Crops [Agriculture Basics], Zaid Crops [Agriculture Basics]', 'cropping_seasons_india_1779388436763.png'),
    ('cash_crops_india_map.png', 'Cash Crops [Agriculture Basics], Cotton and Jute, Tea and Coffee', 'cash_crops_india_1779388468622.png');

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 109 THEN RAISE EXCEPTION 'batch 13 aborted, expected 109 cards on the old images, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 13 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(new_file, ', ') INTO bad FROM _b9 b WHERE NOT EXISTS (SELECT 1 FROM _match m WHERE m.new_file = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 13 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 13 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 13: % cards moved to new images', n;
END $$;
