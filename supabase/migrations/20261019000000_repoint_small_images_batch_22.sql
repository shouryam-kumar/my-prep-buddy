-- Batch 22: re-point 64 cards from older images (small-image audit) to existing new-style diagrams
-- and 2 cropped images, per capsule_graphics/README.md "Batch 22 (re-pointing)". 9 old files are only
-- partly re-pointed; their remaining card (listed in _stay) keeps its image for a later redraw. Aborts
-- unless every target file is in storage, every listed card matches exactly one row, every row is used,
-- 64 cards move, and the only cards left on the old files are exactly the 9 in _stay.
DO $$
DECLARE bad text; n int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('prehistory_ages_timeline.png', 'Stone Age', 'stone_tools.png'),
    ('prehistory_ages_timeline.png', 'Division of History', 'history_division_infographic.png'),
    ('prehistory_ages_timeline.png', 'Neolithic Age', 'neolithic_settlement.png'),
    ('harappan_sites_map.png', 'Harappan Civilization', 'ivc_harappa_city.png'),
    ('harappan_citadel_drainage_diagram.png', 'Town Planning in Harappan Cities', 'ivc_town_planning.png'),
    ('harappan_trade_economy_diagram.png', 'Trade with Mesopotamia', 'ivc_trade_routes.png'),
    ('vedic_literature_layers_diagram.png', 'Rigveda', 'rigveda_manuscript.png'),
    ('vedic_gods_yajna_diagram.png', 'Yajna', 'vedic_yajna.png'),
    ('mahajanapadas_magadha_map.png', 'Magadha', 'magadha_kingdom.png'),
    ('mahajanapadas_magadha_map.png', 'Sixteen Mahajanapadas', 'mahajanapadas_map.png'),
    ('buddhist_councils_timeline.png', 'First Buddhist Council [Buddhism — Foundations]', 'buddhist_council.png'),
    ('sanchi_stupa_cropped.png', 'Sanchi Stupa', 'sanchi_stupa.png'),
    ('mauryan_rulers_flowchart.png', 'Mauryan Expansion', 'mauryan_empire_map.png'),
    ('mauryan_admin_revenue_diagram.png', 'Mauryan Administration', 'mauryan_administration.png'),
    ('indo_greek_saka_satavahana_map.png', 'Indo-Greeks', 'indo_greeks.png'),
    ('kushana_kanishka_silk_route_map.png', 'Silk Route', 'kushana_silk_route.png'),
    ('indo_greek_saka_satavahana_map.png', 'Satavahana Dynasty', 'satavahana_dynasty.png'),
    ('sangam_kingdoms_ports_map.png', 'Sangam Age', 'sangam_age.png'),
    ('gupta_golden_age_diagram.png', 'Gupta Empire', 'gupta_empire_golden_age.png'),
    ('ancient_scholars_texts_diagram.png', 'Ayurveda', 'ayurveda_medicine.png'),
    ('tripartite_kannauj_triangle_map.png', 'Kannauj in Early Medieval India', 'kannauj_city.png'),
    ('tripartite_kannauj_triangle_map.png', 'Tripartite Struggle', 'tripartite_struggle.png'),
    ('imperial_chola_expansion_map.png', 'Imperial Chola Empire', 'chola_navy.png'),
    ('early_medieval_fragmentation_flowchart.png', 'Decline of Ancient Empires', 'rajput_fort_warrior.png'),
    ('khalji_jalaluddin_alauddin_reforms_diagram.png', 'Mongol Invasions during Alauddin''s Reign', 'khalji_mongol_defense.png'),
    ('tughlaq_ghiyasuddin_mbt_firoz_1320_1414_timeline.png', 'Decline of the Tughlaq Dynasty', 'firoz_shah_kotla.png'),
    ('sayyid_lodi_timur_panipat_1398_1526_timeline.png', 'Transition to the Mughal Era', 'transition_mughal_panipat_1526.png'),
    ('bahmani_gulbarga_five_deccan_sultanates_map.png', 'Bidar', 'bahmani_capital_bidar.png'),
    ('portuguese_diu_1509_sea_control_diagram.png', 'Blue Water Policy', 'francisco_de_almeida_fleet.png'),
    ('doctrine_of_lapse_dalhousie_reforms_diagram.png', 'Telegraph System', 'introduction_of_railways.png'),
    ('moderates_extremists_lal_bal_pal_diagram.png', 'Moderate Nationalism', 'wc_bonnerjee_moderates.png'),
    ('moderates_extremists_lal_bal_pal_diagram.png', 'Moderate and Extremist Divide', 'surat_split_1907.png'),
    ('round_table_conferences_gandhi_irwin_1930_32_timeline.png', 'Lord Irwin', 'lord_irwin.png'),
    ('home_rule_besant_ireland_diagram.png', 'Annie Besant and Home Rule', 'home_rule_movement.jpg'),
    ('company_to_crown_timeline.png', 'Consequences of the Revolt, Queen''s Proclamation of 1858', 'consequences_1857_queen_proclamation.png'),
    ('monsoon_mechanism_breaks_diagram.png', 'Indian Monsoon', 'indian_monsoon_mechanism_1779276458113.png'),
    ('tides_flood_ebb_diagram.png', 'Spring Tide and Neap Tide, Tides [Ocean Relief and Coral Reefs]', 'spring_neap_tides_1779279157845.png'),
    ('intrusive_igneous_bodies_diagram.png', 'Intrusive Igneous Rocks', 'igneous_intrusive.png'),
    ('forest_types_rainfall.png', 'Natural Vegetation [Natural Vegetation of India Part 1]', 'natural_vegetation_india.png'),
    ('ken_betwa_deltas_map.png', 'Deltas and Estuaries in India', 'delta_vs_estuary_1779362071622.png'),
    ('himalaya_parallel_ranges.png', 'Greater Himalaya / Himadri', 'himalayas_divisions.png'),
    ('himalaya_parallel_ranges.png', 'Himalayan Divisions', 'himalayas_divisions_1779310824297.png'),
    ('india_indian_ocean_location.png', 'Location and Extent of India', 'india_location_extent_1779310811069.png'),
    ('western_eastern_ghats.png', 'Western Ghats', 'ghats_and_hills.png'),
    ('soil_regions_india_map.png', 'Alluvial Soil [Soil Types and Conservation]', 'indian_soils_map_1779310036960.png'),
    ('mangroves_india.png', 'Mangrove Forests [Soil Types and Conservation]', 'mangrove_forest_1779310112651.png'),
    ('soil_conservation_methods.png', 'Soil Conservation [Soil Types and Conservation]', 'soil_conservation_1779310071544.png'),
    ('forest_types_rainfall.png', 'Tropical Evergreen Forests [Soil Types and Conservation]', 'tropical_evergreen_forest_1779310099245.png'),
    ('local_winds_cropped.png', 'Local Winds', 'local_winds.png'),
    ('conventional_energy_sources_india_diagram.png', 'Coal [Indian Energy Resources — Conventional Sources]', 'conventional_energy_resources.png'),
    ('agri_revolutions.png', 'Green Revolution [Agriculture Basics]', 'green_revolution_india_1779388482688.png'),
    ('cash_crops_india_map.png', 'Cash Crops [Indian Agriculture — Cash Crops and Plantation Crops]', 'cash_crops_india.png'),
    ('cropping_seasons_calendar.png', 'Cropping Seasons in India [Indian Agriculture — Cropping Seasons and Food Crops]', 'cropping_seasons_india.png'),
    ('major_ports_india_map.png', 'Jawaharlal Nehru Port Trust (JNPT)', 'jnpt_port.png'),
    ('major_ports_india_map.png', 'Mumbai Port', 'mumbai_port.png'),
    ('industrial_policy_1948_1956_mixed_economy_diagram.png', 'Mixed Economy [Basics of Economy]', 'mixed_economy.png'),
    ('early_later_vedic_comparison_diagram.png', 'Early Vedic Period', 'early_vedic_pastoral.png'),
    ('early_later_vedic_comparison_diagram.png', 'Vedic Age', 'vedic_age.png'),
    ('planetary_winds_pressure_belts_diagram.png', 'Pressure Belts', 'global_pressure_belts.png'),
    ('himalayan_three_river_systems_map.png', 'Himalayan Rivers [Indian Rivers — Himalayan River System Part 1]', 'himalayan_rivers.png'),
    ('agri_revolutions.png', 'Green Revolution [Green Revolution and Agricultural Development]', 'green_revolution_india.png'),
    ('transport_modes.png', 'Transport Network', 'transport_network_india.png');

  CREATE TEMP TABLE _stay(old_file text, title text) ON COMMIT DROP;
  INSERT INTO _stay VALUES
    ('chola_navy.png', 'Chola Navy'),
    ('firoz_shah_kotla.png', 'Firoz Shah Kotla'),
    ('bahmani_capital_bidar.png', 'Economy of the Bahmani Kingdom'),
    ('francisco_de_almeida_fleet.png', 'Francisco de Almeida'),
    ('introduction_of_railways.png', 'Introduction of Railways'),
    ('wc_bonnerjee_moderates.png', 'W.C. Bonnerjee'),
    ('surat_split_1907.png', 'Surat Split'),
    ('home_rule_movement.jpg', 'Tilak''s Home Rule League'),
    ('global_pressure_belts.png', 'Atmospheric Pressure');

  SELECT string_agg(DISTINCT new_file, ', ') INTO bad FROM _b9
  WHERE new_file NOT IN (SELECT name FROM storage.objects WHERE bucket_id = 'capsule_graphics');
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 22 aborted, target files missing from storage: %', bad; END IF;

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, c.old_file, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(title || ' [' || topic || ']', '; ') INTO bad
  FROM (SELECT id, title, topic FROM _match GROUP BY id, title, topic HAVING count(*) > 1) d;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 22 aborted, cards matching several rows: %', bad; END IF;

  SELECT string_agg(b.new_file || ' <- ' || b.old_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM _match m WHERE m.new_file = b.new_file AND m.old_file = b.old_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 22 aborted, rows matching no card: %', bad; END IF;

  -- Cards left behind must be exactly the _stay list.
  SELECT string_agg(c.title || ' (' || c.old_file || ')', '; ') INTO bad FROM _cards c
  WHERE NOT EXISTS (SELECT 1 FROM _match m WHERE m.id = c.id)
    AND NOT EXISTS (SELECT 1 FROM _stay s WHERE s.old_file = c.old_file AND s.title = c.title);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 22 aborted, unlisted cards would stay: %', bad; END IF;
  SELECT string_agg(s.title, '; ') INTO bad FROM _stay s
  WHERE (SELECT count(*) FROM _cards c WHERE c.old_file = s.old_file AND c.title = s.title
           AND NOT EXISTS (SELECT 1 FROM _match m WHERE m.id = c.id)) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 22 aborted, stay cards not found exactly once: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 64 THEN RAISE EXCEPTION 'batch 22 aborted, updated % cards, expected 64', n; END IF;
  RAISE NOTICE 'batch 22: % cards re-pointed', n;
END $$;
