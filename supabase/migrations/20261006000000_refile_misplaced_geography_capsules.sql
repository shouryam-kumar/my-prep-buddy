-- restructure_hierarchy.sql split several Geography topics into finer subtopics
-- but moved every capsule from each old topic into just one of the new ones.
-- The sibling subtopics were left with no capsules, so the concept deck fell
-- back to placeholder content. Move the matching capsules to where they belong.

DO $$
DECLARE
    moved INT;
BEGIN
    -- Rock Types and Rock Cycle -> Volcanoes and Volcanic Features
    UPDATE knowledge_capsules k SET topic_id = dst.id
    FROM topics src, topics dst
    WHERE k.topic_id = src.id
      AND src.name = 'Rock Types and Rock Cycle'
      AND dst.name = 'Volcanoes and Volcanic Features' AND dst.parent_id = src.parent_id
      AND k.title IN ('Volcano', 'Active Volcano', 'Dormant Volcano', 'Extinct Volcano');
    GET DIAGNOSTICS moved = ROW_COUNT;
    RAISE NOTICE 'Volcanoes and Volcanic Features: % capsules', moved;

    -- Latitude, Longitude and Time -> Tides and Eclipses
    UPDATE knowledge_capsules k SET topic_id = dst.id
    FROM topics src, topics dst
    WHERE k.topic_id = src.id
      AND src.name = 'Latitude, Longitude and Time'
      AND dst.name = 'Tides and Eclipses' AND dst.parent_id = src.parent_id
      AND k.title IN ('Solar and Lunar Eclipse', 'Tides', 'Flood Tide and Ebb Tide');
    GET DIAGNOSTICS moved = ROW_COUNT;
    RAISE NOTICE 'Tides and Eclipses: % capsules', moved;

    -- Drainage Systems -> Himalayan Drainage System (same parent)
    UPDATE knowledge_capsules k SET topic_id = dst.id
    FROM topics src, topics dst
    WHERE k.topic_id = src.id
      AND src.name = 'Drainage Systems'
      AND dst.name = 'Himalayan Drainage System' AND dst.parent_id = src.parent_id
      AND k.title IN ('Himalayan Rivers', 'Indus River System', 'Ganga River System', 'Brahmaputra River System');
    GET DIAGNOSTICS moved = ROW_COUNT;
    RAISE NOTICE 'Himalayan Drainage System: % capsules', moved;

    -- Heat Budget, Humidity and Clouds (Atmosphere) -> Local Winds (Winds, Ocean Currents and Cyclones)
    UPDATE knowledge_capsules k SET topic_id = dst.id
    FROM topics src, topics dst
    WHERE k.topic_id = src.id
      AND src.name = 'Heat Budget, Humidity and Clouds'
      AND dst.name = 'Local Winds'
      AND k.title = 'Local Winds';
    GET DIAGNOSTICS moved = ROW_COUNT;
    RAISE NOTICE 'Local Winds: % capsules', moved;
END $$;
