-- Batch 26: replace 28 older Modern History images from the small-image audit (drawing group 5,
-- Europeans to the 1930s; see capsule_graphics/README.md "Batch 26") with 26 new diagrams and two
-- reuses (the Mountbatten plan timeline and batch 1's Ambedkar drafting diagram). Each card on an old
-- image is matched to the row naming its old file and listing its title (optionally with "[topic]");
-- the two "Dr. B.R. Ambedkar" cards on drafting_committee_ambedkar.jpg are told apart by topic.
-- Aborts without changing anything unless every target file is in storage, every card matches
-- exactly one row, every row is used, and every card on the old files is moved.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('europe_sea_route_ottoman_cape_arrivals_map.png', 'Advent of Europeans in India, Search for a Sea Route to India', 'european_ships_exploration.png'),
    ('surat_factory_bombay_dowry_lease_map.png', 'Bombay Acquisition, Surat Factory', 'english_factory_surat.png'),
    ('almeida_blue_water_policy_sea_control_diagram.png', 'Francisco de Almeida', 'francisco_de_almeida_fleet.png'),
    ('ranjit_singh_anglo_sikh_wars_1849_timeline.png', 'Anglo-Sikh Wars, Maharaja Ranjit Singh', 'maharaja_ranjit_singh_punjab.png'),
    ('great_game_russia_afghanistan_buffer_map.png', 'Anglo-Afghan Wars, The Great Game', 'the_great_game_afghanistan.png'),
    ('wellesley_subsidiary_alliance_terms_diagram.png', 'Lord Wellesley, Subsidiary Alliance', 'lord_wellesley.jpg'),
    ('bentinck_1833_macaulay_1835_education_timeline.png', 'English Education Policy, William Bentinck', 'william_bentinck.jpg'),
    ('sati_abolition_1829_roy_bentinck_flowchart.png', 'Abolition of Sati [Governor-Generals and Viceroys], Abolition of Sati [Socio-Religious Reform Movements]', 'sati_abolition.jpg'),
    ('railways_1853_effects_diagram.png', 'Introduction of Railways', 'introduction_of_railways.png'),
    ('ilbert_bill_ripon_controversy_flowchart.png', 'Ilbert Bill', 'ilbert_bill.png'),
    ('hume_bonnerjee_1885_safety_valve_diagram.png', 'Allan Octavian Hume, Safety Valve Theory', 'ao_hume_safety_valve.png'),
    ('hume_bonnerjee_1885_safety_valve_diagram.png', 'W.C. Bonnerjee', 'wc_bonnerjee_moderates.png'),
    ('surendranath_constitutional_nationalism_diagram.png', 'Surendranath Banerjee', 'surendranath_banerjee.png'),
    ('curzon_1899_1905_reforms_partition_diagram.png', 'Lord Curzon [Bengal Partition and Swadeshi Movement], Lord Curzon [Governor-Generals and Viceroys]', 'lord_curzon.png'),
    ('national_council_education_swadeshi_diagram.png', 'National Council of Education, National Education Movement', 'national_education_movement.png'),
    ('surat_split_1907_moderates_extremists_diagram.png', 'Surat Split', 'surat_split_1907.png'),
    ('swadeshi_boycott_two_sides_diagram.png', 'Boycott Movement, Swadeshi Movement', 'swadeshi_boycott_movement.png'),
    ('santhal_hul_1855_dikus_sidhu_kanhu_flowchart.png', 'Santhal Revolt, Sidhu and Kanhu', 'santhal_revolt_sidhu_kanhu.png'),
    ('ahmedabad_kheda_1918_satyagraha_comparison_diagram.png', 'Ahmedabad Mill Strike, Kheda Satyagraha', 'ahmedabad_kheda.png'),
    ('champaran_1917_tinkathia_indigo_diagram.png', 'Champaran Satyagraha, Tinkathia System', 'champaran_satyagraha.png'),
    ('kakori_1925_hra_bismil_timeline.png', 'Kakori Conspiracy, Ram Prasad Bismil', 'kakori_conspiracy.png'),
    ('jatin_das_hunger_strike_political_prisoners_diagram.png', 'Jatin Das', 'jatin_das.png'),
    ('communal_award_poona_pact_1932_comparison_diagram.png', 'Communal Award, Poona Pact', 'poona_pact_1932.png'),
    ('ambedkar_dalit_rights_constitution_diagram.png', 'Dr. B.R. Ambedkar [Dalit and Social Justice Movements]', 'drafting_committee_ambedkar.jpg'),
    ('narayana_guru_sndp_yogam_diagram.png', 'Narayana Guru, SNDP Yogam', 'narayana_guru_sndp_yogam.png'),
    ('periyar_self_respect_movement_diagram.png', 'E.V. Ramasamy Naicker, Self-Respect Movement', 'periyar_self_respect_movement.png'),
    ('temple_entry_caste_access_diagram.png', 'Temple Entry Movement', 'vaikom_satyagraha_temple_entry.png'),
    ('mountbatten_plan_independence_act_1947_timeline.png', 'Lord Mountbatten [Governor-Generals and Viceroys], Lord Mountbatten [Towards Independence and Partition]', 'lord_mountbatten.png'),
    ('br_ambedkar_drafting.png', 'Dr. B.R. Ambedkar [Post-Independence Integration and Constitution]', 'drafting_committee_ambedkar.jpg');

  SELECT string_agg(DISTINCT b.new_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM storage.objects o WHERE o.bucket_id = 'capsule_graphics' AND o.name = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 26 aborted, files missing from storage: %', bad; END IF;

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 48 THEN RAISE EXCEPTION 'batch 26 aborted, expected 48 cards on the old files, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 26 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(b.new_file || ' <- ' || b.old_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM _match m JOIN _cards c ON c.id = m.id WHERE m.new_file = b.new_file AND c.old_file = b.old_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 26 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 26 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 26: % cards moved to new images', n;
END $$;
