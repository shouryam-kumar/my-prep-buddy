-- Batch 19: replace older Medieval History images (anachronisms, wrong facts, garbled text,
-- mis-assigned cards; see capsule_graphics/README.md "Medieval History audit, batch 19") with 24 new
-- diagrams plus 2 reuse rows. Each card still on one of the old images is matched to the row naming
-- its old file and listing its title (optionally with "[topic]"). Aborts without changing anything
-- unless every such card matches exactly one row, every row is used, and 187 cards move.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('sayyid_lodi_timur_panipat_1398_1526_timeline.png', 'Afghan Nobility, Bahlul Lodi, Lodi Dynasty', 'bahlul_lodi_afghan_nobility.png'),
    ('sayyid_lodi_timur_panipat_1398_1526_timeline.png', 'Khizr Khan, Mubarak Shah Sayyid, Sayyid Dynasty, Timur''s Invasion, Weakness of the Sayyid Dynasty', 'timurs_invasion.png'),
    ('sayyid_lodi_timur_panipat_1398_1526_timeline.png', 'End of the Delhi Sultanate, Ibrahim Lodi, Political Fragmentation in Late Sultanate India', 'first_battle_panipat.png'),
    ('arab_indian_ocean_trade_ports_map.png', 'Arab Trade with India, Indian Ocean Trade [Ancient History Revision, Sources and Historical Consolidation], Indian Ocean Trade [Arab Invasion and Early Islamic Contacts], Trade Ports of Medieval India', 'arab_trade_routes_medieval.png'),
    ('bhakti_sufi_features_comparison_diagram.png', 'Bhakti Movement [Early Medieval Society and Economy], Bhakti Movement [Sufism and Bhakti Movement], Features of the Bhakti Movement, Social Impact of Sufism and Bhakti, Sufism and Bhakti Compared', 'bhakti_devotional_singing.png'),
    ('mamluk_aibak_iltutmish_lahore_delhi_diagram.png', 'Delhi Sultanate, Lahore and Delhi, Mamluk Dynasty', 'delhi_sultanate_map_mamluk.png'),
    ('mamluk_aibak_iltutmish_lahore_delhi_diagram.png', 'Chahalgani, Foundation of Sultanate Administration, Iltutmish', 'iltutmish_court.png'),
    ('trabeate_true_arch_dome_diagram.png', 'Arch, Dome, Indo-Islamic Architecture [Delhi Sultanate — Foundations], Indo-Islamic Architecture [Medieval Architecture], Medieval Indian Architecture', 'indo_islamic_arch_dome.png'),
    ('aurangzeb_succession_deccan_decline_flowchart.png', 'Aurangzeb, Dara Shikoh and Aurangzeb, Religious Policy of Aurangzeb, War of Succession', 'emperor_aurangzeb.png'),
    ('aurangzeb_succession_deccan_decline_flowchart.png', 'Deccan Campaigns [Aurangzeb and the Decline of the Mughal Empire], Greatest Territorial Extent of the Mughal Empire', 'aurangzeb_deccan_campaigns.png'),
    ('aurangzeb_succession_deccan_decline_flowchart.png', 'Administrative Challenges, Economic Strain, Mughal-Maratha Conflict', 'mughal_maratha_conflict.png'),
    ('aurangzeb_succession_deccan_decline_flowchart.png', 'Decline of the Mughal Empire, Legacy of the Mughals, Successor States', 'mughal_successor_states.png'),
    ('khalji_jalaluddin_alauddin_reforms_diagram.png', 'Alauddin Khalji, Expansion of the Delhi Sultanate, Intelligence System under Alauddin, Jalaluddin Khalji, Khalji Dynasty, Legacy of Alauddin Khalji', 'alauddin_khalji_court.png'),
    ('khalji_jalaluddin_alauddin_reforms_diagram.png', 'Chehra System, Dagh System, Military Reforms of Alauddin Khalji', 'dagh_chehra_system.png'),
    ('khalji_jalaluddin_alauddin_reforms_diagram.png', 'Deccan Campaigns [Khalji Dynasty and Reforms]', 'aurangzeb_deccan_campaigns.png'),
    ('babur_panipat_khanwa_chanderi_ghaghra_timeline.png', 'Babur, Legacy of Babur, Mughal Empire, Timurid Heritage', 'emperor_babur_portrait.png'),
    ('babur_panipat_khanwa_chanderi_ghaghra_timeline.png', 'Battle of Chanderi, Battle of Ghaghra, Battle of Khanwa, Rana Sanga and Babur', 'battle_of_khanwa_1527.png'),
    ('panipat_1526_tulughma_artillery_diagram.png', 'Artillery in Mughal Warfare, First Battle of Panipat [Mughal Empire Foundations], First Battle of Panipat [Sayyid and Lodi Dynasties], Tulughma System', 'panipat_artillery_babur.png'),
    ('humayun_sher_shah_chausa_kannauj_sur_timeline.png', 'Afghan Resistance to the Mughals, Early Mughal Administration, Humayun', 'emperor_humayun.png'),
    ('humayun_sher_shah_chausa_kannauj_sur_timeline.png', 'Battle of Chausa, Battle of Kannauj, Legacy of Sher Shah Suri', 'battle_of_kannauj_1540.png'),
    ('humayun_sher_shah_chausa_kannauj_sur_timeline.png', 'Farid Khan, Rise of Sher Shah, Sher Shah Suri, Sur Empire', 'sher_shah_suri_portrait.png'),
    ('vijayanagara_sangama_tuluva_rulers_timeline.png', 'Bukka Raya I, Harihara I, Sangama Dynasty, Vidyaranya', 'harihara_bukka_sangama.png'),
    ('vijayanagara_sangama_tuluva_rulers_timeline.png', 'Amuktamalyada, Ashtadiggajas, Deva Raya I, Deva Raya II, Krishnadevaraya, Military Achievements of Krishnadevaraya, Telugu Literature, Tuluva Dynasty', 'krishnadevaraya_golden_age_court.png'),
    ('chishti_silsila_khanqah_sama_dargah_diagram.png', 'Chishti Order, Khwaja Moinuddin Chishti, Nizamuddin Auliya', 'moinuddin_chishti_ajmer.png'),
    ('chishti_silsila_khanqah_sama_dargah_diagram.png', 'Dargah Tradition, Nasiruddin Chirag-i-Delhi, Sama', 'sufi_sama_music.png'),
    ('chishti_silsila_khanqah_sama_dargah_diagram.png', 'Baba Farid', 'sikh_guru_nanak_langar.png'),
    ('chishti_silsila_khanqah_sama_dargah_diagram.png', 'Khanqah, Sufi Saints, Sufism', 'sufi_khanqah.png'),
    ('sufi_orders_chishti_suhrawardi_qadiri_naqshbandi_diagram.png', 'Suhrawardi Order', 'moinuddin_chishti_ajmer.png'),
    ('sufi_orders_chishti_suhrawardi_qadiri_naqshbandi_diagram.png', 'Naqshbandi Order, Qadiri Order', 'sufi_sama_music.png'),
    ('sufi_orders_chishti_suhrawardi_qadiri_naqshbandi_diagram.png', 'Silsila', 'sufi_khanqah.png'),
    ('ramananda_kabir_ravidas_nanak_saints_diagram.png', 'Ramananda', 'tulsidas_ramcharitmanas.png'),
    ('ramananda_kabir_ravidas_nanak_saints_diagram.png', 'Guru Granth Sahib, Guru Nanak, Langar, Sikhism', 'sikh_guru_nanak_langar.png'),
    ('ramananda_kabir_ravidas_nanak_saints_diagram.png', 'Bijak, Kabir, Ravidas, Teachings of Kabir', 'kabir_teachings.png'),
    ('persian_hindavi_urdu_khusrau_languages_diagram.png', 'Amir Khusrau [Medieval Literature and Languages], Amir Khusrau [Sufism and Bhakti Movement], Development of Urdu, Hindavi Language, Persian Language, Persian Literature in India', 'persian_court_language.png'),
    ('bhakti_sufi_vernacular_literature_tulsidas_diagram.png', 'Bhakti and Vernacular Languages, Legacy of Sufism and Bhakti, Ramcharitmanas, Tulsidas', 'tulsidas_ramcharitmanas.png'),
    ('bhakti_sufi_vernacular_literature_tulsidas_diagram.png', 'Bhakti Literature, Regional Languages, Sufi Literature', 'bhakti_vernacular_literature.png'),
    ('tughlaq_ghiyasuddin_mbt_firoz_1320_1414_timeline.png', 'Ghiyasuddin Tughlaq, Tughlaq Dynasty, Tughlaqabad Fort', 'tughlaqabad_fort.png'),
    ('tughlaq_ghiyasuddin_mbt_firoz_1320_1414_timeline.png', 'Agricultural Development Projects, Doab Taxation Policy, Token Currency Experiment', 'tughlaq_token_currency.png'),
    ('tughlaq_ghiyasuddin_mbt_firoz_1320_1414_timeline.png', 'Canal Construction under Firoz Shah, Firoz Shah Tughlaq, Firoz Shah''s Public Works', 'firoz_shah_canal.png'),
    ('sultanate_sultan_wazir_diwans_chart.png', 'Administration of the Delhi Sultanate, Diwan-i-Insha, Diwan-i-Risalat, Diwan-i-Wizarat, The Sultan, Wazir', 'sultanate_administration.png'),
    ('iqta_muqti_revenue_provinces_diagram.png', 'Agriculture under the Sultanate, Iqta System [Delhi Sultanate Administration and Economy], Iqta System [Delhi Sultanate — Foundations], Muqti, Provincial Administration [Delhi Sultanate Administration and Economy]', 'iqta_system_muqti.png'),
    ('iqta_muqti_revenue_provinces_diagram.png', 'Revenue Administration [Delhi Sultanate Administration and Economy]', 'todar_mal_revenue.png'),
    ('iqta_muqti_revenue_provinces_diagram.png', 'Trade and Commerce [Delhi Sultanate Administration and Economy]', 'vijayanagara_international_trade.png'),
    ('bahmani_gulbarga_five_deccan_sultanates_map.png', 'Ahmadnagar, Bijapur, Golconda, Bidar and Berar, Deccani and Afaqi Nobles, Decline of the Bahmani Kingdom, Five Deccan Sultanates', 'five_deccan_sultanates.png'),
    ('bahmani_gulbarga_five_deccan_sultanates_map.png', 'Administration of the Bahmani Kingdom, Alauddin Bahman Shah, Bahmani Kingdom, Foundation of the Bahmani Kingdom, Gulbarga', 'bahmani_foundation_court.png'),
    ('bahmani_gulbarga_five_deccan_sultanates_map.png', 'Administrative Reforms of Mahmud Gawan, Mahmud Gawan, Mahmud Gawan Madarsa', 'mahmud_gawan_madarsa.png'),
    ('ghaznavid_ghurid_tarain_1000_1192_timeline.png', 'First Battle of Tarain, Ghurid Empire, Muhammad Ghori, Prithviraj Chauhan, Second Battle of Tarain', 'battle_of_tarain.png'),
    ('ghaznavid_ghurid_tarain_1000_1192_timeline.png', 'Ghaznavid Empire, Mahmud of Ghazni, Somnath Raid', 'mahmud_ghazni_somnath.png'),
    ('ghaznavid_ghurid_tarain_1000_1192_timeline.png', 'Central Asian Turks, Turkish Cavalry Warfare, Turkish Invasions of India', 'turkish_cavalry_warfare.png'),
    ('mansabdari_zat_sawar_ranks_chart.png', 'Mansab, Mansabdari System, Mansabdars, Sawar Rank, Zat Rank', 'mansabdari_system.png'),
    ('mughal_central_departments_suba_chart.png', 'Central Administration, Imperial Ideology, Mughal Bureaucracy, Provincial Officials, Suba Administration', 'mughal_central_administration.png'),
    ('sultanate_historians_minhaj_barani_diagram.png', 'Minhaj-us-Siraj, Tabaqat-i-Nasiri, Tarikh-i-Firoz Shahi, Ziauddin Barani', 'ziauddin_barani_historian.png'),
    ('tripartite_kannauj_triangle_map.png', 'Gurjara-Pratiharas, Pala Dynasty [Early Medieval India and Regional Kingdoms], Pala Dynasty [Tripartite Struggle and Early Medieval Politics], Rashtrakutas', 'early_medieval_map.png'),
    ('mauryan_roads_pataliputra_map.png', 'Provincial Administration [Mauryan Administration and Society]', 'iqta_system_muqti.png');

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9)
    -- These two images keep their other cards; only the mis-assigned Delhi Sultanate card moves.
    AND NOT (regexp_replace(k.image_url, '^.*/', '') IN ('todar_mal_revenue.png', 'vijayanagara_international_trade.png')
             AND t.name <> 'Delhi Sultanate Administration and Economy');
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 187 THEN RAISE EXCEPTION 'batch 19 aborted, expected 187 cards on the old images, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 19 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(b.new_file || ' <- ' || b.old_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM _match m JOIN _cards c ON c.id = m.id WHERE m.new_file = b.new_file AND c.old_file = b.old_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 19 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 19 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 19: % cards moved to new images', n;
END $$;
