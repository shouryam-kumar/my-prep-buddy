-- Batch 28: replace 26 older Geography images from the small-image audit (drawing group 7, Earth,
-- atmosphere, oceans and rocks, and part of group 8, India's drainage; see capsule_graphics/README.md
-- "Batch 28") with 25 new diagrams and one reuse of batch 3's Thar / Rann / Luni map. Each card on an
-- old image is matched to the row naming its old file and listing its title (optionally with
-- "[topic]"). Aborts without changing anything unless every target file is in storage, every card
-- matches exactly one row, every row is used, and every card on the old files is moved.
DO $$
DECLARE bad text; n int; expected int;
BEGIN
  CREATE TEMP TABLE _b9(new_file text, cell text, old_file text) ON COMMIT DROP;
  INSERT INTO _b9 VALUES
    ('cyclone_anticyclone_low_high_rotation_diagram.png', 'Anticyclones, Cyclones', 'cyclone_anticyclone.png'),
    ('earth_heat_budget_shortwave_longwave_diagram.png', 'Heat Budget of Earth', 'earth_heat_budget.png'),
    ('rainfall_types_precipitation_forms_diagram.png', 'Precipitation, Types of Rainfall', 'rainfall_types.png'),
    ('moon_synchronous_rotation_27_days_diagram.png', 'The Moon', 'lunar_phases_diagram_1778681999767.png'),
    ('aditya_l1_chandrayaan3_missions_diagram.png', 'Important Lunar and Solar Missions', 'space_missions_vector_1778681973743.png'),
    ('earth_geoid_equatorial_polar_radius_diagram.png', 'Shape and Size of Earth', 'earth_tectonics_graphic_1778681708385.png'),
    ('heat_zones_insolation_ray_angle_diagram.png', 'Heat Zones of Earth', 'heat_zones_vector_1778682429579.png'),
    ('heat_zones_insolation_ray_angle_diagram.png', 'Insolation', 'earth_heat_budget.png'),
    ('solstice_equinox_orbit_dates_diagram.png', 'Equinox, Solstice', 'solstice_equinox_diagram_1778682361771.png'),
    ('solar_lunar_eclipse_alignment_diagram.png', 'Solar and Lunar Eclipse', 'eclipse_geometry_graphic_1778682392802.png'),
    ('india_climate_controls_map.png', 'Factors Affecting India’s Climate', 'india_climatic_factors_1779362614900.png'),
    ('india_rainfall_climatic_regions_map.png', 'Rainfall Distribution in India', 'india_rainfall_distribution_1779362700774.png'),
    ('india_rainfall_climatic_regions_map.png', 'Climatic Regions of India', 'india_climatic_factors_1779362614900.png'),
    ('india_tropical_cyclones_coasts_map.png', 'Tropical Cyclones in India', 'tropical_cyclones_india_map_1779362752657.png'),
    ('jet_streams_western_disturbances_map.png', 'Jet Streams, Western Disturbances [Cyclone Comparison]', 'jet_streams_india_1779276498419.png'),
    ('temperate_tropical_cyclone_fronts_comparison.png', 'Temperate Cyclones, Tropical Cyclone vs Temperate Cyclone', 'temperate_cyclone_1779276440688.png'),
    ('tropical_cyclone_eye_eyewall_cross_section.png', 'Structure of Tropical Cyclone', 'tropical_cyclone_structure_1779276425454.png'),
    ('seafloor_spreading_mid_ocean_ridge_diagram.png', 'Mid-Ocean Ridge, Sea Floor Spreading', 'seafloor_spreading.png'),
    ('tsunami_deep_shallow_wave_diagram.png', 'Tsunami', 'tsunami_anatomy_1779279187685.png'),
    ('marine_pollution_sources_impacts_flowchart.png', 'Marine Pollution', 'marine_pollution_1779279173119.png'),
    ('ocean_salinity_35_ppt_factors_diagram.png', 'Factors Affecting Salinity, Ocean Salinity', 'ocean_salinity_factors_1779279097851.png'),
    ('acidic_basic_igneous_rocks_comparison.png', 'Acidic Rocks and Basic Rocks', 'geology_cover.png'),
    ('rock_cycle_three_rock_types_diagram.png', 'Rock Cycle, Three Types of Rocks', 'rock_cycle.png'),
    ('rock_cycle_three_rock_types_diagram.png', 'Petrology', 'geology_cover.png'),
    ('multipurpose_river_valley_project_uses_diagram.png', 'Multipurpose River Valley Projects', 'major_dams_india.png'),
    ('india_lakes_freshwater_saline_lagoon_map.png', 'Lakes of India [Drainage Systems]', 'indian_lakes_map_1779362101612.png'),
    ('india_river_water_disputes_map.png', 'River Water Disputes', 'river_water_disputes_india_1779362138759.png'),
    ('himalayan_peninsular_rivers_comparison_table.png', 'Himalayan Rivers vs Peninsular Rivers, Himalayan vs Peninsular Rivers', 'himalayan_vs_peninsular_1779362036752.png'),
    ('thar_rann_luni.png', 'Inland Drainage', 'inland_drainage_diagram_1779362120375.png');

  SELECT string_agg(DISTINCT b.new_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM storage.objects o WHERE o.bucket_id = 'capsule_graphics' AND o.name = b.new_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 28 aborted, files missing from storage: %', bad; END IF;

  CREATE TEMP TABLE _cards ON COMMIT DROP AS
  SELECT k.id, k.title, t.name AS topic, regexp_replace(k.image_url, '^.*/', '') AS old_file
  FROM knowledge_capsules k JOIN topics t ON t.id = k.topic_id
  WHERE regexp_replace(k.image_url, '^.*/', '') IN (SELECT DISTINCT old_file FROM _b9);
  SELECT count(*) INTO expected FROM _cards;
  IF expected <> 38 THEN RAISE EXCEPTION 'batch 28 aborted, expected 38 cards on the old files, found %', expected; END IF;

  CREATE TEMP TABLE _match ON COMMIT DROP AS
  SELECT c.id, c.title, c.topic, b.new_file
  FROM _cards c JOIN _b9 b ON b.old_file = c.old_file
   AND (strpos(', ' || b.cell || ', ', ', ' || c.title || ', ') > 0
     OR strpos(', ' || b.cell || ', ', ', ' || c.title || ' [' || c.topic || '], ') > 0);

  SELECT string_agg(c.title || ' [' || c.topic || ']', '; ') INTO bad
  FROM _cards c WHERE (SELECT count(*) FROM _match m WHERE m.id = c.id) <> 1;
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 28 aborted, cards not matching exactly one row: %', bad; END IF;

  SELECT string_agg(b.new_file || ' <- ' || b.old_file, ', ') INTO bad FROM _b9 b
  WHERE NOT EXISTS (SELECT 1 FROM _match m JOIN _cards c ON c.id = m.id WHERE m.new_file = b.new_file AND c.old_file = b.old_file);
  IF bad IS NOT NULL THEN RAISE EXCEPTION 'batch 28 aborted, rows matching no card: %', bad; END IF;

  UPDATE knowledge_capsules k SET image_url = m.new_file FROM _match m WHERE k.id = m.id;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> expected THEN RAISE EXCEPTION 'batch 28 aborted, updated % of % cards', n, expected; END IF;
  RAISE NOTICE 'batch 28: % cards moved to new images', n;
END $$;
