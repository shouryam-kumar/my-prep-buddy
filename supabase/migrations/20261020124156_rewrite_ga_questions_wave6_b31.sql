-- M5.5 wave 6-b31: real options for 15 placeholder GA & GS questions, written
-- from each topic's cards and spot-checked. They are re-activated; 0 that
-- couldn't become a sound single-answer question stay inactive. Only rows that
-- still have placeholder options change, so re-running is a no-op.
with v(id, question_text, options, correct_option, explanation) as (values
('068a5221-21dc-40dd-a6d8-32853774d7e0'::uuid, 'Which region served as the base of Sher Shah Suri''s power during his rise against the Mughals?', '["Bihar", "Malwa", "Gujarat", "Punjab"]'::jsonb, 0, 'Sher Shah first consolidated his authority in Bihar, which became the base from which he expanded and challenged Humayun.'),
('1037fb55-881a-4a27-a85f-6fa01c8ab01b'::uuid, 'Under Sher Shah Suri''s land revenue reforms, what share of the produce was fixed as the state''s demand?', '["One-half", "One-third", "One-fourth", "One-sixth"]'::jsonb, 1, 'Sher Shah assessed revenue on measured land and its yield, fixing the state''s share at one-third of the average produce.'),
('3186b87a-07bf-457f-ae95-e906145af0ef'::uuid, 'What were the roadside inns built by Sher Shah Suri, which also served as postal stations, called?', '["Parganas", "Pattas", "Sarais", "Iqtas"]'::jsonb, 2, 'Sher Shah built sarais at regular intervals along major roads for travellers and merchants, and they also served as posts in his postal system.'),
('3bfa6ac0-da5b-401f-a210-c4669af5404d'::uuid, 'Which Afghan ruler defeated Humayun and founded the Sur Empire in North India?', '["Ibrahim Lodi", "Islam Shah Suri", "Bahlul Lodi", "Sher Shah Suri"]'::jsonb, 3, 'Sher Shah Suri defeated Humayun and established the Sur Empire, introducing reforms that later influenced Mughal administration.'),
('475b95b3-63d7-4a6b-a5f1-f2978124dd27'::uuid, 'In which year did Sher Shah Suri defeat Humayun at the Battle of Chausa?', '["1539", "1526", "1540", "1556"]'::jsonb, 0, 'Sher Shah defeated Humayun at the Battle of Chausa in 1539, after which he assumed the title of Sher Shah.'),
('4f3fba2e-248d-44f6-8ce1-3e1fdff49600'::uuid, 'The Rupiya, the standard coin introduced by Sher Shah Suri and ancestor of the modern rupee, was made of which metal?', '["Gold", "Silver", "Copper", "Bronze"]'::jsonb, 1, 'Sher Shah introduced the Rupiya as a standardized silver coin, which is regarded as the ancestor of the modern rupee.'),
('5a25d30c-d7c0-4c9d-8f73-3b7bba8b65da'::uuid, 'In Sher Shah Suri''s revenue system, what was the Qabuliyat?', '["A state document stating the land held and tax to be paid", "A land grant given to officers in lieu of salary", "The cultivator''s written acceptance of his revenue liability", "A tax collected from non-Muslim subjects"]'::jsonb, 2, 'The Qabuliyat was a written agreement by which the cultivator accepted the assessed revenue; it complemented the Patta issued by the state.'),
('6983a067-fd9f-4adf-b062-2da9ec1f026a'::uuid, 'Under Sher Shah Suri''s administration, the sarkars (districts) were further divided into which units?', '["Subas", "Iqtas", "Mansabs", "Parganas"]'::jsonb, 3, 'Sher Shah organised his empire into sarkars, each subdivided into parganas, which made supervision and revenue collection more efficient.'),
('94d61650-59b0-44c7-b140-c54cb9ed078c'::uuid, 'The Grand Trunk Road, improved by Sher Shah Suri, connected which two regions?', '["Bengal in the east and the northwest frontier", "Delhi and Daulatabad in the Deccan", "Agra and the port of Surat in the west", "Lahore and Multan within Punjab"]'::jsonb, 0, 'The Grand Trunk Road linked Bengal with the northwestern regions of the subcontinent, aiding trade, communication and military movement.'),
('9638b324-8e1f-4090-9a27-f400ba4c61d0'::uuid, 'The Battle of Kannauj (1540), in which Sher Shah forced Humayun into exile, is also known as the Battle of:', '["Chausa", "Bilgram", "Khanwa", "Panipat"]'::jsonb, 1, 'The Battle of Kannauj, also called the Battle of Bilgram, was fought in 1540; Sher Shah''s victory drove Humayun into exile and established the Sur Empire.'),
('b369b23a-9107-4964-bc77-5a5760a6c9bb'::uuid, 'Who served Sher Shah Suri and later refined the measurement-based land revenue system under Akbar?', '["Abul Fazl", "Birbal", "Raja Todar Mal", "Raja Man Singh"]'::jsonb, 2, 'Raja Todar Mal worked under Sher Shah and later, as Akbar''s revenue minister, developed the measurement-based assessment into the Dahsala system.'),
('d526a9de-8910-4782-bfa9-e39072e3d373'::uuid, 'Which Mughal emperor adopted and expanded many of Sher Shah Suri''s administrative and revenue reforms?', '["Babur", "Jahangir", "Aurangzeb", "Akbar"]'::jsonb, 3, 'Sher Shah''s reforms influenced later Mughal governance, and Akbar in particular adopted and expanded several of his innovations.'),
('e060a381-2546-4234-bbb3-538ed210bace'::uuid, 'Farid Khan, later known as Sher Shah Suri, earned the title ''Sher Khan'' for which act?', '["Killing a tiger", "Defeating Humayun at Chausa", "Capturing the fort of Chunar", "Conquering Bengal"]'::jsonb, 0, 'Farid Khan was given the title Sher Khan after killing a tiger; he later took the title Sher Shah after defeating Humayun.'),
('eb4b6f5b-c9a9-4976-b845-2c094519df57'::uuid, 'During which period did the Sur Empire rule North India, displacing the Mughals?', '["1526 to 1540", "1540 to 1555", "1556 to 1605", "1451 to 1526"]'::jsonb, 1, 'The Sur Empire, founded by Sher Shah Suri, lasted from 1540 to 1555, when Humayun regained his throne.'),
('fa46afab-21cc-495d-b894-c5237a85ffd9'::uuid, 'Under Sher Shah Suri, what was the Patta?', '["The cultivator''s written acceptance of his revenue liability", "A royal order granting tax-free land to scholars", "A state document stating the land held and revenue to be paid", "A register of soldiers and their horses"]'::jsonb, 2, 'The Patta was an official document given to the cultivator specifying the land held and the revenue due, which increased transparency.')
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
