-- Batch 12: replace 26 older Indian Polity images (remaining REPLACE images + 5 IMPROVE; see
-- capsule_graphics/README.md "Batch 12") with 25 new diagrams. Cards are matched by old file +
-- title (optionally "[topic]"); three cards that share a title and topic with another card are
-- pinned by id (README "Batch 12 migration notes"). Aborts without changing anything unless
-- every card on the old images matches exactly once, every row is used, and all 3 ids are found.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _rows(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _rows VALUES
    ('supreme_court_jurisdictions_129_143_diagram.png', 'Original Jurisdiction, Appellate Jurisdiction, Writ Jurisdiction [Supreme Court & High Court], Advisory Jurisdiction', 'chief_justice_bench.png'),
    ('supreme_court_cji_role_diagram.png', 'Chief Justice of India, Composition of the Supreme Court', 'chief_justice_bench.png'),
    ('supreme_court_cji_role_diagram.png', 'Supreme Court of India, Guardian of the Constitution, Significance of the Supreme Court', 'supreme_court_india_building.png'),
    ('supreme_court_cji_role_diagram.png', 'Independent Judiciary', 'supreme_court_india.png'),
    ('speaker_election_removal_powers_diagram.png', 'Speaker of Lok Sabha, Election of the Speaker, Removal of the Speaker, Powers of the Speaker, Speaker and Money Bills', 'speaker_lok_sabha.png'),
    ('presiding_officers_two_houses_diagram.png', 'Parliamentary Officers, Deputy Speaker of Lok Sabha, Panel of Chairpersons', 'speaker_lok_sabha.png'),
    ('presiding_officers_two_houses_diagram.png', 'Chairman of Rajya Sabha, Deputy Chairman of Rajya Sabha', 'chairman_rajya_sabha.png'),
    ('vice_president_63_64_election_removal_diagram.png', 'Vice-President of India, Election of the Vice-President, Removal of the Vice-President, Chairman of the Rajya Sabha', 'vice_president_rajya_sabha.png'),
    ('fundamental_duties_origin_timeline.png', 'Swaran Singh Committee, 42nd Constitutional Amendment Act, Source of Fundamental Duties, Number of Fundamental Duties, Constitutional Basis of Fundamental Duties', 'fundamental_duties_swaran_singh.png'),
    ('rights_duties_nature_diagram.png', 'Nature of Fundamental Duties, Relationship Between Rights and Duties, Significance of Fundamental Duties', 'fundamental_duties_swaran_singh.png'),
    ('fundamental_duties_a_to_f_chart.png', 'Duty to Abide by the Constitution, Duty to Cherish Freedom Struggle Ideals, Duty to Protect Sovereignty and Integrity, Duty to Defend the Country', 'fundamental_duty_ideals.png'),
    ('fundamental_duties_a_to_f_chart.png', 'Duty to Promote Harmony, Duty to Preserve Composite Culture', 'fundamental_duty_environment.png'),
    ('fundamental_duties_g_to_k_chart.png', 'Duty to Protect the Environment, Duty to Develop Scientific Temper, Duty to Safeguard Public Property, Duty to Strive for Excellence, Duty to Provide Education to Children', 'fundamental_duty_environment.png'),
    ('citizenship_act_1955_modes_diagram.png', 'Article 11, Citizenship Act, 1955, Citizenship by Birth, Citizenship by Descent, Citizenship by Registration, Citizenship by Naturalization, Citizenship by Incorporation of Territory', 'citizenship_act_1955.png'),
    ('state_bills_money_budget_flowchart.png', 'Legislative Procedure in States, Ordinary Bills in State Legislature, Money Bills in State Legislature, State Budget Process', 'state_legislature_process.png'),
    ('federalism_councils_263_zonal_diagram.png', 'Cooperative Federalism, Competitive Federalism, Inter-State Council, Zonal Councils', 'inter_state_council_meeting.png'),
    ('article_1_union_of_states_diagram.png', 'Article 1, Meaning of Union of States, Union and Its Territory', 'article_1_union_of_states.png'),
    ('princely_states_integration_diagram.png', 'Integration of Princely States [Union and Territory], Integration of Princely States [Post-Independence Integration and Constitution]', 'integration_princely_states.png'),
    ('pesa_dpc_mpc_planning_diagram.png', 'PESA Act, 1996, District Planning Committee, Metropolitan Planning Committee', 'pesa_act_tribal.png'),
    ('article_32_remedies_writs_diagram.png', 'Article 32, Heart and Soul of the Constitution, Right to Constitutional Remedies', 'article_32_heart_soul.png'),
    ('article_32_remedies_writs_diagram.png', 'Writ Jurisdiction [Fundamental Rights]', 'chief_justice_bench.png'),
    ('financial_emergency_art360_diagram.png', 'Financial Emergency, Effects of Financial Emergency', 'financial_emergency_vault.png'),
    ('article_17_pcr_act_1955_diagram.png', 'Article 17, Protection of Civil Rights Act, 1955', 'article_17_abolition_untouchability.png'),
    ('article_40_gandhian_principles_diagram.png', 'Article 40, Gandhian Principles', 'article_40_village_panchayats.png'),
    ('kesavananda_1973_basic_structure_diagram.png', 'Kesavananda Bharati Case, Preamble and Constitutional Status', 'kesavananda_bharati_case.png'),
    ('universal_adult_franchise_diagram.png', 'Universal Adult Franchise', 'universal_adult_franchise.png'),
    ('special_courts_lok_adalat_diagram.png', 'Lok Adalats, Family Courts, Fast Track Courts, Gram Nyayalayas', 'lok_adalat_session.png'),
    ('subordinate_courts_233_237_diagram.png', 'Control of High Courts, District Court, Significance of Subordinate Judiciary, Structure of Subordinate Courts, Subordinate Judiciary', 'district_court_building.png'),
    ('rajya_sabha_250_permanent_diagram.png', 'Rajya Sabha, Maximum Strength of Rajya Sabha, Election of Rajya Sabha Members, Nominated Members of Rajya Sabha, Permanent House, Tenure of Rajya Sabha Members', 'rajya_sabha_council_states.png'),
    ('lok_sabha_550_552_tenure_diagram.png', 'Lok Sabha, Composition of Lok Sabha, Maximum Strength of Lok Sabha, Tenure of Lok Sabha, Dissolution of Lok Sabha', 'lok_sabha_house_people.png');

  CREATE TEMP TABLE _ids(id uuid, new_file text, old_file text) ON COMMIT DROP;
  INSERT INTO _ids VALUES
    ('94442a42-4538-4e47-9c74-b9d5771a58d5', 'supreme_court_jurisdictions_129_143_diagram.png', 'high_court_building.png'),
    ('3096361b-340b-496e-9b3c-96d2189ea994', 'supreme_court_cji_role_diagram.png', 'district_court_building.png'),
    ('7de704eb-a085-4163-b5bc-46a648b015fb', 'subordinate_courts_233_237_diagram.png', 'district_court_building.png');

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT old_file FROM _rows UNION SELECT old_file FROM _ids);
  SELECT count(*) INTO expected FROM _cards;

  SELECT count(*) INTO n FROM _ids i JOIN _cards c ON c.id = i.id AND c.old_file = i.old_file;
  IF n <> 3 THEN RAISE EXCEPTION 'batch 12 aborted, only % of 3 pinned cards found on their old images', n; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, b.new_file FROM _cards c JOIN _rows b ON b.old_file = c.old_file
   AND c.id NOT IN (SELECT id FROM _ids)
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0)
  UNION ALL
  SELECT i.id, i.new_file FROM _ids i;

  SELECT string_agg(c.title || ' [' || c.topic || '] on ' || c.old_file, '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 12 aborted, cards not matching exactly once: %', bad; END IF;

  SELECT string_agg(new_file, ', ') INTO bad FROM _rows b WHERE NOT EXISTS (SELECT 1 FROM _match m WHERE m.new_file = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 12 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 12 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 12: % cards moved to new images', n;
END $$;
