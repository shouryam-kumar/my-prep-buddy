-- Batch 21: the last audit. Replaces the 10 older Ancient History images (all REPLACE; see
-- capsule_graphics/README.md "Ancient History audit, batch 21") and the 2 remaining Geography IMPROVE
-- images with 13 new diagrams plus 3 reuse rows. Each card still on one of the old images is matched to
-- the row naming its old file and listing its title (optionally with "[topic]"). Aborts without
-- changing anything unless every such card matches exactly one row, every row is used, and 43 cards move.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('ancient_sources_literary_archaeological_tree.png', 'Archaeological Sources, Coins in Ancient Indian History, Inscriptions, Sources of Ancient Indian History', 'ancient_history_sources.png'),
    ('nagara_dravida_vesara_temple_styles_diagram.png', 'Dravida Style of Temple Architecture, Nagara Style of Temple Architecture, Vesara Style', 'nagara_dravida_temples.png'),
    ('ancient_india_phases_themes_timeline.png', 'Ancient India Overview, Timeline of Ancient India, UPSC Ancient History Revision Themes', 'ancient_india_timeline.png'),
    ('brahmadeya_devadana_grants_hierarchy_diagram.png', 'Brahmadeya Grants, Devadana Grants, Social Hierarchy in Early Medieval India', 'brahmadeya_grant.png'),
    ('ayyavole_manigramam_guilds_trade_map.png', 'Ayyavole Guild, Manigramam, Trade Guilds', 'medieval_trade_guilds.png'),
    ('megasthenes_fahien_xuanzang_accounts_diagram.png', 'Fa-Hien and Xuanzang, Megasthenes [Ancient History Revision, Sources and Historical Consolidation], Megasthenes [Mauryan Empire — Foundations]', 'megasthenes_mauryan_court.png'),
    ('upanishads_brahman_atman_vedanta_diagram.png', 'Upanishads [Ancient Indian Religion, Philosophy and Advanced Architecture], Upanishads [Vedic Age — Foundations], Vedanta Philosophy', 'upanishads_vedanta.png'),
    ('dharma_karma_samsara_moksha_cycle_diagram.png', 'Dharma, Karma, Moksha', 'upanishads_vedanta.png'),
    ('ancient_cultural_synthesis_continuity_legacy_diagram.png', 'Continuity and Change in Ancient India, Cultural Synthesis in Ancient India, Legacy of Ancient Indian Civilization', 'ancient_cultural_synthesis.png'),
    ('rock_cut_caves_ajanta_ellora_karle_elephanta_map.png', 'Cave Architecture in Ancient India', 'ancient_cave_architecture.png'),
    ('shaivism_vaishnavism_comparison_diagram.png', 'Shaivism, Vaishnavism', 'ancient_cave_architecture.png'),
    ('iron_manganese_bauxite_mica_states_chart.png', 'Bauxite [Mineral Resources], Iron Ore [Mineral Resources], Manganese [Indian Minerals — Metallic Minerals], Manganese [Mineral Resources], Mica [Mineral Resources]', 'major_minerals_india_1779440837899.png'),
    ('warm_cold_ocean_currents_world_map.png', 'Cold Ocean Currents, Ocean Currents, Warm Ocean Currents', 'ocean_currents_map_1779279115441.png'),
    ('chola_ur_sabha_assembly_diagram.png', 'Local Self-Government under Cholas, Sabha [Imperial Cholas]', 'chola_village_assembly.png'),
    ('early_later_vedic_comparison_diagram.png', 'Sabha [Vedic Age — Foundations]', 'chola_village_assembly.png'),
    ('sangam_kingdoms_ports_map.png', 'Sangam Sources', 'megasthenes_mauryan_court.png');

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 43 THEN RAISE EXCEPTION 'batch 21 aborted, expected 43 cards on the old images, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 21 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(b.new_file || ' <- ' || b.old_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM _match m JOIN _cards c ON c.id = m.id WHERE m.new_file = b.new_file AND c.old_file = b.old_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 21 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 21 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 21: % cards moved to new images', n;
END $$;
