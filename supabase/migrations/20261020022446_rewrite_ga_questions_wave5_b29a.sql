-- M5.5 wave 5-b29a: real options for 10 placeholder GA & GS questions, written
-- from each topic's cards and spot-checked. They are re-activated; 1 that
-- couldn't become a sound single-answer question stay inactive. Only rows that
-- still have placeholder options change, so re-running is a no-op.
with v(id, question_text, options, correct_option, explanation) as (values
('065a6fa7-5f41-4db6-b997-d4a63a49c8cf'::uuid, 'Who was the Chairman of the Drafting Committee of the Constituent Assembly of India?', '["Rajendra Prasad", "B.N. Rau", "B.R. Ambedkar", "K.M. Munshi"]'::jsonb, 2, 'Dr. B.R. Ambedkar chaired the Drafting Committee of the Constituent Assembly. He is regarded as the chief architect of the Indian Constitution.'),
('0f582ac1-c77e-4f38-a155-eb44816575ca'::uuid, 'Rabindranath Tagore renounced his British knighthood in protest against which event?', '["Partition of Bengal (1905)", "Jallianwala Bagh massacre (1919)", "Arrest of Gandhi (1922)", "Hanging of Bhagat Singh (1931)"]'::jsonb, 1, 'Tagore renounced his knighthood in 1919 in protest against the Jallianwala Bagh massacre in Amritsar. The act became a powerful protest against colonial rule.'),
('1f55d596-18c5-4b35-9be2-9995606c0fd7'::uuid, 'Bipin Chandra Pal formed the famous ''Lal-Bal-Pal'' trio of Extremist leaders with which two leaders?', '["Lala Har Dayal and Balwant Phadke", "Lala Har Dayal and Bal Gangadhar Tilak", "Lala Lajpat Rai and Barindra Kumar Ghosh", "Lala Lajpat Rai and Bal Gangadhar Tilak"]'::jsonb, 3, 'Lal-Bal-Pal refers to Lala Lajpat Rai, Bal Gangadhar Tilak and Bipin Chandra Pal. Pal, a journalist from Bengal, strongly promoted Swadeshi and national education.'),
('2f9e7d4d-1197-4173-8587-99e27f4850e8'::uuid, 'Annie Besant founded the All India Home Rule League in September 1916 at which place?', '["Madras", "Poona", "Belgaum", "Calcutta"]'::jsonb, 0, 'Annie Besant launched the All India Home Rule League at Madras (Adyar) in September 1916. Tilak''s separate league had been founded earlier that year at Belgaum.'),
('41980342-4363-45b6-b9c0-fa79087e9073'::uuid, 'Which army did Subhas Chandra Bose lead against British rule during the Second World War?', '["Hindustan Republican Army", "Khudai Khidmatgar", "Indian National Army", "Ghadar Army"]'::jsonb, 2, 'Subhas Chandra Bose, known as Netaji, led the Indian National Army (Azad Hind Fauj) and formed the Azad Hind Government during World War II.'),
('4658f797-ebfd-41d5-9db2-31d0c7b2ca28'::uuid, 'Which movement, launched by Mahatma Gandhi in August 1942, carried the slogan ''Do or Die''?', '["Non-Cooperation Movement", "Quit India Movement", "Civil Disobedience Movement", "Individual Satyagraha"]'::jsonb, 1, 'Gandhi gave the call ''Do or Die'' at the Bombay session of August 1942, launching the Quit India Movement.'),
('61b2fe07-8730-4a4b-9180-e01282de1d2b'::uuid, 'Jawaharlal Nehru presided over which 1929 Congress session that adopted Purna Swaraj as its goal?', '["Karachi", "Lucknow", "Haripura", "Lahore"]'::jsonb, 3, 'Nehru presided over the Lahore Session of December 1929, where the Congress adopted Purna Swaraj (complete independence) as its goal.'),
('7801e683-908e-469a-8b0c-96a0a71fd135'::uuid, 'The nationalist weekly ''Harijan'', started in 1933, was published by which leader?', '["Mahatma Gandhi", "B.R. Ambedkar", "Bal Gangadhar Tilak", "Jawaharlal Nehru"]'::jsonb, 0, 'Mahatma Gandhi started the weekly Harijan in 1933; he had earlier edited Young India. Such newspapers spread nationalist ideas across India.'),
('9d8bcd11-ee0b-453d-8e8d-d24b7587754a'::uuid, 'At which Congress session of 1907 did the party split between the Moderates and the Extremists?', '["Calcutta", "Benares", "Surat", "Lucknow"]'::jsonb, 2, 'The Congress split into Moderates and Extremists at the Surat Session of 1907. The two groups reunited at the Lucknow Session of 1916.'),
('a8c06edf-e422-4b14-86c1-0550272d7226'::uuid, 'Which battle of 1757 marked the beginning of British political dominance in India?', '["Battle of Buxar", "Battle of Plassey", "Third Battle of Panipat", "Battle of Wandiwash"]'::jsonb, 1, 'The Battle of Plassey (1757), in which Robert Clive defeated Siraj-ud-Daulah, began British political dominance in India and opens the modern history timeline.')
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
