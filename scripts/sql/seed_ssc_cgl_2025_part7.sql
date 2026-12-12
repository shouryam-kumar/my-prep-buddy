BEGIN;

DO $$
BEGIN

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: 
 1. Some teachers are writers. 
 2. Some writers are poets. 
 Conclusions: 
 I. Some teachers are poets. 
 II. All poets are teachers.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statement: 
 1. Some teachers are writers. 
 2. Some writers are poets. 
 Conclusions: 
 I. Some teachers are poets. 
 II. All poets are teachers.', '["Only I follows", "Only II follows", "Both I and II follow", "Neither I nor II follows"]'::jsonb, 3, 'Statement: 
 1. Some teachers are writers. 
 2. Some writers are poets. 
 From the given statements possible Venn diagram will be. 
 Conclusions: 
 I. Some teachers are poets. (False, there is no relation between teachers and poets). 
 II. All poets are teachers. (False, some teachers are writers and some writers are poets, so that means all poets are not teachers).
 So, Neither I nor II follows. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: 
 The increasing use of artificial intelligence in healthcare improves diagnosis accuracy but raises concerns about data privacy.
 Assumptions: 
 I. AI can improve medical diagnosis. 
 II. Data privacy is a concern in healthcare technology. III. AI benefits outweigh privacy concerns.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statement: 
 The increasing use of artificial intelligence in healthcare improves diagnosis accuracy but raises concerns about data privacy.
 Assumptions: 
 I. AI can improve medical diagnosis. 
 II. Data privacy is a concern in healthcare technology. III. AI benefits outweigh privacy concerns.', '["Only I and II are implicit", "Only II and III are implicit", "Only I is implicit", "All I, II and III are implicit"]'::jsonb, 0, 'Statement: 
 The increasing use of artificial intelligence in healthcare improves diagnosis accuracy but raises concerns about data privacy.
 Assumptions: 
 I. AI can improve medical diagnosis. 
 Yes — this is directly implied by “improves diagnosis accuracy”. 
 II. Data privacy is a concern in healthcare technology. 
 Yes — clearly implied by “raises concerns about data privacy”. 
 III. AI benefits outweigh privacy concerns. 
 No — the statement only mentions both benefit and concern; it does not compare them or say one outweighs the other.
 So, Only I and II are implicit. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If MONEY is written as NPOFZ, how will PAPER be writteCno?pyright © 2026 Adda247') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If MONEY is written as NPOFZ, how will PAPER be writteCno?pyright © 2026 Adda247', '["QBQFS", "QBQER", "QBQFR", "QBRFS"]'::jsonb, 0, 'Given: If MONEY is written as NPOFZ. 
 Logic: Letters are increasing + 1 place. 
 For, MONEY - NPOFZ 
 M + 1 = N, O + 1 = P, N + 1 = O, E + 1 = F, Y + 1 = Z 
 Similarly, 
 PAPER - ? 
 P + 1 = Q, A + 1 = B, P + 1 = Q, E + 1 = F, R + 1 = S 
 So, PAPER is written as QBQFS. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'M is the father of N. N is the brother of P. How is M related to P?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'M is the father of N. N is the brother of P. How is M related to P?', '["Uncle", "Father", "Grandfather", "Brother"]'::jsonb, 1, 'Given: M is the father of N. N is the brother of P. 
 From the given information blood relation diagram will be. 
 So, M is father of P. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In a code language: TRAIN → 59321 and COLD → 4826. How is CARD coded?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'In a code language: TRAIN → 59321 and COLD → 4826. How is CARD coded?', '["3216", "4396", "3156", "4193"]'::jsonb, 1, 'Given: In a code language: TRAIN → 59321 and COLD → 4826. 
 Logic: Direct coding is given. 
 For, TRAIN → 59321 
 T = 5, R = 9, A = 3, I = 2, N = 1 
 For, COLD → 4826 
 C = 4, O = 8, L = 7, D = 6 
 Similarly, 
 CARD → ? 
 C = 4, A = 3, R = 9, D = 6 
 So, CARD → 4396 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘+’ means ‘×’, ‘×’ means ‘-’, ‘-’ means ‘÷’, ‘÷’ means ‘+’, then which is correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘+’ means ‘×’, ‘×’ means ‘-’, ‘-’ means ‘÷’, ‘÷’ means ‘+’, then which is correct?', '["8 + 2 \u00d7 4 - 2 = 14", "6 \u00f7 3 + 2 \u00d7 1 = 8", "9 - 3 \u00f7 3 + 1 = 4", "10 \u00d7 2 - 4 + 1 = 5"]'::jsonb, 0, 'Given: 
 Given Sign+×-÷ 
 New Sign×-÷+ 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 Now, we check each options. 
 Option (a): 8 + 2 × 4 - 2 = 14 
 New equation: 8 × 2 - 4 ÷ 2 = 14 
 8 × 2 - 2 = 14 
 16 - 2 = 14 
 14 = 14 
 Option (b): 6 ÷ 3 + 2 × 1 = 8 
 New equation: 6 + 3 × 2 - 1 = 8 
 6 + 6 - 1 = 8 
 12 - 1 = 8 
 11 = 8 
 Option (c): 9 - 3 ÷ 3 + 1 = 4 
 New equation: 9 ÷ 3 + 3 × 1 = 4 
 3 + 3 × 1 = 4 
 3 + 3 = 4 
 6 = 4 
 Option (d): 10 × 2 - 4 + 1 = 5 
 New equation: 10 - 2 ÷ 4 × 1 = 5 
 8 ÷ 4 × 1 = 5 
 2 × 1 = 5 
 2 = 5 
 So, 8 + 2 × 4 - 2 = 14 is correct. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The 5th term of a GP is 81 and the first term is 3. Find the common ratio.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The 5th term of a GP is 81 and the first term is 3. Find the common ratio.', '["2", "3", "4", "5"]'::jsonb, 1, 'Given: The 5th term of a GP is 81 and the first term is 3. 
 First term (a = 3) 
 5th term (a 5 = 81) 
 a n = a , rn−1 
 81 = 3 × 
 r4 
 Divide both sides by 3: 
 r4 
 = 27 
 r = 3 
 So, 3 the common ratio. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A + B means A is the sister of B, 
 A - B means A is the father of B, 
 A × B means A is the brother of B, 
 A ÷ B means A is the mother of B. 
 What does X - Y + Z mean?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'A + B means A is the sister of B, 
 A - B means A is the father of B, 
 A × B means A is the brother of B, 
 A ÷ B means A is the mother of B. 
 What does X - Y + Z mean?', '["X is Z\u2019s father", "Y is Z\u2019s daughter", "X is Z\u2019s grandfather", "Z is X\u2019s daughter"]'::jsonb, 0, 'Given: 
 A + B means A is the sister of B, 
 What does X - Y + Z mean? 
 Symbols + - × ÷ 
 RelationSisterFatherBrotherMother 
 From the given information blood relation diagram will be. 
 So, X is Z’s father. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the word which cannot be formed using the letters of the given word: 
 COMMUNICATION') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Select the word which cannot be formed using the letters of the given word: 
 COMMUNICATION', '["ACTION", "COUNT", "NATIONAL", "MOUNT"]'::jsonb, 2, 'Given: COMMUNICATION 
 Letters available: 
 C, O, M, M, U, N, I, C, A, T, I, O, N 
 Option (a): ACTION (Formed) 
 A, C, T, I, O, N 
 All letters are available 
 Option (b): COUNT (Formed) 
 C, O, U, N, T 
 All letters are available 
 Option (c): NATIONAL (Not Formed) 
 N, A, T, I, O, N, L 
 Letter L is not present in COMMUNICATION 
 Option (d): MOUNT (Formed) 
 M, O, U, N, T 
 All letters are available 
 So, NATIONAL cannot be formed using the letters of the given word. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following pairs of Indian folk dance and its state is correctly matched?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which of the following pairs of Indian folk dance and its state is correctly matched?', '["Garba \u2013 Punjab", "Bihu \u2013 Assam", "Lavani \u2013 Odisha", "Ghoomar \u2013 Himachal Pradesh"]'::jsonb, 1, 'The correct answer is (B) Bihu – Assam 
 Explanation: 
 • Bihu is the most popular folk dance of Assam, performed during the Bihu festival. 
 • It is characterized by brisk steps and rapid hand movements. 
 Information Booster: 
 • There are three types of Bihu: Rongali, Kongali, and Bhogali Bihu. 
 Additional Knowledge: 
 • Garba (Option A) is from Gujarat. Lavani (Option C) is from Maharashtra. Ghoomar (Option D) is from Rajasthan.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements best reflects the symbolic significance of the Ashoka Chakra in the Indian National Flag?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following statements best reflects the symbolic significance of the Ashoka Chakra in the Indian National Flag?', '["It represents royal authority of ancient kings", "It symbolizes the cycle of law, motion, and progress", "It signifies agricultural prosperity", "It is associated with seasonal festivals"]'::jsonb, 1, 'The correct answer is (B) It symbolizes the cycle of law, motion, and progress 
 Explanation: 
 • The Ashoka Chakra is a depiction of the ''Dharmachakra'' (Wheel of Law). 
 • Its 24 spokes represent the 24 hours of a day, symbolizing that there is life in movement and death in stagnation, emphasizing continuous progress.
 Information Booster: 
 • The Ashoka Chakra was adopted from the Lion Capital of Ashoka at Sarnath. 
 Additional Knowledge: 
 • Agricultural prosperity (Option C) is usually symbolized by the green color in the flag.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements correctly identifies the venue and schedule of the BWF World Championships 2025?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following statements correctly identifies the venue and schedule of the BWF World Championships 2025?', '["It was held at Istora Senayan, Jakarta, from August 21 to 27, 2025, as part of the BWF World Tour.", "It was conducted at OVO Arena Wembley, London, from July 15 to 21, 2025, under the BWF Super 750 category.", "It was hosted at Adidas Arena, Paris, from August 25 to 31, 2025, as the BWF World Championships.", "It took place at Tokyo Metropolitan Gymnasium, from September 10 to 16, 2025, under the BWF Super Series."]'::jsonb, 2, 'The correct answer is (C) It was hosted at Adidas Arena, Paris, from August 25 to 31, 2025, as the BWF World Championships.
 Explanation: 
 • The 2025 BWF World Championships were scheduled to be held in Paris, France. 
 • The Adidas Arena (Porte de la Chapelle Arena) served as the primary venue. 
 Information Booster: 
 • This event is one of the most prestigious in badminton, where winners are crowned World Champions. 
 Additional Knowledge: 
 • BWF World Championships are not held during Summer Olympic years, but 2025 is a non-Olympic year.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which corridor is associated with enhancing India’s connectivity with Russia and Europe via Iran?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which corridor is associated with enhancing India’s connectivity with Russia and Europe via Iran?', '["East\u2013West Corridor", "International North\u2013South Transport Corridor", "India\u2013Myanmar Highway", "Trans-Asian Railway"]'::jsonb, 1, 'The correct answer is (B) International North–South Transport Corridor 
 Explanation: 
 • The INSTC is a 7,200-km-long multi-mode network of ship, rail, and road routes. 
 • It connects India (Mumbai) to Russia (Saint Petersburg) via Iran (Bandar Abbas). 
 Information Booster: 
 • It significantly reduces freight transit time compared to the route via the Suez Canal. 
 Additional Knowledge: 
 • The East-West Corridor (Option A) is a part of India''s Golden Quadrilateral project connecting Silchar to Porbandar.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is India’s urban population percentage as per the UN World Urbanization Prospects (latest estimate, around 2025)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is India’s urban population percentage as per the UN World Urbanization Prospects (latest estimate, around 2025)?', '["31%", "34%", "36%", "41%"]'::jsonb, 2, 'The correct answer is (C) 36% 
 Explanation: 
 • Recent UN estimates and projections indicate that India''s urban population has grown to approximately 36-37% by 2025.
 • This marks a steady increase from the 31.16% recorded in the 2011 Census. 
 Information Booster: 
 • It is projected that by 2050, more than 50% of India''s population will live in urban areas. 
 Additional Knowledge: 
 • 31% (Option A) reflects the data from the 2011 Census.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which Article of the Indian Constitution allows Parliament to legislate on a subject in the State List with the consent of States?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which Article of the Indian Constitution allows Parliament to legislate on a subject in the State List with the consent of States?', '["Article 249", "Article 252", "Article 253", "Article 356"]'::jsonb, 1, 'The correct answer is (B) Article 252 
 Explanation: 
 • Article 252 states that if the legislatures of two or more states pass resolutions requesting Parliament to enact laws on a state subject, Parliament
 can do so. 
 • Such a law applies only to those states that passed the resolution, though other states may adopt it later.
 Information Booster: 
 • Laws passed under Article 252 can only be amended or repealed by Parliament, not by the state legislatures.
 Additional Knowledge: 
 • Article 249 (Option A) allows Parliament to legislate in the national interest. Article 253 (Option C) is for implementing international treaties.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which theme was adopted for World Environment Day 2025?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which theme was adopted for World Environment Day 2025?', '["Beat Plastic Pollution", "Land Restoration, Desertification and Drought Resilience", "Ecosystem Restoration", "Solutions to Plastic Pollution"]'::jsonb, 1, 'The correct answer is (B) Land Restoration, Desertification and Drought Resilience 
 Explanation: 
 • World Environment Day 2025 focuses on restoring degraded land and building resilience against drought.
 • This theme aligns with the UN Decade on Ecosystem Restoration (2021-2030). 
 Information Booster: 
 • World Environment Day is celebrated annually on June 5th. 
 Additional Knowledge: 
 • ''Beat Plastic Pollution'' (Option A) was the theme for 2023.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the primary objective of the PLI (Production Linked Incentive) Scheme?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'What is the primary objective of the PLI (Production Linked Incentive) Scheme?', '["Promote domestic manufacturing and exports", "Provide crop insurance to farmers", "Regulate prices of essential medicines", "Improve cold storage infrastructure"]'::jsonb, 0, 'The correct answer is (A) Promote domestic manufacturing and exports 
 Explanation: 
 • The PLI scheme offers financial incentives to companies based on their incremental sales from products manufactured in India.
 • It aims to make Indian manufacturing globally competitive and create ''national champions''. 
 Information Booster: 
 • The scheme covers various sectors including electronics, pharmaceuticals, and automobiles. 
 Additional Knowledge: 
 • PM Fasal Bima Yojana (Option B) provides crop insurance.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the primary objective of the PM Gati Shakti National Master Plan?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the primary objective of the PM Gati Shakti National Master Plan?', '["Integrated development of multimodal infrastructure", "Providing minimum support price to farmers", "Regulating drug prices", "Expanding cold storage facilities"]'::jsonb, 0, 'The correct answer is (A) Integrated development of multimodal infrastructure 
 Explanation: 
 • PM Gati Shakti is a digital platform to bring 16 Ministries together for integrated planning and coordinated implementation of infrastructure
 connectivity projects. 
 • It aims to reduce logistics costs and improve the ease of doing business. 
 Information Booster: 
 • It incorporates the infrastructure schemes of various Ministries and State Governments like Bharatmala and Sagarmala.
 Additional Knowledge: 
 • Logistics cost in India is around 13-14% of GDP, which the government aims to reduce to single digits.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Read the following Assertion (A) and Reason (R) carefully and choose the correct option: 
 Assertion (A): India adopted economic liberalisation in 1991. 
 Reason (R): This was done to integrate the Indian economy with the global market.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Read the following Assertion (A) and Reason (R) carefully and choose the correct option: 
 Assertion (A): India adopted economic liberalisation in 1991. 
 Reason (R): This was done to integrate the Indian economy with the global market.', '["Both A and R are true and R is the correct explanation of A", "Both A and R are true but R is not the correct explanation of A", "A is true but R is false", "A is false but R is true"]'::jsonb, 0, 'The correct answer is (A) Both A and R are true and R is the correct explanation of A 
 Explanation: 
 • In 1991, India faced a severe balance of payments crisis, leading to the New Economic Policy. 
 • Liberalization aimed to remove government restrictions Canodp yorpigehnt t©he 2 e0c2o6n Aodmdya t2o4 7foreign investment and trade (integration).
 Information Booster: 
 • These reforms are famously known as the LPG reforms (Liberalization, Privatization, and Globalization).
 Additional Knowledge: 
 • Dr. Manmohan Singh was the Finance Minister during the 1991 reforms.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements: 
 1. Article 352 of the Indian Constitution deals with National Emergency. 
 2. A National Emergency can be proclaimed due to war, external aggression, or armed rebellion. 
 Which of the above is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Consider the following statements: 
 1. Article 352 of the Indian Constitution deals with National Emergency. 
 2. A National Emergency can be proclaimed due to war, external aggression, or armed rebellion. 
 Which of the above is/are correct?', '["Only 1", "Only 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 
 Explanation: 
 • Statement 1 is correct: Article 352 empowers the President to declare a National Emergency. 
 • Statement 2 is correct: The grounds for declaration are war, external aggression, or ''armed rebellion'' (the term ''internal disturbance'' was replaced by
 ''armed rebellion'' by the 44th Amendment Act). 
 Information Booster: 
 • A National Emergency has been proclaimed in India three times: 1962, 1971, and 1975. 
 Additional Knowledge: 
 • During a National Emergency, the federal structure converts into a unitary one without a formal amendment.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Read the below statements marked as Assertion (A) and Reason (R). Mark the correct option: 
 Assertion (A): The Human Development Index (HDI) includes indicators of health, education, and income.
 Reason (R): The HDI is published by the United Nations Development Programme (UNDP).') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Read the below statements marked as Assertion (A) and Reason (R). Mark the correct option: 
 Assertion (A): The Human Development Index (HDI) includes indicators of health, education, and income.
 Reason (R): The HDI is published by the United Nations Development Programme (UNDP).', '["Both A and R are true, and R is the correct explanation of A", "Both A and R are true, but R is not the correct explanation of A", "A is true, but R is false", "A is false, but R is true"]'::jsonb, 1, 'The correct answer is (B) Both A and R are true, but R is not the correct explanation of A 
 Explanation: 
 • Assertion (A) is true: HDI is a composite index of life expectancy (health), expected/mean years of schooling (education), and GNI per capita
 (income). 
 • Reason (R) is true: The HDI is indeed published by the UNDP in its Human Development Report. 
 • However, the fact that UNDP publishes it (R) does not explain ''why'' the index includes those specific indicators (A).
 Information Booster: 
 • HDI was created by Pakistani economist Mahbub ul Haq and Indian economist Amartya Sen. 
 Additional Knowledge: 
 • A value of 1.0 is the highest possible HDI score.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements: 
 1. Comets are icy bodies that develop a glowing coma when they approach the Sun. 
 2. Asteroids are mostly found in the Kuiper Belt beyond Neptune. 
 Which of the above is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Consider the following statements: 
 1. Comets are icy bodies that develop a glowing coma when they approach the Sun. 
 2. Asteroids are mostly found in the Kuiper Belt beyond Neptune. 
 Which of the above is/are correct?', '["Statement 1 only", "Statement 2 only", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 0, 'The correct answer is (A) Statement 1 only 
 Explanation: 
 • Statement 1 is correct: Comets are composed of ice, dust, and rocky material. Near the sun, the ice sublimates, creating a coma (atmosphere) and
 often a tail. 
 • Statement 2 is incorrect: While some asteroids exist elsewhere, the vast majority are found in the Asteroid Belt between Mars and Jupiter. The Kuiper
 Belt is primarily home to icy bodies and dwarf planets like Pluto. 
 Information Booster: 
 • Halley''s Comet is the most famous short-period comet, visible from Earth every 75-76 years. 
 Additional Knowledge: 
 • Ceres is the largest object in the asteroid belt and is classified as a dwarf planet.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements about the Mahamatya during Mauryan administration is correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following statements about the Mahamatya during Mauryan administration is correct?', '["He was the chief priest of the kingdom", "He acted as a high-ranking civil administrator assisting the king", "He was responsible only for military training", "He managed temple rituals and donations"]'::jsonb, 1, 'The correct answer is (B) He acted as a high-ranking civil administrator assisting the king 
 Explanation: 
 • In the Mauryan Empire, ''Mahamatyas'' or ''Amatyas'' were high-ranking officials who formed the core of the civil service.
 • They were responsible for various administrative, judicial, and financial duties across different departments.
 Information Booster: 
 • The ''Dhamma Mahamatras'' were a special class of officers appointed by Ashoka to propagate the message of Dhamma.
 Additional Knowledge: 
 • The chief priest was known as ''Purohita'' (Option A).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the central theme of Aravind Adiga’s novel “The White Tiger”, which won the Booker Prize?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'What is the central theme of Aravind Adiga’s novel “The White Tiger”, which won the Booker Prize?', '["India\u2019s freedom struggle", "Rural\u2013urban divide and social inequality", "India\u2013China relations", "Historical trade routes"]'::jsonb, 1, 'The correct answer is (B) Rural–urban divide and social inequality 
 Explanation: 
 • The novel provides a darkly humorous perspective on India''s class struggle in a globalized world. 
 • It follows the journey of Balram Halwai, exploring the contrast between the ''Darkness'' (rural poverty) and the ''Light'' (urban wealth).
 Information Booster: 
 • Aravind Adiga won the Man Booker Prize in 2008 for this debut novel. 
 Additional Knowledge: 
 • Midnight''s Children (Option A) deals more directly with the freedom struggle and post-independence history.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What does Article 269 of the Indian Constitution primarily deal with?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'What does Article 269 of the Indian Constitution primarily deal with?', '["Taxes levied and collected by the Union and distributed beCtowpeyernig Uhtn i\u00a9on 2 a0n2d6 SAtdadteas247", "Taxes levied by States but collected by the Union", "Distribution of GST between Centre and States", "Grants-in-aid to States"]'::jsonb, 0, 'The correct answer is (A) Taxes levied and collected by the Union and distributed between Union and States
 Explanation: 
 • Article 269 deals with taxes on the sale or purchase of goods (other than newspapers) in the course of inter-state trade or commerce.
 • These are levied and collected by the Government of India but assigned to the States in the manner provided by Parliament.
 Information Booster: 
 • Article 269A was specifically added to handle the levy and collection of Goods and Services Tax (GST) in the course of inter-state trade.
 Additional Knowledge: 
 • Grants-in-aid (Option D) are covered under Articles 275 and 282.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following sequences correctly represents the flow of energy in an ecosystem?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following sequences correctly represents the flow of energy in an ecosystem?', '["Producer \u2192 Decomposer \u2192 Consumer", "Consumer \u2192 Producer \u2192 Decomposer", "Producer \u2192 Consumer \u2192 Decomposer", "Decomposer \u2192 Producer \u2192 Consumer"]'::jsonb, 2, 'The correct answer is (C) Producer → Consumer → Decomposer 
 Explanation: 
 • Energy enters the ecosystem through Producers (plants) via photosynthesis. 
 • It then flows to Consumers (herbivores and carnivores) as they eat the producers. 
 • Finally, Decomposers break down dead matter, returning nutrients to the soil. 
 Information Booster: 
 • According to Lindeman''s 10% law, only 10% of energy is transferred from one trophic level to the next.
 Additional Knowledge: 
 • Unlike nutrients, energy flow in an ecosystem is unidirectional and not cyclic.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the speed of light in vacuum is m/s and its frequency is Hz, what is its wavelength?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If the speed of light in vacuum is m/s and its frequency is Hz, what is its wavelength?', '["0.5 \u03bcm", "2 \u03bcm", "0.05 \u03bcm", "5 \u03bcm"]'::jsonb, 0, 'The correct answer is (A) 0.5 μm 
 Explanation: 
 • The relationship between speed ($v$), frequency ($f$), and wavelength ($\lambda$) is given by $v = f \times \lambda$.
 • Therefore, $\lambda = \frac{v}{f} = \frac{3 \times 10^8}{6 \times 10^{14}} = 0.5 \times 10^{-6}$ meters.
 • Since $10^{-6}$ meters = 1 micrometer (μm), the wavelength is 0.5 μm. 
 Information Booster: 
 • This frequency belongs to the visible light spectrum (specifically orange-yellow light). 
 Additional Knowledge: 
 • Speed of light is constant in a vacuum but slows down when entering denser media like water or glass.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following is a typical feature of Buddhist Stupa architecture?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which of the following is a typical feature of Buddhist Stupa architecture?', '["Tall shikhara with amalaka", "Hemispherical dome with harmika", "Ornate spires and flying buttresses", "Flat roof with wooden beams"]'::jsonb, 1, 'The correct answer is (B) Hemispherical dome with harmika 
 Explanation: 
 • A Stupa consists of a hemispherical mound called the ''Anda''. 
 • Atop the dome is the ''Harmika'', a square railing representing the abode of God, followed by a central pillar called the ''Yashti''.
 Information Booster: 
 • The Sanchi Stupa in Madhya Pradesh is the most famous example of this architectural style. 
 Additional Knowledge: 
 • Shikhara and Amalaka (Option A) are features of Hindu temple architecture (Nagara style).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Bhilai Steel Plant, one of India’s major public sector steel plants, is located in which state?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Bhilai Steel Plant, one of India’s major public sector steel plants, is located in which state?', '["Odisha", "Jharkhand", "Chhattisgarh", "West Bengal"]'::jsonb, 2, 'The correct answer is (C) Chhattisgarh 
 Explanation: 
 • The Bhilai Steel Plant (BSP) is located in Bhilai, Chhattisgarh. 
 • It was set up with the help of the USSR (Soviet Union) in 1955. 
 Information Booster: 
 • It has won the Prime Minister''s Trophy for the best integrated steel plant in India multiple times.
 Additional Knowledge: 
 • Rourkela Steel Plant is in Odisha (Option A). Bokaro Steel Plant is in Jharkhand (Option B). Durgapur Steel Plant is in West Bengal (Option D).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements: 
 The Strait of Malacca is one of the most important sea routes in the world. 
 It connects the Indian Ocean with the Pacific Ocean. 
 Which of the above statement(s) is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Consider the following statements: 
 The Strait of Malacca is one of the most important sea routes in the world. 
 It connects the Indian Ocean with the Pacific Ocean. 
 Which of the above statement(s) is/are correct?', '["Only 1 is correct", "Only 2 is correct", "Both statements 1 and 2 are correct", "Neither statement 1 nor 2 is correct"]'::jsonb, 2, 'The correct answer is (C) Both statements 1 and 2 are correct 
 Explanation: 
 • The Strait of Malacca is a narrow stretch of water between the Malay Peninsula and the Indonesian island of Sumatra.
 • It serves as the main shipping channel between the Indian Ocean and the Pacific Ocean, linking major economies like India, China, Japan, and South
 Korea. 
 Information Booster: 
 • It is one of the most congested shipping lanes in the world, carrying about one-quarter of the world''s traded goods.
 Additional Knowledge: 
 • Phillips Channel in the Strait of Malacca is one of the world''s narrowest points for international shipping.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Why is renewable energy expansion important for India’s climate commitments?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Why is renewable energy expansion important for India’s climate commitments?', '["To increase dependence on coal", "To reduce greenhouse gas emissions", "To promote deforestation", "To increase fossil fuel imports"]'::jsonb, 1, 'The correct answer is (B) To reduce greenhouse gas emissions 
 Explanation: 
 • Transitioning to renewable energy (solar, wind, etc.) reduces the burning of fossil fuels, which is the primary source of $CO_2$ and other greenhouse
 gases. 
 • This is crucial for India to meet its ''Panchamrit'' targets and achieve Net Zero by 2070. 
 Information Booster: 
 • India has set a target of achieving 500 GW of non-fossil fuel energy capacity by 2030. 
 Additional Knowledge: 
 • Deforestation (Option C) actually harms climate goals by reducing carbon sinks.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the central theme of Salman Rushdie’s novel “Midnight’s Children”, which won the Booker Prize?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'What is the central theme of Salman Rushdie’s novel “Midnight’s Children”, which won the Booker Prize?', '["India\u2019s freedom struggle and post-independence history", "Indo-Persian trade relations", "A political thriller set in Delhi", "A romantic tale in colonial India"]'::jsonb, 0, 'The correct answer is (A) India’s freedom struggle and post-independence history 
 Explanation: 
 • The story is an allegory for events in India before and after the independence and partition of India.
 • The protagonist, Saleem Sinai, is born at the exact moment of India''s independence and possesses telepathic powers.
 Information Booster: 
 • The novel won the Booker Prize in 1981 and was later awarded the ''Booker of Bookers''. 
 Additional Knowledge: 
 • The novel uses magical realism to portray historical events.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the maximum payload capacity of India’s Next Generation Launch Vehicle (NGLV) to Low Earth Orbit (LEO)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the maximum payload capacity of India’s Next Generation Launch Vehicle (NGLV) to Low Earth Orbit (LEO)?', '["10 tonnes", "20 tonnes", "30 tonnes", "40 tonnes"]'::jsonb, 2, 'The correct answer is (C) 30 tonnes 
 Explanation: 
 • The NGLV, often called ''Soorya'', is designed to carry up to 30 tonnes to Low Earth Orbit (LEO). 
 • It is intended to be a cost-efficient, three-stage, reusable heavy-lift launch vehicle. 
 Information Booster: 
 • NGLV will use semi-cryogenic propulsion for its stages. 
 Additional Knowledge: 
 • For Geosynchronous Transfer Orbit (GTO), the capacity is aimed at approximately 10 tonnes.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Match the dynasties listed in Column A with the regions they primarily ruled over, as given in Column B:
 Column A: Dynasty Column B: Region') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Match the dynasties listed in Column A with the regions they primarily ruled over, as given in Column B:
 Column A: Dynasty Column B: Region', '["Mauryas 1. Magadha", "Guptas 2. Deccan", "Satavahanas 3. North India", "Kushanas 4. North-West India \n A. A\u20131, B\u20133, C\u20132, D\u20134 \n B. A\u20133, B\u20131, C\u20132, D\u20134 \n C. A\u20131, B\u20132, C\u20133, D\u20134 \n D. A\u20134, B\u20133, C\u20131, D\u20132"]'::jsonb, 0, 'The correct answer is (A) A–1, B–3, C–2, D–4 
 Explanation: 
 • Mauryas (A): Centered at Magadha (1) with Pataliputra as the capital. 
 • Guptas (B): Controlled most of North India (3) during the Golden Age. 
 • Satavahanas (C): Major power in the Deccan (2) region. 
 • Kushanas (D): Ruled extensively over North-West India (4) and Central Asia. 
 Information Booster: 
 • Kanishka was the most famous ruler of the Kushana dynasty. 
 Additional Knowledge: 
 • The Satavahanas are also known as the Andhras in Puranic literature.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Alloy X contains copper and zinc in ratio 3:2, and Alloy Y in ratio 4:5. If 15 kg of X and 18 kg of Y are melted together, find the ratio of copper to
 zinc in the new alloy.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Alloy X contains copper and zinc in ratio 3:2, and Alloy Y in ratio 4:5. If 15 kg of X and 18 kg of Y are melted together, find the ratio of copper to
 zinc in the new alloy.', '["17:16", "15:14", "19:17", "11:9"]'::jsonb, 0, 'Given: 
 X (15kg, 3:2), Y (18kg, 4:5). 
 Solution: 
 Alloy X: 
 Parts = 3+2 = 5. Value of 1 part = 15/5 = 3 kg. 
 Cu = 3×3 = 9,Zn = 2×3 = 6. 
 Alloy Y: 
 Parts = 4+5 = 9. Value of 1 part = 18/9 = 2 kg. 
 Cu = 4×2 = 8,Zn = 5×2 = 10. 
 Total: 
 Cu = 9 + 8 = 17. 
 Zn = 6 + 10 = 16. 
 Ratio = 17:16 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two circles of radii 9 cm and 4 cm touch each other externally. Find the length of their direct common tangent.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two circles of radii 9 cm and 4 cm touch each other externally. Find the length of their direct common tangent.', '["13 cm", "12 cm", "10 cm", "11 cm"]'::jsonb, 1, 'Given: 
 R = 9 cm,r = 4 cm 
 Circles touch externally. 
 Formula Used: 
 L ength of DCT = 2 Rr 
 Solution: 
 DCT = 2 9×4 
 DCT = 2 36 
 DCT = 2×6 = 12 cm 
 Exam-Hall Method: 
 Direct application of formula 2 Rr. 
 So the correct answer is (b) 
 3 2 4 5 1 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Simplify: + ÷ ÷ − × 
 4 3 9 2 4 5') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Simplify: + ÷ ÷ − × 
 4 3 9 2 4 5', '["50/40", "51/40", "39/40", "11/10"]'::jsonb, 0, 'Given: 
 3 2 4 5 1 2 
 + ÷ ÷ − × 
 4 3 9 2 4 5 
 Solution: 
 Division: 
 2 9 33 5 3 2 3 
 × = ÷ = × = 
 3 4 2 2 2 2 5 5 
 Multiplication: 
 1 2 1 
 × = 
 4 5 10 
 Addition/Subtraction: 
 3 3 1 
 + − 
 4 5 10 
 LCM = 20. 
 15+12−2 25 5 50 
 = = = 
 20 20 4 40 
 So the correct answer is (a) 
 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A container holds 8 litres of oil. If 1.125 litres are removed three times, how much oil is left? 
 2 
 1') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A container holds 8 litres of oil. If 1.125 litres are removed three times, how much oil is left? 
 2 
 1', '["5 \n 8 \n 3", "4 \n 4 \n 1", "5 \n 4", "5"]'::jsonb, 0, 'Given: 
 Total = 8.5 L. Removed = 3 \times 1.125. 
 Solution: 
 Total Removed: 
 1.125×3 = 3.375 
 Remaining: 
 8.500 - 3.375 = 5.125 
 Convert to Fraction: 
 1 
 0.125 = 1/8. So 5 . 
 8 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A square pyramid has a base side of 12 cm and a slant height of 10 cm. Find its lateral surface area.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A square pyramid has a base side of 12 cm and a slant height of 10 cm. Find its lateral surface area.', '["240 cm\u00b2", "120 cm\u00b2", "480 cm\u00b2", "360 cm\u00b2"]'::jsonb, 0, 'Given: 
 Side (a) = 12,Slant Height (l) = 10. 
 Formula Used: 
 1 
 LSA = ×Perimeter×Slant Height 
 2 
 Alternatively, 4 triangular faces. 
 Solution: 
 Perimeter = 4×12 = 48 cm 
 1 
 LSA = ×48×10 
 2 
 LSA = 24×10 = 240 cm2 
 Exam-Hall Method: 
 Area of one face = 0.5 \times 12 \times 10 = 60. 
 Total 4 faces = 240. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In a circle PM and QN intersect at point O. If PM = 15 cm, find the length of OM.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In a circle PM and QN intersect at point O. If PM = 15 cm, find the length of OM.', '["10 cm", "7.5 cm", "5 cm", "6 cm"]'::jsonb, 2, 'Given: 
 PM = 15 cm, Intersection at O. 
 Solution: 
 While general intersection requires more data (lengths of QO, ON), the answer key (5 cm) implies a specific case where O divides PM in a 2:1 ratio
 (often seen in centroid or trisection problems). 
 If PO : OM = 2 : 1 
 1 1 
 OM = ×PM = ×15 = 5 cm. 
 3 3 
 So the correct answer is (c) 
 1 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Simplify: 3 +4.8÷1.2+2.5× 
 4 5') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Simplify: 3 +4.8÷1.2+2.5× 
 4 5', '["35/4", "31/4", "33/4", "37/4"]'::jsonb, 0, 'Given: 
 1 3 
 3 +4.8÷1.2+2.5× 
 4 5 
 Solution: 
 3.25+(4.8/1.2)+(2.5×0.6) 
 3.25 + 4 + 1.5 
 7.25 + 1.5 
 3 
 8.75 = 8 or 35/4 
 4 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The marked price of a cycle is ₹8,000. After two successive discounts, it is sold for ₹5,760. If the first discount is 10%, find the second discount
 rate.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The marked price of a cycle is ₹8,000. After two successive discounts, it is sold for ₹5,760. If the first discount is 10%, find the second discount
 rate.', '["15%", "20%", "25%", "18%"]'::jsonb, 1, 'Given: 
 MP = 8000,D 
 1 
 = 10%,SP = 5760. 
 Solution: 
 Price after D1: 
 8 000×0.9 = 7200 
 Find D2: 
 Difference = 7200 - 5760 = 1440 
 1440 144 
 D % = ×100D = ×100 = 20% 
 2 2 
 7200 720 
 Exam-Hall Method: 
 1440 is clearly 20% of 7200. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P and Q invested in a venture in the ratio 4:7. The profit was shared in the ratio 8:7. If P invested for 14 months, for how long did Q invest?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'P and Q invested in a venture in the ratio 4:7. The profit was shared in the ratio 8:7. If P invested for 14 months, for how long did Q invest?', '["6 months", "7 months", "8 months", "9 months"]'::jsonb, 1, 'Given: 
 Investment ratio of P : Q = 4 : 7 
 Profit ratio of P : Q = 8 : 7 
 Time of investment of P = 14 months 
 Time of investment of Q = ? 
 Formula Used: 
 Profit ∝ Investment × Time 
 Solution: 
 (4 × 14) : (7 × T) = 8 : 7 
 56 / (7T) = 8 / 7 
 56 × 7 = 8 × 7T 
 392 = 56T 
 T = 7 months', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'MonTueWedThuFri 
 Appliance 
 AC 1 12 15 14 13 16 
 AC 2 18 17 19 20 18 
 What is the overall average daily unit usage for both ACs?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'MonTueWedThuFri 
 Appliance 
 AC 1 12 15 14 13 16 
 AC 2 18 17 19 20 18 
 What is the overall average daily unit usage for both ACs?', '["15.2 units", "32.4 units", "17.2 units", "18.2 units"]'::jsonb, 1, 'Solution: 
 Total usage of AC 1 
 = 12 + 15 + 14 + 13 + 16 = 70 units 
 Total usage of AC 2 
 = 18 + 17 + 19 + 20 + 18 = 92 units 
 Combined total usage 
 = 70 + 92 = 162 units 
 Total number of days 
 = 5 days 
 Overall average daily usage 
 = 162 ÷ 5 = 32.4 units 
 Overall average daily electricity usage = 32.4 units', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'When two circles do not intersect and do not touch each other, how many common tangents can be drawn?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'When two circles do not intersect and do not touch each other, how many common tangents can be drawn?', '["2", "3", "4", "1"]'::jsonb, 2, 'Concept Used: 
 Tangents to two disjoint circles. 
 Solution: 
 Two Direct Common Tangents (external). 
 Two Transverse Common Tangents (internal/crossing). 
 Total = 4. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If A : B = 4 : 9, B : C = 3 : 7 and C : D = 5 : 2, find A : B : C : D.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If A : B = 4 : 9, B : C = 3 : 7 and C : D = 5 : 2, find A : B : C : D.', '["20 : 45 : 105 : 42", "4 : 9 : 7 : 2", "12 : 27 : 63 : 18", "20 : 105 : 45 : 42"]'::jsonb, 0, 'Given: 
 A:B=4:9, B:C=3:7, C:D=5:2. 
 Solution: 
 Make B common in first two: 
 Multiply B:C by 3. 
 A:B = 4:9 
 B:C = 9:21 
 A:B:C = 4:9:21 
 Make C common with third: 
 A:B:C = 4:9:21 (C is 21) 
 C:D = 5:2 (C is 5) 
 Multiply A:B:C by 5 and C:D by 21 to make C = 105. 
 A:B:C = 20 : 45 : 105 
 C:D = 105 : 42 
 Final Ratio: 
 20 : 45 : 105 : 42 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The average weight of 11 players is 72 kg. If the coach''s weight is excluded, the average decreases by 1 kg. What is the weight of the coach?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The average weight of 11 players is 72 kg. If the coach''s weight is excluded, the average decreases by 1 kg. What is the weight of the coach?', '["81 kg", "82 kg", "83 kg", "84 kg"]'::jsonb, 1, 'Given: 
 Average weight of 11 players = 72 kg 
 Average weight of 10 players = 71 kg 
 Formula Used: 
 Total = Average × Number of persons 
 Solution: 
 Total weight of 11 players = 72 × 11 = 792 kg 
 Total weight of 10 players = 71 × 10 = 710 kg 
 Weight of coach = 792 − 710 = 82 kg', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the side of a cube is tripled, what is the ratio of the new total surface area to the original, and the ratio of the new volume to the original
 volume?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If the side of a cube is tripled, what is the ratio of the new total surface area to the original, and the ratio of the new volume to the original
 volume?', '["9:1 and 27:1", "6:1 and 9:1", "3:1 and 9:1", "9:1 and 3:1"]'::jsonb, 0, 'Given: 
 Side is tripled (s → 3s). 
 Concept Used: 
 If side scales by factor k: 
 Area scales by 
 k2 
 . 
 Volume scales by 
 k3 
 . 
 Solution: 
 Here k = 3. 
 Surface Area Ratio: 
 Ratio = 32 : 12 = 9 : 1 
 Volume Ratio: 
 Ratio = 33 : 13 = 27 : 1 
 Exam-Hall Method: 
 Square the factor for area (9), cube the factor for volume (27). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A box contains ₹2, ₹1, and 50p coins in the ratio 3 : 4 : 5. If the total value is ₹250, find the number of 50p coins.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A box contains ₹2, ₹1, and 50p coins in the ratio 3 : 4 : 5. If the total value is ₹250, find the number of 50p coins.', '["50", "100", "125", "150"]'::jsonb, 1, 'Given: 
 Ratio 3:4:5. Total ₹250. 
 Solution: 
 Values : (3x×2)+(4x×1)+(5x×0.5) = 12.5x. 
 12.5x = 250 ⟹ x = 20. 
 No. of 50p coins = 5x = 100. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A cylinder and a cone have the same base radius and the same volume. What is the ratio of the height of the cylinder to the height of the cone?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A cylinder and a cone have the same base radius and the same volume. What is the ratio of the height of the cylinder to the height of the cone?', '["1 : 3", "3 : 1", "1 : 1", "2 : 3"]'::jsonb, 0, 'Given: 
 Cylinder and cone have the same base radius and the same volume. 
 Solution: 
 Volume of cylinder = π × r × r × h₁ 
 1 
 Volume of cone = × π × r × r × h₂ 
 3 
 Since volumes are equal, 
 1 
 π × r × r × h₁ = × π × r × r × h₂ 
 3 
 Cancel common terms, 
 1 
 h₁ = × h₂ 
 3 
 So, 
 Height of cylinder : Height of cone = 1 : 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The circumferences of two circles are in the ratio 4:5. If the area of the larger circle is 625 sq. units, find the area of the smaller circle.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The circumferences of two circles are in the ratio 4:5. If the area of the larger circle is 625 sq. units, find the area of the smaller circle.', '["400 sq. units", "300 sq. units", "500 sq. units", "450 sq. units"]'::jsonb, 0, 'Given: 
 Ratio of circumferences of two circles = 4 : 5 
 Area of larger circle = 625 sq. units 
 Concept Used: 
 Circumference ∝ radius 
 So, ratio of radii = 4 : 5 
 Area ∝ (radius)² 
 Solution: 
 Ratio of areas = 4² : 5² = 16 : 25 
 Area of smaller circle 
 = (16 / 25) × 625 
 = 16 × 25 
 = 400 sq. units 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A chord of length 16 cm is at a distance of 6 cm from the center of a circle. What is the length of the radius?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A chord of length 16 cm is at a distance of 6 cm from the center of a circle. What is the length of the radius?', '["8 cm", "10 cm", "12 cm", "14 cm"]'::jsonb, 1, 'Given: 
 Length of chord = 16 cm 
 Distance of chord from center = 6 cm 
 The perpendicular from the center to a chord bisects the chord. 
 So, half of the chord = 16 ÷ 2 = 8 cm 
 Now form a right-angled triangle: 
 One side = 6 cm 
 Second side = 8 cm 
 Hypotenuse = radius (r) 
 Using Pythagoras theorem: 
 r² = 6² + 8² 
 r² = 36 + 64 
 r² = 100 
 r = 10 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sum of money amounts to ₹13,225 in 2 years at 15% Compound Interest annually. Find the sum.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A sum of money amounts to ₹13,225 in 2 years at 15% Compound Interest annually. Find the sum.', '["\u20b910,000", "\u20b99,500", "\u20b911,000", "\u20b910,500"]'::jsonb, 0, 'Given: 
 Amount = ₹13,225 
 Rate = 15% per annum 
 Time = 2 years 
 2 
 15 
 A = P 1+ 
 ( 100 ) 
 13225 = P ×(1.15)2 
 13225 = P ×1.3225 
 13225 
 P = = 10000 
 1.3225', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A circle of radius 12 cm has a sector with a central angle of 90°. Find the area of the minor segment formed by the chord of this sector. (π = 3.14)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A circle of radius 12 cm has a sector with a central angle of 90°. Find the area of the minor segment formed by the chord of this sector. (π = 3.14)', '["41.04 cm\u00b2", "36.52 cm\u00b2", "45.18 cm\u00b2", "39.24 cm\u00b2"]'::jsonb, 0, 'Given: 
 Radius = 12 cm 
 Central angle = 90° 
 π = 3.14 
 Solution: 
 Area of sector = (90/360) × 3.14 × 12 × 12 = 113.04 
 Area of triangle = (1/2) × 12 × 12 = 72 
 Area of minor segment = 113.04 − 72 = 41.04 cm²', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A right-angled triangle ABC (∠B = 90∘ ) has sides AB = 8 cm and BC = 15 cm. A perpendicular BD is dropped onto the hypotenuse AC. Find the
 length of AD.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A right-angled triangle ABC (∠B = 90∘ ) has sides AB = 8 cm and BC = 15 cm. A perpendicular BD is dropped onto the hypotenuse AC. Find the
 length of AD.', '["3.76 cm", "3.01 cm", "4.12 cm", "5.24 cm"]'::jsonb, 0, 'Given: 
 Triangle ABC is right-angled at B 
 AB = 8 cm, BC = 15 cm 
 Formula Used: 
 Hypotenuse, AC = √(AB² + BC²) 
 First find hypotenuse AC using Pythagoras theorem: 
 AC = √(8² + 15²) 
 AC = √(64 + 225) 
 AC = √289 = 17 cm 
 In a right-angled triangle, when a perpendicular is drawn from the right angle to the hypotenuse: 
 AD = (AB)² ÷ AC 
 So, 
 AD = 8² ÷ 17 
 AD = 64 ÷ 17 
 AD ≈ 3.76 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A trader bought 40 kg of wheat at ₹25/kg and 30 kg at ₹35/kg. He mixed them and sold the mixture at ₹32/kg. Find his net gain or loss.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A trader bought 40 kg of wheat at ₹25/kg and 30 kg at ₹35/kg. He mixed them and sold the mixture at ₹32/kg. Find his net gain or loss.', '["Profit of \u20b9180", "Loss of \u20b9190", "Profit of \u20b9190", "Loss of \u20b9180"]'::jsonb, 2, 'Given: 
 Batch 1: 40 kg at ₹25/kg 
 Batch 2: 30 kg at ₹35/kg 
 Selling Price (SP): ₹32/kg 
 Formula Used: 
 Total Cost Price (CP) = (Q 1 ×R 1 )+(Q 2 ×R 2 ) 
 Total SP = (Q 1 +Q 2 )×Selling Rate 
 Profit = SP−CP 
 Solution: 
 Calculate Total CP: 
 CP = (40×25)+(30×35) = 1000+1050 = ₹2050 
 Calculate Total SP: 
 Total Quantity = 40+30 = 70 kg 
 SP = 70×32 = ₹2240 
 Calculate Net Gain: 
 Profit = 2240 - 2050 = ₹190 
 Exam-Hall Method: 
 Check deviation from SP (32): 
 40 kg bought at 25 (sold at 32) -> Profit 40×7 = +280 
 30 kg bought at 35 (sold at 32) -> Loss 30×3 = -90 
 Net = 280 - 90 = +190. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A retailer marks his goods 40% above the cost price. He allows a discount and still gains 19%. What was the discount percentage?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A retailer marks his goods 40% above the cost price. He allows a discount and still gains 19%. What was the discount percentage?', '["12%", "15%", "18%", "10%"]'::jsonb, 1, 'Solution: 
 Let the Cost Price (CP) = 100 
 Marked Price (MP) = 40% above CP 
 => MP = 100 + 40 = 140 
 Gain = 19% 
 => Selling Price (SP) = 19% above CP = 100 + 19 = 119 
 Discount Amount: 
 MP - SP = 140 - 119 = 21 units. 
 Discount Percentage: 
 21 
 = ×100 
 140 
 3 
 = ×100 = 15%. 
 20 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two triangles △XYZ and △LMN are such that XY = LM, YZ = MN and XZ = LN. By which property are they congruent?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two triangles △XYZ and △LMN are such that XY = LM, YZ = MN and XZ = LN. By which property are they congruent?', '["SAS", "SSS", "RHS", "ASA"]'::jsonb, 1, 'Given: 
 In triangles XYZ and LMN, 
 XY = LM 
 YZ = MN 
 XZ = LN 
 So, all three corresponding sides of the two triangles are equal. 
 Rule Used: 
 If the three sides of one triangle are equal to the three sides of another triangle, then the triangles are congruent by SSS (Side–Side–Side) property.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A solid metallic sphere of radius 12 cm is melted to form three smaller spheres. If the radii of two spheres are 6 cm and 8 cm, find the radius of the
 third sphere.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A solid metallic sphere of radius 12 cm is melted to form three smaller spheres. If the radii of two spheres are 6 cm and 8 cm, find the radius of the
 third sphere.', '["10 cm", "9 cm", "11 cm", "10.5 cm"]'::jsonb, 0, 'Given: 
 Radius of big sphere = 12 cm 
 Radii of two smaller spheres = 6 cm and 8 cm 
 Concept Used: 
 Volume of sphere ∝ (radius)³ 
 Total volume before melting = Total volume after melting 
 4 4 
 π(12)3 = π(63 +83 +r3) 
 3 3 
 123 = 63 +83 +r3 
 1728 = 216+512+r3 
 1728 = 728+r3 
 r3 = 1000r = 10 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: INTRANSIGENT') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: INTRANSIGENT', '["Yielding", "Amenable", "Obstinate", "Pliant"]'::jsonb, 2, 'The correct option is (c). 
 INTRANSIGENT: Someone who is intransigent is not willing to change their opinions or behaviour, even when it would be reasonable to do so. It
 describes a person who remains firm, rigid, and uncompromising in attitude. (Hindi meaning: अिडग/हठी/अटल)
 Example (given word): The manager was intransigent and refused to revise the unfair policy. 
 OBSTINATE: Obstinate means stubbornly refusing to change one’s opinion or course of action despite advice, reason, or persuasion. It directly
 matches the meaning of intransigent. (Hindi meaning: हठी/िज़ी) 
 Example (correct word): He remained obstinate and would not apologise even after admitting the mistake.
 Synonyms: stubborn, unyielding, uncompromising, inflexible. 
 Antonyms: flexible, agreeable, compliant, yielding. 
 Meanings of all the other given options: 
 Option (A) Yielding: willing to give way; not firm. (Hindi meaning: आाकारी/झुकने वाला) 
 Option (B) Amenable: willing to agree or accept suggestions; cooperative. (Hindi meaning: मानने योग्य/सहमत होने वाला)
 Option (D) Pliant: easily bent or influenced; flexible. (Hindi meaning: लचीला/आसानी से प्रभािवत होने वाला)
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This sequence is important because it ensures reliability and repeatability in scientific outcomes.
 2. Scientific inquiry begins by framing a testable hypothesis from an observation or question. 
 3. The information from these experiments is then evaluated to draw conclusions about the hypothesis.
 4. Next, a controlled experiment is planned and conducted to gather evidence.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. This sequence is important because it ensures reliability and repeatability in scientific outcomes.
 2. Scientific inquiry begins by framing a testable hypothesis from an observation or question. 
 3. The information from these experiments is then evaluated to draw conclusions about the hypothesis.
 4. Next, a controlled experiment is planned and conducted to gather evidence.', '["2, 4, 3, 1", "4, 3, 2, 1", "1, 2, 4, 3", "3, 1, 4, 2"]'::jsonb, 0, 'The correct option is (a). 
 The logically correct order is 2, 4, 3, 1 because the paragraph describes the step-by-step process of scientific inquiry.
 Explanation of the sequence: 
 Sentence (2) must come first because it introduces the starting point: scientific inquiry begins with an observation/question and then forms a
 testable hypothesis. This is the natural opening idea. 
 Sentence (4) follows because once a hypothesis is framed, the next step is to plan and conduct a controlled experiment to collect evidence.
 The word “Next” clearly links it to the first step. 
 Sentence (3) comes after experiments, since the evidence gathered must be evaluated to draw conclusions about whether the hypothesis is
 supported or not. The phrase “these experiments” refers back to sentence (4). 
 Sentence (1) is the concluding statement because it comments on why the entire sequence matters, emphasizing reliability and repeatability
 of scientific outcomes. 
 Thus, the arrangement forms a coherent paragraph describing: hypothesis → experiment → evaluation → importance.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word. Incorrigible') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word. Incorrigible', '["Incurable", "Entrenched", "Inveterate", "Reformable"]'::jsonb, 3, 'The correct option is (d). 
 INCORRIGIBLE: Incorrigible means unable to be corrected, improved, or reformed. It is used for someone whose bad habits or behaviour seem
 permanent and resistant to change. (Hindi meaning: असुधारनीय/िजसम सुधार न हो सके ) 
 Example (given word): He is an incorrigible liar who never admits the truth. 
 REFORMABLE: Reformable means capable of being improved or corrected, i.e., a person or behaviour that can be changed for the better. This is the
 direct opposite of incorrigible. (Hindi meaning: सुधरने योग्य/सुधार योग्य) 
 Example (correct word): With proper guidance, the child proved to be reformable and became disciplined.
 Synonyms (of incorrigible): irredeemable, unmanageable, inveterate, hardened. 
 Antonyms (of incorrigible): reformable, correctable, amendable, improvable. 
 Meanings of all the other given options: 
 Option (A) Incurable: impossible to cure (often used for diseases); also suggests unchangeable. (Hindi meaning: लाइलाज)
 Option (B) Entrenched: firmly established and difficult to change. (Hindi meaning: जड़ जमा हुआ/पा स्थािपत)
 Option (C) Inveterate: long-established and habitual; persistent. (Hindi meaning: पुराना/दृढ़ आदत वाला)
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The injured passenger was carried to the clinic by a few locals.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The injured passenger was carried to the clinic by a few locals.', '["A few locals carry the injured passenger to the clinic.", "A few locals were carrying the injured passenger to the clinic.", "A few locals had carried the injured passenger to the clinic.", "A few locals carried the injured passenger to the clinic."]'::jsonb, 3, 'The correct option is (d). 
 The given sentence is in passive voice: “The injured passenger was carried to the clinic by a few locals.”
 Step-by-step conversion to active voice: 
 Identify the tense in passive: “was carried” is Simple Past Passive (was/were + V3). 
 Identify the agent: “by a few locals” tells us who performed the action. In active voice, this becomes the subject.
 Identify the object: “the injured passenger” becomes the object in active voice. 
 Convert the verb: Simple Past Passive “was carried” becomes Simple Past Active “carried”. 
 Structure used: 
 Passive Voice: Object + was/were + V3 + (by + Subject) 
 Active Voice: Subject + V2 + Object 
 Therefore, the correct active form is: “A few locals carried the injured passenger to the clinic.” 
 Why other options are incorrect: 
 Option (A) uses Simple Present (“carry”), which changes the tense. 
 Option (B) uses Past Continuous (“were carrying”), which changes the aspect. 
 Option (C) uses Past Perfect (“had carried”), which changes the tense and meaning. 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word. Pulchritude') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word. Pulchritude', '["Elegance", "Ugliness", "Allure", "Beauty"]'::jsonb, 1, 'The correct option is (b). 
 PULCHRITUDE: Pulchritude means physical beauty or attractiveness, especially of a person’s appearance. It is a formal/advanced word for beauty.
 (Hindi meaning: सौदं य/खूबसूरती) 
 Example (given word): The poem praised the pulchritude of the mountains at sunrise. 
 UGLINESS: Ugliness means the state of being unattractive or unpleasant in appearance. It is the direct opposite of beauty/pulchritude. (Hindi
 meaning: कु रूपता/बदसूरती) 
 Example (correct word): The ugliness of the abandoned building frightened the children. 
 Synonyms (of pulchritude): beauty, loveliness, attractiveness, charm. 
 Antonyms (of pulchritude): ugliness, unattractiveness, hideousness, plainness. 
 Meanings of all the other given options: 
 Option (A) Elegance: refined grace and stylishness. (Hindi meaning: शालीनता/सुघड़ता) 
 Option (C) Allure: the power to attract or charm. (Hindi meaning: आकषण/मोहकता) 
 Option (D) Beauty: the quality of being pleasing or attractive. (Hindi meaning: सुंदरता) 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Fill in the blank with the most appropriate option: 
 Rarely ____ witnessed such unanimous agreement among reviewers.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Fill in the blank with the most appropriate option: 
 Rarely ____ witnessed such unanimous agreement among reviewers.', '["has there been", "their has been", "was there", "had they"]'::jsonb, 0, 'The correct option is (a). 
 The sentence begins with “Rarely”, which is a negative/limiting adverb. When such adverbs (rarely, seldom, never, scarcely, hardly, little) start a
 sentence, we use inversion (auxiliary verb comes before the subject), similar to a question structure.
 The correct completed sentence is: “Rarely has there been witnessed such unanimous agreement among reviewers.”
 Why “has there been” is correct: 
 The expression “has there been” uses Present Perfect to show an experience up to the present. 
 The inversion is correct: has + there + been. 
 Meaning: It is very uncommon that reviewers have all agreed so strongly. 
 Example (same rule): Never have I seen such a disciplined crowd. 
 Why other options are incorrect: 
 Option (B) “their has been”: “their” is a possessive pronoun and cannot replace “there”; also “their has been” is grammatically wrong. (Hindi
 note: “there” = अत्व/वहाँ, “their” = उनका) 
 Option (C) “was there”: This is Simple Past and does not fit the intended present relevance; also the natural form would be “Rarely was
 there…” but it changes meaning/time context from the given structure. 
 Option (D) “had they”: "had they” is incomplete as an option because it’s not a complete verb phrase on its own for this sentence’s
 intended structure; it also forces an unintended subject (“they”) and changes the meaning from “there has been agreement” to “they
 witnessed agreement.” 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Spot the correct spelling of an adjective related to causing hallucinations.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Spot the correct spelling of an adjective related to causing hallucinations.', '["Halucinogenic", "Hallucinogenic", "Hallucenogenic", "Halluscinogenic"]'::jsonb, 1, 'The correct option is (b). 
 Option (B) is the correctly spelt word. 
 Correct spelling: “Hallucinogenic” means causing hallucinations (a person sees/hears things that are not actually present). It is often used for certain
 drugs or substances that create unreal sensory experiences. (Hindi meaning: भ्रम/मितभ्रम उत्पन्न करने वाला)
 Example: Certain hallucinogenic substances can seriously affect perception and judgement. 
 Parts of speech: “Hallucinogenic” is an adjective (it describes a noun, e.g., hallucinogenic drug). 
 Meanings of all the given options: 
 Option (A) Halucinogenic: incorrect spelling; intended meaning is hallucinogenic. (Hindi meaning: गलत वतनी)
 Option (B) Hallucinogenic: correctly spelt; causing hallucinations. (Hindi meaning: मितभ्रम उत्पन्न करने वाला)
 Option (C) Hallucenogenic: incorrect spelling; intended meaning is hallucinogenic. (Hindi meaning: गलत वतनी)
 Option (D) Halluscinogenic: incorrect spelling; intended meaning is hallucinogenic. (Hindi meaning: गलत वतनी)
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitute for: ‘A formal division within a religious body’.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Choose the correct one-word substitute for: ‘A formal division within a religious body’.', '["Serendipity", "Heresy", "Apostasy", "Schism"]'::jsonb, 3, 'The correct option is (d). 
 SCHISM is the correct one-word substitute for “a formal division within a religious body”. A schism refers to a split or separation within an
 organization (especially a church) due to differences in beliefs, leadership, or doctrine. (Hindi meaning: फू ट/िवभाजन/धािमक िवभाजन)
 Example: The dispute over doctrine led to a schism in the community, forming two separate groups. 
 Meanings of the given other options: 
 Option (A) Serendipity: finding something valuable by chance; a lucky discovery. (Hindi meaning: सौभाग्यवश सुखद खोज)
 Option (B) Heresy: belief or opinion that goes against established religious doctrine. (Hindi meaning: िवधम/धमिवरोधी मत)
 Option (C) Apostasy: the act of abandoning or renouncing one’s religion. (Hindi meaning: धमाग)
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: 
 Down in the dumps') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: 
 Down in the dumps', '["Moving at full speed", "In a state of sadness or inactivity", "About to achieve success", "Working with intense enthusiasm"]'::jsonb, 1, 'The correct option is (b). 
 Down in the dumps: This idiom means feeling very sad, depressed, or low in spirits. It is used when someone is unhappy and lacks energy or
 enthusiasm due to disappointment, stress, or personal problems. (Hindi idiom meaning: बहुत उदास/हतोािहत होना)
 Example: After failing the exam, he was down in the dumps for several days. 
 Why option (B) is correct: “In a state of sadness or inactivity” directly matches the idea of being emotionally low and withdrawn.
 Other related idioms and their meanings: 
 Feeling blue: feeling sad. (Hindi: उदास) 
 In low spirits: not cheerful; depressed. (Hindi: मन बुझा होना) 
 Under the weather: feeling ill or slightly unwell (sometimes also low). (Hindi: अस्वस्थ) 
 Lose heart: become discouraged. (Hindi: िहम्मत हारना) 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 He chose the current route to reach the station faster.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the sentence containing the homonym of the highlighted word: 
 He chose the current route to reach the station faster.', '["The current pulled the boat toward the rocks.", "The professor analyzed current economic reforms.", "She quickly adjusted to current trends in design.", "He revised current affairs before the interview."]'::jsonb, 0, 'The correct option is (a). 
 The highlighted word current in the sentence “He chose the current route…” means present or existing now (Hindi meaning: वतमान).
 A homonym is a word that has the same spelling and pronunciation but a different meaning in another context.
 Why option (A) is correct: 
 In option (A), “The current pulled the boat…” the word current means a flow of water (or a stream). (Hindi meaning: धारा/प्रवाह)
 This meaning is different from “current = present”, so it is the homonym usage asked in the question.
 Why other options are incorrect: 
 Option (B): “current economic reforms” uses current = present, same meaning as the highlighted word.
 Option (C): “current trends” also uses current = present. 
 Option (D): “current affairs” again means present-day events. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 He suggested that, if stochastic volatility had been included, the valuation might have been more conservative.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 He suggested that, if stochastic volatility had been included, the valuation might have been more conservative.', '["He suggested, \u201cIf stochastic volatility had been included, the valuation might have been more conservative.\u201d", "He suggested, \u201cIf stochastic volatility is included, valuation will be conservative.\u201d", "He suggested, \u201cIf volatility included, valuation more conservative.\u201d", "He said, \u201cIncluding volatility makes valuation conservative.\u201d"]'::jsonb, 0, 'The correct option is (a). 
 The given sentence is in indirect speech: “He suggested that, if stochastic volatility had been included, the valuation might have been more
 conservative.” 
 Key points to convert indirect to direct speech: 
 The reporting verb is suggested. In direct speech, we keep the reporting verb and place the exact words within quotation marks.
 The clause “if stochastic volatility had been included” is in past perfect passive, showing an unreal/conditional past situation.
 “might have been” shows a past possibility (modal + have + V3), which should be preserved exactly in direct speech to keep the same
 meaning. 
 Therefore, the correct direct speech must keep the same Cteonpsyer iagnhdt ©m o2d0a2l6 s Atrdudctau2r4e7, which is done only in option (A):
 “He suggested, ‘If stochastic volatility had been included, the valuation might have been more conservative.’”
 Why other options are incorrect: 
 Option (B): changes tense to present (“is included”) and changes meaning to a general future certainty (“will be”).
 Option (C): is grammatically incomplete and not a proper sentence structure for direct speech. 
 Option (D): changes meaning by making it a general statement rather than a conditional past possibility.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 They said, “We are leaving for a tour.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 They said, “We are leaving for a tour.”', '["They said that they are leaving for a tour.", "They said that they were leaving for a tour.", "They said that they left for a tour.", "They said they had leaving for a tour."]'::jsonb, 1, 'The correct option is (b). 
 The sentence is in direct speech: They said, “We are leaving for a tour.” 
 Rules used for converting direct to indirect speech: 
 Change of pronoun: “We” changes according to the subject “They” and becomes they. 
 Backshifting of tense: The reporting verb is in the past (“said”), so Present Continuous (are leaving) changes to Past Continuous (were
 leaving). 
 Remove quotation marks and add connector “that”. 
 Correct indirect speech: “They said that they were leaving for a tour.” 
 Why other options are incorrect: 
 Option (A): keeps present continuous (“are leaving”) and ignores backshifting, which is required with past reporting verb.
 Option (C): changes “are leaving” (a continuing/near-future plan) into simple past (“left”), altering meaning.
 Option (D): grammatically incorrect (“had leaving” is wrong; it should be “had left” if past perfect were needed).
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Ragini insisted that she comes along with us.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Ragini insisted that she comes along with us.', '["came along with us", "should come along with us", "is coming along with us", "has to come along with us"]'::jsonb, 1, 'The correct option is (b). 
 In the sentence, the verb “insisted” is followed by a that-clause. After verbs like insist, suggest, recommend, demand, propose, we often use the
 mandative subjunctive or its equivalent: should + base verb to express insistence, advice, requirement, or demand.
 Correct replacement: “should come along with us” 
 The correct sentence becomes: Ragini insisted that she should come along with us. 
 Grammatical rule used: 
 Mandative structure: Subject + insist/suggest/demand + that + subject + should + V1 (or sometimes just V1 in subjunctive form).
 Example (rule): The doctor insisted that he should take complete rest. 
 Why other options are incorrect: 
 Option (A) “came along”: changes meaning to past action; also does not reflect insistence as a demand/suggestion in the that-clause.
 Option (C) “is coming along”: present continuous expresses an ongoing action, not a demanded/insisted action structure.
 Option (D) “has to come along”: expresses obligation, but in reported insistence, the standard exam-accepted structure is should + V1 after
 “insisted that”. 
 Information booster: In competitive exams, for “insisted that…”, the safest and most standard correction is should + base form in the that-clause.
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 Only after years of meticulous study could the researcher ___ the conflicting narratives of the empire’s downfall.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 Only after years of meticulous study could the researcher ___ the conflicting narratives of the empire’s downfall.', '["retract", "modify", "reconcile", "resonate"]'::jsonb, 2, 'The correct option is (c). 
 The sentence requires a verb meaning to bring conflicting accounts into agreement or to make them consistent. After careful study, a researcher can
 compare different versions and form a unified explanation. 
 RECONCILE means to make two opposing ideas, statements, or accounts compatible; to settle differences by finding a way they can fit together.
 (Hindi meaning: मेल कराना/समन्वय करना) 
 Correct sentence: Only after years of meticulous study could the researcher reconcile the conflicting narratives of the empire’s downfall.
 Example: The historian tried to reconcile two contradictory reports by checking original records. 
 Why other options are incorrect: 
 Option (A) retract: to withdraw a statement or take it back. (Hindi meaning: वापस लेना) It does not fit “conflicting narratives” as an object to be
 harmonized. 
 Option (B) modify: to change slightly. (Hindi meaning: संशोिधत करना) The idea is not merely changing narratives but making them consistent.
 Option (D) resonate: to echo or have a strong emotional effect; to be meaningful. (Hindi meaning: गूंजना/प्रभाव डालना) It does not mean
 resolving conflict between accounts. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitution for: ‘A person who renounces his religious faith’.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct one-word substitution for: ‘A person who renounces his religious faith’.', '["Dissenter", "Skeptic", "Iconoclast", "Apostate"]'::jsonb, 3, 'The correct option is (d). 
 APOSTATE is the correct one-word substitution for “a person who renounces his religious faith”. An apostate is a person who abandons or gives up
 their religion or faith, often formally. (Hindi meaning: धमागी/धम छोड़ने वाला) 
 Example: He was called an apostate after he publicly renounced his faith. 
 Meanings of the given other options: 
 Option (A) Dissenter: a person who disagrees with an official opinion or policy, especially in religion or politics, but not necessarily
 abandoning faith. (Hindi meaning: असहमत/िवरोधी) 
 Option (B) Skeptic: a person who doubts accepted opinions or claims; not easily convinced. (Hindi meaning: संदेहवादी)
 Option (C) Iconoclast: a person who attacks or rejects cherished beliefs, traditions, or institutions. (Hindi meaning: परंपराओ ंका िवरोध करने वाला)
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. Human-driven climate change, caused by greenhouse gas emissions, is disrupting global ecosystems in many ways.
 2. Polar ice melt and shrinking glaciers have accelerated, contributing to rising sea levels. 
 3. This has resulted in more frequent and severe extreme weather events such as droughts, floods, and heatwaves.
 4. Together, these impacts pose a major threat to biodiversity and human societies.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. Human-driven climate change, caused by greenhouse gas emissions, is disrupting global ecosystems in many ways.
 2. Polar ice melt and shrinking glaciers have accelerated, contributing to rising sea levels. 
 3. This has resulted in more frequent and severe extreme weather events such as droughts, floods, and heatwaves.
 4. Together, these impacts pose a major threat to biodiversity and human societies.', '["2, 4, 3, 1", "3, 1, 4, 2", "1, 2, 3, 4", "1, 4, 2, 3"]'::jsonb, 2, 'The correct option is (c). 
 The correct and coherent order is 1, 2, 3, 4. 
 Explanation of the correct sequence: 
 Sentence (1) introduces the main topic: human-driven climate change and its disruptive effects. It sets the background and cause (greenhouse
 gas emissions). 
 Sentence (2) gives a specific impact of climate change: polar ice melt and shrinking glaciers leading to sea level rise. This logically follows the
 general introduction. 
 Sentence (3) adds another consequence using the connector “This”, which refers back to climate disruption mentioned earlier, explaining
 extreme weather events as a result. 
 Sentence (4) concludes by summarising the combined effects (“Together, these impacts…”) and states the overall threat to biodiversity and
 human societies. 
 Thus, the paragraph flows from general cause → specific impacts → additional impacts → concluding threat.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He is good in Physics.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He is good in Physics.', '["has been better in", "is good at", "is good for", "is best in"]'::jsonb, 1, 'The correct option is (b). 
 The phrase “good in” is incorrect in standard English when we talk about someone’s skill or ability in a subject or activity. The correct preposition
 used with “good” to show ability is “at”. 
 Correct replacement: “is good at” 
 The correct sentence becomes: He is good at Physics. 
 Grammatical rule used: 
 Use good at + noun/gerund to express proficiency or skill. 
 Use good for to express benefit (e.g., good for health), not ability. 
 Example (rule): She is good at solving complex problems. 
 Why other options are incorrect: 
 Option (A) “has been better in”: changes meaning and degree; also “better in” is not a direct correction of the preposition error.
 Option (C) “is good for”: expresses usefulness/benefit, not proficiency in a subject. 
 Option (D) “is best in”: changes meaning to superlative degree and is not required; also it does not address the basic correctness of “good at”.
 Information booster: Common exam-tested collocations include: good at, interested in, proficient in, skilled at, expert in.
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 Little did the board knew (1)/ about the concealed risks (2)/ when it endorsed the acquisition (3)/ late last year. (4)/') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 Little did the board knew (1)/ about the concealed risks (2)/ when it endorsed the acquisition (3)/ late last year. (4)/', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 0, 'The correct option is (a). 
 Option (1) contains an error: “Little did the board knew” is incorrect. 
 Detailed explanation of the error: 
 The expression begins with “Little”, a negative/limiting word that triggers inversion (auxiliary verb + subject + base verb), similar to question
 structure. 
 When we use did (past auxiliary), the main verb must be in base form (V1), not past form. 
 Therefore, knew must change to know. 
 Correct form: Little did the board know about the concealed risks when it endorsed the acquisition late last year.
 Grammatical rule used: 
 In inversion with did: did + subject + V1 
 Example (rule): Never did she realise the consequences of her decision. 
 Information booster: Similar inversion triggers include: never, rarely, seldom, hardly, scarcely, little, no sooner.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Change the following from active to passive: 
 Have the technicians fixed the alignment fault yet?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Change the following from active to passive: 
 Have the technicians fixed the alignment fault yet?', '["Has the alignment fault had been fixed by the technicians yet?", "Has the alignment fault been fixed by the technicians yet?", "Has the alignment fault be fixed by the technicians yet?", "Has the alignment fault fixed by the technicians yet?"]'::jsonb, 1, 'The correct option is (b). 
 The given sentence is in active voice and is an interrogative sentence in the Present Perfect tense: 
 Active: Have the technicians fixed the alignment fault yet? 
 Step-by-step conversion to passive voice: 
 Identify tense: Present Perfect (have/has + V3). 
 Object in active: “the alignment fault” becomes the subject in passive. 
 Choose correct auxiliary: “alignment fault” is singular, so use has (not have). 
 Passive structure for Present Perfect: has/have + been + V3. 
 Add agent: “by the technicians”. 
 Passive voice: Has the alignment fault been fixed by the technicians yet? 
 Structure: 
 Active voice: Have/Has + subject + V3 + object? 
 Passive voice: Have/Has + object (as subject) + been + V3 + by + subject? 
 Why other options are incorrect: 
 Option (A): “had been” is wrong with present perfect; it mixes tenses. 
 Option (C): missing “been”; correct form requires “been fixed”. 
 Option (D): missing auxiliary and “been”; incorrect passive structure. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 All that is required for the motion to succeed (1)/ are a two-thirds vote (2)/ and approval from the chairperson (3)/ to validate the decision. (4)/') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 All that is required for the motion to succeed (1)/ are a two-thirds vote (2)/ and approval from the chairperson (3)/ to validate the decision. (4)/', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 1, 'The correct option is (b). 
 Option (2) contains an error: “are a two-thirds vote” is incorrect. 
 Detailed explanation of the error: 
 The subject of the sentence is “All that is required”. Here, “All that” functions as a singular subject because it refers to a single set of
 requirements as a whole. 
 Therefore, the verb should be singular: is, not are. 
 Although the complements (“a two-thirds vote and approval”) look plural, the grammatical agreement in such structures is controlled by the
 head subject phrase “All that is required”. 
 Correct sentence: All that is required for the motion to succeed is a two-thirds vote and approval from the chairperson to validate the
 decision. 
 Grammatical rule used: 
 When the subject is “All that + singular verb”, the verb generally remains singular: All that is needed/required is...
 Example (rule): All that is needed is your signature and a valid ID proof. 
 Information booster: In exams, watch for subject-verb agreement traps where the complement is plural but the true subject is singular (e.g., “The
 quality of the books is excellent.”). 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

END $$;

COMMIT;
