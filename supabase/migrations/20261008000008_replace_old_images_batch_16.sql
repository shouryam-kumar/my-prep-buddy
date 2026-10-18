-- Batch 16: replace the last 37 older Indian Economy images (Financial Markets, Budget Deficits, Budget,
-- Taxation, Inflation, Monetary Policy, Real vs Nominal Income, 1991 reforms) with 26 new + 2 reused diagrams.
-- Each card still on one of the old images is matched to the row naming its old file and
-- listing its title (optionally with "[topic]"). Aborts without changing anything unless
-- every such card matches exactly one row, every row is used, and no card is left behind.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('financial_market_savers_money_capital_diagram.png', 'Capital Market, Financial Market', 'eco_b20_c1.png'),
    ('financial_market_savers_money_capital_diagram.png', 'Features of Capital Market, Functions of Financial Markets', 'eco_b20_c2.png'),
    ('financial_market_savers_money_capital_diagram.png', 'Classification of Financial Markets', 'eco_b20_c3.png'),
    ('primary_secondary_market_ipo_exchange_diagram.png', 'Stock Exchange', 'eco_b20_c1.png'),
    ('primary_secondary_market_ipo_exchange_diagram.png', 'Primary Market', 'eco_b20_c3.png'),
    ('primary_secondary_market_ipo_exchange_diagram.png', 'Initial Public Offering (IPO)', 'eco_b20_c4.png'),
    ('primary_secondary_market_ipo_exchange_diagram.png', 'Secondary Market', 'eco_b20_c5.png'),
    ('money_market_tbill_cp_cd_instruments_diagram.png', 'Commercial Paper (CP)', 'eco_b20_c1.png'),
    ('money_market_tbill_cp_cd_instruments_diagram.png', 'Certificate of Deposit (CD)', 'eco_b20_c2.png'),
    ('money_market_tbill_cp_cd_instruments_diagram.png', 'Money Market', 'eco_b20_c4.png'),
    ('money_market_tbill_cp_cd_instruments_diagram.png', 'Features of Money Market, Treasury Bill (T-Bill)', 'eco_b20_c5.png'),
    ('securities_equity_debt_bond_debenture_diagram.png', 'Securities', 'eco_b20_c2.png'),
    ('securities_equity_debt_bond_debenture_diagram.png', 'Bond, Financial Instruments', 'eco_b20_c3.png'),
    ('securities_equity_debt_bond_debenture_diagram.png', 'Debenture', 'eco_b20_c4.png'),
    ('fiscal_revenue_primary_deficit_formulas_diagram.png', 'Budget Deficit, Fiscal Deficit', 'eco_b15_c1.png'),
    ('fiscal_revenue_primary_deficit_formulas_diagram.png', 'Components of Fiscal Deficit', 'eco_b15_c2.png'),
    ('fiscal_revenue_primary_deficit_formulas_diagram.png', 'Revenue Deficit, Revenue Deficit vs Fiscal Deficit vs Primary Deficit', 'eco_b15_c3.png'),
    ('fiscal_revenue_primary_deficit_formulas_diagram.png', 'Primary Deficit', 'eco_b15_c4.png'),
    ('fiscal_revenue_primary_deficit_formulas_diagram.png', 'Effective Revenue Deficit', 'eco_b15_c5.png'),
    ('deficit_financing_public_debt_trap_diagram.png', 'Monetized Deficit', 'eco_b15_c1.png'),
    ('deficit_financing_public_debt_trap_diagram.png', 'Deficit Financing, Public Debt', 'eco_b15_c2.png'),
    ('deficit_financing_public_debt_trap_diagram.png', 'Internal Debt', 'eco_b15_c3.png'),
    ('deficit_financing_public_debt_trap_diagram.png', 'External Debt', 'eco_b15_c4.png'),
    ('deficit_financing_public_debt_trap_diagram.png', 'Debt Trap', 'eco_b15_c5.png'),
    ('deficit_significance_frbm_2003_diagram.png', 'Fiscal Responsibility and Budget Management (FRBM) Act', 'eco_b15_c1.png'),
    ('deficit_significance_frbm_2003_diagram.png', 'Objectives of FRBM Act', 'eco_b15_c2.png'),
    ('deficit_significance_frbm_2003_diagram.png', 'Importance of Fiscal Deficit', 'eco_b15_c3.png'),
    ('deficit_significance_frbm_2003_diagram.png', 'Significance of Revenue Deficit', 'eco_b15_c4.png'),
    ('deficit_significance_frbm_2003_diagram.png', 'Significance of Primary Deficit', 'eco_b15_c5.png'),
    ('revenue_capital_budget_receipts_expenditure_diagram.png', 'Budget, Capital Budget, Revenue Expenditure', 'eco_b13_c1.png'),
    ('revenue_capital_budget_receipts_expenditure_diagram.png', 'Capital Expenditure', 'eco_b13_c2.png'),
    ('revenue_capital_budget_receipts_expenditure_diagram.png', 'Capital Receipts, Revenue Budget', 'eco_b13_c5.png'),
    ('revenue_receipts_tax_non_tax_diagram.png', 'Revenue Receipts', 'eco_b13_c2.png'),
    ('revenue_receipts_tax_non_tax_diagram.png', 'Tax Revenue', 'eco_b13_c3.png'),
    ('revenue_receipts_tax_non_tax_diagram.png', 'Non-Tax Revenue', 'eco_b13_c4.png'),
    ('balanced_surplus_deficit_budget_scales_diagram.png', 'Balanced Budget', 'eco_b13_c3.png'),
    ('balanced_surplus_deficit_budget_scales_diagram.png', 'Objectives of Budget, Surplus Budget', 'eco_b13_c4.png'),
    ('balanced_surplus_deficit_budget_scales_diagram.png', 'Deficit Budget', 'eco_b13_c5.png'),
    ('union_budget_finance_bill_vote_on_account_timeline.png', 'Vote on Account', 'eco_b13_c1.png'),
    ('union_budget_finance_bill_vote_on_account_timeline.png', 'Interim Budget, Union Budget [Budget]', 'eco_b13_c2.png'),
    ('union_budget_finance_bill_vote_on_account_timeline.png', 'Finance Bill, Financial Year in India', 'eco_b13_c3.png'),
    ('direct_indirect_tax_incidence_diagram.png', 'Characteristics of Indirect Taxes, Tax', 'eco_b14_c1.png'),
    ('direct_indirect_tax_incidence_diagram.png', 'Difference Between Direct and Indirect Taxes', 'eco_b14_c2.png'),
    ('direct_indirect_tax_incidence_diagram.png', 'Direct Tax', 'eco_b14_c3.png'),
    ('direct_indirect_tax_incidence_diagram.png', 'Characteristics of Direct Taxes', 'eco_b14_c4.png'),
    ('direct_indirect_tax_incidence_diagram.png', 'Indirect Tax, Tax Incidence', 'eco_b14_c5.png'),
    ('progressive_proportional_regressive_tax_chart.png', 'Objectives of Taxation', 'eco_b14_c2.png'),
    ('progressive_proportional_regressive_tax_chart.png', 'Progressive Tax', 'eco_b14_c3.png'),
    ('progressive_proportional_regressive_tax_chart.png', 'Proportional Tax', 'eco_b14_c4.png'),
    ('progressive_proportional_regressive_tax_chart.png', 'Regressive Tax', 'eco_b14_c5.png'),
    ('gst_input_tax_credit_council_diagram.png', 'Goods and Services Tax (GST)', 'eco_b14_c1.png'),
    ('gst_input_tax_credit_council_diagram.png', 'Features of GST', 'eco_b14_c2.png'),
    ('gst_input_tax_credit_council_diagram.png', 'GST Council', 'eco_b14_c3.png'),
    ('gst_input_tax_credit_council_diagram.png', 'Input Tax Credit (ITC)', 'eco_b14_c4.png'),
    ('laffer_curve_avoidance_evasion_diagram.png', 'Tax Evasion', 'eco_b14_c1.png'),
    ('laffer_curve_avoidance_evasion_diagram.png', 'Tax Avoidance', 'eco_b14_c2.png'),
    ('laffer_curve_avoidance_evasion_diagram.png', 'Laffer Curve', 'eco_b14_c3.png'),
    ('inflation_deflation_disinflation_reflation_chart.png', 'Inflation', 'eco_b10_c1.png'),
    ('inflation_deflation_disinflation_reflation_chart.png', 'Purchasing Power', 'eco_b10_c2.png'),
    ('inflation_deflation_disinflation_reflation_chart.png', 'Deflation', 'eco_b10_c3.png'),
    ('inflation_deflation_disinflation_reflation_chart.png', 'Disinflation', 'eco_b10_c4.png'),
    ('inflation_deflation_disinflation_reflation_chart.png', 'Reflation', 'eco_b10_c5.png'),
    ('inflation_speed_creeping_hyperinflation_scale.png', 'Creeping Inflation', 'eco_b10_c2.png'),
    ('inflation_speed_creeping_hyperinflation_scale.png', 'Walking Inflation', 'eco_b10_c3.png'),
    ('inflation_speed_creeping_hyperinflation_scale.png', 'Running Inflation', 'eco_b10_c4.png'),
    ('inflation_speed_creeping_hyperinflation_scale.png', 'Hyperinflation', 'eco_b10_c5.png'),
    ('demand_pull_cost_push_built_in_inflation_diagram.png', 'Built-in Inflation', 'eco_b10_c1.png'),
    ('demand_pull_cost_push_built_in_inflation_diagram.png', 'Demand-Pull Inflation', 'eco_b10_c2.png'),
    ('demand_pull_cost_push_built_in_inflation_diagram.png', 'Causes of Demand-Pull Inflation', 'eco_b10_c3.png'),
    ('demand_pull_cost_push_built_in_inflation_diagram.png', 'Cost-Push Inflation', 'eco_b10_c4.png'),
    ('demand_pull_cost_push_built_in_inflation_diagram.png', 'Causes of Cost-Push Inflation', 'eco_b10_c5.png'),
    ('inflation_effects_stagflation_fisher_targeting_diagram.png', 'Effects of Inflation, Stagflation', 'eco_b10_c1.png'),
    ('inflation_effects_stagflation_fisher_targeting_diagram.png', 'Fisher Equation', 'eco_b10_c2.png'),
    ('inflation_effects_stagflation_fisher_targeting_diagram.png', 'Inflation Targeting [Inflation]', 'eco_b10_c3.png'),
    ('rbi_mpc_inflation_targeting_objectives_diagram.png', 'Inflation Targeting [Monetary Policy], Monetary Policy', 'eco_b16_c1.png'),
    ('rbi_mpc_inflation_targeting_objectives_diagram.png', 'Objectives of Monetary Policy', 'eco_b16_c2.png'),
    ('rbi_mpc_inflation_targeting_objectives_diagram.png', 'Reserve Bank of India (RBI)', 'eco_b16_c3.png'),
    ('rbi_mpc_inflation_targeting_objectives_diagram.png', 'Monetary Policy Committee (MPC)', 'eco_b16_c4.png'),
    ('rbi_mpc_inflation_targeting_objectives_diagram.png', 'Composition of MPC', 'eco_b16_c5.png'),
    ('rbi_mpc_inflation_targeting_objectives_diagram.png', 'Moral Suasion', 'eco_b17_c1.png'),
    ('repo_reverse_repo_sdf_bank_rate_diagram.png', 'Liquidity, Repo Rate', 'eco_b16_c1.png'),
    ('repo_reverse_repo_sdf_bank_rate_diagram.png', 'Impact of Repo Rate', 'eco_b16_c2.png'),
    ('repo_reverse_repo_sdf_bank_rate_diagram.png', 'Reverse Repo Rate', 'eco_b16_c3.png'),
    ('repo_reverse_repo_sdf_bank_rate_diagram.png', 'Relationship Between Repo and Reverse Repo', 'eco_b16_c4.png'),
    ('repo_reverse_repo_sdf_bank_rate_diagram.png', 'Bank Rate', 'eco_b16_c5.png'),
    ('repo_reverse_repo_sdf_bank_rate_diagram.png', 'Standing Deposit Facility (SDF)', 'eco_b17_c1.png'),
    ('crr_slr_bank_balance_sheet_credit_creation_diagram.png', 'Cash Reserve Ratio (CRR), Credit Creation', 'eco_b16_c2.png'),
    ('crr_slr_bank_balance_sheet_credit_creation_diagram.png', 'Balance Sheet of a Commercial Bank, Impact of CRR', 'eco_b16_c3.png'),
    ('crr_slr_bank_balance_sheet_credit_creation_diagram.png', 'Statutory Liquidity Ratio (SLR)', 'eco_b16_c4.png'),
    ('crr_slr_bank_balance_sheet_credit_creation_diagram.png', 'Impact of SLR', 'eco_b16_c5.png'),
    ('crisis_1991_causes_licensing_disinvestment_criticism_diagram.png', 'Causes of 1991 Crisis, Criticisms of Economic Reforms, Disinvestment, Industrial Licensing', 'eco_b25_c3.png'),
    ('real_nominal_gdp_current_constant_prices_diagram.png', 'Base Year, Nominal GDP', 'eco_b9_c1.png'),
    ('real_nominal_gdp_current_constant_prices_diagram.png', 'Real GDP', 'eco_b9_c2.png'),
    ('real_nominal_gdp_current_constant_prices_diagram.png', 'Difference Between Real and Nominal GDP', 'eco_b9_c3.png'),
    ('real_nominal_gdp_current_constant_prices_diagram.png', 'Current Prices', 'eco_b9_c4.png'),
    ('real_nominal_gdp_current_constant_prices_diagram.png', 'Constant Prices', 'eco_b9_c5.png'),
    ('gdp_deflator_output_gap_green_gdp_diagram.png', 'Output Gap', 'eco_b9_c1.png'),
    ('gdp_deflator_output_gap_green_gdp_diagram.png', 'GDP Deflator, Green GDP', 'eco_b9_c2.png'),
    ('gdp_deflator_output_gap_green_gdp_diagram.png', 'Importance of GDP Deflator, Limitations of GDP as a Welfare Measure', 'eco_b9_c3.png'),
    ('gdp_deflator_output_gap_green_gdp_diagram.png', 'Potential GDP', 'eco_b9_c5.png'),
    ('private_personal_disposable_per_capita_income_diagram.png', 'Personal Income', 'eco_b9_c1.png'),
    ('private_personal_disposable_per_capita_income_diagram.png', 'Disposable Income', 'eco_b9_c2.png'),
    ('private_personal_disposable_per_capita_income_diagram.png', 'Importance of Disposable Income', 'eco_b9_c3.png'),
    ('private_personal_disposable_per_capita_income_diagram.png', 'Per Capita Income, Private Income', 'eco_b9_c4.png'),
    ('private_personal_disposable_per_capita_income_diagram.png', 'Significance of Per Capita Income', 'eco_b9_c5.png'),
    ('quantitative_qualitative_monetary_tools_diagram.png', 'Monetary Policy Instruments', 'eco_b17_c1.png'),
    ('laf_msf_omo_liquidity_diagram.png', 'OMO Sale', 'eco_b17_c1.png');

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 134 THEN RAISE EXCEPTION 'batch 16 aborted, expected 134 cards on the old images, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 16 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(new_file, ', ') INTO bad FROM _b9 b WHERE NOT EXISTS (SELECT 1 FROM _match m WHERE m.new_file = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 16 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 16 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 16: % cards moved to new images', n;
END $$;
