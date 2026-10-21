-- Batch 25: replace 24 older History images from the small-image audit (drawing group 4, Delhi
-- Sultanate to Vijayanagara; see capsule_graphics/README.md "Batch 25") with 21 new diagrams and one
-- reuse of batch 20's Dara Shikoh translations diagram. Each card on an old image is matched to the row
-- naming its old file and listing its title (optionally with "[topic]"). Aborts without changing
-- anything unless every target file is in storage, every card matches exactly one row, every row is
-- used, and every card on the old files is moved.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('razia_iltutmish_turkish_nobles_diagram.png', 'Razia Sultan', 'razia_sultan_court.png'),
    ('diwan_i_arz_army_recruitment_dagh_chehra_diagram.png', 'Diwan-i-Arz', 'diwan_i_arz.png'),
    ('tanka_jital_to_sher_shah_rupiya_coins_diagram.png', 'Coins of the Delhi Sultanate', 'sultanate_coinage.png'),
    ('tanka_jital_to_sher_shah_rupiya_coins_diagram.png', 'Rupiya', 'rupiya_coin_sher_shah.png'),
    ('sultanate_delhi_lahore_multan_towns_map.png', 'Urbanization under the Sultanate', 'sultanate_trade_commerce.png'),
    ('malik_kafur_yadava_kakatiya_pandya_campaigns_map.png', 'Malik Kafur', 'malik_kafur_deccan.png'),
    ('firoz_shah_kotla_ashokan_pillar_plan_diagram.png', 'Firoz Shah Kotla', 'firoz_shah_kotla.png'),
    ('sikandar_lodi_agra_founding_map.png', 'Founding of Agra, Sikandar Lodi', 'sikandar_lodi_agra.png'),
    ('calligraphy_geometric_ornament_arch_diagram.png', 'Calligraphy in Architecture, Geometric Ornamentation', 'islamic_geometric_calligraphy.png'),
    ('minaret_call_to_prayer_power_diagram.png', 'Minaret', 'islamic_minaret.png'),
    ('baburnama_chagatai_autobiography_diagram.png', 'Baburnama', 'baburnama_manuscript.png'),
    ('panipat_1556_hemu_bairam_khan_diagram.png', 'Hemu, Second Battle of Panipat', 'second_battle_panipat_1556.png'),
    ('akbar_1556_1605_accession_regency_timeline.png', 'Bairam Khan, Regency Period', 'bairam_khan_regent.png'),
    ('akbar_1556_1605_accession_regency_timeline.png', 'Accession of Akbar, Akbar', 'emperor_akbar_youth.png'),
    ('nur_jahan_junta_court_influence_diagram.png', 'Nur Jahan, Nur Jahan Junta', 'empress_nur_jahan.png'),
    ('mirabai_chaitanya_krishna_bhakti_comparison_diagram.png', 'Chaitanya Mahaprabhu, Mirabai', 'mirabai_devotion_krishna.png'),
    ('bahmani_economy_agriculture_trade_bidar_diagram.png', 'Economy of the Bahmani Kingdom', 'bahmani_capital_bidar.png'),
    ('bahmani_architecture_gulbarga_gawan_madarsa_diagram.png', 'Bahmani Architecture', 'bahmani_persian_architecture.png'),
    ('talikota_1565_vijayanagara_decline_flowchart.png', 'Battle of Talikota, Decline of Vijayanagara', 'battle_of_talikota_1565.png'),
    ('hazara_rama_temple_ramayana_procession_friezes_diagram.png', 'Hazara Rama Temple', 'hazara_rama_temple_carvings.png'),
    ('nayankara_king_nayaka_troops_flowchart.png', 'Nayakas, Nayankara System', 'nayankara_military_system.png'),
    ('vijayanagara_foreign_travellers_timeline.png', 'Foreign Travellers to Vijayanagara', 'vijayanagara_foreign_travellers.png'),
    ('vittala_temple_complex_plan_diagram.png', 'Vijayanagara Temple Architecture, Vittala Temple', 'vittala_temple_stone_chariot.png'),
    ('dara_shikoh_sanskrit_persian_translations_diagram.png', 'Translation Movements', 'medieval_translation_movement.png');

  SELECT string_agg(DISTINCT b.new_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM storage.objects o WHERE o.bucket_id = 'capsule_graphics' AND o.name = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 25 aborted, files missing from storage: %', bad; END IF;

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 34 THEN RAISE EXCEPTION 'batch 25 aborted, expected 34 cards on the old files, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 25 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(b.new_file || ' <- ' || b.old_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM _match m JOIN _cards c ON c.id = m.id WHERE m.new_file = b.new_file AND c.old_file = b.old_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 25 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 25 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 25: % cards moved to new images', n;
END $$;
