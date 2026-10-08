-- Batch 15: replace 38 wrong-topic older Indian Economy images (Five Year Plans, Poverty & MPI, BoP,
-- External Sector, International Institutions, Economic Reforms, Banking, Monetary Policy Tools) with 25 new diagrams.
-- Each card still on one of the old images is matched to the row naming its old file and
-- listing its title (optionally with "[topic]"). Aborts without changing anything unless
-- every such card matches exactly one row, every row is used, and no card is left behind.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('five_year_plans_1951_1969_timeline.png', 'First Five Year Plan (1951–56)', 'eco_b26_c1.png'),
    ('five_year_plans_1951_1969_timeline.png', 'Second Five Year Plan (1956–61)', 'eco_b26_c2.png'),
    ('five_year_plans_1951_1969_timeline.png', 'Mahalanobis Model', 'eco_b26_c3.png'),
    ('five_year_plans_1951_1969_timeline.png', 'Third Five Year Plan (1961–66)', 'eco_b26_c4.png'),
    ('five_year_plans_1951_1969_timeline.png', 'Five Year Plan, Plan Holiday (1966–69)', 'eco_b26_c5.png'),
    ('five_year_plans_1969_2017_timeline.png', 'Fourth Five Year Plan (1969–74)', 'eco_b26_c1.png'),
    ('five_year_plans_1969_2017_timeline.png', 'Fifth Five Year Plan (1974–79)', 'eco_b26_c2.png'),
    ('five_year_plans_1969_2017_timeline.png', 'Rolling Plan', 'eco_b26_c3.png'),
    ('five_year_plans_1969_2017_timeline.png', 'Eighth Five Year Plan (1992–97)', 'eco_b26_c4.png'),
    ('five_year_plans_1969_2017_timeline.png', 'Twelfth Five Year Plan (2012–17)', 'eco_b26_c5.png'),
    ('planning_commission_1950_objectives_diagram.png', 'Economic Planning', 'eco_b26_c1.png'),
    ('planning_commission_1950_objectives_diagram.png', 'Need for Economic Planning', 'eco_b26_c2.png'),
    ('planning_commission_1950_objectives_diagram.png', 'Planning Commission [Five Year Plans, Planning Commission & NITI Aayog]', 'eco_b26_c3.png'),
    ('planning_commission_1950_objectives_diagram.png', 'Objectives of Planning Commission', 'eco_b26_c4.png'),
    ('niti_aayog_federalism_diagram.png', 'NITI Aayog [Five Year Plans, Planning Commission & NITI Aayog]', 'eco_b26_c1.png'),
    ('niti_aayog_federalism_diagram.png', 'Objectives of NITI Aayog [Five Year Plans, Planning Commission & NITI Aayog]', 'eco_b26_c2.png'),
    ('niti_aayog_federalism_diagram.png', 'Cooperative Federalism [Five Year Plans, Planning Commission & NITI Aayog]', 'eco_b26_c3.png'),
    ('niti_aayog_federalism_diagram.png', 'Competitive Federalism [Five Year Plans, Planning Commission & NITI Aayog]', 'eco_b26_c4.png'),
    ('niti_aayog_federalism_diagram.png', 'Governing Council of NITI Aayog', 'eco_b26_c5.png'),
    ('industrial_policy_1948_1956_mixed_economy_diagram.png', 'Industrial Policy Resolution, 1948', 'eco_b26_c1.png'),
    ('industrial_policy_1948_1956_mixed_economy_diagram.png', 'Industrial Policy Resolution, 1956', 'eco_b26_c2.png'),
    ('industrial_policy_1948_1956_mixed_economy_diagram.png', 'Mixed Economy [Five Year Plans, Planning Commission & NITI Aayog]', 'eco_b26_c3.png'),
    ('poverty_line_hcr_poverty_gap_chart.png', 'Poverty', 'eco_b23_c1.png'),
    ('poverty_line_hcr_poverty_gap_chart.png', 'Absolute Poverty, Head Count Ratio (HCR)', 'eco_b23_c2.png'),
    ('poverty_line_hcr_poverty_gap_chart.png', 'Relative Poverty, Poverty Gap', 'eco_b23_c3.png'),
    ('poverty_line_hcr_poverty_gap_chart.png', 'Poverty Line', 'eco_b23_c4.png'),
    ('poverty_line_hcr_poverty_gap_chart.png', 'Poverty Estimation', 'eco_b23_c5.png'),
    ('poverty_estimation_committees_timeline.png', 'National Planning Committee (1938), Rangarajan Committee (2012)', 'eco_b23_c1.png'),
    ('poverty_estimation_committees_timeline.png', 'Bombay Plan (1944)', 'eco_b23_c2.png'),
    ('poverty_estimation_committees_timeline.png', 'Alagh Committee (1979)', 'eco_b23_c3.png'),
    ('poverty_estimation_committees_timeline.png', 'Lakdawala Committee (1993)', 'eco_b23_c4.png'),
    ('poverty_estimation_committees_timeline.png', 'Tendulkar Committee (2005)', 'eco_b23_c5.png'),
    ('mpi_three_dimensions_indicators_diagram.png', 'Health Indicators in MPI', 'eco_b23_c1.png'),
    ('mpi_three_dimensions_indicators_diagram.png', 'Education Indicators in MPI', 'eco_b23_c2.png'),
    ('mpi_three_dimensions_indicators_diagram.png', 'Standard of Living Indicators in MPI', 'eco_b23_c3.png'),
    ('mpi_three_dimensions_indicators_diagram.png', 'Multidimensional Poverty Index (MPI), NITI Aayog National MPI', 'eco_b23_c4.png'),
    ('mpi_three_dimensions_indicators_diagram.png', 'Dimensions of MPI, Importance of MPI', 'eco_b23_c5.png'),
    ('bop_current_capital_account_diagram.png', 'Balance of Payments (BoP) [External Sector], Capital Account [External Sector]', 'eco_b21_c2.png'),
    ('bop_current_capital_account_diagram.png', 'Components of BoP [External Sector]', 'eco_b21_c3.png'),
    ('bop_current_capital_account_diagram.png', 'Current Account [External Sector]', 'eco_b21_c4.png'),
    ('bop_current_capital_account_diagram.png', 'Components of Current Account', 'eco_b21_c5.png'),
    ('bop_current_capital_account_diagram.png', 'Balance of Payments (BoP) [Balance of Payments (BoP)], Unilateral Transfers', 'eco_b24_c1.png'),
    ('bop_current_capital_account_diagram.png', 'Components of BoP [Balance of Payments (BoP)], Capital Account [Balance of Payments (BoP)]', 'eco_b24_c2.png'),
    ('bop_current_capital_account_diagram.png', 'Current Account [Balance of Payments (BoP)]', 'eco_b24_c3.png'),
    ('bop_current_capital_account_diagram.png', 'Trade in Goods', 'eco_b24_c4.png'),
    ('bop_current_capital_account_diagram.png', 'Trade in Services', 'eco_b24_c5.png'),
    ('balance_of_trade_surplus_deficit_diagram.png', 'Foreign Trade, Trade Deficit', 'eco_b21_c1.png'),
    ('balance_of_trade_surplus_deficit_diagram.png', 'Exports', 'eco_b21_c2.png'),
    ('balance_of_trade_surplus_deficit_diagram.png', 'Imports', 'eco_b21_c3.png'),
    ('balance_of_trade_surplus_deficit_diagram.png', 'Balance of Trade (BoT)', 'eco_b21_c4.png'),
    ('balance_of_trade_surplus_deficit_diagram.png', 'Trade Surplus', 'eco_b21_c5.png'),
    ('cad_bop_surplus_deficit_crisis_diagram.png', 'Current Account Deficit (CAD) [External Sector]', 'eco_b21_c1.png'),
    ('cad_bop_surplus_deficit_crisis_diagram.png', 'Balance of Payments Surplus', 'eco_b24_c1.png'),
    ('cad_bop_surplus_deficit_crisis_diagram.png', 'Balance of Payments Deficit', 'eco_b24_c2.png'),
    ('cad_bop_surplus_deficit_crisis_diagram.png', 'Balance of Payments Crisis', 'eco_b24_c3.png'),
    ('cad_bop_surplus_deficit_crisis_diagram.png', 'Current Account Deficit (CAD) [Balance of Payments (BoP)]', 'eco_b24_c5.png'),
    ('forex_reserves_components_diagram.png', 'Foreign Exchange', 'eco_b21_c3.png'),
    ('forex_reserves_components_diagram.png', 'Special Drawing Rights (SDR)', 'eco_b22_c2.png'),
    ('forex_reserves_components_diagram.png', 'Foreign Exchange Reserves [International Institutions & Globalization]', 'eco_b22_c3.png'),
    ('forex_reserves_components_diagram.png', 'Foreign Exchange Reserves [Balance of Payments (BoP)]', 'eco_b24_c4.png'),
    ('forex_reserves_components_diagram.png', 'Components of Forex Reserves', 'eco_b24_c5.png'),
    ('exchange_rate_appreciation_devaluation_diagram.png', 'Currency Depreciation', 'eco_b21_c1.png'),
    ('exchange_rate_appreciation_devaluation_diagram.png', 'Devaluation', 'eco_b21_c2.png'),
    ('exchange_rate_appreciation_devaluation_diagram.png', 'Revaluation', 'eco_b21_c3.png'),
    ('exchange_rate_appreciation_devaluation_diagram.png', 'Exchange Rate', 'eco_b21_c4.png'),
    ('exchange_rate_appreciation_devaluation_diagram.png', 'Currency Appreciation', 'eco_b21_c5.png'),
    ('exchange_rate_appreciation_devaluation_diagram.png', 'Convertibility of Currency', 'eco_b22_c4.png'),
    ('exchange_rate_appreciation_devaluation_diagram.png', 'Purchasing Power Parity (PPP)', 'eco_b24_c1.png'),
    ('fdi_vs_fpi_comparison_diagram.png', 'Foreign Direct Investment (FDI) [International Institutions & Globalization]', 'eco_b22_c2.png'),
    ('fdi_vs_fpi_comparison_diagram.png', 'Benefits of FDI', 'eco_b22_c3.png'),
    ('fdi_vs_fpi_comparison_diagram.png', 'Foreign Portfolio Investment (FPI) [International Institutions & Globalization]', 'eco_b22_c4.png'),
    ('fdi_vs_fpi_comparison_diagram.png', 'FDI vs FPI', 'eco_b22_c5.png'),
    ('fdi_vs_fpi_comparison_diagram.png', 'Foreign Direct Investment (FDI) [Balance of Payments (BoP)]', 'eco_b24_c3.png'),
    ('fdi_vs_fpi_comparison_diagram.png', 'Foreign Portfolio Investment (FPI) [Balance of Payments (BoP)]', 'eco_b24_c4.png'),
    ('fera_fema_nostro_vostro_diagram.png', 'Foreign Exchange Management Act (FEMA), 1999', 'eco_b24_c2.png'),
    ('fera_fema_nostro_vostro_diagram.png', 'Foreign Exchange Regulation Act (FERA), 1973', 'eco_b24_c3.png'),
    ('fera_fema_nostro_vostro_diagram.png', 'Nostro Account', 'eco_b24_c4.png'),
    ('fera_fema_nostro_vostro_diagram.png', 'Vostro Account', 'eco_b24_c5.png'),
    ('imf_world_bank_wto_diagram.png', 'International Monetary Fund (IMF), Functions of WTO', 'eco_b22_c1.png'),
    ('imf_world_bank_wto_diagram.png', 'Functions of IMF', 'eco_b22_c2.png'),
    ('imf_world_bank_wto_diagram.png', 'World Bank', 'eco_b22_c3.png'),
    ('imf_world_bank_wto_diagram.png', 'Functions of World Bank', 'eco_b22_c4.png'),
    ('imf_world_bank_wto_diagram.png', 'World Trade Organization (WTO)', 'eco_b22_c5.png'),
    ('lpg_reforms_three_pillars_diagram.png', 'Globalization [International Institutions & Globalization]', 'eco_b22_c1.png'),
    ('lpg_reforms_three_pillars_diagram.png', 'Features of Globalization [International Institutions & Globalization]', 'eco_b22_c2.png'),
    ('lpg_reforms_three_pillars_diagram.png', 'Liberalization [International Institutions & Globalization]', 'eco_b22_c3.png'),
    ('lpg_reforms_three_pillars_diagram.png', 'Privatization [International Institutions & Globalization]', 'eco_b22_c4.png'),
    ('lpg_reforms_three_pillars_diagram.png', 'LPG Reforms [International Institutions & Globalization]', 'eco_b22_c5.png'),
    ('lpg_reforms_three_pillars_diagram.png', 'Objectives of Liberalization, Features of Globalization [Economic Reforms]', 'eco_b25_c1.png'),
    ('lpg_reforms_three_pillars_diagram.png', 'Privatization [Economic Reforms]', 'eco_b25_c2.png'),
    ('lpg_reforms_three_pillars_diagram.png', 'LPG Reforms [Economic Reforms]', 'eco_b25_c4.png'),
    ('lpg_reforms_three_pillars_diagram.png', 'Liberalization [Economic Reforms], Globalization [Economic Reforms]', 'eco_b25_c5.png'),
    ('crisis_1991_economic_reforms_diagram.png', 'Economic Reforms of 1991', 'eco_b22_c1.png'),
    ('crisis_1991_economic_reforms_diagram.png', 'Economic Reforms', 'eco_b25_c1.png'),
    ('crisis_1991_economic_reforms_diagram.png', '1991 Economic Crisis, Benefits of Economic Reforms', 'eco_b25_c2.png'),
    ('license_raj_nip_1991_deregulation_diagram.png', 'Foreign Direct Investment (FDI) Reforms', 'eco_b25_c1.png'),
    ('license_raj_nip_1991_deregulation_diagram.png', 'New Industrial Policy, 1991', 'eco_b25_c2.png'),
    ('license_raj_nip_1991_deregulation_diagram.png', 'Strategic Disinvestment, License Raj', 'eco_b25_c4.png'),
    ('license_raj_nip_1991_deregulation_diagram.png', 'MRTP Act Reforms', 'eco_b25_c5.png'),
    ('bank_intermediation_functions_diagram.png', 'Banking, Secondary Functions of Banks', 'eco_b19_c1.png'),
    ('bank_intermediation_functions_diagram.png', 'Financial Intermediation', 'eco_b19_c2.png'),
    ('bank_intermediation_functions_diagram.png', 'Primary Function of Banks, Importance of Banking System', 'eco_b19_c3.png'),
    ('bank_intermediation_functions_diagram.png', 'Accepting Deposits', 'eco_b19_c4.png'),
    ('bank_intermediation_functions_diagram.png', 'Granting Loans', 'eco_b19_c5.png'),
    ('scheduled_banks_ownership_tree_diagram.png', 'Commercial Bank, Scheduled Banks', 'eco_b19_c2.png'),
    ('scheduled_banks_ownership_tree_diagram.png', 'Non-Scheduled Banks', 'eco_b19_c3.png'),
    ('scheduled_banks_ownership_tree_diagram.png', 'Public Sector Banks', 'eco_b19_c4.png'),
    ('scheduled_banks_ownership_tree_diagram.png', 'Private Sector Banks', 'eco_b19_c5.png'),
    ('specialised_banks_inclusion_diagram.png', 'Regional Rural Banks (RRBs), Small Finance Banks', 'eco_b19_c1.png'),
    ('specialised_banks_inclusion_diagram.png', 'Cooperative Banks', 'eco_b19_c2.png'),
    ('specialised_banks_inclusion_diagram.png', 'Urban Cooperative Banks', 'eco_b19_c3.png'),
    ('specialised_banks_inclusion_diagram.png', 'Payment Banks', 'eco_b19_c4.png'),
    ('specialised_banks_inclusion_diagram.png', 'Objectives of Payment Banks', 'eco_b19_c5.png'),
    ('quantitative_qualitative_monetary_tools_diagram.png', 'Quantitative Monetary Tools, Credit Rationing', 'eco_b17_c2.png'),
    ('quantitative_qualitative_monetary_tools_diagram.png', 'Qualitative Monetary Tools, Selective Credit Control', 'eco_b17_c3.png'),
    ('quantitative_qualitative_monetary_tools_diagram.png', 'Margin Requirement', 'eco_b17_c4.png'),
    ('quantitative_qualitative_monetary_tools_diagram.png', 'Consumer Credit Regulation', 'eco_b17_c5.png'),
    ('laf_msf_omo_liquidity_diagram.png', 'Liquidity Adjustment Facility (LAF)', 'eco_b17_c2.png'),
    ('laf_msf_omo_liquidity_diagram.png', 'Purpose of LAF', 'eco_b17_c3.png'),
    ('laf_msf_omo_liquidity_diagram.png', 'Open Market Operations (OMO), Marginal Standing Facility (MSF)', 'eco_b17_c4.png'),
    ('laf_msf_omo_liquidity_diagram.png', 'OMO Purchase, Importance of MSF', 'eco_b17_c5.png'),
    ('expansionary_contractionary_transmission_diagram.png', 'Monetary Transmission', 'eco_b17_c2.png'),
    ('expansionary_contractionary_transmission_diagram.png', 'Expansionary Monetary Policy', 'eco_b17_c3.png'),
    ('expansionary_contractionary_transmission_diagram.png', 'Contractionary Monetary Policy', 'eco_b17_c4.png');

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 147 THEN RAISE EXCEPTION 'batch 15 aborted, expected 147 cards on the old images, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 15 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(new_file, ', ') INTO bad FROM _b9 b WHERE NOT EXISTS (SELECT 1 FROM _match m WHERE m.new_file = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 15 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 15 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 15: % cards moved to new images', n;
END $$;
