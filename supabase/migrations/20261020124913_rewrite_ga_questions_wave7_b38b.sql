-- M5.5 wave 7-b38b: real options for 13 placeholder GA & GS questions, written
-- from each topic's cards and spot-checked. They are re-activated; 0 that
-- couldn't become a sound single-answer question stay inactive. Only rows that
-- still have placeholder options change, so re-running is a no-op.
with v(id, question_text, options, correct_option, explanation) as (values
('bfa248ea-db6d-4635-b530-39b97943a83e'::uuid, 'Which strategically important gulf lies between Iran and the Arabian Peninsula?', '["Gulf of Aden", "Persian Gulf", "Gulf of Mexico", "Gulf of Mannar"]'::jsonb, 1, 'The Persian Gulf lies between Iran and the Arabian Peninsula and is a key route for petroleum trade.'),
('cdeaca17-edbd-41c4-864a-d8ff8f13e638'::uuid, 'What is the capital of Australia?', '["Sydney", "Melbourne", "Canberra", "Perth"]'::jsonb, 2, 'Canberra, a planned administrative city, is the capital of Australia, though Sydney and Melbourne are larger cities.'),
('e1a80a96-0143-424e-8417-6395bf6dfd7c'::uuid, 'The strategically important Strait of Hormuz connects the Persian Gulf with which water body?', '["Red Sea", "Gulf of Aden", "Caspian Sea", "Gulf of Oman"]'::jsonb, 3, 'The Strait of Hormuz links the Persian Gulf with the Gulf of Oman and is a major route for oil shipments.'),
('f3e4ccc2-12ad-49ad-8397-8e00982cc47f'::uuid, 'The Panama Canal connects which two oceans?', '["Atlantic and Pacific", "Atlantic and Indian", "Pacific and Indian", "Arctic and Atlantic"]'::jsonb, 0, 'The Panama Canal connects the Atlantic and Pacific Oceans, sparing ships the long voyage around South America; the Suez Canal links the Mediterranean and Red Sea.'),
('f56d2d85-764b-4163-b516-e20bbd126424'::uuid, 'Which river forms part of the natural boundary between the United States and Mexico?', '["Mississippi", "Rio Grande", "Missouri", "St. Lawrence"]'::jsonb, 1, 'The Rio Grande forms a natural river boundary between the United States and Mexico.'),
('01eb064d-a9c6-403f-9b0a-f1c9a5959906'::uuid, 'Which is the largest hot desert in the world?', '["Arabian Desert", "Gobi Desert", "Sahara Desert", "Kalahari Desert"]'::jsonb, 2, 'The Sahara in Africa is the largest hot desert, while Antarctica is the largest cold desert.'),
('2e9e4b1a-b26b-4a77-8c11-e57b2bb23921'::uuid, 'Which is the smallest of the seven continents?', '["Europe", "Antarctica", "South America", "Australia"]'::jsonb, 3, 'Australia is the smallest of the seven continents, while Asia is the largest.'),
('3c2e8b71-6a4d-49f2-86c1-22869af9f5c2'::uuid, 'The Andes, the longest continental mountain range, run along the western edge of which continent?', '["South America", "North America", "Africa", "Asia"]'::jsonb, 0, 'The Andes run along the western edge of South America and were formed by the Nazca Plate subducting beneath the South American Plate.'),
('550e0a77-dbcf-4dc4-a98f-760e9bb84e31'::uuid, 'The Himalayas were formed by the collision of which two tectonic plates?', '["Pacific and Eurasian plates", "Indian and Eurasian plates", "African and Eurasian plates", "Indian and Arabian plates"]'::jsonb, 1, 'The Himalayas are young fold mountains formed by the collision of the Indian Plate with the Eurasian Plate.'),
('5905d5f8-9c07-48d3-8a4a-425bfadba118'::uuid, 'Which is the largest freshwater lake in the world by surface area?', '["Lake Baikal", "Lake Victoria", "Lake Superior", "Lake Tanganyika"]'::jsonb, 2, 'Lake Superior in North America is the largest freshwater lake by area, while the Caspian Sea is the largest inland water body.'),
('5fcdb78a-231b-4714-8cb0-313dac32aff1'::uuid, 'The Ural Mountains form a traditional boundary between which two continents?', '["Europe and Africa", "North and South America", "Asia and Africa", "Europe and Asia"]'::jsonb, 3, 'The Ural Mountains in Russia are regarded as the traditional boundary between Europe and Asia.'),
('7fa44fae-4ad7-4250-8f67-d080f8c7431b'::uuid, 'Which major river of Russia flows into the Caspian Sea?', '["Volga", "Danube", "Mekong", "Yangtze"]'::jsonb, 0, 'The Volga, Europe''s longest river, flows through Russia and drains into the Caspian Sea.'),
('beeb9592-a387-45a5-85fa-30c5ecfb48fb'::uuid, 'Which is the largest and deepest of the five oceans?', '["Atlantic Ocean", "Pacific Ocean", "Indian Ocean", "Southern Ocean"]'::jsonb, 1, 'The Pacific Ocean is the largest and deepest ocean, while the Arctic Ocean is the smallest and shallowest.')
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
