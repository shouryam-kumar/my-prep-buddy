-- Batch 24: replace 19 older History images from the small-image audit (drawing group 3, Gupta to
-- the Turkish invasions; see capsule_graphics/README.md "Batch 24") with 15 new diagrams and one reuse
-- of batch 19's Mamluk diagram. Each card on an old image is matched to the row naming its old file
-- and listing its title (optionally with "[topic]"). Aborts without changing anything unless every
-- target file is in storage, every card matches exactly one row, every row is used, and every card
-- on the old files is moved.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('aryabhata_varahamihira_astronomy_diagram.png', 'Aryabhata', 'aryabhata_astronomer.png'),
    ('aryabhata_varahamihira_astronomy_diagram.png', 'Astronomy in Ancient India, Varahamihira', 'ancient_astronomy.png'),
    ('gupta_gold_coins_evidence_diagram.png', 'Gupta Coins', 'gupta_coins.png'),
    ('kalidasa_dramas_poems_works_diagram.png', 'Kalidasa', 'kalidasa_poet.png'),
    ('samudragupta_campaigns_prayag_prashasti_diagram.png', 'Samudragupta', 'samudragupta_military.png'),
    ('gurukul_to_universities_education_diagram.png', 'Ancient Indian Education', 'ancient_indian_education.png'),
    ('zero_place_value_decimal_spread_diagram.png', 'Indian Numeral System, Zero', 'indian_numeral_system.png'),
    ('ancient_india_land_sea_trade_routes_map.png', 'Ancient Indian Trade Networks', 'indian_ocean_trade_network.png'),
    ('harsha_kannauj_xuanzang_diagram.png', 'Harshavardhana', 'harshavardhana.png'),
    ('chalukya_badami_kalyani_capitals_map.png', 'Chalukya Dynasty', 'chalukya_badami.png'),
    ('kailasa_rock_cut_vs_shore_temple_structural_diagram.png', 'Kailasa Temple', 'kailasa_temple.png'),
    ('kailasa_rock_cut_vs_shore_temple_structural_diagram.png', 'Shore Temple', 'shore_temple_pallava.png'),
    ('mihira_bhoja_pratihara_adivaraha_diagram.png', 'Mihira Bhoja', 'mihira_bhoja_pratihara.png'),
    ('rajendra_chola_ganga_srivijaya_campaigns_map.png', 'Chola Navy', 'chola_navy.png'),
    ('rajendra_chola_ganga_srivijaya_campaigns_map.png', 'Gangaikondacholapuram, Rajendra Chola I', 'rajendra_chola.png'),
    ('chachnama_sindh_arab_administration_diagram.png', 'Arab Administration in Sindh, Chachnama', 'chachnama_manuscript.png'),
    ('al_biruni_kitab_ul_hind_scholar_diagram.png', 'Al-Biruni, Kitab-ul-Hind', 'al_biruni_kitab_ul_hind.png'),
    ('ghori_to_aibak_1206_sultanate_flowchart.png', 'Establishment of Turkish Rule in India', 'delhi_sultanate_transition.png'),
    ('ghori_to_aibak_1206_sultanate_flowchart.png', 'Qutb-ud-din Aibak', 'qutub_minar_construction.png'),
    ('mamluk_aibak_iltutmish_lahore_delhi_diagram.png', 'Transition to Delhi Sultanate', 'delhi_sultanate_transition.png');

  SELECT string_agg(DISTINCT b.new_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM storage.objects o WHERE o.bucket_id = 'capsule_graphics' AND o.name = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 24 aborted, files missing from storage: %', bad; END IF;

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 25 THEN RAISE EXCEPTION 'batch 24 aborted, expected 25 cards on the old files, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 24 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(b.new_file || ' <- ' || b.old_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM _match m JOIN _cards c ON c.id = m.id WHERE m.new_file = b.new_file AND c.old_file = b.old_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 24 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 24 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 24: % cards moved to new images', n;
END $$;
