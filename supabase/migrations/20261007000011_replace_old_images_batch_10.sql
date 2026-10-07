-- Batch 10: replace the last 11 flagged older shared images (6 outdated/placeholder, 5 generic;
-- see capsule_graphics/README.md, "Replacement audit") with 22 new diagrams.
-- Each card still on one of the old images is matched to the row naming its old file and
-- listing its title (optionally with "[topic]"). Aborts without changing anything unless
-- every such card matches exactly one row, every row is used, and no card is left behind.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('president_qualify_oath_removal_diagram.png', 'President of India, Constitutional Position of the President, Qualifications for President, Oath of Office, Impeachment of the President, Vacancy in Office', 'rashtrapati_bhavan_president.png'),
    ('president_powers_four_wheel_diagram.png', 'Executive Powers of the President, Legislative Powers of the President, Financial Powers of the President, Emergency Powers', 'rashtrapati_bhavan_president.png'),
    ('president_pardon_ordinance_72_123_diagram.png', 'Judicial Powers of the President, Pardoning Power, Ordinance-Making Power', 'rashtrapati_bhavan_president.png'),
    ('parliament_composition_art79_diagram.png', 'Parliament of India, Composition of Parliament, Bicameral Legislature, Significance of Parliament', 'parliament_of_india.png'),
    ('mp_membership_quorum_sessions_diagram.png', 'Qualifications for Membership of Parliament, Disqualifications for Membership, Privileges of Members of Parliament, Quorum, Sessions of Parliament', 'parliament_of_india.png'),
    ('governor_appointment_term_diagram.png', 'Governor, Appointment of Governor, Qualifications of Governor, Conditions of Office of Governor, Term of Governor', 'governor_state_executive.png'),
    ('governor_powers_art213_diagram.png', 'Executive Powers of Governor, Legislative Powers of Governor, Financial Powers of Governor, Judicial Powers of Governor, Ordinance Making Power of Governor, Discretionary Powers of Governor', 'governor_state_executive.png'),
    ('vidhan_sabha_parishad_comparison_diagram.png', 'State Legislature, Legislative Assembly, Legislative Council, Legislative Assembly vs Legislative Council, Composition of Legislative Assembly, Composition of Legislative Council, Creation and Abolition of Legislative Council', 'state_legislative_assembly.png'),
    ('state_speaker_chairman_diagram.png', 'Presiding Officers, Speaker of Legislative Assembly, Chairman of Legislative Council, Qualifications of Members', 'state_legislative_assembly.png'),
    ('three_funds_266_267_diagram.png', 'Consolidated Fund of India, Contingency Fund of India, Public Account of India, Difference Between Consolidated Fund and Public Account', 'union_budget_briefcase.png'),
    ('budget_expenditure_cut_motions_diagram.png', 'Union Budget, Annual Financial Statement, Charged Expenditure, Voted Expenditure, Cut Motion, Types of Cut Motions', 'union_budget_briefcase.png'),
    ('federal_unitary_features_columns_diagram.png', 'Federal System of India, Features of Indian Federalism, Unitary Features of the Constitution, Significance of Indian Federalism', 'indian_federalism_structure.png'),
    ('centre_state_admin_financial_diagram.png', 'Administrative Relations, Directions by the Union, Financial Relations, Grants-in-Aid, Centre–State Relations During Emergencies', 'indian_federalism_structure.png'),
    ('atmosphere_gases_composition_chart.png', 'Atmosphere, Composition of Atmosphere, Nitrogen in Atmosphere, Oxygen in Atmosphere, Carbon Dioxide and Greenhouse Gases', 'atmosphere_composition.png'),
    ('atmosphere_layers_temperature_profile.png', 'Order of Atmospheric Layers, Troposphere, Stratosphere, Mesosphere, Ozone Layer, Tropopause, Stratopause and Mesopause', 'atmosphere_composition.png'),
    ('upper_atmosphere_ionosphere_diagram.png', 'Thermosphere, Exosphere, Ionosphere', 'atmosphere_composition.png'),
    ('panchayat_tiers_roles_diagram.png', 'Panchayati Raj System, Three-Tier Panchayati Raj Structure, Zila Parishad, Panchayat Samiti, Gram Panchayat, Gram Sabha', 'gram_sabha_meeting.png'),
    ('local_govt_73rd_sec_sfc_diagram.png', 'Local Self Government, Democratic Decentralization, 73rd Constitutional Amendment, State Election Commission, State Finance Commission', 'gram_sabha_meeting.png'),
    ('five_writs_meanings_chart.png', 'Habeas Corpus, Mandamus, Prohibition, Certiorari, Quo Warranto', 'writs_habeas_corpus.png'),
    ('article_19_six_freedoms_chart.png', 'Right to Freedom, Article 19, Freedom of Speech and Expression, Freedom of Assembly, Freedom of Association, Freedom of Movement, Freedom of Residence, Freedom of Profession, Reasonable Restrictions, Significance of the Right to Freedom', 'right_to_freedom.png'),
    ('sc_judges_appointment_removal_diagram.png', 'Appointment of Judges, Collegium System, Qualifications of Supreme Court Judges, Tenure of Judges, Removal of Judges', 'judicial_independence_scales.png'),
    ('judicial_independence_pil_activism_diagram.png', 'Independence of Judiciary, Judicial Independence Safeguards, Judicial Activism, Public Interest Litigation (PIL)', 'judicial_independence_scales.png');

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
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 10 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(new_file, ', ') INTO bad FROM _b9 b WHERE NOT EXISTS (SELECT 1 FROM _match m WHERE m.new_file = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 10 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 10 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 10: % cards moved to new images', n;
END $$;
