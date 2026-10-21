-- Batch 23: replace 28 older Ancient History images from the small-image audit (drawing groups 1
-- and 2, Prehistory to Sangam; see capsule_graphics/README.md "Batch 23") with 25 new diagrams and
-- one reuse of batch 6's Pataliputra map. Each card on an old image is matched to the row naming its
-- old file and listing its title (optionally with "[topic]"). Aborts without changing anything unless
-- every target file is in storage, every card matches exactly one row, every row is used, and every
-- card on the old files is moved.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('bhimbetka_rock_shelters_diagram.png', 'Bhimbetka Caves', 'bhimbetka_paintings.png'),
    ('mehrgarh_early_farming_village_diagram.png', 'Mehrgarh', 'mehrgarh_village.png'),
    ('great_bath_cross_section_diagram.png', 'Great Bath', 'great_bath_mohenjodaro.png'),
    ('harappan_seals_steatite_uses_diagram.png', 'Harappan Seals', 'harappan_seals.png'),
    ('lothal_port_dockyard_plan_diagram.png', 'Lothal', 'lothal_dockyard.png'),
    ('harappan_bead_making_trade_flowchart.png', 'Bead Industry', 'ivc_bead_industry.png'),
    ('harappan_pottery_wheel_made_diagram.png', 'Harappan Pottery', 'ivc_pottery.png'),
    ('gurukul_oral_learning_diagram.png', 'Gurukul System', 'gurukul_system.png'),
    ('later_vedic_iron_tools_flowchart.png', 'Iron in the Later Vedic Period', 'iron_age_vedic.png'),
    ('painted_grey_ware_gangetic_map.png', 'Painted Grey Ware', 'painted_grey_ware.png'),
    ('varna_four_groups_early_later_diagram.png', 'Varna System', 'varna_system.png'),
    ('rajgir_magadha_hill_capital_diagram.png', 'Rajgir', 'rajgir_ancient_city.png'),
    ('punch_marked_silver_coins_diagram.png', 'Punch-Marked Coins', 'punch_marked_coins.png'),
    ('gautama_buddha_lumbini_bodh_gaya_map.png', 'Gautama Buddha', 'buddha_enlightenment.png'),
    ('vihara_to_nalanda_monastic_learning_diagram.png', 'Vihara', 'buddhist_vihara.png'),
    ('vihara_to_nalanda_monastic_learning_diagram.png', 'Nalanda University [Buddhism — Advanced Concepts and Architecture]', 'nalanda_university.png'),
    ('jain_architecture_sites_map.png', 'Jain Architecture', 'jain_architecture.png'),
    ('mahavira_renunciation_path_diagram.png', 'Mahavira', 'mahavira_meditation.png'),
    ('samkhya_dualism_yoga_eight_limbs_diagram.png', 'Samkhya Philosophy, Yoga Philosophy', 'samkhya_yoga_meditation.png'),
    ('chanakya_kautilya_arthashastra_diagram.png', 'Chanakya', 'chandragupta_chanakya.png'),
    ('ashoka_rock_edicts_contents_map.png', 'Rock Edicts of Ashoka', 'ashoka_rock_edict.png'),
    ('ashoka_dhamma_public_welfare_diagram.png', 'Public Welfare under Ashoka', 'ashoka_public_welfare.png'),
    ('mauryan_army_four_arms_elephants_diagram.png', 'Mauryan Army', 'mauryan_army.png'),
    ('mauryan_army_four_arms_elephants_diagram.png', 'War Elephants', 'war_elephants.png'),
    ('mauryan_spy_network_arthashastra_diagram.png', 'Mauryan Spy System', 'mauryan_spy_system.png'),
    ('roman_trade_tamilakam_exchange_diagram.png', 'Roman Trade with South India', 'roman_trade_south_india.png'),
    ('sangam_literature_love_war_themes_diagram.png', 'Sangam Literature', 'sangam_literature.png'),
    ('mauryan_roads_pataliputra_map.png', 'Pataliputra [Mahajanapadas and Rise of Magadha]', 'pataliputra_capital.png');

  SELECT string_agg(DISTINCT b.new_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM storage.objects o WHERE o.bucket_id = 'capsule_graphics' AND o.name = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 23 aborted, files missing from storage: %', bad; END IF;

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 29 THEN RAISE EXCEPTION 'batch 23 aborted, expected 29 cards on the old files, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 23 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(b.new_file || ' <- ' || b.old_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM _match m JOIN _cards c ON c.id = m.id WHERE m.new_file = b.new_file AND c.old_file = b.old_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 23 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 23 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 23: % cards moved to new images', n;
END $$;
