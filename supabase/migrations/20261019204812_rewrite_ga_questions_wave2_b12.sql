-- M5.5 wave 2-b12: real options for 10 placeholder GA & GS questions, written
-- from each topic's cards and spot-checked. They are re-activated; 0 that
-- couldn't become a sound single-answer question stay inactive. Only rows that
-- still have placeholder options change, so re-running is a no-op.
with v(id, question_text, options, correct_option, explanation) as (values
('0eaf69d4-5b23-452c-89f4-b0e2ebf6a3bd'::uuid, 'Which is the largest country in the world by area?', '["Russia", "Canada", "China", "United States"]'::jsonb, 0, 'Russia is the largest country in the world by area, stretching across eastern Europe and northern Asia.'),
('26e9ba20-e662-4982-ae53-5d4ad7c746bf'::uuid, 'Which are the largest and the smallest continents by area, respectively?', '["Africa and Europe", "Asia and Australia", "Asia and Europe", "Africa and Australia"]'::jsonb, 1, 'Asia is the largest continent by area and population, while Australia is the smallest continent.'),
('48d3287c-1bda-42b1-9747-07b1234533dd'::uuid, 'Which is the smallest sovereign country in the world by area?', '["Monaco", "San Marino", "Vatican City", "Liechtenstein"]'::jsonb, 2, 'Vatican City, an independent city-state located within Rome, Italy, is the smallest sovereign country in the world by area.'),
('708c9486-1d35-4ebb-b268-3674ac29f90d'::uuid, 'Which is the deepest known ocean trench in the world?', '["Puerto Rico Trench", "Tonga Trench", "Java (Sunda) Trench", "Mariana Trench"]'::jsonb, 3, 'The Mariana Trench in the western Pacific Ocean is the deepest known ocean trench; its deepest point is the Challenger Deep.'),
('a4818820-0281-419f-b4e4-9c2fdcaa352b'::uuid, 'Which is the highest mountain peak in the world above mean sea level?', '["Mount Everest", "K2 (Godwin-Austen)", "Kangchenjunga", "Mount Kilimanjaro"]'::jsonb, 0, 'Mount Everest, about 8,849 metres high in the Himalayas on the Nepal-China (Tibet) border, is the highest peak above mean sea level.'),
('cbc65fae-95c1-4466-8111-fddb921bc352'::uuid, 'Which river is generally regarded as the longest, and which has the largest discharge, respectively?', '["Amazon and Nile", "Nile and Amazon", "Nile and Congo", "Yangtze and Amazon"]'::jsonb, 1, 'The Nile is commonly treated as the world''s longest river, while the Amazon has the largest discharge and drainage basin.'),
('e1026ae9-e7ca-4fa8-bf1c-3f391ef4c7e6'::uuid, 'Which is the largest desert overall, and which is the largest hot desert, respectively?', '["Sahara and Arabian Desert", "Gobi and Sahara", "Antarctica and Sahara", "Arctic and Kalahari"]'::jsonb, 2, 'Antarctica is the largest desert overall because it receives extremely low precipitation, while the Sahara in North Africa is the largest hot desert.'),
('e3af08a6-fa1d-4d6d-b5de-60075b5ba9e3'::uuid, 'Which is the largest island in the world?', '["New Guinea", "Borneo", "Madagascar", "Greenland"]'::jsonb, 3, 'Greenland is the largest island in the world; Australia is larger but is classified as a continent, not an island.'),
('e647f5c8-1fa1-48a1-ad78-0f68d72abf71'::uuid, 'Which is the largest and deepest ocean on Earth?', '["Atlantic Ocean", "Pacific Ocean", "Indian Ocean", "Southern Ocean"]'::jsonb, 1, 'The Pacific Ocean is the largest and deepest ocean on Earth and contains the Mariana Trench.'),
('f3aef3e6-33a5-4b8a-b744-9ea4ee7ce018'::uuid, 'Why does the Pacific Ring of Fire experience frequent earthquakes and volcanoes?', '["It lies over a single stable continental shield", "It lies along divergent mid-ocean ridges only", "It follows active plate boundaries, mainly subduction zones", "It lies over a single mid-plate hotspot"]'::jsonb, 2, 'The Ring of Fire follows active plate boundaries, especially subduction zones where oceanic plates sink beneath other plates, causing frequent earthquakes and volcanism.')
), u as (
  update questions q set
    question_text = v.question_text,
    options = v.options,
    correct_option = v.correct_option,
    explanation = v.explanation,
    is_active = true
  from v
  where q.id = v.id and not q.is_active and q.options::text ilike '%option a%'
  returning q.id
)
select count(*) from u;
