-- Attach batch-7 illustrations (Ancient History) to the cards each one covers, per
-- capsule_graphics/README.md. Scoped to Ancient History and to cards with no image
-- (Pataliputra and Nalanda University also exist on older cards that already have one).
-- Aborts without changing anything unless every title matches exactly one such card.
DO $$
DECLARE bad text; total int;
BEGIN
  CREATE TEMP TABLE _b7(file text, title text) ON COMMIT DROP;
  INSERT INTO _b7 VALUES
    ('harappan_sites_map.png', 'Indus Valley Civilization'),
    ('harappan_sites_map.png', 'Harappa'),
    ('harappan_sites_map.png', 'Mohenjo-Daro'),
    ('harappan_sites_map.png', 'Dholavira'),
    ('harappan_sites_map.png', 'Kalibangan'),
    ('harappan_sites_map.png', 'Rakhigarhi'),
    ('harappan_citadel_drainage_diagram.png', 'Citadel'),
    ('harappan_citadel_drainage_diagram.png', 'Drainage System of Harappan Civilization'),
    ('harappan_seals_beliefs_diagram.png', 'Harappan Script'),
    ('harappan_seals_beliefs_diagram.png', 'Pashupati Seal'),
    ('harappan_seals_beliefs_diagram.png', 'Harappan Religion'),
    ('harappan_seals_beliefs_diagram.png', 'Mother Goddess Worship'),
    ('harappan_seals_beliefs_diagram.png', 'Burial Practices in Harappan Civilization'),
    ('harappan_trade_economy_diagram.png', 'Harappan Economy'),
    ('harappan_trade_economy_diagram.png', 'Agriculture in the Indus Valley Civilization'),
    ('harappan_trade_economy_diagram.png', 'Harappan Trade'),
    ('harappan_trade_economy_diagram.png', 'Harappan Weights and Measures'),
    ('harappan_decline_theories_flowchart.png', 'Decline of the Indus Valley Civilization'),
    ('harappan_decline_theories_flowchart.png', 'Flood Theory of Harappan Decline'),
    ('prehistory_ages_timeline.png', 'Prehistory'),
    ('prehistory_ages_timeline.png', 'Protohistory'),
    ('prehistory_ages_timeline.png', 'Paleolithic Age'),
    ('prehistory_ages_timeline.png', 'Mesolithic Age'),
    ('prehistory_ages_timeline.png', 'Chalcolithic Age'),
    ('paleolithic_microlith_tools_diagram.png', 'Lower Paleolithic Age'),
    ('paleolithic_microlith_tools_diagram.png', 'Middle Paleolithic Age'),
    ('paleolithic_microlith_tools_diagram.png', 'Upper Paleolithic Age'),
    ('paleolithic_microlith_tools_diagram.png', 'Microliths'),
    ('vedic_gods_yajna_diagram.png', 'Vedic Religion'),
    ('vedic_gods_yajna_diagram.png', 'Indra'),
    ('vedic_gods_yajna_diagram.png', 'Agni'),
    ('vedic_gods_yajna_diagram.png', 'Varuna'),
    ('vedic_gods_yajna_diagram.png', 'Soma'),
    ('ashrama_stages_family_diagram.png', 'Ashram System'),
    ('ashrama_stages_family_diagram.png', 'Vedic Family System'),
    ('vedic_cattle_agriculture_women_diagram.png', 'Cattle Wealth'),
    ('vedic_cattle_agriculture_women_diagram.png', 'Agriculture in Vedic Society'),
    ('vedic_cattle_agriculture_women_diagram.png', 'Position of Women in Early Vedic Society'),
    ('mauryan_admin_revenue_diagram.png', 'Centralized Government'),
    ('mauryan_admin_revenue_diagram.png', 'Bureaucracy in the Mauryan Empire'),
    ('mauryan_admin_revenue_diagram.png', 'District Administration'),
    ('mauryan_admin_revenue_diagram.png', 'Village Administration'),
    ('mauryan_admin_revenue_diagram.png', 'Mauryan Revenue System'),
    ('mauryan_admin_revenue_diagram.png', 'Land Revenue'),
    ('mauryan_roads_pataliputra_map.png', 'Pataliputra'),
    ('mauryan_roads_pataliputra_map.png', 'Mauryan Trade'),
    ('mauryan_roads_pataliputra_map.png', 'Roads and Communication'),
    ('sangam_kingdoms_ports_map.png', 'Tamilakam'),
    ('sangam_kingdoms_ports_map.png', 'Chera Dynasty'),
    ('sangam_kingdoms_ports_map.png', 'Chola Dynasty'),
    ('sangam_kingdoms_ports_map.png', 'Pandya Dynasty'),
    ('sangam_kingdoms_ports_map.png', 'Madurai'),
    ('sangam_kingdoms_ports_map.png', 'Sangam Ports'),
    ('sangam_society_economy_diagram.png', 'Sangam Society'),
    ('sangam_society_economy_diagram.png', 'Sangam Economy'),
    ('sangam_society_economy_diagram.png', 'Tolkappiyam'),
    ('sangam_society_economy_diagram.png', 'Megalithic Culture'),
    ('shunga_kanva_succession_flowchart.png', 'Shunga Dynasty'),
    ('shunga_kanva_succession_flowchart.png', 'Pushyamitra Shunga'),
    ('shunga_kanva_succession_flowchart.png', 'Kanva Dynasty'),
    ('indo_greek_saka_satavahana_map.png', 'Menander'),
    ('indo_greek_saka_satavahana_map.png', 'Sakas'),
    ('indo_greek_saka_satavahana_map.png', 'Rudradaman I'),
    ('indo_greek_saka_satavahana_map.png', 'Gautamiputra Satakarni'),
    ('kushana_kanishka_silk_route_map.png', 'Kushana Dynasty'),
    ('kushana_kanishka_silk_route_map.png', 'Kanishka'),
    ('kushana_kanishka_silk_route_map.png', 'Mathura School of Art'),
    ('harsha_chalukya_pallava_map.png', 'Post-Gupta Period'),
    ('harsha_chalukya_pallava_map.png', 'Pushyabhuti Dynasty'),
    ('harsha_chalukya_pallava_map.png', 'Kannauj'),
    ('harsha_chalukya_pallava_map.png', 'Pulakeshin II'),
    ('harsha_chalukya_pallava_map.png', 'Aihole Inscription'),
    ('harsha_chalukya_pallava_map.png', 'Pallava Dynasty'),
    ('nagara_dravida_rock_cut_diagram.png', 'Temple Architecture in Post-Gupta India'),
    ('nagara_dravida_rock_cut_diagram.png', 'Mahabalipuram'),
    ('nagara_dravida_rock_cut_diagram.png', 'Rashtrakuta Dynasty'),
    ('tripartite_kannauj_triangle_map.png', 'Gurjara-Pratihara Dynasty'),
    ('tripartite_kannauj_triangle_map.png', 'Gopala'),
    ('tripartite_kannauj_triangle_map.png', 'Dharmapala'),
    ('tripartite_kannauj_triangle_map.png', 'Devapala'),
    ('tripartite_kannauj_triangle_map.png', 'Rashtrakutas in Northern Politics'),
    ('early_medieval_fragmentation_flowchart.png', 'Political Fragmentation in Early Medieval India'),
    ('early_medieval_fragmentation_flowchart.png', 'Feudalism in Early Medieval India'),
    ('early_medieval_fragmentation_flowchart.png', 'Temple Economy'),
    ('early_medieval_fragmentation_flowchart.png', 'Regional Cultures in Early Medieval India'),
    ('imperial_chola_expansion_map.png', 'Vijayalaya Chola'),
    ('imperial_chola_expansion_map.png', 'Rajaraja Chola I'),
    ('imperial_chola_expansion_map.png', 'Chola Trade with Southeast Asia'),
    ('chola_ur_sabha_assembly_diagram.png', 'Chola Administration'),
    ('chola_ur_sabha_assembly_diagram.png', 'Uttaramerur Inscription'),
    ('chola_ur_sabha_assembly_diagram.png', 'Ur'),
    ('ancient_learning_centres_map.png', 'Takshashila University'),
    ('ancient_learning_centres_map.png', 'Nalanda University'),
    ('ancient_learning_centres_map.png', 'Xuanzang'),
    ('ancient_learning_centres_map.png', 'Ajanta Caves'),
    ('ancient_scholars_texts_diagram.png', 'Sanskrit Language'),
    ('ancient_scholars_texts_diagram.png', 'Panini'),
    ('ancient_scholars_texts_diagram.png', 'Charaka'),
    ('ancient_scholars_texts_diagram.png', 'Sushruta'),
    ('ancient_scholars_texts_diagram.png', 'Classical Indian Culture');

  CREATE TEMP TABLE _anc ON COMMIT DROP AS
  WITH RECURSIVE a AS (
    SELECT id FROM topics WHERE name = 'Ancient History'
    UNION ALL SELECT t.id FROM topics t JOIN a ON t.parent_id = a.id
  ) SELECT id FROM a;

  SELECT string_agg(title || '=' || n, ', '), sum(n) INTO bad, total FROM (
    SELECT b.title, count(k.id) AS n FROM _b7 b
    LEFT JOIN knowledge_capsules k ON k.title = b.title
      AND k.topic_id IN (SELECT id FROM _anc) AND COALESCE(k.image_url, '') = ''
    GROUP BY b.title) x WHERE n <> 1;
  IF bad IS NOT NULL THEN
    RAISE EXCEPTION 'batch 7 aborted, titles not matching exactly one card: %', bad;
  END IF;

  UPDATE knowledge_capsules k SET image_url = b.file
  FROM _b7 b
  WHERE k.title = b.title
    AND k.topic_id IN (SELECT id FROM _anc)
    AND COALESCE(k.image_url, '') = '';
  GET DIAGNOSTICS total = ROW_COUNT;
  IF total <> 100 THEN RAISE EXCEPTION 'batch 7 aborted, expected 100 rows, got %', total; END IF;
  RAISE NOTICE 'batch 7: % cards updated', total;
END $$;
