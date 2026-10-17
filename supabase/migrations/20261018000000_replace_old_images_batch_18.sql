-- Batch 18: replace the last 24 older Modern History images (8 REPLACE incl. round_table_conferences,
-- 16 IMPROVE) with 22 new diagrams + 1 reuse. Completes the Modern History audit.
-- Each card still on one of the old images is matched to the row naming its old file and
-- listing its title (optionally with "[topic]"). Aborts without changing anything unless
-- every such card matches exactly one row, every row is used, and no card is left behind.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('round_table_conferences_gandhi_irwin_1930_32_timeline.png', 'First Round Table Conference, Gandhi-Irwin Pact, Second Round Table Conference, Third Round Table Conference', 'round_table_conferences.png'),
    ('rowlatt_act_jallianwala_1919_reactions_timeline.png', 'General Reginald Dyer, Hunter Commission [Gandhian Era], Jallianwala Bagh Massacre, Rabindranath Tagore Renounces Knighthood, Rowlatt Act, Rowlatt Satyagraha', 'rowlatt_jallianwala.png'),
    ('bethune_wood_hunter_education_timeline.png', 'Hunter Commission [Socio-Religious Reform Movements]', 'rowlatt_jallianwala.png'),
    ('bethune_wood_hunter_education_timeline.png', 'Bethune School, Female Education, Wood''s Dispatch', 'bethune_school_female_education.png'),
    ('vidyasagar_widow_remarriage_1856_diagram.png', 'Mahadev Govind Ranade', 'bethune_school_female_education.png'),
    ('vidyasagar_widow_remarriage_1856_diagram.png', 'Hindu Widow Remarriage Act, Ishwar Chandra Vidyasagar, Widow Remarriage Movement, Women''s Rights Movement', 'ishwar_chandra_vidyasagar_education.png'),
    ('political_associations_1838_1885_regions_diagram.png', 'Bombay Presidency Association, British Indian Association, Indian Association, Landholders'' Society, Madras Mahajan Sabha, Political Associations, Poona Sarvajanik Sabha', 'early_political_associations.png'),
    ('revolt_1857_causes_pems_diagram.png', 'Causes of the Revolt, Economic Causes, Military Causes, Political Causes, Social and Religious Causes', 'political_economic_causes_1857.png'),
    ('bengal_revolutionaries_anushilan_jugantar_diagram.png', 'Alipore Bomb Case, Anushilan Samiti, Jugantar, Revolutionary Nationalism', 'revolutionary_nationalism.png'),
    ('derozio_young_bengal_rationalism_diagram.png', 'Derozians, Henry Vivian Derozio, Young Bengal Movement', 'derozio_young_bengal.png'),
    ('swaraj_party_council_entry_constructive_diagram.png', 'Chittaranjan Das, Constructive Programme, Motilal Nehru, Swaraj Party', 'swaraj_party.png'),
    ('vaikom_mahad_social_justice_timeline.png', 'Vaikom Satyagraha [Gandhian Era], Vaikom Satyagraha [Dalit and Social Justice Movements]', 'swaraj_party.png'),
    ('vaikom_mahad_social_justice_timeline.png', 'Bahishkrit Hitakarini Sabha, Mahad Satyagraha, Social Equality Movements, Social Justice Movements', 'ambedkar_mahad_satyagraha.png'),
    ('british_expansion_theatres_burma_wars_map.png', 'Anglo-Burmese Wars, Expansion Beyond Bengal, Significance of British Expansion', 'anglo_burmese_wars_expansion.png'),
    ('arya_samaj_dayanand_vedic_revival_diagram.png', 'Arya Samaj, Satyarth Prakash, Shuddhi Movement, Swami Dayanand Saraswati, Vedic Revivalism', 'dayanand_saraswati_arya_samaj.png'),
    ('ram_mohan_roy_atmiya_brahmo_timeline.png', 'Atmiya Sabha, Brahmo Samaj, Monotheism in Brahmo Samaj, Raja Ram Mohan Roy', 'raja_ram_mohan_roy_brahmo_samaj.png'),
    ('prarthana_veda_samaj_brahmo_influence_diagram.png', 'Veda Samaj', 'dayanand_saraswati_arya_samaj.png'),
    ('prarthana_veda_samaj_brahmo_influence_diagram.png', 'Atmaram Pandurang, Paramhansa Sabha, Prarthana Samaj', 'prarthana_samaj_bombay.png'),
    ('tribal_peasant_revolts_kol_indigo_deccan_ulgulan_diagram.png', 'Birsa Munda, Deccan Riots, Indigo Revolt, Kol Revolt, Munda Ulgulan, Significance of Pre-1857 Revolts', 'munda_ulgulan_birsa.png'),
    ('khasi_ahom_northeast_resistance_map.png', 'Ahom Revolt, Khasi Revolt, Tirot Singh', 'khasi_revolt_tirot_singh.png'),
    ('revolt_1857_jhansi_kanpur_leaders_map.png', 'Nana Sahib, Rani Lakshmibai, Tantia Tope', 'rani_lakshmibai_tantia_tope.png'),
    ('cornwallis_1793_settlement_code_diagram.png', 'Cornwallis, Cornwallis Code, Permanent Settlement', 'lord_cornwallis.jpg'),
    ('dutch_voc_settlements_india_map.png', 'Decline of Dutch Influence, Dutch East India Company, Dutch Settlements in India, Pulicat', 'dutch_east_india_company_pulicat.png'),
    ('english_eic_charter_hawkins_roe_timeline.png', 'Captain Hawkins, Charter of 1600, English East India Company, Sir Thomas Roe', 'english_eic_charter_roe.png'),
    ('india_house_ghadar_komagata_maru_diagram.png', 'Ghadar Movement, Ghadar Party, India House, Komagata Maru Incident, Shyamji Krishna Varma', 'india_house_ghadar.jpg'),
    ('individual_satyagraha_cripps_wavell_cabinet_mission_timeline.png', 'Cripps Mission, Individual Satyagraha, Vinoba Bhave', 'individual_satyagraha.jpg'),
    ('individual_satyagraha_cripps_wavell_cabinet_mission_timeline.png', 'Cabinet Mission Plan [Towards Independence and Partition], Shimla Conference, Wavell Plan', 'cabinet_mission_plan.jpg'),
    ('regulating_pitts_act_dual_control_diagram.png', 'Pitt''s India Act 1784, Regulating Act 1773, Warren Hastings', 'warren_hastings.jpg');

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 101 THEN RAISE EXCEPTION 'batch 18 aborted, expected 101 cards on the old images, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 18 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(new_file, ', ') INTO bad FROM _b9 b WHERE NOT EXISTS (SELECT 1 FROM _match m WHERE m.new_file = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 18 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 18 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 18: % cards moved to new images', n;
END $$;
