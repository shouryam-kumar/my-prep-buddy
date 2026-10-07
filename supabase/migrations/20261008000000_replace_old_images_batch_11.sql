-- Batch 11: replace 22 older Indian Polity images (wrong facts, foreign imagery, garbled text,
-- mis-assigned cards; see capsule_graphics/README.md "Polity audit, batch 11") with 25 new diagrams.
-- Each card still on one of the old images is matched to the row naming its old file and
-- listing its title (optionally with "[topic]"). Aborts without changing anything unless
-- every such card matches exactly one row, every row is used, and no card is left behind.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('uk_source_parliament_rule_of_law_diagram.png', 'United Kingdom as a Source, Parliamentary System [Salient Features of the Constitution], Parliamentary System [Sources of Indian Constitution], Rule of Law [Fundamental Rights], Rule of Law [Sources of Indian Constitution]', 'british_influence_polity.png'),
    ('articles_23_24_exploitation_diagram.png', 'Right Against Exploitation, Article 23, Article 24, Begar, Human Trafficking', 'right_against_exploitation.png'),
    ('articles_25_28_religion_diagram.png', 'Freedom of Religion, Article 25, Article 26, Article 27, Article 28', 'freedom_of_religion.png'),
    ('articles_29_30_minority_rights_diagram.png', 'Cultural and Educational Rights, Article 29, Article 30', 'freedom_of_religion.png'),
    ('statutory_bodies_laws_years_table.png', 'Central Vigilance Commission, Central Bureau of Investigation, Competition Commission of India, National Commission for Women, National Commission for Protection of Child Rights, National Green Tribunal, Special Officer for Linguistic Minorities', 'statutory_bodies_commissions.png'),
    ('src_1953_act_1956_timeline.png', 'States Reorganisation Commission, States Reorganisation Act 1956, Linguistic Reorganization of States', 'states_reorganisation_commission.png'),
    ('preamble_authority_nature_goals_diagram.png', '"We, the People of India", Preamble of the Constitution', 'preamble_constitution_india.png'),
    ('sovereignty_review_balance_diagram.png', 'Parliamentary Sovereignty and Judicial Supremacy', 'parliamentary_system_india.png'),
    ('sovereignty_review_balance_diagram.png', 'Judicial Review [Salient Features of the Constitution], Judicial Review [Supreme Court & High Court]', 'american_influence_polity.png'),
    ('upsc_jspsc_315_323_diagram.png', 'Union Public Service Commission (UPSC), Composition of UPSC, Functions of UPSC, Joint State Public Service Commission', 'union_public_service_commission.png'),
    ('finance_commission_composition_functions_diagram.png', 'Composition of Finance Commission, Functions of Finance Commission', 'union_public_service_commission.png'),
    ('attorney_advocate_general_76_165_diagram.png', 'Special Rights of Attorney General, Advocate General of State', 'union_public_service_commission.png'),
    ('attorney_advocate_general_76_165_diagram.png', 'Advocate General [Constitutional & Non-Constitutional Bodies], Advocate General [State Executive], Appointment of Advocate General', 'advocate_general_state.png'),
    ('goi_acts_1935_1947_diagram.png', 'Government of India Act, 1935, Federal Court of India, Indian Independence Act, 1947, Provincial Autonomy [Important Acts], Provincial Autonomy [Gandhian Era]', 'gov_india_act_1935.png'),
    ('lok_sabha_motions_compared_diagram.png', 'No Confidence Motion, Censure Motion, Adjournment Motion, Privilege Motion', 'motion_of_no_confidence.png'),
    ('joint_sitting_art108_flowchart.png', 'Joint Sitting of Parliament, Conditions for Joint Sitting', 'parliament_joint_sitting.png'),
    ('president_veto_types_diagram.png', 'Veto Powers of the President, President''s Assent, Absolute Veto, Suspensive Veto, Pocket Veto', 'president_signing_bill.png'),
    ('urban_local_bodies_74th_diagram.png', '74th Constitutional Amendment, Municipalities, Types of Urban Local Bodies, Importance of Local Self Government', 'municipal_corporation_building.png'),
    ('election_commission_art324_diagram.png', 'Election Commission of India, Chief Election Commissioner', 'election_commission_ballot.png'),
    ('election_commission_art324_diagram.png', 'Composition of Election Commission, Functions of the Election Commission', 'election_commission.png'),
    ('constitutional_bodies_safeguards_diagram.png', 'Constitutional Bodies, Importance of Constitutional Bodies, Independence of Constitutional Bodies', 'election_commission.png'),
    ('cag_art148_audit_flow_diagram.png', 'Comptroller and Auditor General (CAG), Appointment of CAG, Functions of CAG', 'cag_india.png'),
    ('planning_commission_niti_ndc_diagram.png', 'Planning Commission, Objectives of NITI Aayog, National Development Council, Non-Constitutional Bodies', 'niti_aayog_illustration.png'),
    ('high_courts_214_215_basics_diagram.png', 'High Courts in India, Constitutional Basis of High Courts, One High Court for Each State, Common High Court, Court of Record, Significance of High Courts', 'high_court_building.png'),
    ('usa_source_rights_review_diagram.png', 'United States as a Source, Fundamental Rights [Sources of Indian Constitution], Judicial Review [Sources of Indian Constitution]', 'american_influence_polity.png'),
    ('fundamental_rights_six_groups_diagram.png', 'Fundamental Rights [Fundamental Rights], Fundamental Rights [Salient Features of the Constitution]', 'american_influence_polity.png'),
    ('fundamental_rights_six_groups_diagram.png', 'Remaining Fundamental Rights', 'right_against_exploitation.png'),
    ('british_acts_1858_1919_timeline.png', 'Government of India Act, 1858, Secretary of State for India, Indian Councils Act, 1861, Indian Councils Act, 1892, Indian Councils Act, 1909, Government of India Act, 1919', 'gov_india_act_1858.png'),
    ('article_226_vs_32_writs_diagram.png', 'Article 226, Writ Jurisdiction of High Courts', 'writ_jurisdiction_document.png');

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9)
    -- The Supreme Court "Court of Record" card stays on its old image until batch 12; the new
    -- High Court diagram covers only the High Court card of the same title.
    AND k.id <> '94442a42-4538-4e47-9c74-b9d5771a58d5';
  SELECT count(*) INTO expected FROM _cards;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 11 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(new_file, ', ') INTO bad FROM _b9 b WHERE NOT EXISTS (SELECT 1 FROM _match m WHERE m.new_file = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 11 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 11 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 11: % cards moved to new images', n;
END $$;
