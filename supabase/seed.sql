-- ====================================================================
-- EXAM PREP OS - COMPLETE PRODUCTION DATABASE SEED
-- ====================================================================
-- Pre-compiles the base curriculum layers and full batch of 54 structured
-- Geography Knowledge Capsules complete with premium graphics mappings.

-- Seed Data for Core Base Topics
INSERT INTO topics (name, subject, weightage, is_active) VALUES 
('Quantitative Aptitude', 'Mathematics', 1.0, true),
('Logical Reasoning', 'Reasoning', 1.0, true),
('English Language', 'English', 0.8, true)
ON CONFLICT DO NOTHING;

-- Subtopics for Quantitative Aptitude
INSERT INTO topics (name, parent_id, weightage, is_active) 
SELECT 'Number Systems', id, 1.2, true FROM topics WHERE name = 'Quantitative Aptitude' ON CONFLICT DO NOTHING;

INSERT INTO topics (name, parent_id, weightage, is_active) 
SELECT 'Percentages', id, 1.0, true FROM topics WHERE name = 'Quantitative Aptitude' ON CONFLICT DO NOTHING;

-- Seed Questions for Number Systems
INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
SELECT 
    id, 
    'What is the smallest prime number?', 
    '["0", "1", "2", "3"]'::jsonb, 
    2, 
    '2 is the smallest and only even prime number.', 
    1, 
    '{"basics", "primes"}' 
FROM topics WHERE name = 'Number Systems' ON CONFLICT DO NOTHING;


-- ====================================================================
-- PARMAR SSC GEOGRAPHY CURRICULUM SEED
-- ====================================================================
-- Ensure knowledge_capsules table schema exists with image_url column mapping
CREATE TABLE IF NOT EXISTS knowledge_capsules (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    topic_id UUID REFERENCES topics(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    subtitle TEXT NOT NULL,
    formula_text TEXT NOT NULL,
    tip_text TEXT,
    figure_caption TEXT,
    glossary_term TEXT,
    glossary_definition TEXT,
    target_drill_name TEXT NOT NULL,
    image_url TEXT,
    sort_order INT DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

ALTER TABLE knowledge_capsules ADD COLUMN IF NOT EXISTS image_url TEXT;

DO $$
DECLARE
    root_gags_id uuid;
    parent_geography_id uuid;
    
    -- Level 3 Leaf Variables
    sub_solar_id uuid;
    sub_origin_id uuid;
    sub_celestial_id uuid;
    sub_constellations_id uuid;
    sub_sun_id uuid;
    sub_planets_id uuid;
    sub_moon_id uuid;
    sub_dwarf_id uuid;
    sub_earth_id uuid;
    sub_latlong_id uuid;
    sub_tides_id uuid;
    sub_interior_id uuid;
BEGIN
    -- 1. Enforce Level 1 Root Subject: GA & GS
    INSERT INTO topics (name, subject, weightage, is_active) 
    VALUES ('GA & GS', 'General Studies', 1.5, true)
    ON CONFLICT DO NOTHING;
    
    SELECT id INTO root_gags_id FROM topics WHERE name = 'GA & GS' AND parent_id IS NULL LIMIT 1;

    -- 2. Enforce Level 2 Parent Topic: Geography
    INSERT INTO topics (name, parent_id, weightage, is_active) 
    VALUES ('Geography', root_gags_id, 1.4, true)
    ON CONFLICT DO NOTHING;
    
    SELECT id INTO parent_geography_id FROM topics WHERE name = 'Geography' AND parent_id = root_gags_id LIMIT 1;

    -- 3. RESOLVE OR INSERT LEVEL 3 SUBTOPIC LEAVES
    INSERT INTO topics (name, parent_id, weightage, is_active) VALUES ('Solar System', parent_geography_id, 1.3, true) ON CONFLICT DO NOTHING;
    SELECT id INTO sub_solar_id FROM topics WHERE name = 'Solar System' AND parent_id = parent_geography_id LIMIT 1;

    INSERT INTO topics (name, parent_id, weightage, is_active) VALUES ('Origin of Universe and Solar System', parent_geography_id, 1.3, true) ON CONFLICT DO NOTHING;
    SELECT id INTO sub_origin_id FROM topics WHERE name = 'Origin of Universe and Solar System' AND parent_id = parent_geography_id LIMIT 1;

    INSERT INTO topics (name, parent_id, weightage, is_active) VALUES ('Celestial Bodies', parent_geography_id, 1.2, true) ON CONFLICT DO NOTHING;
    SELECT id INTO sub_celestial_id FROM topics WHERE name = 'Celestial Bodies' AND parent_id = parent_geography_id LIMIT 1;

    INSERT INTO topics (name, parent_id, weightage, is_active) VALUES ('Constellations', parent_geography_id, 1.1, true) ON CONFLICT DO NOTHING;
    SELECT id INTO sub_constellations_id FROM topics WHERE name = 'Constellations' AND parent_id = parent_geography_id LIMIT 1;

    INSERT INTO topics (name, parent_id, weightage, is_active) VALUES ('The Sun', parent_geography_id, 1.5, true) ON CONFLICT DO NOTHING;
    SELECT id INTO sub_sun_id FROM topics WHERE name = 'The Sun' AND parent_id = parent_geography_id LIMIT 1;

    INSERT INTO topics (name, parent_id, weightage, is_active) VALUES ('Planets', parent_geography_id, 1.4, true) ON CONFLICT DO NOTHING;
    SELECT id INTO sub_planets_id FROM topics WHERE name = 'Planets' AND parent_id = parent_geography_id LIMIT 1;

    INSERT INTO topics (name, parent_id, weightage, is_active) VALUES ('Moon and Missions', parent_geography_id, 1.2, true) ON CONFLICT DO NOTHING;
    SELECT id INTO sub_moon_id FROM topics WHERE name = 'Moon and Missions' AND parent_id = parent_geography_id LIMIT 1;

    INSERT INTO topics (name, parent_id, weightage, is_active) VALUES ('Dwarf Planets', parent_geography_id, 1.1, true) ON CONFLICT DO NOTHING;
    SELECT id INTO sub_dwarf_id FROM topics WHERE name = 'Dwarf Planets' AND parent_id = parent_geography_id LIMIT 1;

    INSERT INTO topics (name, parent_id, weightage, is_active) VALUES ('Earth', parent_geography_id, 1.5, true) ON CONFLICT DO NOTHING;
    SELECT id INTO sub_earth_id FROM topics WHERE name = 'Earth' AND parent_id = parent_geography_id LIMIT 1;

    INSERT INTO topics (name, parent_id, weightage, is_active) VALUES ('Latitude and Longitude', parent_geography_id, 1.4, true) ON CONFLICT DO NOTHING;
    SELECT id INTO sub_latlong_id FROM topics WHERE name = 'Latitude and Longitude' AND parent_geography_id = parent_geography_id LIMIT 1;

    INSERT INTO topics (name, parent_id, weightage, is_active) VALUES ('Tides', parent_geography_id, 1.2, true) ON CONFLICT DO NOTHING;
    SELECT id INTO sub_tides_id FROM topics WHERE name = 'Tides' AND parent_id = parent_geography_id LIMIT 1;

    INSERT INTO topics (name, parent_id, weightage, is_active) VALUES ('Earth’s Interior and Plate Tectonics', parent_geography_id, 1.5, true) ON CONFLICT DO NOTHING;
    SELECT id INTO sub_interior_id FROM topics WHERE name = 'Earth’s Interior and Plate Tectonics' AND parent_id = parent_geography_id LIMIT 1;

    -- ================================================================
    -- 4. BATCH LOAD ALL 54 PREMIUM KNOWLEDGE CARDS
    -- ================================================================
    
    INSERT INTO knowledge_capsules 
    (topic_id, title, subtitle, formula_text, tip_text, figure_caption, glossary_term, glossary_definition, target_drill_name, image_url, sort_order) 
    VALUES 
    -- Group 1: Solar System Leaf (Thematic Banner Anchor Assigned)
    (sub_solar_id, 'Universe, Cosmology and Astronomy', 'The universe consists of many galaxies, and each galaxy contains many solar systems.', '', 'Cosmology studies the universe as a whole, while Astronomy deals with celestial bodies.', '', 'Cosmology', 'The study of the origin, structure, evolution, and nature of the universe.', 'Basic Universe Terminology', 'cosmic_origin_illustration_1778681637766.png', 1),
    (sub_solar_id, 'Solar System Overview', 'The Solar System has eight planets and five dwarf planets, with the Sun at its centre.', 'Sun’s Mass ≈ 99.86%', 'The Sun is the brightest and nearest star to Earth and the only star of our Solar System.', '', 'Solar System', 'The gravitationally bound system consisting of the Sun, planets, dwarf planets, moons, asteroids, comets, and other bodies.', 'Solar System Basics', 'solar_dynamics_diagram_1778681678972.png', 7),
    (sub_solar_id, 'Copernicus and Heliocentric Theory', 'Copernicus proposed that the Sun is at the centre of the universe, with Earth and other planets revolving around it.', '', 'The Copernican model is also called the Heliocentric Theory or Heliocentric Model.', '', 'Heliocentric Theory', 'A model in which the Sun is placed at the centre and planets revolve around it.', 'Astronomical Models', NULL, 8),

    -- Group 2: Origin of Universe Leaf
    (sub_origin_id, 'Big Bang Theory', 'The Big Bang Theory explains the origin of the universe from an extremely hot and dense state around 13.8 billion years ago.', 'Age ≈ 13.8 billion years', 'The Big Bang Theory was proposed by Georges Lemaître in 1927 and published in 1931.', '', 'Big Bang Theory', 'A theory stating that the universe began from a highly concentrated, hot, and dense point that expanded rapidly.', 'Origin of Universe Theories', 'cosmic_origin_illustration_1778681637766.png', 2),
    (sub_origin_id, 'Steady State Theory', 'The Steady State Theory states that the universe is constantly expanding, but its average properties remain unchanged.', '', 'This theory was given by Fred Hoyle, Hermann Bondi, and Thomas Gold.', '', 'Steady State Theory', 'A cosmological theory that proposes an expanding universe with constant average density and unchanged large-scale properties.', 'Origin of Universe Theories', NULL, 3),
    (sub_origin_id, 'Formation of the Solar System', 'The Solar System formed around 4.8 billion years ago from a rotating cloud of gas and dust called the solar nebula.', 'Age ≈ 4.8 billion years', 'The Nebular Hypothesis is the most widely accepted explanation for the origin of the Solar System.', '', 'Solar Nebula', 'A rotating cloud of gas and dust from which the Sun, planets, and other bodies of the Solar System formed.', 'Solar System Formation', 'solar_dynamics_diagram_1778681678972.png', 4),
    (sub_origin_id, 'Nebular Hypothesis', 'The Nebular Hypothesis explains that the Solar System formed from a rotating cloud of gas and dust that collapsed under gravity.', '', 'The hypothesis was first proposed by Immanuel Kant in 1755 and later expanded by Pierre-Simon Laplace in 1796.', '', 'Nebular Hypothesis', 'A theory explaining the origin of the Solar System from a collapsing and rotating nebula.', 'Solar System Formation Theories', NULL, 5),
    (sub_origin_id, 'Planetesimal Theory', 'The Planetesimal Theory explains that small solid bodies called planetesimals merged to form planets.', '', 'This theory was proposed by Thomas Chrowder Chamberlin and Forest Ray Moulton in 1905.', '', 'Planetesimal', 'A small solid celestial body that formed during the early Solar System and later combined to form planets.', 'Solar System Formation Theories', NULL, 6),

    -- Group 3: Celestial Bodies Leaf (Batch 1 Mapped)
    (sub_celestial_id, 'Luminous and Non-Luminous Celestial Bodies', 'Celestial bodies are objects in space that glow in the night sky, such as planets, stars, moons, asteroids, comets, and galaxies.', '', 'Stars are luminous because they emit their own light, while moons, planets, comets, asteroids, meteoroids, and meteorites are non-luminous.', '', 'Celestial Body', 'Any natural object present in space, including stars, planets, moons, asteroids, comets, and galaxies.', 'Classification of Celestial Bodies', NULL, 9),
    (sub_celestial_id, 'Comets, Asteroids, Meteoroids, Meteors and Meteorites', 'Small celestial bodies differ by composition, orbit, and interaction with Earth’s atmosphere.', '', 'A meteoroid becomes a meteor when it burns in Earth’s atmosphere and a meteorite when it reaches the ground.', '', 'Meteorite', 'A meteoroid that survives passage through Earth’s atmosphere and reaches the ground.', 'Small Solar System Bodies', NULL, 10),
    (sub_celestial_id, 'Halley’s Comet', 'Halley’s Comet is a periodic comet seen approximately every 76 years.', 'Period ≈ 76 years', 'Halley’s Comet was last seen in 1986 and is expected to return in 2061.', '', 'Periodic Comet', 'A comet that returns near the Sun at regular intervals due to its orbital path.', 'Famous Comets', 'halleys_comet_graphic_1778681941241.png', 11),

    -- Group 4: Constellations Leaf
    (sub_constellations_id, 'Constellations and Asterisms', 'A constellation is a group of stars appearing to form a pattern in the night sky, while an asterism is a smaller recognizable star pattern.', '', 'Every constellation has a star pattern, but every star pattern is not necessarily a constellation.', '', 'Constellation', 'A recognized group of stars forming an apparent pattern or shape in the night sky.', 'Star Patterns', 'cosmic_origin_illustration_1778681637766.png', 12),
    (sub_constellations_id, 'Major Constellations and Stars', 'Ursa Major, Cassiopeia, Cygnus, and Orion are important constellations, while Sirius and Proxima Centauri are key stars.', '', 'Sirius is the brightest star in the night sky, while Proxima Centauri is the nearest star to Earth after the Sun.', '', 'Ursa Major', 'A northern sky constellation also known as the Great Bear or Saptarishi in India.', 'Important Constellations and Stars', NULL, 13),

    -- Group 5: The Sun Leaf
    (sub_sun_id, 'The Sun', 'The Sun is the only star in our Solar System and acts as the powerhouse of the Solar System.', 'Distance ≈ 149.6 million km', 'Sunlight takes about 8 minutes 20 seconds to reach Earth.', '', 'Sun', 'The star at the centre of the Solar System, composed mainly of hydrogen and helium.', 'Solar Facts', 'solar_dynamics_diagram_1778681678972.png', 14),
    (sub_sun_id, 'Composition and Temperature of the Sun', 'The Sun is composed mainly of Hydrogen and Helium, with very high temperature at its surface and centre.', 'Surface ≈ 5800 K; Core ≈ 15.7M K', 'The Sun contains about 73% Hydrogen and 25–28% Helium.', '', 'Kelvin', 'A unit of temperature used in scientific measurements, especially in astronomy and physics.', 'Solar Composition and Temperature', NULL, 15),
    (sub_sun_id, 'Light Year and Parsec', 'A light year is the distance travelled by light in one Julian year, while a parsec is equal to 3.26 light years.', '1 Parsec = 3.26 Light Years', 'Light year is a unit of distance, not time.', '', 'Light Year', 'The distance travelled by light in vacuum in one Julian year of 365 days.', 'Astronomical Distance Units', NULL, 16),
    (sub_sun_id, 'Layers of the Sun', 'The Sun’s visible and outer atmospheric layers include the photosphere, chromosphere, and corona.', '', 'The Photosphere is the visible surface of the Sun, while the Corona is visible during solar eclipses.', '', 'Photosphere', 'The visible surface layer of the Sun from which most sunlight is emitted.', 'Solar Layers', NULL, 17),

    -- Group 6: Planets Leaf
    (sub_planets_id, 'Terrestrial and Jovian Planets', 'Planets are classified into terrestrial planets and Jovian planets based on size, composition, surface, distance from the Sun, moons, and rings.', '', 'Mercury, Venus, Earth, and Mars are terrestrial planets; Jupiter, Saturn, Uranus, and Neptune are Jovian planets.', '', 'Jovian Planets', 'Large gaseous planets located far from the Sun, including Jupiter, Saturn, Uranus, and Neptune.', 'Classification of Planets', 'solar_dynamics_diagram_1778681678972.png', 18),
    (sub_planets_id, 'Mercury', 'Mercury is the closest and smallest planet in the Solar System and has no atmosphere.', 'Revolution Period ≈ 88 days', 'Mercury is the fastest planet, with an orbital speed of about 172,500 km/hour.', '', 'Mercury', 'The closest planet to the Sun and the smallest planet in the Solar System.', 'Planetary Facts', NULL, 19),

    -- Group 7: Moon and Missions Leaf (Batch 1 Mapped)
    (sub_moon_id, 'The Moon', 'The Moon is Earth’s only natural satellite and is non-luminous in nature.', 'Distance ≈ 384,000 km', 'Only one side of the Moon is visible from Earth because its rotation and revolution periods are both about 27.3 days.', '', 'Lunar Exosphere', 'The thin gaseous envelope surrounding the Moon.', 'Moon Facts', 'lunar_phases_diagram_1778681999767.png', 20),
    (sub_moon_id, 'Important Lunar and Solar Missions', 'Aditya-L1 is India’s first solar observatory mission, while Chandrayaan-3 is India’s third lunar exploration mission.', '', 'Aditya-L1 studies the Sun from the first Lagrange point, while Chandrayaan-3 landed near the Moon’s south pole.', '', 'Lagrange Point', 'A position in space where the gravitational pulls of two large bodies allow a smaller object to remain relatively stable.', 'Indian Space Missions', 'space_missions_vector_1778681973743.png', 21),

    -- Group 8: Dwarf Planets Leaf
    (sub_dwarf_id, 'Dwarf Planets and Kuiper Belt', 'Dwarf planets are celestial bodies that orbit the Sun and are nearly spherical but have not cleared their orbital path.', 'Pluto Period = 248 Earth years', 'Pluto was omitted from the list of planets in 2006 and is now considered a dwarf planet in the Kuiper Belt.', '', 'Dwarf Planet', 'A celestial body that orbits the Sun, has a nearly spherical shape, but has not cleared its orbital neighbourhood.', 'Dwarf Planets', NULL, 22),
    (sub_dwarf_id, 'Largest Dwarf Planets', 'Pluto, Eris, Makemake, Haumea, and Ceres are important dwarf planets in the Solar System.', '', 'Pluto is the largest and brightest dwarf planet, while Ceres is located in the asteroid belt.', '', 'Kuiper Belt', 'A ring of icy bodies beyond Neptune containing dwarf planets, asteroids, rocks, and comets.', 'Dwarf Planet Identification', NULL, 23),

    -- Group 9: Earth Leaf
    (sub_earth_id, 'Shape and Size of Earth', 'Earth is a geoid or oblate spheroid, slightly flattened at the poles and bulged at the equator.', 'Mean Radius ≈ 6371 km', 'Equatorial radius and circumference are greater than polar radius and circumference due to Earth’s rotation.', '', 'Geoid', 'The actual shape of Earth, resembling an oblate spheroid with polar flattening and equatorial bulging.', 'Earth Shape and Dimensions', 'earth_tectonics_graphic_1778681708385.png', 24),
    (sub_earth_id, 'Rotation and Revolution of Earth', 'Earth rotates on its axis from west to east and revolves around the Sun in an elliptical orbit.', 'Rotation ≈ 24h; Revolution ≈ 365d', 'Rotation causes day and night, while revolution with axial tilt causes seasons.', '', 'Rotation', 'The spinning movement of Earth on its own axis.', 'Earth Motions', NULL, 25),
    (sub_earth_id, 'Perihelion, Aphelion, Perigee and Apogee', 'Earth and Moon have nearest and farthest orbital points from the Sun and Earth respectively.', 'Perihelion ≈ 147M km; Aphelion ≈ 152M km', 'Perihelion is Earth’s closest point to the Sun, while Aphelion is Earth’s farthest point from the Sun.', '', 'Perigee', 'The point in the Moon’s orbit where it is closest to Earth.', 'Orbital Distance Terms', NULL, 26),
    (sub_earth_id, 'Inclination of Earth’s Axis', 'Earth’s axis is inclined at about 23½° and its orbital inclination is about 66½°.', 'Axial = 23½°; Orbital = 66½°', 'Earth’s axial tilt is a major reason behind seasonal changes.', '', 'Axial Inclination', 'The angle between Earth’s rotational axis and the perpendicular to its orbital plane.', 'Earth’s Axis and Seasons', NULL, 27),

    -- Group 10: Latitude and Longitude Leaf (Batch 2 Mapped Seamlessly)
    (sub_latlong_id, 'Latitude', 'Latitudes are imaginary horizontal lines running from east to west and measuring angular distance from the equator.', 'Total Latitudes = 181', 'The Equator is 0° latitude and divides Earth into Northern and Southern Hemispheres.', '', 'Latitude', 'The angular distance of a place north or south of the equator.', 'Latitude Basics', NULL, 28),
    (sub_latlong_id, 'Important Latitudes', 'Important latitudes include the Equator, Tropic of Cancer, Tropic of Capricorn, Arctic Circle, and Antarctic Circle.', 'Cancer/Capricorn = 23½° N/S', 'All parallel circles from the equator to the poles are known as parallels of latitude.', '', 'Equator', 'The 0° latitude line that divides Earth into Northern and Southern Hemispheres.', 'Important Latitude Lines', NULL, 29),
    (sub_latlong_id, 'Longitude and Meridians', 'Longitudes are imaginary vertical lines running from north to south and measuring distance east or west of the Prime Meridian.', 'Total Longitudes = 360', 'Distance between longitudes is maximum at the equator and zero at the poles.', '', 'Longitude', 'The angular distance of a place east or west of the Prime Meridian.', 'Longitude Basics', NULL, 30),
    (sub_latlong_id, 'Prime Meridian and International Date Line', 'The Prime Meridian is 0° longitude passing through Greenwich, while the International Date Line is near 180° longitude.', 'Prime = 0°; IDL = 180°', 'Crossing the International Date Line east to west adds a day, while west to east subtracts a day.', '', 'International Date Line', 'An imaginary zig-zag line near 180° longitude where the calendar date changes by one day.', 'Meridians and Date Change', NULL, 31),
    (sub_latlong_id, 'Time Calculation Using Longitude', 'Earth rotates 360° in 24 hours, so each 15° of longitude represents one hour of time difference.', '15° = 1 hour; 1° = 4 minutes', 'Moving east from the Prime Meridian increases time, while moving west decreases time.', '', 'Time Zone', 'A region of Earth that follows a standard time based on longitude.', 'Longitude and Time', NULL, 32),
    (sub_latlong_id, 'Great Circle and Hemispheres', 'A great circle is the largest possible circle drawn around a sphere and divides Earth into two equal halves.', '', 'All longitudes are great circles, but only the Equator is a great circle among latitudes.', '', 'Great Circle', 'The largest circle that can be drawn on a sphere, dividing it into two equal hemispheres.', 'Great Circle and Hemisphere Concepts', NULL, 33),
    (sub_latlong_id, 'Solstice', 'A solstice occurs twice a year when the Sun reaches its highest or lowest apparent position in the sky, producing the longest or shortest day.', 'Summer = 21 Jun; Winter = 22 Dec', 'On 21 June, vertical rays fall on the Tropic of Cancer; on 22 December, they fall on the Tropic of Capricorn.', '', 'Solstice', 'An astronomical event when the Sun appears farthest north or south of the equator, causing the longest or shortest day.', 'Solstice Dates and Features', 'solstice_equinox_diagram_1778682361771.png', 34),
    (sub_latlong_id, 'Equinox', 'An equinox occurs when the Sun’s apparent path crosses the equator, making day and night approximately equal in length.', 'Vernal = 21 Mar; Autumn = 23 Sep', 'During equinox, neither pole is tilted towards the Sun.', '', 'Equinox', 'An event when day and night are nearly equal because the Sun is directly above the equator.', 'Equinox Dates and Features', 'solstice_equinox_diagram_1778682361771.png', 35),
    (sub_latlong_id, 'Solar and Lunar Eclipse', 'A solar eclipse occurs when the Moon comes between Earth and the Sun, while a lunar eclipse occurs when Earth comes between the Moon and the Sun.', '', 'Solar eclipses occur on new moon, while lunar eclipses occur on full moon.', '', 'Eclipse', 'An astronomical event in which one celestial body blocks the light from another.', 'Eclipse Identification', 'eclipse_geometry_graphic_1778682392802.png', 36),
    (sub_latlong_id, 'Heat Zones of Earth', 'Earth is divided into Torrid, Temperate, and Frigid zones based on the angle of the Sun’s rays.', 'Torrid = 23½° N to 23½° S', 'The Torrid Zone receives direct overhead rays, while the Frigid Zone receives slanting rays.', '', 'Torrid Zone', 'The hottest heat zone of Earth located between the Tropic of Cancer and Tropic of Capricorn.', 'Heat Zones', 'heat_zones_vector_1778682429579.png', 37),

    -- Group 11: Tides Leaf
    (sub_tides_id, 'Tides', 'Tides are the periodic rise and fall of ocean water caused by the gravitational pull of the Moon and the Sun.', '', 'Spring tides occur when Earth, Moon, and Sun are aligned; neap tides occur when they are at right angles.', '', 'Tide', 'The periodic rise and fall of sea level caused mainly by gravitational forces of the Moon and Sun.', 'Tide Basics', NULL, 38),
    (sub_tides_id, 'Flood Tide and Ebb Tide', 'The change from low tide to high tide is called flood tide, while the change from high tide to low tide is called ebb tide.', '', 'Flood means rising water level, while ebb means falling water level.', '', 'Ebb Tide', 'The falling phase of tide when sea level changes from high tide to low tide.', 'Types of Tidal Movement', NULL, 39),

    -- Group 12: Earth’s Interior and Plate Tectonics Leaf
    (sub_interior_id, 'Sources to Know Earth’s Interior', 'Earth’s interior is studied using direct and indirect sources such as rocks, volcanoes, meteors, temperature, and earthquakes.', '', 'Rocks, volcanoes, and meteors are direct sources, while temperature and earthquakes are indirect sources.', '', 'Earth’s Interior', 'The internal structure of Earth consisting of crust, mantle, and core.', 'Sources of Earth Interior Study', 'earth_tectonics_graphic_1778681708385.png', 40),
    (sub_interior_id, 'Layers of Earth', 'Earth is divided into crust, mantle, and core, each with different composition, thickness, and physical properties.', 'Crust≈1%; Mantle≈84%; Core≈15%', 'The crust is made of Sial, the mantle of Sima, and the core of Nife.', '', 'Sial', 'The silica and aluminium-rich material forming the Earth’s crust.', 'Earth Layer Composition', 'earth_tectonics_graphic_1778681708385.png', 41),
    (sub_interior_id, 'Continental and Oceanic Crust', 'Continental crust forms landmasses and is thicker and lighter, while oceanic crust forms the ocean floor and is thinner and denser.', 'Continental≈30km; Oceanic≈5km', 'Continental crust is mainly granitic, while oceanic crust is mainly basaltic.', '', 'Oceanic Crust', 'The thinner and denser part of Earth’s crust that lies beneath ocean basins.', 'Crust Types', NULL, 42),
    (sub_interior_id, 'Mantle and Asthenosphere', 'The mantle lies below the crust and includes the upper mantle and lower mantle, while the asthenosphere is a semi-solid molten layer beneath the lithosphere.', 'Mantle Thickness ≈ 2900 km', 'The asthenosphere is a source of magma and lava but is not a part of the lithosphere.', '', 'Asthenosphere', 'A weak, ductile, semi-solid layer of the upper mantle located beneath the lithosphere.', 'Mantle and Asthenosphere', NULL, 43),
    (sub_interior_id, 'Earth’s Core', 'Earth’s core is made of nickel and iron and has two divisions: inner core and outer core.', 'Inner≈2200km; Outer≈1300km', 'The inner core is solid, while the outer core is liquid and shows magnetic properties.', '', 'Nife', 'The nickel and iron-rich material forming Earth’s core.', 'Core Composition and Structure', NULL, 44),
    (sub_interior_id, 'Earth’s Discontinuities', 'Discontinuities are boundaries inside Earth where seismic wave velocity changes due to differences in layer composition and density.', '', 'Major discontinuities include Conrad, Mohorovičić, Gutenberg, and Lehmann discontinuities.', '', 'Mohorovičić Discontinuity', 'The boundary between Earth’s crust and mantle where seismic wave velocity changes.', 'Earth’s Internal Boundaries', NULL, 45),
    (sub_interior_id, 'Plate Tectonics and Continental Drift', 'Plate tectonics explains that Earth’s lithosphere is broken into rigid plates that move due to convection currents in the mantle.', '', 'Plate Tectonics was given by McKenzie and Parker in 1967, while convection current theory was given by Arthur Holmes.', '', 'Lithosphere', 'The rigid outer layer of Earth consisting of the crust and uppermost solid mantle.', 'Plate Movement Theories', 'earth_tectonics_graphic_1778681708385.png', 46),
    (sub_interior_id, 'Earthquakes', 'An earthquake is the intense shaking of Earth’s surface caused by shifting plates and sudden energy release along fault lines.', '', 'The focus is the underground origin point of an earthquake, while the epicentre lies directly above it on Earth’s surface.', '', 'Epicentre', 'The point on Earth’s surface directly above the focus of an earthquake.', 'Earthquake Basics', NULL, 47),
    (sub_interior_id, 'Body Waves and Surface Waves', 'Earthquake waves are classified into body waves and surface waves, with body waves including P-waves and S-waves.', 'P-wave≈8km/s; S-wave≈4.6km/s', 'P-waves travel through solids, liquids, and gases, while S-waves travel only through solids.', '', 'Seismic Waves', 'Vibrations generated by earthquakes that travel through Earth’s interior or along its surface.', 'Earthquake Wave Types', NULL, 48),
    (sub_interior_id, 'Richter and Mercalli Scales', 'The Richter Scale measures earthquake magnitude, while the Mercalli Scale measures earthquake intensity.', 'Richter = 0-10; Mercalli = 1-12', 'Magnitude measures energy released, while intensity measures observed effects and damage.', '', 'Richter Scale', 'A scale used to measure the magnitude or energy released by an earthquake.', 'Earthquake Measurement', NULL, 49),
    (sub_interior_id, 'Earthquake Shadow Zone', 'The earthquake shadow zone is the area where certain seismic waves are not detected due to refraction and blocking inside Earth.', '', 'The S-wave shadow zone is larger than the P-wave shadow zone because S-waves cannot pass through the liquid outer core.', '', 'Shadow Zone', 'A region on Earth’s surface where seismic waves from an earthquake are not recorded.', 'Seismic Wave Behaviour', NULL, 50),
    (sub_interior_id, 'Types and Effects of Earthquakes', 'Earthquakes may be caused by collapse, explosions, tectonic movement, reservoirs, or volcanic eruptions.', '', 'Tsunami is a Japanese term for harbour waves and occurs when an earthquake takes place on the sea floor.', '', 'Tectonic Earthquake', 'An earthquake caused by movement of Earth’s tectonic plates.', 'Earthquake Types and Hazards', NULL, 51),
    (sub_interior_id, 'Tectonic Plates', 'The lithosphere is divided into seven major plates and several minor plates that move over the asthenosphere.', 'Major Plates = 7', 'Major plates include Pacific, North American, South American, African, Antarctic, Eurasian, and Australian plates.', '', 'Tectonic Plate', 'A large rigid section of Earth’s lithosphere that moves over the semi-fluid asthenosphere.', 'Major and Minor Plates', NULL, 52),
    (sub_interior_id, 'Plate Boundaries', 'Plate boundaries are of three types: divergent, convergent, and transform, depending on the movement of plates.', '', 'Divergent boundaries create new crust, convergent boundaries destroy crust, and transform boundaries neither create nor destroy crust.', '', 'Plate Boundary', 'The zone where two tectonic plates meet and interact through separation, collision, or sliding movement.', 'Types of Plate Boundaries', NULL, 53),
    (sub_interior_id, 'Ring of Fire', 'The Ring of Fire is a horseshoe-shaped zone around the Pacific Ocean with high earthquake and volcanic activity.', 'Volcanoes≈75%; Earthquakes≈90%', 'The Ring of Fire is formed due to plate tectonic activity around the Pacific Ocean.', '', 'Ring of Fire', 'A highly active seismic and volcanic belt surrounding the Pacific Ocean.', 'Global Tectonic Zones', NULL, 54);
END $$;

-- ====================================================================
-- SEED GEOGRAPHY MCQS
-- ====================================================================

-- First, ensure the main topics exist
INSERT INTO topics (id, name, subject)
SELECT gen_random_uuid(), 'Physical Geography', 'Geography'
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Physical Geography');

INSERT INTO topics (id, name, subject)
SELECT gen_random_uuid(), 'Indian Geography', 'Geography'
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'Indian Geography');

INSERT INTO topics (id, name, subject)
SELECT gen_random_uuid(), 'World Geography', 'Geography'
WHERE NOT EXISTS (SELECT 1 FROM topics WHERE name = 'World Geography');

-- Seed the 10 MCQs
-- Q1
INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
VALUES (
    (SELECT id FROM topics WHERE name = 'Physical Geography' LIMIT 1),
    'Which of the following rocks is an example of an Extrusive Igneous Rock?',
    '["Granite", "Basalt", "Limestone", "Marble"]'::jsonb,
    1,
    'Basalt is an extrusive igneous rock formed by the rapid cooling of lava on the Earth''s surface. Granite is an intrusive igneous rock.',
    1,
    ARRAY['rocks', 'physical-geography']
);

-- Q2
INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
VALUES (
    (SELECT id FROM topics WHERE name = 'Physical Geography' LIMIT 1),
    'The boundary that separates the crust and the mantle is known as:',
    '["Conrad Discontinuity", "Mohorovičić (Moho) Discontinuity", "Gutenberg Discontinuity", "Lehmann Discontinuity"]'::jsonb,
    1,
    'The Moho discontinuity lies between the crust and the upper mantle. Gutenberg separates the mantle from the outer core.',
    2,
    ARRAY['earth-interior', 'physical-geography']
);

-- Q3
INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
VALUES (
    (SELECT id FROM topics WHERE name = 'Physical Geography' LIMIT 1),
    'Which atmospheric layer contains the ozone layer that protects Earth from UV radiation?',
    '["Troposphere", "Stratosphere", "Mesosphere", "Thermosphere"]'::jsonb,
    1,
    'The ozone layer is located in the Stratosphere, approximately 30-35 km above the Earth''s surface.',
    1,
    ARRAY['atmosphere', 'climatology']
);

-- Q4
INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
VALUES (
    (SELECT id FROM topics WHERE name = 'Physical Geography' LIMIT 1),
    'The roaring forties, furious fifties, and shrieking sixties are names given to which type of planetary winds?',
    '["Trade Winds", "Westerlies", "Polar Easterlies", "Local Winds"]'::jsonb,
    1,
    'These are strong Westerly winds in the Southern Hemisphere that blow over the 40°S, 50°S, and 60°S latitudes. Their high speed is due to less landmass in the Southern Hemisphere.',
    2,
    ARRAY['winds', 'climatology']
);

-- Q5
INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
VALUES (
    (SELECT id FROM topics WHERE name = 'Indian Geography' LIMIT 1),
    'Which of the following Indian states does NOT share a border with Bangladesh?',
    '["West Bengal", "Meghalaya", "Manipur", "Tripura"]'::jsonb,
    2,
    'India''s border with Bangladesh is shared by West Bengal, Meghalaya, Mizoram, Tripura, and Assam. Manipur borders Myanmar.',
    2,
    ARRAY['indian-borders', 'political-geography']
);

-- Q6
INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
VALUES (
    (SELECT id FROM topics WHERE name = 'Indian Geography' LIMIT 1),
    'The western coastal plain of India is famous for backwaters locally known as ''Kayals''. In which state are they primarily found?',
    '["Gujarat", "Maharashtra", "Kerala", "Karnataka"]'::jsonb,
    2,
    'Kayals are shallow lagoons or backwaters found along the Malabar Coast in Kerala. The Punnamada Kayal is famous for the Nehru Trophy Boat Race.',
    1,
    ARRAY['coastal-plains', 'indian-geography']
);

-- Q7
INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
VALUES (
    (SELECT id FROM topics WHERE name = 'Indian Geography' LIMIT 1),
    'Which river is known as the "Sorrow of Bihar" due to its frequent devastating floods?',
    '["Damodar", "Kosi", "Son", "Gandak"]'::jsonb,
    1,
    'The Kosi river is infamous for shifting its course and causing heavy floods in Bihar, earning it the title "Sorrow of Bihar".',
    1,
    ARRAY['indian-rivers', 'drainage-system']
);

-- Q8
INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
VALUES (
    (SELECT id FROM topics WHERE name = 'Indian Geography' LIMIT 1),
    'The "Golden Revolution" in India is associated with the production of:',
    '["Oil Seeds", "Milk and Dairy", "Fruit / Honey / Horticulture", "Fish"]'::jsonb,
    2,
    'The Golden Revolution relates to the massive increase in the production of fruits, honey, and overall horticulture crops.',
    2,
    ARRAY['agriculture', 'economic-geography']
);

-- Q9
INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
VALUES (
    (SELECT id FROM topics WHERE name = 'World Geography' LIMIT 1),
    'Which is the deepest known point in the Earth''s oceans?',
    '["Sunda Trench", "Puerto Rico Trench", "Challenger Deep", "Eurasian Basin"]'::jsonb,
    2,
    'Challenger Deep is the deepest known point in the Mariana Trench, located in the Pacific Ocean, at a depth of about 11 km.',
    1,
    ARRAY['oceanography', 'world-geography']
);

-- Q10
INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
VALUES (
    (SELECT id FROM topics WHERE name = 'World Geography' LIMIT 1),
    'The state animal of Manipur, the Sangai deer, is primarily found in which of the following National Parks?',
    '["Kaziranga National Park", "Nokrek National Park", "Keibul Lamjao National Park", "Namdapha National Park"]'::jsonb,
    2,
    'The Keibul Lamjao National Park (the world''s only floating national park on Loktak Lake) is the exclusive natural habitat of the endangered Sangai deer.',
    3,
    ARRAY['national-parks', 'environment']
);
