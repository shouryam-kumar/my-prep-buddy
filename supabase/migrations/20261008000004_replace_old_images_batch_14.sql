-- Batch 14: replace 35 older Indian Economy images (wrong formulas/facts, foreign currency, wrong-topic
-- pictures; see capsule_graphics/README.md "Economy audit, batch 14") with 25 new diagrams.
-- Each card still on one of the old images is matched to the row naming its old file and
-- listing its title (optionally with "[topic]"). Aborts without changing anything unless
-- every such card matches exactly one row, every row is used, and no card is left behind.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('labour_force_lfpr_wpr_ur_diagram.png', 'Unemployment, Unemployment Rate', 'eco_b12_c1.png'),
    ('labour_force_lfpr_wpr_ur_diagram.png', 'Labour Force', 'eco_b12_c2.png'),
    ('labour_force_lfpr_wpr_ur_diagram.png', 'Workforce', 'eco_b12_c3.png'),
    ('labour_force_lfpr_wpr_ur_diagram.png', 'Labour Force Participation Rate (LFPR)', 'eco_b12_c4.png'),
    ('labour_force_lfpr_wpr_ur_diagram.png', 'Worker Population Ratio (WPR)', 'eco_b12_c5.png'),
    ('unemployment_types_by_cause_diagram.png', 'Educated Unemployment, Structural Unemployment', 'eco_b12_c2.png'),
    ('unemployment_types_by_cause_diagram.png', 'Casual Unemployment, Frictional Unemployment', 'eco_b12_c3.png'),
    ('unemployment_types_by_cause_diagram.png', 'Seasonal Unemployment', 'eco_b12_c4.png'),
    ('unemployment_types_by_cause_diagram.png', 'Cyclical Unemployment', 'eco_b12_c5.png'),
    ('open_disguised_underemployment_diagram.png', 'Disguised Unemployment', 'eco_b12_c1.png'),
    ('open_disguised_underemployment_diagram.png', 'Economic Impact of Unemployment', 'eco_b12_c3.png'),
    ('open_disguised_underemployment_diagram.png', 'Open Unemployment', 'eco_b12_c4.png'),
    ('open_disguised_underemployment_diagram.png', 'Underemployment', 'eco_b12_c5.png'),
    ('organised_unorganised_sector_diagram.png', 'Organized Sector', 'eco_b12_c1.png'),
    ('organised_unorganised_sector_diagram.png', 'Unorganized Sector', 'eco_b12_c2.png'),
    ('price_index_base_year_inflation_rate_chart.png', 'Base Year in Price Indices, Price Index', 'eco_b11_c1.png'),
    ('price_index_base_year_inflation_rate_chart.png', 'Inflation Rate', 'eco_b11_c2.png'),
    ('cpi_vs_wpi_india_diagram.png', 'Importance of WPI', 'eco_b11_c1.png'),
    ('cpi_vs_wpi_india_diagram.png', 'Consumer Price Index (CPI), CPI vs WPI, Inflation Measurement in India', 'eco_b11_c2.png'),
    ('cpi_vs_wpi_india_diagram.png', 'Wholesale Price Index (WPI)', 'eco_b11_c5.png'),
    ('cpi_basket_combined_uses_diagram.png', 'CPI Combined', 'eco_b11_c1.png'),
    ('cpi_basket_combined_uses_diagram.png', 'Importance of CPI', 'eco_b11_c3.png'),
    ('cpi_basket_combined_uses_diagram.png', 'Components of CPI Basket', 'eco_b11_c4.png'),
    ('headline_core_inflation_iip_diagram.png', 'Headline Inflation, Index of Industrial Production (IIP)', 'eco_b11_c3.png'),
    ('headline_core_inflation_iip_diagram.png', 'Components of IIP, Core Inflation', 'eco_b11_c4.png'),
    ('headline_core_inflation_iip_diagram.png', 'Importance of Core Inflation, Use of IIP', 'eco_b11_c5.png'),
    ('gdp_ndp_gnp_nnp_square_diagram.png', 'Depreciation', 'eco_b8_c1.png'),
    ('gdp_ndp_gnp_nnp_square_diagram.png', 'Gross Concept, Net National Product (NNP)', 'eco_b8_c2.png'),
    ('gdp_ndp_gnp_nnp_square_diagram.png', 'Net Concept', 'eco_b8_c3.png'),
    ('gdp_ndp_gnp_nnp_square_diagram.png', 'Net Domestic Product (NDP)', 'eco_b8_c4.png'),
    ('gdp_ndp_gnp_nnp_square_diagram.png', 'GDP → NDP → GNP → NNP Relationship', 'eco_b8_c5.png'),
    ('market_price_factor_cost_bridge_diagram.png', 'Gross Domestic Product at Market Price', 'eco_b8_c1.png'),
    ('market_price_factor_cost_bridge_diagram.png', 'Factor Cost', 'eco_b8_c2.png'),
    ('market_price_factor_cost_bridge_diagram.png', 'Market Price, National Income at Factor Cost', 'eco_b8_c3.png'),
    ('market_price_factor_cost_bridge_diagram.png', 'Indirect Taxes', 'eco_b8_c4.png'),
    ('market_price_factor_cost_bridge_diagram.png', 'Subsidies', 'eco_b8_c5.png'),
    ('gva_value_added_gdp_chain_diagram.png', 'Gross Domestic Product (GDP)', 'eco_b8_c1.png'),
    ('gva_value_added_gdp_chain_diagram.png', 'Importance of GDP', 'eco_b8_c2.png'),
    ('gva_value_added_gdp_chain_diagram.png', 'Gross Value Added (GVA)', 'eco_b8_c3.png'),
    ('gva_value_added_gdp_chain_diagram.png', 'Relationship Between GDP and GVA', 'eco_b8_c4.png'),
    ('domestic_territory_gdp_gnp_nfia_diagram.png', 'Gross National Product (GNP)', 'eco_b8_c1.png'),
    ('domestic_territory_gdp_gnp_nfia_diagram.png', 'GDP vs GNP', 'eco_b8_c4.png'),
    ('domestic_territory_gdp_gnp_nfia_diagram.png', 'Domestic Territory, Net Factor Income from Abroad (NFIA)', 'eco_b8_c5.png'),
    ('circular_flow_two_sector_diagram.png', 'Factor Incomes', 'eco_b7_c1.png'),
    ('circular_flow_two_sector_diagram.png', 'Circular Flow of Income', 'eco_b7_c3.png'),
    ('circular_flow_two_sector_diagram.png', 'Two-Sector Economy', 'eco_b7_c4.png'),
    ('circular_flow_two_sector_diagram.png', 'Factors of Production', 'eco_b7_c5.png'),
    ('injections_leakages_four_sector_diagram.png', 'Four-Sector Economy, Injections', 'eco_b7_c1.png'),
    ('injections_leakages_four_sector_diagram.png', 'Investment as Injection, Leakages', 'eco_b7_c2.png'),
    ('injections_leakages_four_sector_diagram.png', 'Government Expenditure as Injection, Savings as Leakage', 'eco_b7_c3.png'),
    ('injections_leakages_four_sector_diagram.png', 'Exports as Injection, Taxes as Leakage', 'eco_b7_c4.png'),
    ('injections_leakages_four_sector_diagram.png', 'Imports as Leakage, Three-Sector Economy', 'eco_b7_c5.png'),
    ('national_income_three_methods_diagram.png', 'Expenditure Method, National Income', 'eco_b7_c1.png'),
    ('national_income_three_methods_diagram.png', 'Importance of National Income', 'eco_b7_c2.png'),
    ('national_income_three_methods_diagram.png', 'Product Method', 'eco_b7_c4.png'),
    ('national_income_three_methods_diagram.png', 'Income Method', 'eco_b7_c5.png'),
    ('stock_flow_transfer_payments_diagram.png', 'Transfer Payments', 'eco_b7_c2.png'),
    ('stock_flow_transfer_payments_diagram.png', 'Stock and Flow Concepts', 'eco_b7_c3.png'),
    ('tu_mu_diminishing_utility_chart.png', 'Marginal Utility', 'eco_b3_c1.png'),
    ('tu_mu_diminishing_utility_chart.png', 'Relationship Between Total Utility and Marginal Utility', 'eco_b3_c2.png'),
    ('tu_mu_diminishing_utility_chart.png', 'Cardinal Utility Approach, Law of Diminishing Marginal Utility', 'eco_b3_c3.png'),
    ('tu_mu_diminishing_utility_chart.png', 'Total Utility', 'eco_b3_c5.png'),
    ('dmu_assumptions_exceptions_utility_diagram.png', 'Utility', 'eco_b3_c1.png'),
    ('dmu_assumptions_exceptions_utility_diagram.png', 'Utility vs Usefulness', 'eco_b3_c2.png'),
    ('dmu_assumptions_exceptions_utility_diagram.png', 'Assumptions of Diminishing Marginal Utility', 'eco_b3_c4.png'),
    ('dmu_assumptions_exceptions_utility_diagram.png', 'Exceptions to Diminishing Marginal Utility', 'eco_b3_c5.png'),
    ('indifference_curves_ordinal_chart.png', 'Characteristics of Indifference Curves', 'eco_b3_c1.png'),
    ('indifference_curves_ordinal_chart.png', 'Consumer Preferences, Ordinal Utility Approach', 'eco_b3_c4.png'),
    ('indifference_curves_ordinal_chart.png', 'Indifference Curve', 'eco_b3_c5.png'),
    ('consumer_equilibrium_surplus_equimarginal_chart.png', 'Consumer Equilibrium', 'eco_b3_c1.png'),
    ('consumer_equilibrium_surplus_equimarginal_chart.png', 'Law of Equi-Marginal Utility', 'eco_b3_c2.png'),
    ('consumer_equilibrium_surplus_equimarginal_chart.png', 'Consumer Surplus', 'eco_b3_c3.png'),
    ('price_elasticity_five_curves_chart.png', 'Perfectly Elastic Demand', 'eco_b4_c1.png'),
    ('price_elasticity_five_curves_chart.png', 'Perfectly Inelastic Demand, Price Elasticity of Demand', 'eco_b4_c2.png'),
    ('price_elasticity_five_curves_chart.png', 'Elastic Demand, Relatively Elastic Demand', 'eco_b4_c3.png'),
    ('price_elasticity_five_curves_chart.png', 'Inelastic Demand, Relatively Inelastic Demand', 'eco_b4_c4.png'),
    ('price_elasticity_five_curves_chart.png', 'Unit Elastic Demand', 'eco_b4_c5.png'),
    ('income_cross_elasticity_diagram.png', 'Cross Elasticity for Complementary Goods, Income Elasticity of Demand', 'eco_b4_c1.png'),
    ('income_cross_elasticity_diagram.png', 'Positive Income Elasticity', 'eco_b4_c2.png'),
    ('income_cross_elasticity_diagram.png', 'Negative Income Elasticity', 'eco_b4_c3.png'),
    ('income_cross_elasticity_diagram.png', 'Cross Elasticity of Demand', 'eco_b4_c4.png'),
    ('income_cross_elasticity_diagram.png', 'Cross Elasticity for Substitute Goods', 'eco_b4_c5.png'),
    ('elasticity_determinants_uses_diagram.png', 'Elasticity of Demand', 'eco_b4_c1.png'),
    ('elasticity_determinants_uses_diagram.png', 'Importance of Elasticity', 'eco_b4_c2.png'),
    ('elasticity_determinants_uses_diagram.png', 'Determinants of Price Elasticity', 'eco_b4_c5.png'),
    ('consumption_saving_function_chart.png', 'Consumption, Keynesian Consumption Theory, Saving Function', 'eco_b6_c1.png'),
    ('consumption_saving_function_chart.png', 'Consumption Function', 'eco_b6_c2.png'),
    ('consumption_saving_function_chart.png', 'Components of Consumption Function', 'eco_b6_c3.png'),
    ('consumption_saving_function_chart.png', 'Autonomous Consumption', 'eco_b6_c4.png'),
    ('consumption_saving_function_chart.png', 'Induced Consumption, Savings', 'eco_b6_c5.png'),
    ('apc_aps_mpc_mps_diagram.png', 'Average Propensity to Consume (APC)', 'eco_b6_c1.png'),
    ('apc_aps_mpc_mps_diagram.png', 'Average Propensity to Save (APS), Characteristics of APC', 'eco_b6_c2.png'),
    ('apc_aps_mpc_mps_diagram.png', 'Marginal Propensity to Consume (MPC), Marginal Propensity to Save (MPS)', 'eco_b6_c3.png'),
    ('apc_aps_mpc_mps_diagram.png', 'Relationship Between MPC and MPS, Significance of MPC', 'eco_b6_c4.png'),
    ('apc_aps_mpc_mps_diagram.png', 'Relationship Between APC and APS', 'eco_b6_c5.png');

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 125 THEN RAISE EXCEPTION 'batch 14 aborted, expected 125 cards on the old images, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 14 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(new_file, ', ') INTO bad FROM _b9 b WHERE NOT EXISTS (SELECT 1 FROM _match m WHERE m.new_file = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 14 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 14 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 14: % cards moved to new images', n;
END $$;
