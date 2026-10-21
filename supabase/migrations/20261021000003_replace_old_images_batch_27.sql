-- Batch 27: replace 23 older History images from the small-image audit (drawing group 6, Modern part
-- 2, and the History IMPROVE list; see capsule_graphics/README.md "Batch 27") with 22 new diagrams.
-- Each card on an old image is matched to the row naming its old file and listing its title
-- (optionally with "[topic]"). Aborts without changing anything unless every target file is in
-- storage, every card matches exactly one row, every row is used, and every card on the old files
-- is moved.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('naoroji_drain_theory_wealth_flow_diagram.png', 'Dadabhai Naoroji, Drain Theory', 'dadabhai_naoroji.jpg'),
    ('modern_india_1757_1950_milestones_timeline.png', 'High-Yield Exam Facts, Modern History Timeline', 'modern_history_timeline.jpg'),
    ('tagore_nobel_1913_knighthood_1919_timeline.png', 'Rabindranath Tagore', 'rabindranath_tagore.jpg'),
    ('tilak_home_rule_league_1916_regions_map.png', 'Tilak''s Home Rule League', 'home_rule_movement.jpg'),
    ('lucknow_pact_1916_reunion_significance_diagram.png', 'Lucknow Pact, Significance of Revolutionary Nationalism and Home Rule', 'lucknow_pact.jpg'),
    ('savarkar_abhinav_bharat_india_house_diagram.png', 'Abhinav Bharat, Vinayak Damodar Savarkar', 'savarkar_abhinav_bharat.jpg'),
    ('sati_debate_roy_vs_dharma_sabha_diagram.png', 'Sati System', 'abolition_of_sati_reform.png'),
    ('sati_debate_roy_vs_dharma_sabha_diagram.png', 'Dharma Sabha, Radhakanta Deb', 'dharma_sabha_traditionalists.png'),
    ('theosophical_society_1875_adyar_diagram.png', 'Adyar Headquarters, Theosophical Society', 'annie_besant_theosophical_society.png'),
    ('brahmo_samaj_1866_split_devendranath_keshab_flowchart.png', 'Devendranath Tagore, Keshab Chandra Sen', 'devendranath_tagore_keshab_sen.jpg'),
    ('reformism_revivalism_impact_comparison_diagram.png', 'Impact of Reform Movements, Reformism and Revivalism', 'impact_of_reform_movements.png'),
    ('reformers_bodies_causes_19th_century_table.png', 'Early Social Reform Movement, Socio-Religious Reform Movements', 'socio_religious_reform_india.png'),
    ('vivekananda_chicago_1893_parliament_diagram.png', 'Chicago Speech of Vivekananda, Parliament of Religions', 'vivekananda_chicago_speech.png'),
    ('interim_government_1946_transfer_timeline.png', 'Interim Government [Towards Independence and Partition]', 'interim_government.png'),
    ('rin_revolt_1946_causes_spread_flowchart.png', 'Royal Indian Navy Revolt', 'royal_indian_navy_revolt.jpg'),
    ('six_darshanas_nyaya_pramanas_table.png', 'Nyaya School, Orthodox Schools of Indian Philosophy', 'orthodox_schools_philosophy.png'),
    ('nayanars_alvars_shaiva_vaishnava_comparison.png', 'Alvars, Nayanars', 'bhakti_movement_saints.png'),
    ('post_maurya_dynasties_regions_map.png', 'Post-Maurya Period', 'post_maurya_period.png'),
    ('jagir_revenue_assignment_transfer_flowchart.png', 'Jagir, Jagirdari System', 'jagirdari_system.png'),
    ('medieval_literature_persian_regional_devotional_diagram.png', 'Legacy of Medieval Literature, Medieval Indian Literature', 'medieval_literature_scholars.png'),
    ('grand_trunk_road_sarai_dak_map.png', 'Grand Trunk Road, Sarais and Postal System', 'grand_trunk_road_sarais.png'),
    ('nirguna_saguna_bhakti_comparison_diagram.png', 'Nirguna Bhakti, Saguna Bhakti', 'bhakti_saints_synthesis.png'),
    ('paika_revolt_1817_khurda_flowchart.png', 'Bakshi Jagabandhu, Paika Revolt', 'paika_revolt_odisha.png');

  SELECT string_agg(DISTINCT b.new_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM storage.objects o WHERE o.bucket_id = 'capsule_graphics' AND o.name = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 27 aborted, files missing from storage: %', bad; END IF;

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 40 THEN RAISE EXCEPTION 'batch 27 aborted, expected 40 cards on the old files, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 27 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(b.new_file || ' <- ' || b.old_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM _match m JOIN _cards c ON c.id = m.id WHERE m.new_file = b.new_file AND c.old_file = b.old_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 27 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 27 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 27: % cards moved to new images', n;
END $$;
