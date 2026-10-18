-- Batch 17: replace 32 older Modern History images (anachronistic flags/landmarks, wrong facts, garbled
-- text; see capsule_graphics/README.md "Modern History audit, batch 17") with 25 new + 1 reused diagram.
-- Each card still on one of the old images is matched to the row naming its old file and
-- listing its title (optionally with "[topic]"). Aborts without changing anything unless
-- every such card matches exactly one row, every row is used, and no card is left behind.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('inc_1885_bombay_objectives_diagram.png', 'Early Objectives of Congress, First Session of INC, Formation of the Indian National Congress, Rise of Indian Nationalism', 'inc_formation_1885.png'),
    ('quit_india_1942_resolution_arrests_timeline.png', 'Bombay Session of 1942, Do or Die, Quit India Movement', 'quit_india_movement_1942.jpg'),
    ('quit_india_1942_resolution_arrests_timeline.png', 'Mass Arrests During Quit India', 'quit_india_protests.jpg'),
    ('quit_india_parallel_governments_map.png', 'Parallel Governments, Role of Students and Women, Significance of Quit India Movement', 'quit_india_protests.jpg'),
    ('home_rule_besant_ireland_diagram.png', 'Annie Besant [Revision and Personalities], Annie Besant [Socio-Religious Reform Movements], Home Rule Movement', 'annie_besant.jpg'),
    ('ina_azad_hind_red_fort_trials_timeline.png', 'Azad Hind Government, INA Trials, Indian National Army, Subhas Chandra Bose [Towards Independence and Partition]', 'indian_national_army.jpg'),
    ('mountbatten_plan_independence_act_1947_timeline.png', 'Independence of India, Indian Independence Act 1947, Mountbatten Plan, Partition of India', 'independence_of_india.jpg'),
    ('constitution_1949_republic_1950_features_diagram.png', 'Adoption of the Constitution [Post-Independence Integration and Constitution], Constitutional Democracy, Features of the Indian Constitution, Republic Day, Significance of Nation Building', 'republic_day_1950.jpg'),
    ('doctrine_of_lapse_dalhousie_reforms_diagram.png', 'Doctrine of Lapse [Governor-Generals and Viceroys], Doctrine of Lapse [The Revolt of 1857], Lord Dalhousie', 'lord_dalhousie.png'),
    ('phule_girls_school_satyashodhak_timeline.png', 'First Girls'' School in Pune, Gulamgiri, Jyotiba Phule, Satyashodhak Samaj, Savitribai Phule', 'jyotiba_savitribai_phule_education.png'),
    ('act_1935_elections_ministries_war_1940_timeline.png', 'Congress Ministries, Elections of 1937, Government of India Act 1935', 'gov_of_india_act_1935.png'),
    ('act_1935_elections_ministries_war_1940_timeline.png', 'August Offer, Resignation of Congress Ministries, World War II and India', 'world_war_ii_india.png'),
    ('nehru_report_lahore_purna_swaraj_timeline.png', 'Independence Day of 1930, Lahore Session of Congress, Motilal Nehru Committee, Nehru Report, Purna Swaraj', 'lahore_session_purna_swaraj.png'),
    ('khilafat_ali_brothers_unity_diagram.png', 'Ali Brothers, Hindu-Muslim Unity, Khilafat Movement', 'khilafat_movement.png'),
    ('non_cooperation_nagpur_chauri_chaura_timeline.png', 'Nagpur Session of Congress, Non-Cooperation Movement, Objectives of Non-Cooperation', 'non_cooperation_movement_1920.png'),
    ('non_cooperation_nagpur_chauri_chaura_timeline.png', 'Chauri Chaura Incident, Significance of the Non-Cooperation Movement, Suspension of Non-Cooperation', 'chauri_chaura_incident.png'),
    ('bengal_partition_1905_annulment_1911_diagram.png', 'Annulment of Bengal Partition, Anti-Partition Movement, Partition of Bengal', 'bengal_partition_1905.png'),
    ('moderates_extremists_lal_bal_pal_diagram.png', 'Extremist Nationalism, Lal-Bal-Pal, Significance of Extremist Nationalism', 'lal_bal_pal.png'),
    ('bhagat_singh_lahore_case_1931_timeline.png', 'Bhagat Singh, Lahore Conspiracy Case, Martyrdom of Bhagat Singh', 'bhagat_singh_martyrdom.png'),
    ('gandhi_south_africa_return_1915_timeline.png', 'Gopal Krishna Gokhale [Gandhian Era], Mahatma Gandhi''s Arrival in India, South African Experience', 'gandhi_arrival_1915.png'),
    ('satyagraha_ahimsa_early_campaigns_diagram.png', 'Ahimsa [Gandhian Era], Satyagraha, Significance of Early Gandhian Movements', 'satyagraha_ahimsa.png'),
    ('sanyasi_fakir_revolt_causes_diagram.png', 'Early Resistance Movements, Fakir Revolt, Sanyasi Revolt', 'sanyasi_fakir_revolt.png'),
    ('vasco_da_gama_cape_route_calicut_map.png', 'Arrival at Calicut, Portuguese in India, Vasco da Gama', 'vasco_da_gama_calicut.png'),
    ('vasco_da_gama_cape_route_calicut_map.png', 'Portuguese Trading Settlements, Treaty of Tordesillas, Zamorin of Calicut', 'zamorin_of_calicut_court.png'),
    ('portuguese_diu_1509_sea_control_diagram.png', 'Battle of Diu, Portuguese Contributions to India, Portuguese Naval Supremacy, Significance of Portuguese Arrival', 'battle_of_diu_naval_supremacy.png'),
    ('anglo_mysore_wars_treaties_timeline.png', 'First Anglo-Mysore War, Hyder Ali, Second Anglo-Mysore War, Treaty of Madras, Treaty of Mangalore', 'hyder_ali_mysore_wars.png'),
    ('anglo_mysore_wars_treaties_timeline.png', 'Fall of Seringapatam, Fourth Anglo-Mysore War, Third Anglo-Mysore War, Tipu Sultan, Treaty of Seringapatam', 'tipu_sultan_fall_of_seringapatam.png'),
    ('carnatic_wars_english_french_coromandel_map.png', 'Carnatic Wars, Rise of English Supremacy, Robert Clive', 'carnatic_wars_clive_supremacy.png'),
    ('carnatic_wars_english_french_coromandel_map.png', 'French East India Company, Joseph François Dupleix, Pondicherry', 'french_eic_dupleix_pondicherry.png'),
    ('bengal_nawabs_murshidabad_siraj_timeline.png', 'Alivardi Khan, Bengal in the Eighteenth Century, Murshid Quli Khan, Murshidabad', 'bengal_prosperity_murshidabad.png'),
    ('bengal_nawabs_murshidabad_siraj_timeline.png', 'Black Hole Incident, Conflict Between Siraj-ud-Daulah and the Company, Siraj-ud-Daulah', 'siraj_ud_daulah_conflict.png'),
    ('plassey_buxar_allahabad_diwani_timeline.png', 'Battle of Plassey, Mir Jafar, Robert Clive at Plassey', 'battle_of_plassey_clive.png'),
    ('plassey_buxar_allahabad_diwani_timeline.png', 'Battle of Buxar, Diwani Rights, Dual Government in Bengal, Mir Qasim, Significance of British Victory in Bengal, Treaty of Allahabad', 'battle_of_buxar_treaty.png'),
    ('jain_vows_triratna_diagram.png', 'Ahimsa [Jainism]', 'satyagraha_ahimsa.png');

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 116 THEN RAISE EXCEPTION 'batch 17 aborted, expected 116 cards on the old images, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 17 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(new_file, ', ') INTO bad FROM _b9 b WHERE NOT EXISTS (SELECT 1 FROM _match m WHERE m.new_file = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 17 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 17 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 17: % cards moved to new images', n;
END $$;
