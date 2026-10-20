-- M5.5 wave 5-b29c: real options for 10 placeholder GA & GS questions, written
-- from each topic's cards and spot-checked. They are re-activated; 1 that
-- couldn't become a sound single-answer question stay inactive. Only rows that
-- still have placeholder options change, so re-running is a no-op.
with v(id, question_text, options, correct_option, explanation) as (values
('619309f9-fa00-449e-8702-de6905e449ed'::uuid, 'The Bengali weekly ''Jugantar'', which gave its name to a revolutionary group, was started in 1906 by whom?', '["Barindra Kumar Ghosh", "Sachindranath Sanyal", "Chandrashekhar Azad", "Lala Har Dayal"]'::jsonb, 0, 'Barindra Kumar Ghosh, with Bhupendranath Dutta, started the weekly Jugantar in 1906. The Jugantar group became a major revolutionary organisation in Bengal.'),
('6aa1aa03-b0e6-483a-bcae-d730590c0857'::uuid, 'Which leader was acquitted in the Alipore Bomb Case (1908–09), defended by C.R. Das?', '["Barindra Kumar Ghosh", "Aurobindo Ghosh", "Khudiram Bose", "Ullaskar Dutt"]'::jsonb, 1, 'In the Alipore Bomb Case, Aurobindo Ghosh was defended by C.R. Das and acquitted, while Barindra Kumar Ghosh and others were convicted.'),
('8981613c-6059-47d7-8cae-2f8169416e8c'::uuid, 'What was the main demand of the Home Rule Movement launched in 1916?', '["Complete independence outside the Empire", "Self-government within the British Empire", "Separate electorates for minorities", "Abolition of the princely states"]'::jsonb, 1, 'Inspired by the Irish Home Rule movement, the Home Rule Leagues demanded self-government for India within the British Empire.'),
('9c41a49f-51c9-4e03-914e-8eacb8359e9e'::uuid, 'In the Komagata Maru incident of 1914, Indian passengers were denied entry into which country?', '["United States", "Australia", "South Africa", "Canada"]'::jsonb, 3, 'The Komagata Maru''s Indian passengers were refused entry into Canada in 1914 under exclusionary immigration rules, fuelling anti-colonial anger.'),
('b0bfed21-8d77-4bab-8884-ca4728654f0a'::uuid, 'Revolutionary nationalism in India gained momentum after which event?', '["Ilbert Bill controversy (1883)", "Vernacular Press Act (1878)", "Partition of Bengal (1905)", "Morley-Minto Reforms (1909)"]'::jsonb, 2, 'Revolutionary nationalism gained momentum after the Partition of Bengal in 1905, when many young nationalists lost faith in constitutional methods.'),
('c258e6f7-0e76-4011-b1d3-a7a3208b5773'::uuid, 'Abhinav Bharat, a secret revolutionary society of Maharashtra, was founded by whom?', '["Savarkar brothers", "Chapekar brothers", "Ali brothers", "Ghosh brothers"]'::jsonb, 0, 'Abhinav Bharat was founded in 1904 by the Savarkar brothers, Vinayak and Ganesh, and became a leading revolutionary group outside Bengal.'),
('c3ab5b43-8834-4115-8ce4-58f7404761f9'::uuid, 'India House, a centre of Indian revolutionary students abroad, was established in which city?', '["Paris", "Berlin", "London", "Tokyo"]'::jsonb, 2, 'India House was established in London in 1905 by Shyamji Krishna Varma and became a hub for Indian nationalists such as V.D. Savarkar.'),
('e32483a0-8523-4b7f-b5ec-693c54d2e855'::uuid, 'Which book on the revolt of 1857 was written by V.D. Savarkar?', '["The Great Rebellion", "Eighteen Fifty-Seven", "The Indian War of Independence 1857", "The Sepoy Mutiny and the Revolt of 1857"]'::jsonb, 2, 'V.D. Savarkar wrote The Indian War of Independence 1857, presenting the revolt as a national war of independence; the book inspired many revolutionaries.'),
('ed857e6b-582b-4536-9c30-46b9ee58669c'::uuid, 'Bal Gangadhar Tilak founded his Home Rule League in April 1916 at which place?', '["Madras", "Belgaum", "Calcutta", "Nagpur"]'::jsonb, 1, 'Tilak founded his Home Rule League at Belgaum in April 1916; it worked in Maharashtra (excluding Bombay city), Karnataka, the Central Provinces and Berar.'),
('f4336bce-1027-4bf8-96f4-1d1a58a9fafa'::uuid, 'Through which newspapers did Annie Besant campaign for Home Rule?', '["New India and Commonweal", "Kesari and Maratha", "Young India and Navajivan", "Bengalee and Amrita Bazar Patrika"]'::jsonb, 0, 'Annie Besant spread the Home Rule demand through her newspapers New India and Commonweal during the First World War.')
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
