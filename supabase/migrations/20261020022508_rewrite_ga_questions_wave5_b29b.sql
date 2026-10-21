-- M5.5 wave 5-b29b: real options for 10 placeholder GA & GS questions, written
-- from each topic's cards and spot-checked. They are re-activated; 1 that
-- couldn't become a sound single-answer question stay inactive. Only rows that
-- still have placeholder options change, so re-running is a no-op.
with v(id, question_text, options, correct_option, explanation) as (values
('bbc2f886-d68b-47d4-bc89-a7dd16047a9c'::uuid, 'Which organisation was founded by Gopal Krishna Gokhale in 1905?', '["Indian Association", "Social Service League", "Prarthana Samaj", "Servants of India Society"]'::jsonb, 3, 'Gokhale, a Moderate leader and political mentor of Gandhi, founded the Servants of India Society in 1905 to train workers for public service.'),
('c71f3217-08f1-4f58-bcba-707aa0ad1a7d'::uuid, 'Which early nationalist leader is popularly known as the ''Grand Old Man of India''?', '["Dadabhai Naoroji", "Surendranath Banerjee", "Pherozeshah Mehta", "W.C. Bonnerjee"]'::jsonb, 0, 'Dadabhai Naoroji is known as the Grand Old Man of India. He highlighted the economic impact of colonial rule and shaped early nationalist thought.'),
('d07af7f3-b648-4b4a-b661-398eb10acdc8'::uuid, 'Lala Lajpat Rai received fatal injuries in 1928 while leading a protest against which?', '["Rowlatt Act", "Simon Commission", "Cripps Mission", "Partition of Bengal"]'::jsonb, 1, 'Lala Lajpat Rai, the Lion of Punjab, was injured in a police lathi charge at Lahore during the anti-Simon Commission protest in 1928 and died soon after.'),
('ec1b77a2-c398-43ad-a4f8-8d3bc34b6510'::uuid, 'Who gave the slogan ''Swaraj is my birthright and I shall have it''?', '["Lala Lajpat Rai", "Aurobindo Ghosh", "Bal Gangadhar Tilak", "Bipin Chandra Pal"]'::jsonb, 2, 'Bal Gangadhar Tilak gave this slogan. He shifted nationalism from moderate constitutionalism to assertive mass politics.'),
('ec1c90aa-163f-4aba-b741-2803953e0d18'::uuid, 'In which book did Dadabhai Naoroji explain his Drain Theory of wealth flowing from India to Britain?', '["Economic History of India", "Hind Swaraj", "Gita Rahasya", "Poverty and Un-British Rule in India"]'::jsonb, 3, 'Naoroji set out the Drain Theory in Poverty and Un-British Rule in India, arguing that British policies transferred Indian wealth to Britain without adequate return.'),
('f0b9337a-3f3f-4f9b-8f13-f35e04917af1'::uuid, 'Which leader, known as the ''Iron Man of India'', secured the integration of the princely states?', '["Sardar Vallabhbhai Patel", "Jawaharlal Nehru", "Rajendra Prasad", "C. Rajagopalachari"]'::jsonb, 0, 'Sardar Vallabhbhai Patel, the Iron Man of India, secured the accession of the princely states and helped create a unified Indian Union.'),
('18ad1bb8-c088-4cc6-adf6-83f3481f3295'::uuid, 'The Ghadar Movement, which sought to end British rule by armed revolt, originated among Indians in which region?', '["South Africa", "North America", "Japan", "Britain"]'::jsonb, 1, 'The Ghadar Movement originated among Indian immigrants in North America (the USA and Canada) and aimed to overthrow British rule through armed revolt.'),
('1c20d2bf-5b77-4e0f-8aaf-a1d2313cd2c3'::uuid, 'The Lucknow Pact of 1916 was an agreement between the Indian National Congress and which body?', '["Hindu Mahasabha", "Swaraj Party", "Unionist Party", "All India Muslim League"]'::jsonb, 3, 'The Lucknow Pact of 1916 was signed between the Congress and the Muslim League to present common constitutional demands. The same session also reunited the Moderates and Extremists.'),
('3c544a9d-cd95-4895-88a9-710ed1090051'::uuid, 'The Ghadar Party, founded in 1913, had its headquarters in which city?', '["Vancouver", "New York", "San Francisco", "Berlin"]'::jsonb, 2, 'The Ghadar Party, founded in 1913 with Sohan Singh Bhakna as president and Lala Har Dayal as a leading figure, was headquartered in San Francisco.'),
('5bd6d8d7-a928-44f1-b47f-25de14d3e964'::uuid, 'Which journal did Shyamji Krishna Varma publish from London to promote Indian nationalism?', '["Bande Mataram", "Talwar", "Ghadar", "The Indian Sociologist"]'::jsonb, 3, 'Shyamji Krishna Varma, founder of India House, published The Indian Sociologist from London and offered scholarships to Indian students abroad.')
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
