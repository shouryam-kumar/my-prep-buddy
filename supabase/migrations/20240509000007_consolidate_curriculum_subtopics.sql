-- ====================================================================
-- EXAM PREP OS - CURRICULUM SUBTOPIC CONSOLIDATION MIGRATION
-- ====================================================================
-- Reorganizes 12 granular, fragmented geography leaves into 4 beautiful
-- high-retention master study chapters. Minimizes excessive navigation bouncing
-- and optimizes sequential learning reviews.

-- 1. Upgrade base chapter identifiers to premium descriptive titles
UPDATE topics 
SET name = 'Universe, Cosmos & Solar System Dynamics' 
WHERE name = 'Solar System';

UPDATE topics 
SET name = 'Celestial Bodies, Moons & Star Systems' 
WHERE name = 'Celestial Bodies';

UPDATE topics 
SET name = 'Earth Geodesy, Grids & Orbital Cycles' 
WHERE name = 'Earth';

UPDATE topics 
SET name = 'Internal Geophysics & Global Plate Tectonics' 
WHERE name = 'Earth’s Interior and Plate Tectonics';

-- 2. Streamline knowledge capsules mapping straight into unified targets
UPDATE knowledge_capsules 
SET topic_id = (SELECT id FROM topics WHERE name = 'Universe, Cosmos & Solar System Dynamics' LIMIT 1)
WHERE topic_id IN (
    SELECT id FROM topics WHERE name IN ('Origin of Universe and Solar System', 'The Sun', 'Planets', 'Dwarf Planets')
);

UPDATE knowledge_capsules 
SET topic_id = (SELECT id FROM topics WHERE name = 'Celestial Bodies, Moons & Star Systems' LIMIT 1)
WHERE topic_id IN (
    SELECT id FROM topics WHERE name IN ('Constellations', 'Moon and Missions')
);

UPDATE knowledge_capsules 
SET topic_id = (SELECT id FROM topics WHERE name = 'Earth Geodesy, Grids & Orbital Cycles' LIMIT 1)
WHERE topic_id IN (
    SELECT id FROM topics WHERE name IN ('Latitude and Longitude', 'Tides')
);

-- 3. Safely evaporate empty obsolete subtopic branches leaving pristine structured groups tier tier
DELETE FROM topics WHERE name IN (
    'Origin of Universe and Solar System', 
    'The Sun', 
    'Planets', 
    'Dwarf Planets', 
    'Constellations', 
    'Moon and Missions', 
    'Latitude and Longitude', 
    'Tides'
);
