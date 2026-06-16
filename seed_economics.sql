DO $$
DECLARE
  v_ga_gs_id UUID := 'c969517b-9203-4790-a06b-ce74b6885cf9';
  v_economics_id UUID := gen_random_uuid();
BEGIN
  -- Insert the parent 'Economics' topic under 'GA & GS'
  INSERT INTO topics (id, parent_id, name, description, is_active)
  VALUES (v_economics_id, v_ga_gs_id, 'Indian Economy', 'Microeconomics, Macroeconomics, and Indian Economic Policies', true);

  -- Insert all the subtopics
  INSERT INTO topics (parent_id, name, is_active) VALUES
  (v_economics_id, 'Basics of Economy', true),
  (v_economics_id, 'Demand and Supply', true),
  (v_economics_id, 'Utility and Consumer Behaviour', true),
  (v_economics_id, 'Elasticity', true),
  (v_economics_id, 'Market Structures', true),
  (v_economics_id, 'Macroeconomic Concepts', true),
  (v_economics_id, 'National Income', true),
  (v_economics_id, 'National Income Aggregates', true),
  (v_economics_id, 'Real vs Nominal Income Concepts', true),
  (v_economics_id, 'Inflation', true),
  (v_economics_id, 'Inflation Measurement', true),
  (v_economics_id, 'Unemployment', true),
  (v_economics_id, 'Budget', true),
  (v_economics_id, 'Taxation', true),
  (v_economics_id, 'Budget Deficits', true),
  (v_economics_id, 'Monetary Policy', true),
  (v_economics_id, 'Monetary Policy Tools', true),
  (v_economics_id, 'Fiscal Policy', true),
  (v_economics_id, 'Money and Banking', true),
  (v_economics_id, 'Financial Institutions', true),
  (v_economics_id, 'Money Market & Capital Market', true),
  (v_economics_id, 'NPA & Banking Reforms', true),
  (v_economics_id, 'Poverty & MPI', true),
  (v_economics_id, 'Balance of Payments', true),
  (v_economics_id, 'Economic Reforms', true),
  (v_economics_id, 'Five Year Plans', true);
END $$;
