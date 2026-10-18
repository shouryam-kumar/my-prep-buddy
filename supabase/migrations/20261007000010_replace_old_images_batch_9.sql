-- Batch 9: REPLACE 12 older shared images that showed foreign institutions or factual
-- errors (see capsule_graphics/README.md, "Replacement audit") with 28 new diagrams.
-- Each card still on one of the old images is matched to the row naming its old file and
-- listing its title (optionally with "[topic]"). Aborts without changing anything unless
-- every such card matches exactly one row, every row is used, and no card is left behind.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('bill_stages_lok_rajya_flowchart.png', 'Legislative Procedure, Bill, First Reading, Second Reading, Committee Stage, Third Reading, Passage in the Other House', 'parliamentary_bill_debate.png'),
    ('bill_types_four_kinds_diagram.png', 'Types of Bills, Ordinary Bill, Financial Bill, Constitutional Amendment Bill', 'parliamentary_bill_debate.png'),
    ('money_bill_procedure_flowchart.png', 'Money Bill, Article 110, Special Procedure for Money Bills', 'parliamentary_bill_debate.png'),
    ('three_emergencies_articles_chart.png', 'Emergency Provisions, Constitutional Basis of Emergencies, Types of Emergencies, Significance of Emergency Provisions', 'national_emergency_proclamation.png'),
    ('national_emergency_352_flowchart.png', 'National Emergency, Grounds for National Emergency, Armed Rebellion, Parliamentary Approval of National Emergency, Duration of National Emergency, 44th Constitutional Amendment and Emergencies', 'national_emergency_proclamation.png'),
    ('emergency_effects_358_359_diagram.png', 'Effects on Centre–State Relations, Effect on Fundamental Rights, Article 358, Article 359', 'national_emergency_proclamation.png'),
    ('minister_categories_pyramid_diagram.png', 'Categories of Ministers, Cabinet Ministers, Ministers of State, Deputy Ministers, Powers Regarding Council of Ministers, Cabinet Leadership', 'council_of_ministers_cabinet.png'),
    ('articles_74_75_responsibility_diagram.png', 'Council of Ministers, Constitutional Basis of the Council of Ministers, Collective Responsibility, Individual Responsibility, Oath of Office and Secrecy', 'council_of_ministers_cabinet.png'),
    ('parliamentary_committees_tree_diagram.png', 'Parliamentary Committees, Types of Parliamentary Committees, Standing Committees, Ad Hoc Committees, Department-Related Standing Committees, Committee System and Accountability, Significance of Parliamentary Committees', 'parliamentary_committee_meeting.png'),
    ('financial_committees_pac_estimates_copu.png', 'Public Accounts Committee (PAC), Estimates Committee, Committee on Public Undertakings', 'parliamentary_committee_meeting.png'),
    ('subordinate_courts_civil_criminal_hierarchy.png', 'Civil Courts, Hierarchy of Civil Courts, Criminal Courts, Sessions Court, Chief Judicial Magistrate, Judicial Magistrates', 'district_judge_courtroom.png'),
    ('district_judge_art233_art50_diagram.png', 'District Judge, Appointment of District Judges, Qualifications for District Judge, Separation of Judiciary from Executive', 'district_judge_courtroom.png'),
    ('high_court_judges_lifecycle_diagram.png', 'Appointment of High Court Judges, Qualifications of High Court Judges, Tenure of High Court Judges, Removal of High Court Judges, Independence of High Courts', 'high_court_judge.png'),
    ('high_court_jurisdiction_227_diagram.png', 'Original Jurisdiction of High Courts, Appellate Jurisdiction of High Courts, Supervisory Jurisdiction, Control Over Subordinate Courts', 'high_court_judge.png'),
    ('high_court_composition_transfer_diagram.png', 'Composition of a High Court, Transfer of High Court Judges, Acting Chief Justice', 'high_court_judge.png'),
    ('attorney_general_cag_officers_diagram.png', 'Attorney General of India [Constitutional & Non-Constitutional Bodies], Attorney General of India [Prime Minister & Council of Ministers], Comptroller and Auditor General', 'anti_corruption_ombudsman.png'),
    ('commissions_constitutional_statutory_table.png', 'National Commission for Scheduled Castes, National Commission for Scheduled Tribes, National Commission for Backward Classes, National Commission for Minorities, National Human Rights Commission, Central Information Commission, Lokpal and Lokayuktas', 'anti_corruption_ombudsman.png'),
    ('pm_appointment_term_diagram.png', 'Prime Minister of India, Appointment of the Prime Minister, Qualifications of the Prime Minister, Term of Office [Prime Minister & Council of Ministers], Term of Office [President & Vice President]', 'prime_minister_head_government.png'),
    ('pm_relations_article_78_diagram.png', 'Constitutional Position of the Prime Minister, Prime Minister as Head of Government, Prime Minister and the President, Prime Minister and Parliament, Significance of the Prime Minister', 'prime_minister_head_government.png'),
    ('constitution_sources_lists_federal_diagram.png', 'Canada as a Source, Australia as a Source, Residuary Powers [Sources of Indian Constitution], Residuary Powers [Federal System], Concurrent List [Sources of Indian Constitution], Concurrent List [Federal System]', 'global_sources_constitution.png'),
    ('constitution_sources_dpsp_duties_diagram.png', 'Ireland as a Source, USSR as a Source, Directive Principles of State Policy [Sources of Indian Constitution], Directive Principles of State Policy [DPSP & Fundamental Duties], Directive Principles of State Policy [Salient Features of the Constitution], Fundamental Duties [Sources of Indian Constitution], Fundamental Duties [DPSP & Fundamental Duties], Fundamental Duties [Salient Features of the Constitution]', 'global_sources_constitution.png'),
    ('constitution_sources_summary_table.png', 'Sources of the Indian Constitution, Summary of Constitutional Sources, Drawn from Multiple Sources, Germany as a Source, France as a Source, South Africa as a Source, Japan as a Source', 'global_sources_constitution.png'),
    ('company_acts_timeline_1773_1853.png', 'Constitutional Development under British Rule, Charter Act, 1813, Charter Act, 1833, First Governor-General of India, Charter Act, 1853', 'regulating_act_1773.png'),
    ('regulating_pitts_act_dual_control_diagram.png', 'Regulating Act, 1773, Governor-General of Bengal, Supreme Court at Calcutta, Pitt''s India Act, 1784, Dual System of Control', 'regulating_act_1773.png'),
    ('article_20_criminal_protections_diagram.png', 'Article 20, Ex Post Facto Laws, Double Jeopardy, Self-Incrimination', 'article_21_life_liberty.png'),
    ('articles_21_22_liberty_diagram.png', 'Article 21, Procedure Established by Law, Maneka Gandhi Case, Article 22, Preventive Detention', 'article_21_life_liberty.png'),
    ('constitutional_statutory_executive_bodies_table.png', 'Classification of Government Bodies, NITI Aayog', 'classification_gov_bodies.png'),
    ('constitutional_bodies_articles_sheet.png', 'Finance Commission [Constitutional & Non-Constitutional Bodies], Finance Commission [Federal System], Union Public Service Commission, State Public Service Commission, Goods and Services Tax Council', 'classification_gov_bodies.png');

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 9 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(new_file, ', ') INTO bad FROM _b9 b WHERE NOT EXISTS (SELECT 1 FROM _match m WHERE m.new_file = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 9 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 9 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 9: % cards moved to new images', n;
END $$;
