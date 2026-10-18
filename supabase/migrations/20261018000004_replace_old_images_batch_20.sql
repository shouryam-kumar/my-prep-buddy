-- Batch 20: finish the Medieval History audit. Replaces the last 6 REPLACE and 10 IMPROVE images left
-- by batch 19 (see capsule_graphics/README.md "Batch 20") with 15 new diagrams plus 1 reuse row. Each
-- card still on one of the old images is matched to the row naming its old file and listing its title
-- (optionally with "[topic]"). Aborts without changing anything unless every such card matches exactly
-- one row, every row is used, and 71 cards move.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('regional_kingdoms_malwa_jaunpur_gujarat_bengal_map.png', 'Rise of Regional Kingdoms [Regional Kingdoms and Cultural Developments]', 'rajput_mewar_chittorgarh.png'),
    ('regional_kingdoms_malwa_jaunpur_gujarat_bengal_map.png', 'Jaunpur Sultanate, Malwa Sultanate, Mandu, Regional Architecture', 'malwa_mandu_architecture.png'),
    ('mewar_rajput_kumbha_sanga_diagram.png', 'Mewar, Rajput States [Early Medieval India and Regional Kingdoms], Rajput States [Regional Kingdoms and Cultural Developments], Rana Kumbha, Rana Sanga', 'rajput_mewar_chittorgarh.png'),
    ('late_medieval_trade_routes_gujarat_bengal_map.png', 'Kingdom of Bengal, Kingdom of Gujarat, Society in Late Medieval India, Trade Networks in Late Medieval India', 'medieval_regional_trade_networks.png'),
    ('vijayanagara_agriculture_society_trade_diagram.png', 'Agriculture in Vijayanagara, Society in Vijayanagara, Trade and Commerce [Vijayanagara Empire]', 'vijayanagara_international_trade.png'),
    ('jahangir_shah_jahan_1605_1658_timeline.png', 'Accession of Jahangir, Chain of Justice, Jahangir', 'jahangir_chain_of_justice.png'),
    ('jahangir_shah_jahan_1605_1658_timeline.png', 'Shah Jahan', 'shah_jahan_architecture.png'),
    ('jahangir_shah_jahan_1605_1658_timeline.png', 'Cultural Achievements under Jahangir and Shah Jahan', 'peacock_throne_mughal.png'),
    ('jahangir_naturalistic_painting_tuzuk_diagram.png', 'Mughal Painting, Naturalistic Art, Tuzuk-i-Jahangiri', 'mughal_naturalistic_painting.png'),
    ('shah_jahan_taj_red_fort_jama_masjid_charbagh_diagram.png', 'Golden Age of Mughal Architecture, Jama Masjid, Red Fort, Taj Mahal', 'shah_jahan_architecture.png'),
    ('shah_jahan_taj_red_fort_jama_masjid_charbagh_diagram.png', 'Mughal Gardens, Peacock Throne', 'peacock_throne_mughal.png'),
    ('dara_shikoh_sanskrit_persian_translations_diagram.png', 'Dara Shikoh, Persian Translations of Sanskrit Texts', 'peacock_throne_mughal.png'),
    ('akbar_ibadat_khana_sulh_i_kul_din_i_ilahi_diagram.png', 'Din-i-Ilahi, Ibadat Khana, Religious Policy of Akbar, Sulh-i-Kul', 'ibadat_khana_akbar.png'),
    ('akbar_navratnas_abul_fazl_akbarnama_ain_diagram.png', 'Navratnas of Akbar', 'ibadat_khana_akbar.png'),
    ('akbar_navratnas_abul_fazl_akbarnama_ain_diagram.png', 'Abul Fazl, Ain-i-Akbari, Akbarnama', 'abul_fazl_akbarnama.png'),
    ('akbar_rajput_policy_expansion_consolidation_flowchart.png', 'Alliance with Rajputs, Consolidation of Mughal Power, Expansion of the Mughal Empire, Rajput Policy', 'akbar_rajput_alliance.png'),
    ('akbar_rajput_policy_expansion_consolidation_flowchart.png', 'Legacy of Akbar', 'ibadat_khana_akbar.png'),
    ('india_arab_abbasid_knowledge_exchange_flowchart.png', 'Abbasid Contacts with India, Cultural Exchange between India and Arabs, Early Indo-Islamic Interaction, Impact of Arab Invasion', 'abbasid_indian_scholars.png'),
    ('land_grants_samantas_agrarian_expansion_flowchart.png', 'Agrarian Expansion [Early Medieval India and Regional Kingdoms], Agrarian Expansion [Early Medieval Society and Economy]', 'medieval_agrarian_expansion_2.png'),
    ('land_grants_samantas_agrarian_expansion_flowchart.png', 'Feudalism Debate, Land Grant System, Land Grants, Samantas [Early Medieval India and Regional Kingdoms], Samantas [Tripartite Struggle and Early Medieval Politics]', 'medieval_land_grant.png'),
    ('temple_economy_towns_urbanization_diagram.png', 'Temple Towns [Early Medieval India and Regional Kingdoms], Temple Towns [Early Medieval Society and Economy], Temple-centered Economy [Early Medieval India and Regional Kingdoms], Temple-centered Economy [Early Medieval Society and Economy], Urbanization in Early Medieval India [Early Medieval India and Regional Kingdoms], Urbanization in Early Medieval India [Early Medieval Society and Economy]', 'temple_centered_economy_medieval.png'),
    ('tughlaq_lodi_tomb_architecture_comparison_diagram.png', 'Lodi Architecture [Medieval Architecture], Lodi Architecture [Sayyid and Lodi Dynasties], Tomb Architecture, Tughlaq Architecture [Medieval Architecture], Tughlaq Architecture [Tughlaq Dynasty]', 'tughlaq_architecture_defensive.png'),
    ('early_medieval_fragmentation_flowchart.png', 'Early Medieval India, Regional Cultures', 'medieval_agrarian_expansion_2.png'),
    ('early_medieval_fragmentation_flowchart.png', 'Rise of Regional Kingdoms [Early Medieval India and Regional Kingdoms]', 'rajput_mewar_chittorgarh.png');

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 71 THEN RAISE EXCEPTION 'batch 20 aborted, expected 71 cards on the old images, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 20 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(b.new_file || ' <- ' || b.old_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM _match m JOIN _cards c ON c.id = m.id WHERE m.new_file = b.new_file AND c.old_file = b.old_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 20 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 20 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 20: % cards moved to new images', n;
END $$;
