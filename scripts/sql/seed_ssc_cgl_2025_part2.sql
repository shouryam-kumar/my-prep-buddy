BEGIN;

DO $$
BEGIN

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 7 × 3 = 24 and 9 × 4 = 40, then 11 × 5 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 7 × 3 = 24 and 9 × 4 = 40, then 11 × 5 = ?', '["50", "55", "60", "66"]'::jsonb, 2, 'Given: If 7 × 3 = 24 and 9 × 4 = 40, then 11 × 5 = ? 
 Logic: (1st number × 2nd number) + 2nd number = 3rd number 
 For, 7 × 3 = 24 
 (7 × 3) + 3 = 21 + 3 = 24 
 For, 9 × 4 = 40 
 (9 × 4) + 4 = 36 + 4 = 40 
 Similarly, 
 11 × 5 = ? 
 (11 × 5) + 5 = 55 + 5 = 60 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If “COLD” is coded as 3@15@12@4, how is “WARM” coded?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If “COLD” is coded as 3@15@12@4, how is “WARM” coded?', '["23@1@18@13", "22@1@18@13", "23@2@18@13", "23@1@17@13"]'::jsonb, 0, 'Given: If “COLD” is coded as 3@15@12@4. 
 Logic: Letters are coded as place value of letters. 
 For, COLD - 3@15@12@4 
 C = 3, O = 15, L = 12, D = 4 
 Similarly, 
 WARM - ? 
 W = 23, A = 1, R = 18, M = 13 
 So, WARM is coded as 23@1@18@13. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Sentence: “Knowledge grows with experience.” If each letter is mirrored using alphabetical symmetry (A↔Z, B↔Y, …), what is the 2nd letter of the
 3rd word after coding?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Sentence: “Knowledge grows with experience.” If each letter is mirrored using alphabetical symmetry (A↔Z, B↔Y, …), what is the 2nd letter of the
 3rd word after coding?', '["d", "c", "r", "w"]'::jsonb, 2, 'Given: Sentence: “Knowledge grows with experience.” 
 The 3rd word is with. 
 Apply alphabetical mirror coding (A↔Z, B↔Y, …): 
 w → d 
 i → r 
 t → g 
 h → s 
 So, with becomes drgs. 
 The 2nd letter of the coded word drgs is r. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In the following question, a pair of letters is given with its product of alphabetical positions. Identify the correct product.
 AB → 2 
 CD → ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In the following question, a pair of letters is given with its product of alphabetical positions. Identify the correct product.
 AB → 2 
 CD → ?', '["6", "8", "11", "16"]'::jsonb, 0, 'Given: 
 AB → 2 
 CD → ? 
 Logic: Sum of place value of letter - 1 = Number 
 For, AB → 2 
 1 + 2 = 3, 3 - 1 = 2 
 Similarly, 
 CD → ? 
 3 + 4 = 7, 7 - 1 = 6 
 So, CD → 6 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Fill in the blank: During India’s G20 Presidency in 2023, key initiatives included the Digital Public Infrastructure (DPI) framework and the ______ for
 sustainable development.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Fill in the blank: During India’s G20 Presidency in 2023, key initiatives included the Digital Public Infrastructure (DPI) framework and the ______ for
 sustainable development.', '["Green Development Pact", "Climate Finance Roadmap", "Global Biofuel Alliance", "Sustainable Energy Charter"]'::jsonb, 2, 'The correct answer is (C) Global Biofuel Alliance 
 Explanation: 
 • The Global Biofuel Alliance (GBA) was launched on the sidelines of the G20 Summit in New Delhi. 
 • It aims to facilitate collaboration and intensify the use of sustainable biofuels, including in the transportation sector.
 Information Booster: 
 • Founding members include India, USA, and Brazil, who are the world''s leading biofuel producers. 
 Additional Knowledge: 
 • The New Delhi Leaders'' Declaration also emphasized the ''Green Development Pact'' (Option A), but the GBA was a specific major alliance launched.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Read the following Assertion (A) and Reason (R) carefully and choose the correct option. 
 Assertion (A): The New Industrial Policy, 1991 reduced the role of industrial licensing in India. Reason (R): The policy aimed to promote
 liberalization, privatization, and greater participation of the private sector in the economy.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Read the following Assertion (A) and Reason (R) carefully and choose the correct option. 
 Assertion (A): The New Industrial Policy, 1991 reduced the role of industrial licensing in India. Reason (R): The policy aimed to promote
 liberalization, privatization, and greater participation of the private sector in the economy.', '["Both A and R are true and R is the correct explanation of A.", "Both A and R are true but R is not the correct explanation of A.", "A is true but R is false.", "A is false but R is true."]'::jsonb, 0, 'The correct answer is (A) Both A and R are true and R is the correct explanation of A. 
 Explanation: 
 • The 1991 policy abolished industrial licensing for all projects except for a short list of 18 industries (now reduced further).
 • This was done to remove bureaucratic hurdles (License Raj) and open the economy, which is the definition of liberalization.
 Information Booster: 
 • This policy was launched under the PMship of P.V. Narasimha Rao with Dr. Manmohan Singh as Finance Minister.
 Additional Knowledge: 
 • Currently, only five industries require compulsory licensing (Alcoholic drinks, Tobacco, Electronics/Aerospace, Industrial explosives, and Hazardous
 chemicals).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the statements about Garba: 
 1. It is a traditional folk dance of Gujarat performed mainly during the Navratri festival. 
 2. Dancers perform in circular formations around a lamp or image of the goddess, using rhythmic clapping and footwork.
 Which is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Consider the statements about Garba: 
 1. It is a traditional folk dance of Gujarat performed mainly during the Navratri festival. 
 2. Dancers perform in circular formations around a lamp or image of the goddess, using rhythmic clapping and footwork.
 Which is/are correct?', '["Only 1 correct", "Only 2 correct", "Both 1 and 2 correct", "Neither 1 nor 2 correct"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 correct 
 Explanation: 
 • Garba comes from the Sanskrit word ''Garbha'' (womb), symbolizing life and the feminine form of divinity.
 • It is traditionally performed around a ''Garbha Deep'' (clay lantern) during the nine nights of Navratri.
 Information Booster: 
 • In 2023, Garba of Gujarat was inscribed on the UNESCO Representative List of the Intangible Cultural Heritage of Humanity.
 Additional Knowledge: 
 • Dandiya Raas is another dance often performed alongside Garba, but it involves the use of sticks.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following pairs is correctly matched regarding electromagnetic devices?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following pairs is correctly matched regarding electromagnetic devices?', '["Electric Motor : Converts electrical energy into electrical energy", "Transformer : Works only with direct current (DC)", "Electromagnet : Loses magnetism when current is switched off", "Electric Fuse : Uses magnetic effect of electric current"]'::jsonb, 2, 'The correct answer is (C) Electromagnet : Loses magnetism when current is switched off 
 Explanation: 
 • An electromagnet is a temporary magnet. Its magnetic field is produced by an electric current and disappears when the current is stopped.
 • This property makes it useful for cranes in junkyards or electric bells. 
 Information Booster: 
 • An electric motor converts electrical energy into mechanical energy. 
 Additional Knowledge: 
 • Transformers (Option B) work only on AC (Alternating Current). 
 • Electric Fuse (Option D) works on the heating effect of electric current.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Read the below statements marked as Assertion (A) and Reason (R). Mark the correct option: 
 Assertion (A): Mission LiFE encourages sustainable lifestyles to address climate change. 
 Reason (R): It promotes mindful consumption and environmentally responsible daily practices among citizens.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Read the below statements marked as Assertion (A) and Reason (R). Mark the correct option: 
 Assertion (A): Mission LiFE encourages sustainable lifestyles to address climate change. 
 Reason (R): It promotes mindful consumption and environmentally responsible daily practices among citizens.', '["Both A and R are true, and R is the correct explanation of A", "Both A and R are true, but R is not the correct explanation of A", "A is true, but R is false", "A is false, but R is true"]'::jsonb, 0, 'The correct answer is (A) Both A and R are true, and R is the correct explanation of A 
 Explanation: 
 • Mission LiFE (Lifestyle for Environment) was introduced by India at COP26. 
 • It shifts the focus from policy-level change to individual-level behavioral change to protect the environment.
 Information Booster: 
 • It encourages the transition from a ''throw-away'' economy to a circular economy. 
 Additional Knowledge: 
 • The movement follows a P3 model: Pro-Planet People.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which city was selected under the PM MITRA (Mega Integrated Textile Region and Apparel) Scheme for setting up a textile park in 2024?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which city was selected under the PM MITRA (Mega Integrated Textile Region and Apparel) Scheme for setting up a textile park in 2024?', '["Surat", "Lucknow", "Coimbatore", "Indore"]'::jsonb, 2, 'The correct answer is (C) Coimbatore 
 Explanation: 
 • The PM MITRA scheme aims to build world-class industrial infrastructure for the textile sector. 
 • Coimbatore (Tamil Nadu) is often called the "Manchester of South India" and was a key focus for textile park integration.
 Information Booster: 
 • The scheme is based on the 5F vision: Farm to Fibre to Factory to Fashion to Foreign. 
 Additional Knowledge: 
 • Seven PM MITRA parks are planned across states including Tamil Nadu, Telangana, Gujarat, Karnataka, Madhya Pradesh, Uttar Pradesh, and
 Maharashtra.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Regarding climate and seasons of the Earth: 
 1. Equatorial regions experience high temperatures throughout the year due to near-vertical sun rays.
 2. Polar regions receive low solar insolation and remain extremely cold for most of the year. 
 Which of the above is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Regarding climate and seasons of the Earth: 
 1. Equatorial regions experience high temperatures throughout the year due to near-vertical sun rays.
 2. Polar regions receive low solar insolation and remain extremely cold for most of the year. 
 Which of the above is/are correct?', '["Statement 1 only", "Statement 2 only", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 
 Explanation: 
 • Due to the Earth''s spherical shape, the sun''s rays strike the equator directly (90 degrees), concentrating heat.
 • In polar regions, the rays strike at a slant, spreading the energy over a larger area and resulting in low insolation.
 Information Booster: 
 • Insolation is the incoming solar radiation received by the Earth. 
 Additional Knowledge: 
 • The tilt of the Earth''s axis (23.5 degrees) is the primary reason for the change in seasons.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Arrange the following in chronological order: 
 1. Inter-State Council constituted 
 2. Sarkaria Commission constituted 
 3. First meeting of the Inter-State Council held 
 Choose the correct chronological sequence:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Arrange the following in chronological order: 
 1. Inter-State Council constituted 
 2. Sarkaria Commission constituted 
 3. First meeting of the Inter-State Council held 
 Choose the correct chronological sequence:', '["2-1-3", "1-2-3", "2-3-1", "1-3-2"]'::jsonb, 0, 'The correct answer is (A) 2-1-3 
 Explanation: 
 • Sarkaria Commission (2): Constituted in 1983 to examine Center-State relations. 
 • Inter-State Council constituted (1): Established in May 1990 based on Sarkaria Commission recommendations.
 • First meeting (3): Held in October 1990. 
 Information Booster: 
 • The Inter-State Council is a constitutional body under Article 263. 
 Additional Knowledge: 
 • The Prime Minister is the Chairman of the Inter-State Council.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which river was linked under the Ken–Betwa River Linking Project, India’s first interlinking of rivers project?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which river was linked under the Ken–Betwa River Linking Project, India’s first interlinking of rivers project?', '["Ken and Chambal", "Betwa and Yamuna", "Ken and Betwa", "Son and Narmada"]'::jsonb, 2, 'The correct answer is (C) Ken and Betwa 
 Explanation: 
 • This project involves transferring surplus water from the Ken river in MP to the Betwa river in UP to irrigate the drought-prone Bundelkhand region.
 • It is the first project under the National Perspective Plan for the interlinking of rivers. 
 Information Booster: 
 • The project has faced environmental concerns as it involves the submergence of a portion of the Panna Tiger Reserve.
 Additional Knowledge: 
 • Both Ken and Betwa are tributaries of the Yamuna River.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What does the designation PSLV stand for in the context of Indian space missions?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What does the designation PSLV stand for in the context of Indian space missions?', '["Powerful Satellite Launch Vehicle", "Polar Satellite Launch Vehicle", "Primary Space Launch Vehicle", "Precision Satellite Lift Vehicle"]'::jsonb, 1, 'The correct answer is (B) Polar Satellite Launch Vehicle 
 Explanation: 
 • PSLV is an expendable medium-lift launch vehicle designed and operated by ISRO. 
 • It was developed to allow India to launch its Indian Remote Sensing (IRS) satellites into Sun-synchronous orbits.
 Information Booster: 
 • PSLV is often called the "Workhorse of ISRO" due to its high success rate and versatility. 
 Additional Knowledge: 
 • GSLV stands for Geosynchronous Satellite Launch Vehicle, used for heavier communication satellites.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Fill in the blank: At the 2008 Beijing Olympics, Abhinav Bindra won India’s first individual Olympic gold medal in ______.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Fill in the blank: At the 2008 Beijing Olympics, Abhinav Bindra won India’s first individual Olympic gold medal in ______.', '["Wrestling", "Shooting", "Boxing", "Badminton"]'::jsonb, 1, 'The correct answer is (B) Shooting 
 Explanation: 
 • Abhinav Bindra won the gold medal in the men''s 10m Air Rifle event. 
 • This was a historic moment as it was India''s first-ever individual Olympic gold medal. 
 Information Booster: 
 • Before Bindra, India''s gold medals were all won by the Men''s Field Hockey team. 
 Additional Knowledge: 
 • Neeraj Chopra became the second Indian to win an individual gold medal (Javelin Throw, 2020 Tokyo Olympics).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What initiative was launched by the Government of India in 2025 to promote citizen-centric digital governance and faster public service delivery?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What initiative was launched by the Government of India in 2025 to promote citizen-centric digital governance and faster public service delivery?', '["National e-Governance Portal", "Digital India Dashboard", "MyGov 2.0 Platform", "BharatNet Expansion Scheme"]'::jsonb, 2, 'The correct answer is (C) MyGov 2.0 Platform 
 Explanation: 
 • The MyGov 2.0 initiative focuses on enhancing citizen participation through advanced AI-driven interfaces.
 • It aims to streamline public grievances and provide real-time updates on government schemes. 
 Information Booster: 
 • Digital India remains the umbrella program, but MyGov 2.0 specifically targets the interaction layer between citizens and the state.
 Additional Knowledge: 
 • BharatNet (Option D) is focused on providing broadband connectivity to Gram Panchayats.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the statements about the Global Hunger Index (GHI): 
 1. It is released annually to measure hunger at the global, regional, and national levels. 
 2. It is prepared jointly by Concern Worldwide and Welthungerhilfe. 
 Which is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Consider the statements about the Global Hunger Index (GHI): 
 1. It is released annually to measure hunger at the global, regional, and national levels. 
 2. It is prepared jointly by Concern Worldwide and Welthungerhilfe. 
 Which is/are correct?', '["Only 1 correct", "Only 2 correct", "Both 1 and 2 correct", "Neither 1 nor 2 correct"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 correct 
 Explanation: 
 • The GHI tracks hunger using four indicators: Undernourishment, Child Wasting, Child Stunting, and Child Mortality.
 • It is published every October by the Irish NGO Concern Worldwide and the German NGO Welthungerhilfe.
 Information Booster: 
 • A score of 0 represents no hunger, while 100 is the worst possible score. 
 Additional Knowledge: 
 • India''s ranking in the GHI has been a subject of significant debate and government scrutiny regarding the methodology.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following minerals is abundantly found in India and is a major raw material for the aluminium industry?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which of the following minerals is abundantly found in India and is a major raw material for the aluminium industry?', '["Coal", "Bauxite", "Manganese", "Limestone"]'::jsonb, 1, 'The correct answer is (B) Bauxite 
 Explanation: 
 • Bauxite is the primary ore from which aluminum is extracted. 
 • Odisha is the leading producer of Bauxite in India, accounting for more than half of the country''s total production.
 Information Booster: 
 • India has significant reserves, ranking among the top countries globally for Bauxite deposits. 
 Additional Knowledge: 
 • Coal (Option A): Primary fuel for thermal power. 
 • Limestone (Option D): Essential for the cement industry.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Maharashtra accounted for approximately what percent of India’s total population in 2011?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Maharashtra accounted for approximately what percent of India’s total population in 2011?', '["6%", "8%", "9%", "12%"]'::jsonb, 2, 'The correct answer is (C) 9% 
 Explanation: 
 • According to the 2011 Census, Maharashtra''s population was approximately 11.24 crore. 
 • This represented about 9.28% of the total Indian population at the time. 
 Information Booster: 
 • Maharashtra is the second most populous state in India after Uttar Pradesh. 
 Additional Knowledge: 
 • Uttar Pradesh accounted for roughly 16.5% of the total population in 2011.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements: 
 1. Both the Union Council of Ministers and the State Council of Ministers are collectively responsible to their respective legislatures.
 2. The President of India acts on the aid and advice of the Union Council of Ministers in the exercise of most of his functions.
 Which of the statements given above is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Consider the following statements: 
 1. Both the Union Council of Ministers and the State Council of Ministers are collectively responsible to their respective legislatures.
 2. The President of India acts on the aid and advice of the Union Council of Ministers in the exercise of most of his functions.
 Which of the statements given above is/are correct?', '["Only 1", "Only 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 
 Explanation: 
 • Article 75 (Union) and Article 164 (State) establish the principle of collective responsibility to the Lok Sabha and Legislative Assembly respectively.
 • Article 74(1) mandates that the President shall act in accordance with the advice of the Council of Ministers.
 Information Booster: 
 • The 42nd and 44th Amendment Acts made the advice of the Council of Ministers binding on the President (with one provision for reconsideration).
 Additional Knowledge: 
 • Collective responsibility means the entire ministry resigns if a no-confidence motion is passed.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following pairs of type of nutrient – nutrient is correctly matched?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which of the following pairs of type of nutrient – nutrient is correctly matched?', '["Micronutrient \u2013 Nitrogen", "Macronutrient \u2013 Copper", "Micronutrient \u2013 Molybdenum", "Macronutrient \u2013 Zinc"]'::jsonb, 2, 'The correct answer is (C) Micronutrient – Molybdenum 
 Explanation: 
 • Plants require 17 essential elements. Macronutrients are needed in large amounts, while micronutrients are needed in trace amounts.
 • Molybdenum is a micronutrient involved in nitrogen metabolism. 
 Information Booster: 
 • Macronutrients include: N, P, K, Ca, Mg, S. 
 • Micronutrients include: Fe, Mn, Cu, Mo, Zn, B, Cl, Ni. 
 Additional Knowledge: 
 • Nitrogen (Option A) is a Macronutrient. 
 • Copper and Zinc (Options B, D) are Micronutrients.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who authored the book The Discovery of India?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Who authored the book The Discovery of India?', '["Jawaharlal Nehru", "Mahatma Gandhi", "S. Radhakrishnan", "B. R. Ambedkar"]'::jsonb, 0, 'The correct answer is (A) Jawaharlal Nehru 
 Explanation: 
 • Jawaharlal Nehru wrote this book during his imprisonment (1942–1946) at Ahmednagar Fort. 
 • The book explores India''s history, philosophy, and culture from ancient times to the British Raj. 
 Information Booster: 
 • It was published in 1946 and is considered a definitive text on Indian nationalism. 
 Additional Knowledge: 
 • Mahatma Gandhi (Option B): Wrote "Hind Swaraj" and "The Story of My Experiments with Truth". 
 • B. R. Ambedkar (Option D): Wrote "The Annihilation of Caste".', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Match each ruler listed in Column A with their respective period of reign given in Column B: 
 Column A: RulerColumn B: Reign Period') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Match each ruler listed in Column A with their respective period of reign given in Column B: 
 Column A: RulerColumn B: Reign Period', '["Babur 1. 1526\u20131530", "Humayun 2. 1530\u20131540", "Akbar 3. 1556\u20131605", "Jahangir 4. 1605\u20131627 \n A. A\u20131, B\u20132, C\u20133, D\u20134 \n B. A\u20132, B\u20131, C\u20133, D\u20134 \n C. A\u20131, B\u20133, C\u20132, D\u20134 \n D. A\u20133, B\u20132, C\u20131, D\u20134"]'::jsonb, 0, 'The correct answer is (A) A–1, B–2, C–3, D–4 
 Explanation: 
 • Babur (1526–1530): Founder of the Mughal Empire. 
 • Humayun (1530–1540 and 1555–1556): Succeeded Babur. 
 • Akbar (1556–1605): Considered the greatest Mughal ruler. 
 • Jahangir (1605–1627): Succeeded Akbar. 
 Information Booster: 
 • The gap between 1540–1555 was the period of the Suri Empire (Sher Shah Suri). 
 Additional Knowledge: 
 • Shah Jahan ruled from 1628 to 1658, followed by Aurangzeb (1658–1707).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following about the weightlifting events at the 38th National Games 2025 is/are correct?
 1.) Weightlifting was included as a medal sport at the 38th National Games 2025. 
 2.) Medals won in weightlifting contributed to the overall medal tally of the states. 
 3.) Only men’s weightlifting events were conducted at the Games.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following about the weightlifting events at the 38th National Games 2025 is/are correct?
 1.) Weightlifting was included as a medal sport at the 38th National Games 2025. 
 2.) Medals won in weightlifting contributed to the overall medal tally of the states. 
 3.) Only men’s weightlifting events were conducted at the Games.', '["Both 1 and 2 are correct", "Both 1 and 3 are correct", "Both 2 and 3 are correct", "1, 2 and 3 are correct"]'::jsonb, 0, 'The correct answer is (A) Both 1 and 2 are correct 
 Explanation: 
 • Weightlifting is a staple sport in the National Games and contributes to the medal table. 
 • It includes both men''s and women''s categories, making statement 3 incorrect. 
 Information Booster: 
 • The 38th National Games were hosted by Uttarakhand in early 2025. 
 Additional Knowledge: 
 • National Games aim to identify sporting talent for international events like the Olympics and Asian Games.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements about the Indian Space Programme are correct? 
 1.) ISRO’s Chandrayaan-3 mission achieved a successful soft landing near the Moon’s south pole. 
 2.) Aditya-L1 mission was launched to study the Sun from the Sun–Earth L1 point. 
 3.) Gaganyaan mission successfully completed India’s first human spaceflight in 2023.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following statements about the Indian Space Programme are correct? 
 1.) ISRO’s Chandrayaan-3 mission achieved a successful soft landing near the Moon’s south pole. 
 2.) Aditya-L1 mission was launched to study the Sun from the Sun–Earth L1 point. 
 3.) Gaganyaan mission successfully completed India’s first human spaceflight in 2023.', '["Both 1 and 2 are correct", "Both 1 and 3 are correct", "Both 2 and 3 are correct", "1, 2 and 3 are correct"]'::jsonb, 0, 'The correct answer is (A) Both 1 and 2 are correct 
 Explanation: 
 • Chandrayaan-3 landed on August 23, 2023, making India the first to reach the lunar south pole region.
 • Aditya-L1 was launched in September 2023 to observe the Sun''s corona. 
 Information Booster: 
 • Statement 3 is incorrect because while Gaganyaan tests are ongoing, the actual human spaceflight is scheduled for a later date (planned for 2025-
 2026). 
 Additional Knowledge: 
 • August 23 is now celebrated as National Space Day in India to commemorate the success of Chandrayaan-3.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Determine the correctly matched Chola administrative term with its meaning.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Determine the correctly matched Chola administrative term with its meaning.', '["Vetti \u2013 voluntary donation", "Kadamai \u2013 land tax", "Urar \u2013 village assembly", "Kanikai \u2013 royal gift"]'::jsonb, 2, 'The correct answer is (C) Urar – village assembly 
 Explanation: 
 • In Chola administration, the ''Ur'' was a common village assembly consisting of tax-paying residents.
 • The ''Urar'' were the members/executive body of this assembly that managed local affairs. 
 Information Booster: 
 • The Cholas were famous for their highly organized local self-government system, evidenced by the Uttaramerur inscriptions.
 Additional Knowledge: 
 • Vetti (Option A): Forced labor (not voluntary). 
 • Kadamai (Option B): Land revenue/tax (this is also technically correct, but Urar is the more distinct administrative term often tested).
 • Kanikai: Often referred to as a tribute or fee paid to the king.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Mary Kom became the first Indian woman to win an Olympic medal in which sporting discipline?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Mary Kom became the first Indian woman to win an Olympic medal in which sporting discipline?', '["Wrestling", "Badminton", "Boxing", "Athletics"]'::jsonb, 2, 'The correct answer is (C) Boxing 
 Explanation: 
 • M.C. Mary Kom won the Bronze medal in the Flyweight (51kg) category at the 2012 London Olympics. 
 • This was the first time women''s boxing was included in the Olympic Games. 
 Information Booster: 
 • She is also a six-time World Amateur Boxing Champion. 
 Additional Knowledge: 
 • Wrestling (Option A): Sakshi Malik was the first Indian woman to win a medal here (Bronze, 2016). 
 • Badminton (Option B): Saina Nehwal won Bronze in 2012.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which traditional musical instrument from Assam is made from buffalo horn and is closely associated with Bihu festivals and indigenous cultural
 rituals?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which traditional musical instrument from Assam is made from buffalo horn and is closely associated with Bihu festivals and indigenous cultural
 rituals?', '["Pepa", "Gogona", "Xutuli", "Dhol"]'::jsonb, 0, 'The correct answer is (A) Pepa 
 Explanation: 
 • The Pepa is a flute-like instrument made from the horn of a buffalo, featuring a bamboo pipe. 
 • It is an integral part of the Bihu festival, particularly used during the Husari and Bihu dances. 
 Information Booster: 
 • It produces a very sharp and loud sound, symbolizing the arrival of spring and the agricultural season.
 Additional Knowledge: 
 • Gogona (Option B): A reed instrument made of bamboo. 
 • Xutuli (Option C): A clay whistle/instrument often shaped like a bird. 
 • Dhol (Option D): A double-headed drum.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What defensive feature was used in Rajput forts to protect gates from battering by enemy war elephants?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'What defensive feature was used in Rajput forts to protect gates from battering by enemy war elephants?', '["Deep underground tunnels", "Iron spikes embedded on fort gates", "Fire trenches around walls", "Rotating wooden doors"]'::jsonb, 1, 'The correct answer is (B) Iron spikes embedded on fort gates 
 Explanation: 
 • Rajput forts were designed with heavy wooden gates reinforced with long, sharp iron spikes. 
 • These spikes prevented enemy war elephants from pushing or ramming the gates with their heads, as the pressure would cause fatal injuries to the
 animal. 
 Information Booster: 
 • Many gates also featured a sharp 90-degree turn immediately after the entrance to prevent elephants from gaining the momentum needed for a
 charge. 
 Additional Knowledge: 
 • Underground tunnels (Option A) were primarily used for secret escapes or strategic movements, not direct gate defense against elephants.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sum becomes ₹15,876 in 2 years at 12% compound interest annually. Find the principal.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A sum becomes ₹15,876 in 2 years at 12% compound interest annually. Find the principal.', '["\u20b912,656.25", "\u20b912,500", "\u20b912,332.75", "\u20b912,400"]'::jsonb, 0, 'Given: 
 Amount (A) = 15,876 
 Rate (R) = 12% 
 Time (n) = 2 years 
 Formula Used: 
 n 
 R 
 A = P 1+ 
 ( 100 ) 
 Solution: 
 2 
 12 
 15876 = P 1+ 
 ( 100 ) 
 2 
 112 
 15876 = P = P(1.12)2 
 (100 ) 
 1.122 = 1.2544 
 15876 
 P = 
 1.2544 
 P = 12,656.25 
 Final Answer 
 12656.25', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A trader marked a jacket 35% above its cost price. He allowed a discount to a customer, resulting in a profit of 20%. What was the rate of discount
 given by the trader?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A trader marked a jacket 35% above its cost price. He allowed a discount to a customer, resulting in a profit of 20%. What was the rate of discount
 given by the trader?', '["11.11%", "15%", "20%", "25%"]'::jsonb, 0, 'Given: 
 Markup = 35% ⟹ MP = 1.35CP 
 Profit = 20% ⟹ SP = 1.20CP 
 Solution: 
 Discount = MP −SP 
 = 1.35CP −1.20CP = 0.15CP 
 Discount 
 Discount % = ×100 
 MP 
 0.15CP 
 = ×100 
 1.35CP 
 15 1 
 = ×100 = ×100 
 135 9 
 = 11.11% 
 Final Answer 
 11.11%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two tanks, X and Y, contain mixtures of milk and water. Tank X has them in the ratio 3:1, while Tank Y has them in the ratio 7:3. If 12 litres are taken
 from X and 18 litres from Y and mixed in a third tank, what is the ratio of milk to water in the new mixture?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two tanks, X and Y, contain mixtures of milk and water. Tank X has them in the ratio 3:1, while Tank Y has them in the ratio 7:3. If 12 litres are taken
 from X and 18 litres from Y and mixed in a third tank, what is the ratio of milk to water in the new mixture?', '["18:7", "4:1", "5:2", "11:4"]'::jsonb, 0, 'Given: 
 Tank X: Ratio 3:1. Volume taken = 12 L. 
 Tank Y: Ratio 7:3. Volume taken = 18 L. 
 Solution: 
 From Tank X: 
 3 
 Milk = ×12 = 9 L 
 4 
 1 
 Water = ×12 = 3 L 
 4 
 From Tank Y: 
 7 
 Milk = ×18 = 12.6 L 
 10 
 3 
 Water = ×18 = 5.4 L 
 10 
 Total Milk = 9+12.6 = 21.6 
 Total Water = 3+5.4 = 8.4 
 Ratio = 21.6 : 8.4 
 Multiply by 10: 
 216 : 84 
 Divide by 12: 
 18 : 7 
 Final Answer 
 18 : 7', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A washing machine has a marked price of ₹30,000. It is sold after two successive discounts. If the first discount is 18% and the final selling price is
 ₹21,528, what is the percentage of the second discount?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A washing machine has a marked price of ₹30,000. It is sold after two successive discounts. If the first discount is 18% and the final selling price is
 ₹21,528, what is the percentage of the second discount?', '["8.5%", "10%", "12.5%", "15%"]'::jsonb, 2, 'Given: 
 Marked Price (MP) = 30,000 
 First Discount = 18% 
 Final SP = 21,528 
 Solution: 
 Price after 1st Discount = 30000×(1−0.18) 
 = 30000×0.82 = 24,600 
 Let second discount be x%. 
 x 
 24600× 1− = 21528 
 ( 100 ) 
 x 21528 
 1− = 
 100 24600 
 21528 1794 
 = ≈ 0.875 
 24600 2050 
 x 
 1− = 0.875 
 100 
 x 
 = 0.125 ⟹ x = 12.5% 
 100 
 Final Answer 
 12.5%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A shopkeeper purchased 40 kg of sugar at ₹36 per kg and 30 kg of another variety at ₹48 per kg. He mixed them and sold the mixture at ₹42 per
 kg. Find his total profit or loss in this transaction.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A shopkeeper purchased 40 kg of sugar at ₹36 per kg and 30 kg of another variety at ₹48 per kg. He mixed them and sold the mixture at ₹42 per
 kg. Find his total profit or loss in this transaction.', '["Profit of \u20b9120", "Loss of \u20b960", "Profit of \u20b960", "Loss of \u20b9120"]'::jsonb, 2, 'Given: 
 Type 1: 40 kg @ ₹36/kg 
 Type 2: 30 kg @ ₹48/kg 
 Selling Price (SP) = ₹42/kg 
 Solution: 
 Total Cost Price (CP) = (40×36)+(30×48) 
 = 1440+1440 = 2880 
 Total Quantity = 40+30 = 70 kg 
 Total SP = 70×42 = 2940 
 Profit = SP −CP = 2940−2880 = 60 
 Final Answer 
 Profit of ₹60', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Table - Weekly Electricity Usage (kWh) 
 ApartmentMonTueWedThuFri 
 Flat 1 12 14 13 15 16 
 Flat 2 18 17 19 16 18 
 Q: What is the overall average daily electricity usage for both flats?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Table - Weekly Electricity Usage (kWh) 
 ApartmentMonTueWedThuFri 
 Flat 1 12 14 13 15 16 
 Flat 2 18 17 19 16 18 
 Q: What is the overall average daily electricity usage for both flats?', '["16 kWh", "15.8 kWh", "17 kWh", "14.5 kWh"]'::jsonb, 1, 'Given: 
 Flat 1 Usage: 12,14,13,15,16 
 Flat 2 Usage: 18,17,19,16,18 
 Solution: 
 Sum Flat 1 = 12+14+13+15+16 = 70 
 Sum Flat 2 = 18+17+19+16+18 = 88 
 Total Usage = 70+88 = 158 kWh 
 Total Days Counted = 5 days per flat×2 flats = 10 data points (or days) 
 158 
 Overall Average = = 15.8 kWh 
 10 
 Final Answer 
 15.8 kWh', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A solid sphere of radius 6 cm is melted and recast into three identical cones of equal height. If each cone''s radius is 3 cm, what is the height of
 each cone?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A solid sphere of radius 6 cm is melted and recast into three identical cones of equal height. If each cone''s radius is 3 cm, what is the height of
 each cone?', '["16 cm", "18 cm", "20 cm", "32 cm"]'::jsonb, 3, 'Given: 
 Sphere Radius R = 6 
 Cones Radius r = 3 
 Number of cones = 3 
 Solution: 
 4 4 4 
 Volume of Sphere = πR3 = π(6)3 = π(216) = 288π 
 3 3 3 
 1 
 Volume of 3 Cones = 3× πr2h = πr2h = π(3)2h = 9πh 
 (3 ) 
 Equating Volumes: 
 288π = 9πh 
 288 
 h = = 32 cm 
 9 
 Final Answer 
 32 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the radius of a cylinder is increased to 1.5 times and the height is doubled, what is the ratio of the new volume to the original volume?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If the radius of a cylinder is increased to 1.5 times and the height is doubled, what is the ratio of the new volume to the original volume?', '["3.5:1", "4.5:1", "6:1", "5:1"]'::jsonb, 1, 'Given: 
 r = 1.5r 
 new 
 h = 2h 
 new 
 Formula Used: 
 V = πr2h 
 Solution: 
 V = π(1.5r)2(2h) 
 new 
 = π(2.25r2)(2h) 
 = 4.5πr2h 
 Ratio V : V = 4.5 : 1 
 new old 
 Final Answer 
 4.5 : 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The average of 11 numbers is 48. When one number is removed, the average becomes 45. What number was removed?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The average of 11 numbers is 48. When one number is removed, the average becomes 45. What number was removed?', '["72", "78", "81", "84"]'::jsonb, 1, 'Given: 
 Average of 11 numbers = 48 
 Average of 10 numbers = 45 
 Formula Used: 
 Sum = Average×Count 
 Solution: 
 Sum of 11 numbers = 11×48 = 528 
 Sum of 10 numbers = 10×45 = 450 
 Removed Number = Sum −Sum 
 11 10 
 = 528−450 = 78 
 Final Answer 
 78', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A cylinder and a cone have the same base radius R and the same volume. Determine the ratio of the height of the cylinder to the height of the
 cone.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A cylinder and a cone have the same base radius R and the same volume. Determine the ratio of the height of the cylinder to the height of the
 cone.', '["3:1", "1:3", "2:3", "3:2"]'::jsonb, 1, 'Given: 
 V = V 
 cyl cone 
 R = R = R 
 cyl cone 
 Formula Used: 
 V = πR2H 
 cyl cyl 
 1 
 V = πR2H 
 cone cone 
 3 
 Solution: 
 1 
 πR2H = πR2H 
 cyl cone 
 3 
 1 
 H = H 
 cyl cone 
 3 
 H 1 
 cyl 
 = 
 H 3 
 cone 
 Final Answer 
 1 : 3 
 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A container holds 6 litres of juice. If 1.75 litres are removed three times, how much juice remains?
 2') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A container holds 6 litres of juice. If 1.75 litres are removed three times, how much juice remains?
 2', '["1.25", "1.75", "1.5", "2"]'::jsonb, 0, 'Given: 
 1 
 Initial quantity = 6 = 6.5 litres 
 2 
 Amount removed = 1.75 litres, 3 times 
 Solution: 
 Total removed = 3×1.75 
 = 5.25 litres 
 Remaining Juice = 6.5−5.25 
 = 1.25 litres 
 1 
 = 1 litres 
 4 
 Final Answer 
 1.25 
 1 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Simplify: 3 +4.8 ÷0.85+ 1.6× 
 ( 4 ) ( 4 )') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Simplify: 3 +4.8 ÷0.85+ 1.6× 
 ( 4 ) ( 4 )', '["241/85", "853/85", "965/85", "907/85"]'::jsonb, 3, 'Given: 
 1 3 
 3 +4.8 ÷0.85+ 1.6× 
 ( 4 ) ( 4 ) 
 Solution: 
 13 3 
 +4.8 ÷0.85+ 1.6× 
 ( 4 ) ( 4 ) 
 13 48 85 16 3 
 = + ÷ + × 
 ( 4 10 ) 100 (10 4 ) 
 65 96 85 12 
 = + ÷ + 
 (20 20 ) 100 10 
 161 85 6 
 = ÷ + 
 20 100 5 
 161 100 6 
 = × + 
 20 85 5 
 161×5 6 
 = + 
 85 5 
 805 6 
 = + 
 85 5 
 161 6 
 = + 
 17 5 
 805+102 
 = 
 85 
 907 
 = 
 85', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'C and D invested in a business in the ratio 7:9. Their profit ratio was 14:15. If D invested his money for 10 months, for how many months did C
 invest?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'C and D invested in a business in the ratio 7:9. Their profit ratio was 14:15. If D invested his money for 10 months, for how many months did C
 invest?', '["11 months", "12 months", "13 months", "14 months"]'::jsonb, 1, 'Given: 
 Investment Ratio (C:D) = 7 : 9 
 Profit Ratio (C:D) = 14 : 15 
 Time for D = 10 months 
 Formula Used: 
 Inv ×Time Profit 
 C C C 
 = 
 Inv ×Time Profit 
 D D D 
 Solution: 
 Let T be the time for C. 
 C 
 7×T 14 
 C 
 = 
 9×10 15 
 7T 14 
 C 
 = 
 90 15 
 14 90 
 T = × 
 C 
 15 7 
 T = 2×6 = 12 months 
 C 
 Final Answer 
 12 months 
 3 7 5 5 4 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Simplify: + ÷ ÷ − × 
 [(4 ) (8 6 )] [(3 ) (9 5 )]') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Simplify: + ÷ ÷ − × 
 [(4 ) (8 6 )] [(3 ) (9 5 )]', '["9/7", "8/7", "7/9", "9/10"]'::jsonb, 0, 'Given: 
 3 7 5 5 4 3 
 + ÷ ÷ − × 
 [(4 ) (8 6 )] [(3 ) (9 5 )] 
 Solution: 
 3 7 5 5 4 3 
 + ÷ ÷ − × 
 [(4 ) (8 6 )] [(3 ) (9 5 )] 
 3 7 6 5 12 
 = + × ÷ − 
 [4 8 5 ] [3 45 ] 
 3 21 5 4 
 = + ÷ − 
 [4 20 ] [3 15 ] 
 15 21 25 4 
 = + ÷ − 
 [20 20 ] [15 15 ] 
 36 21 
 = ÷ 
 20 15 
 9 7 
 = ÷ 
 5 5 
 9 5 
 = × 
 5 7 
 9 
 = 
 7', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A wallet contains ₹20, ₹10, and ₹5 notes in the ratio 2 : 3 : 5. If the total amount is ₹760, find the number of notes of each kind.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A wallet contains ₹20, ₹10, and ₹5 notes in the ratio 2 : 3 : 5. If the total amount is ₹760, find the number of notes of each kind.', '["12 of \u20b920, 18 of \u20b910, 30 of \u20b95", "16 of \u20b920, 24 of \u20b910, 40 of \u20b95", "20 of \u20b920, 30 of \u20b910, 50 of \u20b95", "14 of \u20b920, 21 of \u20b910, 35 of \u20b95"]'::jsonb, 1, 'Given: 
 Ratio of notes = 2 : 3 : 5 
 Denominations = ₹20, ₹10, ₹5 
 Total Amount = ₹760 
 Solution: 
 Let the number of notes be 2x,3x, and 5x. 
 Total Value = (2x×20)+(3x×10)+(5x×5) 
 Total Value = 40x+30x+25x = 95x 
 Given Total = 760 
 760 
 95x = 760 ⟹ x = ≈ 8 
 95 
 Now, Number of notes 
 (2×8),(3×8),(5×8) 
 16,24,40 
 Final Answer 
 16 of ₹20, 24 of ₹10, 40 of ₹5', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A right triangle XYZ is inscribed in a circle with a diameter of 13 cm. An altitude from Y is drawn to the hypotenuse XZ. If the length of leg XY is 5
 cm, what is the length of segment XH on the hypotenuse?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A right triangle XYZ is inscribed in a circle with a diameter of 13 cm. An altitude from Y is drawn to the hypotenuse XZ. If the length of leg XY is 5
 cm, what is the length of segment XH on the hypotenuse?', '["25/13cm", "37/11 cm", "2 cm", "7/12 cm"]'::jsonb, 0, 'Given: 
 Hypotenuse (Diameter) XZ = 13 
 Leg XY = 5 
 Altitude YH to XZ. 
 Formula Used: 
 Metric Relation in Right Triangle: XY2 = XH ×XZ 
 Solution: 
 52 = XH ×13 
 25 = 13XH 
 25 
 XH = ≈ 1.92 cm 
 13 
 Final Answer 
 25/13 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two circles intersect at two points. Which of the following statements is true?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two circles intersect at two points. Which of the following statements is true?', '["Only two common tangents exist", "They must be concentric", "The external tangents do not exist", "The number of tangents is always four"]'::jsonb, 0, 'Concept: 
 When two circles intersect at two distinct points, they have two common direct tangents and zero transverse tangents.
 Solution: 
 Since the circles cut each other, one is not inside the other completely (unless touching internally, but here ’intersect at two points’).
 The number of common tangents is exactly 2. 
 Final Answer 
 Only two common tangents exist', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the area of the segment formed by a chord in a circle of radius 10 cm, if the angle subtended at the center is 90°?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the area of the segment formed by a chord in a circle of radius 10 cm, if the angle subtended at the center is 90°?', '["25\u03c0 - 25\u221a2", "50\u03c0 - 50", "50\u03c0 - 25\u221a2", "25\u03c0 - 50"]'::jsonb, 3, 'Given: 
 Radius r = 10 
 θ = 90∘ 
 Formula Used: 
 Area Segment = Area Sector−Area Triangle 
 Solution: 
 90 1 
 Area Sector = πr2 = π(100) = 25π 
 360 4 
 1 1 
 Area Triangle = r2sin(90∘) = (100)(1) = 50 
 2 2 
 Area Segment = 25π −50 
 Final Answer 
 25π −50', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two circles with radii r₁ and r₂ touch each other internally. If the length of their common tangent is T, which of the following is the correct
 relationship between T, r₁, and r₂?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two circles with radii r₁ and r₂ touch each other internally. If the length of their common tangent is T, which of the following is the correct
 relationship between T, r₁, and r₂?', '["T = 2(r\u2081 - r\u2082)", "T = \u221a(r\u2081\u00b2 - r\u2082\u00b2)", "T = r\u2081 - r\u2082", "T = 2\u221a(r\u2081r\u2082)"]'::jsonb, 3, 'Given: 
 Two circles with radii r and r touch internally 
 1 2 
 Length of common tangent = T 
 Concept Used: 
 Length of common tangent of internally touching circles 
 Formula Used: 
 T = (r +r )2 −(r −r )2 
 1 2 1 2 
 Solution: 
 T = (r +r )2 −(r −r )2 
 1 2 1 2 
 = (r2 +2r r +r2)−(r2 −2r r +r2) 
 1 1 2 2 1 1 2 2 
 = 4r r 
 1 2 
 T = 2 r r 
 1 2 
 Final Answer: 
 2 r r 
 1 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two right-angled triangular panels, LMN and PQR, have ∠M = ∠Q = 90°. If the hypotenuse LN equals PR and side LM equals PQ, are the triangles
 congruent? If so, by what rule?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two right-angled triangular panels, LMN and PQR, have ∠M = ∠Q = 90°. If the hypotenuse LN equals PR and side LM equals PQ, are the triangles
 congruent? If so, by what rule?', '["Yes, by SSS", "Yes, by SAS", "Yes, by RHS", "Yes, by ASA"]'::jsonb, 2, 'Given: 
 ∠M = ∠Q = 90∘ (Right Angle) 
 LN = PR (Hypotenuse) 
 LM = PQ (Side) 
 Solution: 
 The triangles satisfy the Right angle - Hypotenuse - Side condition. 
 Therefore, they are congruent by RHS rule. 
 Final Answer 
 Yes, by RHS', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A chord of a circle has a length of 16 cm. The angle subtended by the chord at a point on the circumference is 45°. What is the distance from the
 center of the circle to the chord?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A chord of a circle has a length of 16 cm. The angle subtended by the chord at a point on the circumference is 45°. What is the distance from the
 center of the circle to the chord?', '["8\u221a2 cm", "4\u221a2 cm", "8 cm", "4 cm"]'::jsonb, 2, 'Given: 
 Chord Length L = 16 
 Angle at Circumference θ = 45∘ 
 circ 
 Solution: 
 Angle at Center θ = 2×45∘ = 90∘. 
 center 
 The triangle formed by the center and the chord is an Isosceles Right Triangle. 
 Let Radius be R. By Pythagoras: R2 +R2 = 162 ⟹ 2R2 = 256 ⟹ R2 = 128 ⟹ R = 8 2. 
 Distance (d) from center bisects the chord (8 cm). 
 In the right triangle formed by radius, distance, and half-chord: 
 d2 +82 = R2 
 d2 +64 = 128 
 d2 = 64 ⟹ d = 8 cm. 
 Final Answer 
 8 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If A : B = 7 : 9, B : C = 3 : 5 and C : D = 8 : 11, find A : B : C : D.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If A : B = 7 : 9, B : C = 3 : 5 and C : D = 8 : 11, find A : B : C : D.', '["56 : 72 : 120 : 165", "7 : 9 : 5 : 11", "21 : 27 : 45 : 66", "189 : 243 : 405 : 528"]'::jsonb, 0, 'Given: 
 Ratio A : B = 7 : 9 
 Ratio B : C = 3 : 5 
 Ratio C : D = 8 : 11 
 Solution: 
 Combine A:B and B:C. 
 A:B = 7 : 9 
 B:C = 3 : 5 
 Multiply B:C by 3 to make B equal to 9: 
 B : C = 3×3 : 5×3 = 9 : 15 
 ∴ A : B : C = 7 : 9 : 15 
 Combine A:B:C and C:D. 
 A:B:C = 7 : 9 : 15 
 C:D = 8 : 11 
 To equate C (15 and 8), take LCM of 15 and 8, which is 120. 
 Multiply A:B:C by 8: 
 A : B : C = 7(8) : 9(8) : 15(8) = 56 : 72 : 120 
 Multiply C:D by 15: 
 C : D = 8(15) : 11(15) = 120 : 165 
 ∴ A : B : C : D = 56 : 72 : 120 : 165 
 Final Answer 
 56 : 72 : 120 : 165', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two circular plates have radii in the ratio 3:5. If the smaller plate has an area of 108 cm², what is the area of the larger plate?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two circular plates have radii in the ratio 3:5. If the smaller plate has an area of 108 cm², what is the area of the larger plate?', '["270 cm\u00b2", "300 cm\u00b2", "250 cm\u00b2", "280 cm\u00b2"]'::jsonb, 1, 'Given: 
 r : r = 3 : 5 
 1 2 
 A = 108 
 1 
 Solution: 
 Area Ratio A : A = r2 : r2 
 1 2 1 2 
 = 32 : 52 = 9 : 25 
 108 9 
 = 
 A 25 
 2 
 108×25 
 A = 
 2 
 9 
 A = 12×25 = 300 cm2 
 2 
 Final Answer 
 300 cm2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If base perimeter = 48 cm and slant height = 12 cm, what is the lateral surface area of a square pyramid?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If base perimeter = 48 cm and slant height = 12 cm, what is the lateral surface area of a square pyramid?', '["288 cm\u00b2", "192 cm\u00b2", "240 cm\u00b2", "320 cm\u00b2"]'::jsonb, 0, 'Given: 
 Base Perimeter (P) = 48 cm 
 Slant Height (l) = 12 cm 
 Formula Used: 
 1 
 LSA = ×P ×l 
 2 
 Solution: 
 1 
 LSA = ×48×12 
 2 
 = 24×12 = 288 cm2 
 Final Answer 
 288 cm2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In triangle PQR, medians PM and QN intersect at G. If the length of median PM is 15 cm, what is the length of the segment PG?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In triangle PQR, medians PM and QN intersect at G. If the length of median PM is 15 cm, what is the length of the segment PG?', '["4 cm", "5 cm", "7.5 cm", "10 cm"]'::jsonb, 3, 'Given: 
 Median PM length = 15 
 G is Centroid. 
 Concept Used: 
 Centroid divides median in 2:1 ratio (Vertex to Base). 
 Solution: 
 2 
 PG = ×PM 
 3 
 2 
 PG = ×15 
 3 
 PG = 10 cm 
 Final Answer 
 10 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Neither the teacher nor the students was present in the hall.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Neither the teacher nor the students was present in the hall.', '["was not present", "were also present", "were present", "was also not present"]'::jsonb, 2, 'The correct option is (c). 
 Explanation: 
 In the correlative conjunction structure neither...nor, the verb agrees with the subject that is closest to it (the principle of proximity). Here, the nearest
 subject to the verb is the students, which is plural. Therefore, the verb must be plural: were, not was.
 Correct sentence: Neither the teacher nor the students were present in the hall. 
 Grammatical rule used: 
 With either...or / neither...nor, the verb usually agrees with the subject nearest to it. 
 Example (rule): 
 Neither the manager nor the employees are satisfied with the decision. 
 Why other options are incorrect: 
 Option (a) was not present: It changes meaning (negative) and still keeps the singular verb was, which is incorrect with the plural nearest
 subject. 
 Option (b) were also present: It adds an unnecessary word also and changes the original structure unnecessarily.
 Option (d) was also not present: It changes meaning, adds also, and uses singular was, which is grammatically incorrect here.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Change the following from active to passive: 
 The analysts will be updating the database during the session.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Change the following from active to passive: 
 The analysts will be updating the database during the session.', '["The database was being updated during the session.", "The database will been updated during the session.", "The database will be updated during the session.", "The database will be being updated during the session."]'::jsonb, 3, 'The correct option is (d). 
 Explanation: 
 The given active sentence is in Future Continuous Tense: 
 will be updating (will + be + V1+ing). 
 To convert Future Continuous Active to Passive, we follow this structure: 
 Active Voice Structure: 
 Subject + will be + V1+ing + Object + (time). 
 Passive Voice Structure: 
 Object + will be being + V3 + (by + Subject) + (time). 
 Applying the rule: 
 Object in active: the database becomes the subject in passive. 
 Verb phrase will be updating becomes will be being updated. 
 Agent (doer) the analysts may be added using by, but it is optional if not needed. 
 Correct passive sentence: The database will be being updated during the session. 
 Why other options are incorrect: 
 Option (a): Uses was being updated, which is Past Continuous Passive, not Future Continuous Passive.
 Option (b): Incorrect verb form will been updated; after will, we need be, not been. 
 Option (c): Gives Simple Future Passive (will be updated), which changes the tense from continuous to simple.
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 The artefact was admired not just for its antiquity but also for the ___ with which it was maintained.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 The artefact was admired not just for its antiquity but also for the ___ with which it was maintained.', '["severity", "brevity", "meticulousness", "veracity"]'::jsonb, 2, 'The correct option is (c). 
 Explanation: 
 The sentence says the artefact was admired not only for being old (antiquity) but also for the way it was maintained. The blank needs a word that
 means great care, precision, and attention to detail in maintenance. 
 Meticulousness means the quality of being very careful and exact in doing something. (Hindi meaning: बारीकी से सावधानी / सूक्ष्मता) Hence, it fits
 perfectly with “maintained”. 
 Example: 
 The museum praised the meticulousness with which the curator preserved the ancient manuscripts. 
 Why other options are incorrect: 
 Option (a) severity: Means strictness or harshness. (Hindi: कठोरता) This does not suit the idea of careful maintenance.
 Option (b) brevity: Means shortness in duration or expression. (Hindi: संिक्षप्तता) It has no relation to maintaining an artefact.
 Option (d) veracity: Means truthfulness or accuracy of statements. (Hindi: सत्यता) Not related to maintenance.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said, “I may finish the task today.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said, “I may finish the task today.”', '["He said that he will finish that task that day.", "He said that he might finish this task today.", "He said that he might finish that task that day.", "He said he may finish the task today."]'::jsonb, 2, 'The correct option is (c). 
 Explanation: 
 The given sentence is in Direct Speech: He said, “I may finish the task today.” 
 Since the reporting verb is in the past (said), we generally apply backshift of tense/modals in Indirect Speech.
 Rules applied: 
 Pronoun change: I changes to he (as per the subject of reporting verb). 
 Modal change: may changes to might in reported speech when reporting verb is past. 
 Time expression change: today changes to that day. 
 Demonstrative change: the task can remain as it is, but to maintain standard indirect speech, that task is preferred.
 Therefore: He said that he might finish that task that day. 
 Why other options are incorrect: 
 Option (a): Uses will, which does not correctly represent may and also changes meaning (certainty instead of possibility).
 Option (b): Keeps this and today, which are usually changed to that and that day in indirect speech.
 Option (d): Keeps may and today; it does not follow backshift rules when reporting verb is past.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This is particularly helpful in collaborative writing, where several authors can revise the same document without confusion.
 2. Version tracking is a method that stores changes made to a document over time, allowing earlier drafts to be restored when required.
 3. The process relies on certain tools and steps that help record, compare, and manage updates. 
 4. With version tracking, a team can preserve a full history of edits, making cooperation and rollback far easier.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. This is particularly helpful in collaborative writing, where several authors can revise the same document without confusion.
 2. Version tracking is a method that stores changes made to a document over time, allowing earlier drafts to be restored when required.
 3. The process relies on certain tools and steps that help record, compare, and manage updates. 
 4. With version tracking, a team can preserve a full history of edits, making cooperation and rollback far easier.', '["2, 4, 3, 1", "2, 3, 4, 1", "3, 2, 4, 1", "4, 1, 2, 3"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 To form a coherent paragraph, we first identify the sentence that introduces the topic clearly. Sentence (2) defines “version tracking”, so it must be
 the opening statement. 
 After definition, we need a sentence that explains the benefit/impact of version tracking. Sentence (4) logically follows because it explains what
 version tracking enables (full history, easier cooperation and rollback). 
 Then, sentence (3) continues naturally by explaining the mechanism behind the process (tools and steps to record, compare, manage updates). It
 supports the idea introduced in (2) and (4). 
 Finally, sentence (1) gives a specific application/example of usefulness in collaborative writing, which acts as a concluding elaboration.
 Hence, the correct sequence is: 2 → 4 → 3 → 1. 
 Why other options are incorrect (brief logic): 
 Options (b) and (c) place sentence (3) too early, before establishing the major benefit (4) clearly.
 Option (d) begins with (4), but (4) refers to “With version tracking” and presumes the reader already knows what version tracking is; definition
 (2) must come first. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: LOONY') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: LOONY', '["Rational", "Strange", "Zany", "Ridiculous"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 Loony means mentally disturbed, foolish, or crazy in behaviour. It is used for someone whose actions appear irrational or insane. (Hindi meaning:
 पागल / सनकी) 
 Example (given word): 
 His loony ideas made everyone doubt his judgement. 
 Rational means logical, sensible, and based on reason rather than emotion or madness. (Hindi meaning: तक संगत / िववेकपूण) Hence, it is the most
 appropriate antonym of “loony”. 
 Example (correct word): 
 She gave a rational explanation for the delay and solved the issue calmly. 
 Synonyms of LOONY: crazy, insane, mad, deranged. 
 Antonyms of LOONY: rational, sensible, sane, logical. 
 Meanings of other given options: 
 Option (b) Strange: unusual or odd. (Hindi: अजीब) 
 Option (c) Zany: comically foolish; eccentric. (Hindi: मूखतापूण / अजीब) 
 Option (d) Ridiculous: deserving laughter due to being absurd. (Hindi: हाास्पद) 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Spot the correctly spelt term related to weather science.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Spot the correctly spelt term related to weather science.', '["Metrology", "Meteorology", "Meteorlogie", "Metreology"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: 
 Option (b) Meteorology is the correct spelling. Meteorology is the scientific study of the atmosphere, weather processes, and weather forecasting.
 (Hindi meaning: मौसम िवान) 
 Example: 
 She chose meteorology as her subject to understand storms and climate patterns. 
 Meanings of all the given options: 
 Option (a) Metrology: the science of measurement. (Hindi: मापन िवान) 
 Option (b) Meteorology: the science of weather and atmosphere. (Hindi: मौसम िवान) 
 Option (c) Meteorlogie: incorrect spelling; not a standard English word in this form. (Hindi: गलत वतनी)
 Option (d) Metreology: incorrect spelling; not a standard English word. (Hindi: गलत वतनी) 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: Bite the dust') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: Bite the dust', '["To win with ease", "To fall or be defeated", "To hide the truth", "To complain loudly"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: 
 The idiom “bite the dust” means to fall down, fail, or be defeated, and it can also refer to dying in some contexts. It suggests hitting the ground
 (dust) after a fall or loss. (Hindi idiom/meaning: हार जाना / िगर जाना / मुँह की खाना) 
 Example: 
 The champion finally bit the dust after losing the last match. 
 Other related idioms and their meanings: 
 Throw in the towel: to accept defeat and stop trying. (Hindi: हार मान लेना) 
 Go down in flames: to fail completely and dramatically. (Hindi: बुरी तरह असफल होना) 
 Meet one’s match: to face someone equally strong and possibly lose. (Hindi: बराबरी का प्रितंदी िमलना)
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct phrasal verb: 
 Since the topic was extremely sensitive, she decided to _____ it entirely.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct phrasal verb: 
 Since the topic was extremely sensitive, she decided to _____ it entirely.', '["lean over", "shy away from", "walk into", "brush aside"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: 
 The sentence suggests that because the topic was very sensitive, she chose to avoid it completely. The phrasal verb “shy away from” means to avoid
 doing or talking about something, especially due to fear, discomfort, or sensitivity. (Hindi meaning: कतराना / बचना)
 Example: 
 He always shies away from discussing personal matters in public. 
 Why other options are incorrect: 
 Option (a) lean over: to bend forward or over something. (Hindi: झुकना) Does not fit the context of avoiding a topic.
 Option (c) walk into: to enter a place or encounter something unexpectedly. (Hindi: अचानक सामना होना / भीतर जाना) Not suitable here.
 Option (d) brush aside: to dismiss or ignore something as unimportant. (Hindi: टाल देना / महत्व न देना) This means dismissing, not carefully
 avoiding due to sensitivity. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 He said that he used to visit his grandparents during holidays.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 He said that he used to visit his grandparents during holidays.', '["\u201cI visited my grandparents during holidays,\u201d he said.", "\u201cI use to visit my grandparents during holidays,\u201d he said.", "\u201cI used to visit my grandparents during holidays,\u201d he said.", "\u201cI was visiting my grandparents during holidays,\u201d he said."]'::jsonb, 2, 'The correct option is (c). 
 Explanation: 
 The given sentence is in Indirect Speech: He said that he used to visit his grandparents during holidays.
 To convert to Direct Speech, we apply these rules: 
 Remove the conjunction that. 
 Convert pronoun: he (reported subject) becomes I in the spoken words, as the speaker is referring to himself.
 Keep the habitual past meaning: used to in indirect speech remains used to in direct speech because it expresses a past habit.
 Place quotation marks and keep the reporting clause. 
 Hence, the correct direct speech is: “I used to visit my grandparents during holidays,” he said. 
 Why other options are incorrect: 
 Option (a): “I visited” shows a single past action, not a past habit. 
 Option (b): “use to” is grammatically incorrect; the correct form is used to. 
 Option (d): “was visiting” indicates past continuous action, not a repeated habit. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: SUCCUMB') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: SUCCUMB', '["Refuse", "Admit", "Yield", "Accept"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 Succumb means to give in to pressure, temptation, or force; to stop resisting and surrender. It can also mean to die from an illness or injury. (Hindi
 meaning: झुक जाना / हार मान लेना / दम तोड़ देना) 
 Example (given word): 
 He succumbed to peer pressure and made a wrong decision. 
 Refuse means to reject, decline, or not accept something; to resist giving in. (Hindi meaning: इंकार करना / अीकार करना) Therefore, it is the most
 appropriate antonym of “succumb”. 
 Example (correct word): 
 She refused to sign the document without reading it carefully. 
 Synonyms of SUCCUMB: yield, surrender, give in, submit. 
 Antonyms of SUCCUMB: resist, refuse, withstand, oppose. 
 Meanings of all the other given options: 
 Option (b) Admit: to accept or confess as true. (Hindi: ीकार करना / मान लेना) 
 Option (c) Yield: to give in or surrender. (Hindi: झुक जाना) This is a synonym, not an antonym. 
 Option (d) Accept: to receive willingly or agree. (Hindi: ीकार करना) Not an antonym. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 They enjoyed a lot during the picnic.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 They enjoyed a lot during the picnic.', '["have enjoyed a lot", "enjoyed themselves a lot", "enjoyed during the picnic", "were enjoyed"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: 
 The phrase “enjoyed a lot” is incomplete because the verb enjoy generally needs an object (enjoy something) or a reflexive pronoun when it means
 “have a good time”. In such contexts, English uses the structure enjoy oneself. 
 Hence, the correct substitution is enjoyed themselves a lot, which is grammatically correct and conveys the intended meaning that they had fun
 during the picnic. 
 Grammatical rule used: 
 When enjoy means “have fun”, we use enjoy + reflexive pronoun: enjoy myself/yourself/himself/herself/ourselves/themselves.
 Example (rule): 
 We enjoyed ourselves at the wedding ceremony. 
 Why other options are incorrect: 
 Option (a): Changes tense to present perfect without any time context; also does not correct the missing object/reflexive construction.
 Option (c): Still remains incomplete and awkward; “enjoyed” needs an object or reflexive pronoun here.
 Option (d): Incorrect passive construction and changes meaning completely. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitution for: “A hidden / coded method of writing.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct one-word substitution for: “A hidden / coded method of writing.”', '["Epitaph", "Cipher", "Epistle", "Diatribe"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: 
 A cipher is a secret or coded method of writing in which letters or symbols are replaced so that the message is not easily understood. It is commonly
 used in cryptography for hiding information. (Hindi meaning: गुप्त िलिप / कू टलेखन) 
 Example: 
 The spy sent the instructions in a cipher so that no one could decode them easily. 
 Meanings of the given other options: 
 Option (a) Epitaph: words written on a tombstone in memory of the dead. (Hindi: समािध-लेख) 
 Option (c) Epistle: a formal letter, especially a long one. (Hindi: पत्र / पित्रका) 
 Option (d) Diatribe: a bitter and forceful verbal attack or criticism. (Hindi: कटु आलोचना / तीखा भाषण)
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: CLARIFY') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: CLARIFY', '["Explain", "Confuse", "Conceal", "Distort"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 Clarify means to make something clear or easier to understand by giving more details or removing confusion. It is used when we want to explain an
 idea, statement, or instruction in a clearer manner. (Hindi meaning: स्पष्ट करना) 
 Example (given word): 
 Please clarify your point so that everyone can understand it properly. 
 Explain means to make an idea or situation clear by describing it in detail. It directly matches the meaning of “clarify”. (Hindi meaning: समझाना /
 ाा करना) 
 Example (correct word): 
 The teacher explained the concept with simple examples for better understanding. 
 Synonyms of CLARIFY: explain, elucidate, simplify, make clear. 
 Antonyms of CLARIFY: confuse, obscure, conceal, complicate. 
 Meanings of all the other given options: 
 Option (b) Confuse: to make something unclear or puzzling. (Hindi: उलझाना) 
 Option (c) Conceal: to hide something from view or knowledge. (Hindi: िछपाना) 
 Option (d) Distort: to twist meaning or change shape/accuracy. (Hindi: िबगाड़ना / िवकृ त करना) 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 Not only the chairman but also the members (1)/ has been charged with violating (2)/ the rules mentioned in the official notice (3)/ during the
 proceedings. (4)/') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 Not only the chairman but also the members (1)/ has been charged with violating (2)/ the rules mentioned in the official notice (3)/ during the
 proceedings. (4)/', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: 
 Option (b) refers to part (2): “has been charged”. The error is in subject-verb agreement. 
 In the structure not only...but also, the verb generally agrees with the subject closer to it (principle of proximity). Here, the nearer subject is the
 members, which is plural. Therefore, the verb should be plural: have been charged, not has been charged.
 Correct sentence: 
 Not only the chairman but also the members have been charged with violating the rules mentioned in the official notice during the proceedings.
 Grammatical rule used: 
 With correlative conjunctions like not only...but also, either...or, neither...nor, the verb often agrees with the nearest subject.
 Members (plural) requires have, not has. 
 Example (rule): 
 Not only the coach but also the players are responsible for the loss. 
 Information booster: 
 If the plural subject comes last, use a plural verb; if the singular subject comes last, a singular verb can be used. However, in exams, proximity
 agreement is the most accepted rule for such constructions. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The historian described the vault above the ancient hall.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the sentence containing the homonym of the highlighted word: 
 The historian described the vault above the ancient hall.', '["The athlete executed a clean vault in the gymnastics final.", "The banker checked the vault before closing the branch.", "The cathedral\u2019s vault displayed intricate carved patterns.", "The old vault collapsed after years of neglect."]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 The highlighted word vault in the given sentence refers to an arched roof or ceiling in architecture (like the roof above an ancient hall). A homonym
 is a word that has the same spelling and pronunciation but a different meaning in another context. 
 In option (a), vault is used to mean a jump/leap performed by a gymnast (a gymnastics vault). This meaning is different from “arched roof”, yet the
 word is the same, so it is the correct homonym usage. 
 Why other options are incorrect: 
 Option (b): Here “vault” means a strong room/safe in a bank. This is another meaning, but exams commonly accept “gymnastics vault” as the
 clearer homonym contrast to “arched roof” because it changes the part-of-sense to an action/skill usage; option (a) directly presents the
 alternate well-known meaning. 
 Option (c): Still uses “vault” as an arched roof (same meaning as the highlighted word), so it is not showing a different meaning.
 Option (d): Again implies an architectural vault/structure, not a different meaning. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The employees were made to attend the briefing by the supervisor.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The employees were made to attend the briefing by the supervisor.', '["The supervisor was made to attend the briefing.", "The supervisor had made the employees attended the briefing.", "The supervisor made the employees attend the briefing.", "The supervisor was attending the briefing for the employees."]'::jsonb, 2, 'The correct option is (c). 
 Explanation: 
 The given sentence is passive with a causative/make structure: were made to attend. In passive voice, after made, we commonly see to + V1 (were
 made to do). When converting to active voice, the structure becomes: 
 Passive Structure: 
 Object + was/were made + to + V1 + (by + Subject). 
 Active Structure: 
 Subject + made + Object + V1. 
 Applying this rule: 
 Doer (agent) = the supervisor becomes the subject. 
 Object = the employees remains object in active. 
 Remove to after “made” in active voice: made the employees attend (not “to attend”). 
 Correct active sentence: The supervisor made the employees attend the briefing. 
 Why other options are incorrect: 
 Option (a): Changes meaning; it suggests supervisor was made, not employees. 
 Option (b): Incorrect grammar: “had made” changes tense, and “attended” should be base form “attend” after “made”.
 Option (d): Changes the sentence meaning and tense; it does not reflect causative “made” structure.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitution for: “An official, general forgiveness declared by the State.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct one-word substitution for: “An official, general forgiveness declared by the State.”', '["Parole", "Amnesty", "Clemency", "Remission"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: 
 Amnesty means an official pardon or general forgiveness granted by the government (State), usually to a group of people, especially for political
 offences. It cancels legal punishment and often restores rights. (Hindi meaning: राजकीय क्षमा / आम माफी)
 Example: 
 The government announced amnesty for political prisoners to promote peace in the region. 
 Meanings of the given other options: 
 Option (a) Parole: conditional release of a prisoner before completing the full sentence. (Hindi: सशत रहाई)
 Option (c) Clemency: mercy shown by a person in authority; reduction of punishment, often individual-based. (Hindi: दया / क्षमादान)
 Option (d) Remission: cancellation or reduction of a punishment/penalty or a period without symptoms (medical). (Hindi: दंड म कमी / माफी)
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 The organisation requires a detailed feedback (1)/ from each department (2)/ before finalising its restructuring plan (3)/ for the next financial year.
 (4)/') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 The organisation requires a detailed feedback (1)/ from each department (2)/ before finalising its restructuring plan (3)/ for the next financial year.
 (4)/', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 Option (a) refers to part (1): “a detailed feedback”. The error is the use of the article a before feedback.
 Feedback is generally an uncountable noun in standard English. Uncountable nouns do not take a/an. Therefore, the correct expression is:
 “requires detailed feedback” or “requires a detailed report” (if a countable noun is used). 
 Correct sentence: 
 The organisation requires detailed feedback from each department before finalising its restructuring plan for the next financial year.
 Grammatical rule used: 
 Uncountable nouns (information, advice, furniture, luggage, feedback, equipment, etc.) do not take a/an.
 To quantify them, we use phrases like some, a piece of, a bit of, etc. 
 Example (rule): 
 She gave me some feedback on my presentation. 
 Information booster: 
 In informal usage, “a feedback” is sometimes heard, but competitive exams follow standard grammar: feedback is uncountable.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. A practical step is to expand energy options by shifting from fossil fuels to renewables like solar, wind, and geothermal power.
 2. To lessen the most severe impacts of climate change, the world must sharply cut dependence on high-carbon energy production.
 3. This transition not only lowers greenhouse gas output but also improves air quality and generates fresh job opportunities.
 4. Moreover, policies supporting efficiency in housing and transport can further reduce total energy use.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. A practical step is to expand energy options by shifting from fossil fuels to renewables like solar, wind, and geothermal power.
 2. To lessen the most severe impacts of climate change, the world must sharply cut dependence on high-carbon energy production.
 3. This transition not only lowers greenhouse gas output but also improves air quality and generates fresh job opportunities.
 4. Moreover, policies supporting efficiency in housing and transport can further reduce total energy use.', '["2, 1, 3, 4", "1, 2, 3, 4", "4, 1, 2, 3", "2, 3, 1, 4"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 To arrange the sentences into a coherent paragraph, we start with the main idea/problem statement and then move to solutions and further
 additions. 
 Step-by-step logical sequence: 
 Sentence (2) introduces the central idea: to reduce severe climate change impacts, the world must cut dependence on high-carbon energy.
 This works as the opening statement. 
 Sentence (1) gives the first practical step/solution: shifting from fossil fuels to renewables. It directly answers “what should be done” after
 sentence (2). 
 Sentence (3) begins with “This transition”, which clearly refers to the shift mentioned in sentence (1). Hence, (3) must follow (1). It adds
 benefits like lower emissions, better air quality, and jobs. 
 Sentence (4) starts with “Moreover”, adding another supporting measure (efficiency in housing and transport). This is best placed at the end as
 an additional point. 
 Therefore, the correct order is: 2 → 1 → 3 → 4. 
 Why other options are incorrect (brief logic): 
 Option (b): Starts with a “practical step” without first stating the main need/problem, so it feels incomplete as an opening.
 Option (c): Begins with “Moreover”, which cannot logically start a paragraph because it signals an addition.
 Option (d): Places (3) before (1), but “This transition” in (3) needs (1) as its reference. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What number will replace the question mark? 2, 6, 14, 30, ?, 126') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What number will replace the question mark? 2, 6, 14, 30, ?, 126', '["46", "60", "62", "64"]'::jsonb, 2, 'Information Given: 
 Series: 2, 6, 14, 30, ?, 126 
 Logic: 
 Each term = (previous term × 2) + 2 
 Explanation: 
 Logic: Apply ×2 + 2 repeatedly. 
 Step-by-step: 
 2×2+2 = 6 
 6×2+2 = 14 
 14×2+2 = 30 
 30×2+2 = 62 
 62×2+2 = 126 
 Short Trick: 
 Multiply by 2, then add 2 at every step. 
 Final Answer: 
 62 
 Final Correct Option: 
 (C)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: Excessive use of plastic bags harms the environment. 
 Assumptions: I. Plastic bags are non-biodegradable. 
 II. People are aware of environmental damage caused by plastic. Choose the correct option.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statement: Excessive use of plastic bags harms the environment. 
 Assumptions: I. Plastic bags are non-biodegradable. 
 II. People are aware of environmental damage caused by plastic. Choose the correct option.', '["Only I is implicit", "Only II is implicit", "Both I and II are implicit", "Neither I nor II is implicit"]'::jsonb, 0, 'Information Given: 
 Statement: Excessive use of plastic bags harms the environment. 
 Assumptions: 
 I. Plastic bags are non-biodegradable. 
 II. People are aware of environmental damage caused by plastic. 
 Logic: 
 An assumption must be necessary for the statement to hold true. 
 Explanation: 
 Logic: Check what must be true for the statement. 
 Assumption I: Plastic bags harming the environment is based on their non-biodegradable nature → Implicit.
 Assumption II: Public awareness is not required for the fact that plastic harms the environment → Not implicit.
 Short Trick: 
 If the statement is about impact, awareness is not assumed—only the cause is. 
 Final Answer: 
 Only Assumption I is implicit. 
 Final Correct Option: 
 (A)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Complete the series: 3, 9, 27, ?, 243') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Complete the series: 3, 9, 27, ?, 243', '["54", "72", "81", "90"]'::jsonb, 2, 'Information Given: 
 Series: 3, 9, 27, ?, 243 
 Logic: 
 Each term is multiplied by 3 to get the next term. 
 Explanation: 
 Logic: ×3 pattern throughout. 
 Step-by-step: 
 3×3 = 9 
 9×3 = 27 
 27×3 = 81 
 81×3 = 243 
 Short Trick: 
 Check if numbers are powers of 3. 
 Final Answer: 
 81 
 Final Correct Option: 
 (C)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: The company reported its highest profit in a decade. Conclusions: I. The company performed poorly in previous years. II. The company’s
 recent strategies were effective.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Statement: The company reported its highest profit in a decade. Conclusions: I. The company performed poorly in previous years. II. The company’s
 recent strategies were effective.', '["Only I follows", "Only II follows", "Both follow", "Neither follows"]'::jsonb, 1, 'Information Given: 
 Statement: The company reported its highest profit in a decade. 
 Conclusions: 
 I. The company performed poorly in previous years. 
 II. The company’s recent strategies were effective. 
 Logic: 
 A conclusion must directly follow from the statement without adding assumptions. 
 Explanation: 
 Logic: Analyze what “highest profit in a decade” implies. 
 Conclusion I: Highest profit does not mean earlier years were poor; they could have been average or good → Does not follow.
 Conclusion II: Achieving the highest profit reasonably indicates recent strategies worked well → Follows.
 Short Trick: 
 “Highest profit” implies improvement/effectiveness, not past failure. 
 Final Answer: 
 Only Conclusion II follows. 
 Final Correct Option: 
 (B)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If in a certain code, CAT is written as 3-1-20 and DOG as 4-15-7, then how will PIG be written?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If in a certain code, CAT is written as 3-1-20 and DOG as 4-15-7, then how will PIG be written?', '["16-9-7", "15-9-7", "16-8-7", "15-8-6"]'::jsonb, 0, 'Information Given: 
 Coding is based on alphabetical position of each letter. 
 CAT → C=3, A=1, T=20 
 DOG → D=4, O=15, G=7 
 Logic: 
 Each letter is replaced by its position in the English alphabet. 
 Explanation: 
 Logic: Convert letters → numbers directly. 
 Step-by-step: 
 P = 16 
 I = 9 
 G = 7 
 So, PIG = 16-9-7 
 Short Trick: 
 Letter coding → just write alphabet numbers (A=1, B=2, … Z=26). 
 Final Answer: 
 16-9-7 
 Final Correct Option: 
 (A)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'How many meaningful four-letter words can be formed using the letters of the word “CLOUD”, using each letter only once?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'How many meaningful four-letter words can be formed using the letters of the word “CLOUD”, using each letter only once?', '["2", "1", "8", "4"]'::jsonb, 3, 'Information Given: 
 Word: CLOUD 
 Letters: C, L, O, U, D (all different) 
 Form meaningful 4-letter English words (no repetition). 
 Explanation: 
 Check possible meaningful combinations: 
 From C, L, O, U, D: 
 COLD → Low temperature 
 CLOD → Lump of soil 
 LOUD → High sound 
 LUDO → Name of a board game 
 Total meaningful 4-letter words = 4 
 Final Answer: 
 4 
 Final Correct Option: 
 D', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘+’ means ‘×’, ‘−’ means ‘+’, ‘×’ means ‘÷’, and ‘÷’ means ‘−’, then find the value of: 
 18 − 6 + 12 × 3 ÷ 2') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘+’ means ‘×’, ‘−’ means ‘+’, ‘×’ means ‘÷’, and ‘÷’ means ‘−’, then find the value of: 
 18 − 6 + 12 × 3 ÷ 2', '["8", "40", "10", "12"]'::jsonb, 1, 'Information Given: 
 ‘+’ means ‘×’ 
 ‘−’ means ‘+’ 
 ‘×’ means ‘÷’ 
 ‘÷’ means ‘−’ 
 Expression: 18 − 6 + 12 × 3 ÷ 2 
 Formula Used: 
 BODMAS rule 
 Explanation: 
 Logic: Replace the operators first, then solve using BODMAS. 
 Step-by-step: 
 18 − 6 + 12 × 3 ÷ 2 
 → 18 + 6 × 12 ÷ 3 − 2 
 → 18 + (6 × 12 ÷ 3) − 2 
 → 18 + (72 ÷ 3) − 2 
 → 18 + 24 − 2 
 → 40 
 Final Answer: 
 40', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the address that is exactly identical to the one given below. Flat 402, Emerald Residency, Lake View Road, Pune, Maharashtra – 411016') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the address that is exactly identical to the one given below. Flat 402, Emerald Residency, Lake View Road, Pune, Maharashtra – 411016', '["Flat 402 Emerald Residency Lakeview Road Pune Maharashtra 411016", "Flat 402, Emerald Residency, Lake View Rd., Pune, Maharashtra \u2013 411061", "Flat 420, Emerald Residency, Lake View Road, Pune, Maharashtra \u2013 411016", "Flat 402, Emerald Residency, Lake View Road, Pune, Maharashtra \u2013 411016"]'::jsonb, 3, 'Information Given: 
 Original address: 
 Flat 402, Emerald Residency, Lake View Road, Pune, Maharashtra – 411016 
 Logic: 
 The address must match exactly in flat number, commas, spelling, road name, city, state, and PIN code.
 Explanation: 
 Logic: Check each option character-by-character with the given address. 
 A: Missing commas, “Lakeview” instead of “Lake View” → Not identical 
 B: PIN code different (411061 vs 411016) → Not identical 
 C: Flat number different (420 vs 402) → Not identical 
 D: Matches exactly in all details → Correct 
 Final Answer: 
 Flat 402, Emerald Residency, Lake View Road, Pune, Maharashtra – 411016 
 Final Correct Option: 
 (D)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the average of the first 7 odd numbers?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the average of the first 7 odd numbers?', '["6", "7", "8", "9"]'::jsonb, 1, 'Information Given: 
 First 7 odd numbers: 1, 3, 5, 7, 9, 11, 13 
 Logic: 
 Average of equally spaced numbers = middle term. 
 Explanation: 
 Logic: Odd numbers form an AP; average equals the 4th term. 
 Step-by-step: 
 Middle (4th) term = 7 
 Short Trick: 
 Average of first n odd numbers = n² / n = middle odd number. 
 Final Answer: 
 7 
 Final Correct Option: 
 (B)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The ratio of two numbers is 7 : 9 and their sum is 256. Find the numbers.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The ratio of two numbers is 7 : 9 and their sum is 256. Find the numbers.', '["98 and 126", "112 and 144", "119 and 137", "126 and 130"]'::jsonb, 1, 'Information Given: 
 Ratio of two numbers = 7 : 9 
 Sum of numbers = 256 
 Logic: 
 Split the sum in the given ratio. 
 Explanation: 
 Logic: Total parts = 7 + 9 = 16 
 Step-by-step: 
 One part = 256 ÷ 16 = 16 
 First number = 7 × 16 = 112 
 Second number = 9 × 16 = 144 
 Short Trick: 
 Divide total by sum of ratio, then multiply. 
 Final Answer: 
 112 and 144 
 Final Correct Option: 
 (B)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A is the brother of (B)C is the mother of (B)D is the father of (C)How is D related to A?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'A is the brother of (B)C is the mother of (B)D is the father of (C)How is D related to A?', '["Father", "Grandfather", "Uncle", "Cousin"]'::jsonb, 1, 'Given - A is the brother of B. C is the mother of B. D is the father of C. 
 D is grandfater of A.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 8 + 7 = 56 and 7 + 5 = 35, then 9 + 5 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 8 + 7 = 56 and 7 + 5 = 35, then 9 + 5 = ?', '["36", "45", "52", "60"]'::jsonb, 1, 'Question: 
 If 8 × 7 = 56 and 7 × 5 = 35, then 9 × 5 = ? 
 Options remain the same. 
 Final Answer: 
 B 
 Final Correct Option: 
 B', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If “LION” is coded as 12@9@15@14 and “TIGER” as 20@9@7@5@18, how will “BEAR” be coded?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If “LION” is coded as 12@9@15@14 and “TIGER” as 20@9@7@5@18, how will “BEAR” be coded?', '["2@5@1@18", "2@5@18@1", "1@18@5@2", "2@1@18@5"]'::jsonb, 0, 'Information Given: 
 “LION” → 12@9@15@14 
 “TIGER” → 20@9@7@5@18 
 Question: Code for “BEAR” 
 Logic: 
 Each letter is coded as its alphabetical position. 
 Explanation: 
 Logic: Alphabet position mapping. 
 Step-by-step: 
 B = 2, E = 5, A = 1, R = 18 
 → BEAR = 2@5@1@18 
 Short Trick: 
 Replace each letter with its A=1, B=2, C=3… value. 
 Final Answer: 
 2@5@1@18 
 Final Correct Option: 
 A', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘%’ means ‘+’, ‘+’ means ‘÷’, ‘÷’ means ‘×’, and ‘×’ means ‘−’, then find the value of: 
 20 ÷ (5 % 3) + 4') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘%’ means ‘+’, ‘+’ means ‘÷’, ‘÷’ means ‘×’, and ‘×’ means ‘−’, then find the value of: 
 20 ÷ (5 % 3) + 4', '["7", "40", "11", "13"]'::jsonb, 1, 'Information Given: 
 ‘%’ means ‘+’ 
 ‘+’ means ‘÷’ 
 ‘÷’ means ‘×’ 
 ‘×’ means ‘−’ 
 Expression: 20 ÷ (5 % 3) + 4 
 Logic: 
 Replace symbols first, then solve using BODMAS. 
 Original: 
 20 ÷ (5 % 3) + 4 
 So expression becomes: 
 20 × (5 + 3) ÷ 4 
 → 20 × 8 ÷ 4 
 → 20 × 2 
 → 40', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘@’ = ‘×’, ‘#’ = ‘−’, ‘$’ = ‘+’, and ‘&’ = ‘÷’, which equation is correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'If ‘@’ = ‘×’, ‘#’ = ‘−’, ‘$’ = ‘+’, and ‘&’ = ‘÷’, which equation is correct?', '["8 @ 2 $ 4 = 20", "10 # 4 & 2 = 3", "7 $ 3 @ 2 = 18", "12 & 3 # 1 = 5"]'::jsonb, 0, 'Information Given: 
 ‘@’ = × , ‘#’ = − , ‘$’ = + , ‘&’ = ÷ 
 Check which equation is correct using BODMAS. 
 Logic: 
 Replace symbols → solve → verify equality. 
 Explanation: 
 Logic: Apply BODMAS after symbol substitution. 
 A: 8 × 2 + 4 = 16 + 4 = 20 ✔ 
 B: 10 − 4 ÷ 2 = 10 − 2 = 8 ✘ 
 C: 7 + 3 × 2 = 7 + 6 = 12 ✘ 
 D: 12 ÷ 3 − 1 = 4 − 1 = 3 ✘ 
 Final Answer: 
 8 × 2 + 4 = 20 
 Final Correct Option: 
 A', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the missing term in the series: HDF, JFH, LHJ, ?, PLN') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Find the missing term in the series: HDF, JFH, LHJ, ?, PLN', '["NHN", "NIN", "NJL", "NLN"]'::jsonb, 2, 'Information Given: 
 Series: HDF, JFH, LHJ, ?, PLN 
 (Assumption: options contain a minor misprint) 
 Logic: 
 Each letter in every position increases by +2 alphabetically. 
 Explanation: 
 Logic: Compare letters column-wise. 
 Step-by-step: 
 1st letters: H → J → L → N → P (+2) 
 2nd letters: D → F → H → J → L (+2) 
 3rd letters: F → H → J → L → N (+2) 
 So missing term = N J L. 
 Final Answer: 
 NJL 
 Final Correct Option: 
 C', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘+’ means ‘−’, ‘−’ means ‘×’, ‘×’ means ‘÷’, and ‘÷’ means ‘+’, then find the value of: 
 16 + 8 − 4 × 2') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘+’ means ‘−’, ‘−’ means ‘×’, ‘×’ means ‘÷’, and ‘÷’ means ‘+’, then find the value of: 
 16 + 8 − 4 × 2', '["6", "0", "10", "12"]'::jsonb, 1, 'Information Given: 
 ‘+’ → ‘−’, ‘−’ → ‘×’, ‘×’ → ‘÷’, ‘÷’ → ‘+’ 
 Expression: 16 + 8 − 4 × 2 
 (Assumption: symbols are replaced, then solved left to right as commonly used in such questions) 
 Logic: 
 Replace operators → evaluate sequentially. 
 Explanation: 
 Logic: Substitute symbols, then compute stepwise. 
 Step-by-step: 
 16 + 8 − 4 × 2 
 → 16 − 8 × 4 ÷ 2 
 → 16 − 8 × 2 
 → 16 − 16 
 →0 
 Final Answer: 
 0 
 Final Correct Option: 
 B', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Pointing to a photograph, a woman says, “He is the only son of my mother.” How is the person in the photograph related to the woman?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Pointing to a photograph, a woman says, “He is the only son of my mother.” How is the person in the photograph related to the woman?', '["Brother", "Son", "Father", "Husband"]'::jsonb, 0, 'Pointing to a photograph, a woman says, “He is the only son of my mother 
 the person in the photograph the brother of the woman.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Read the given statements carefully and assume them to be true, even if they seem to be at variance with commonly known facts. Based only on
 the given statements, decide which of the conclusions logically follow. 
 Statements: All images are papers. Some papers are files. 
 Conclusions: I. Some images are files. 
 II. Some files are papers.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Read the given statements carefully and assume them to be true, even if they seem to be at variance with commonly known facts. Based only on
 the given statements, decide which of the conclusions logically follow. 
 Statements: All images are papers. Some papers are files. 
 Conclusions: I. Some images are files. 
 II. Some files are papers.', '["Only I follows", "Only II follows", "Both follow", "Neither follows"]'::jsonb, 1, 'Information Given: 
 Statements: All images are papers. Some papers are files. 
 Conclusions: I. Some images are files. 
 II. Some files are papers. 
 Conclusion I (Some images are files): False. There is no definite intersection between ''images'' and ''Files'' in the basic diagram.
 Conclusion II (Some files are papers): True. Since "Some papers are files" is given, the reverse "Some files are papers" is always logically valid.
 Final Answer: 
 Only conclusion II follows. 
 Final Correct Option: 
 B', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In a certain code, PEN is written as 16-5-14, and BOOK is written as 2-15-15-11. 
 How is NOTE written in the same code?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In a certain code, PEN is written as 16-5-14, and BOOK is written as 2-15-15-11. 
 How is NOTE written in the same code?', '["14-15-20-5", "13-15-20-5", "14-15-19-5", "14-15-20-4"]'::jsonb, 0, 'Logic: 
 Each letter is coded by its alphabetical position (A=1, B=2, …, Z=26). 
 Explanation: 
 Logic: Replace each letter with its alphabet number. 
 Step-by-step: 
 N = 14 
 O = 15 
 T = 20 
 E = 5 
 So, NOTE = 14-15-20-5 
 Short Trick: 
 Direct alphabet position coding (A=1 to Z=26). 
 Final Answer: 
 14-15-20-5 
 Final Correct Option: 
 A', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In the sentence “Still waters run deep”, if each letter is coded using reverse alphabetical order (A→Z, B→Y, …), what will be the code for the 3rd
 letter of the 1st word?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'In the sentence “Still waters run deep”, if each letter is coded using reverse alphabetical order (A→Z, B→Y, …), what will be the code for the 3rd
 letter of the 1st word?', '["W", "D", "U", "R"]'::jsonb, 3, 'Information Given: 
 Sentence: “Still waters run deep” 
 Coding: Reverse alphabetical order (A→Z, B→Y, …, Z→A) 
 Assumption: Question has a typo; intended 3rd letter of the 1st word (“Still”), a common SSC pattern.
 Logic: 
 Identify letter → apply reverse alphabet coding. 
 Explanation: 
 Logic: Reverse alphabet mapping. 
 Step-by-step: 
 1st word = Still 
 3rd letter of “Still” = I 
 Reverse code of I = R 
 Final Answer: 
 R 
 Final Correct Option: 
 D', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who was the first Indian woman badminton player to win an individual Olympic medal?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Who was the first Indian woman badminton player to win an individual Olympic medal?', '["P.V. Sindhu", "Saina Nehwal", "Jwala Gutta", "Ashwini Ponnappa"]'::jsonb, 1, 'The correct answer is (b) Saina Nehwal. 
 Saina Nehwal became the first Indian woman and the first Indian badminton player overall to win an individual Olympic medal when she secured
 the bronze medal at the 2012 London Olympics. 
 Explanation: 
 Historic Achievement: Saina Nehwal''s bronze medal in 2012 was a landmark moment for Indian sports, marking the country''s first-ever
 Olympic medal in badminton. 
 Career Highlights: She is a former world no. 1 and has won over 24 international titles, including ten Superseries titles.
 Paving the Way: Her success at the international level is credited with increasing the popularity of badminton in India and inspiring a new
 generation of players. 
 Information Booster: 
 P.V. Sindhu (Option A): While she won medals after Saina, P.V. Sindhu is the first Indian woman to win two individual Olympic
 medals (Silver at Rio 2016 and Bronze at Tokyo 2020). 
 Karnam Malleswari: For historical context, she was the first Indian woman ever to win an individual Olympic medal (Bronze in
 Weightlifting at the 2000 Sydney Olympics). 
 Additional Knowledge: 
 Jwala Gutta (Option C) & Ashwini Ponnappa (Option D): This duo is famous for winning India''s first-ever top-tier international medal in
 women''s doubles (Bronze at the 2011 World Championships) and a Gold at the 2010 Commonwealth Games, but they have not won an
 Olympic medal.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Match the classical dance form with its state of origin: 
 1. Sattriya 
 2. Kuchipudi 
 3. Mohiniyattam') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Match the classical dance form with its state of origin: 
 1. Sattriya 
 2. Kuchipudi 
 3. Mohiniyattam', '["1-Assam, 2-Andhra Pradesh, 3-Kerala", "1-Kerala, 2-Assam, 3-Andhra Pradesh", "1-Andhra Pradesh, 2-Kerala, 3-Assam", "1-Assam, 2-Kerala, 3-Andhra Pradesh"]'::jsonb, 0, 'The correct answer is (A) 1-Assam, 2-Andhra Pradesh, 3-Kerala 
 Explanation: 
 • Sattriya originated in the 15th century in Assam, introduced by the great Vaishnava saint and reformer Sankaradeva. It was originally performed in
 monasteries called Sattras. 
 • Kuchipudi hails from Andhra Pradesh and takes its name from the village of Kuchelapuram. It is known for blending storytelling through speech,
 mime, and dance. 
 • Mohiniyattam is a classical dance from Kerala, characterized by graceful, swaying movements. The name comes from ''Mohini'', the mythical
 enchantress avatar of Lord Vishnu. 
 • These dances are among the 8-9 classical dances recognized by the Sangeet Natak Akademi. 
 • Each form has unique regional influences, music traditions, and specific costumes. 
 Information Booster: 
 • Sattriya was officially recognized as a classical dance as recently as 2000. 
 • Kerala is unique because it is the origin state for two classical dance forms: Kathakali and Mohiniyattam.
 Additional Knowledge: 
 • Kathakali (Kerala): A highly stylized classical dance-drama noted for its heavy makeup and costumes.
 • Bharatanatyam (Tamil Nadu): One of the oldest classical dance traditions in India. 
 • Odissi (Odisha): Known for its signature ''Tribhanga'' posture and temple origins.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following is a fundamental duty under Article 51A of the Indian Constitution?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following is a fundamental duty under Article 51A of the Indian Constitution?', '["To provide free legal aid", "To protect and improve the natural environment", "To organize village panchayats", "To separate the judiciary from the executive"]'::jsonb, 1, 'The correct answer is (B) To protect and improve the natural environment 
 Explanation: 
 • Fundamental Duties were added to the Indian Constitution by the 42nd Amendment Act, 1976, based on the recommendations of the Swaran
 Singh Committee. 
 • Article 51A(g) specifically states that it is the duty of every citizen "to protect and improve the natural environment including forests, lakes, rivers
 and wildlife, and to have compassion for living creatures." 
 • These duties are non-justiciable, meaning they cannot be enforced directly by the courts, but they serve as a moral obligation for citizens.
 • There are currently 11 fundamental duties listed in Part IV-A of the Constitution. 
 • The 11th duty (providing opportunities for education to children) was added by the 86th Amendment Act in 2002.
 Information Booster: 
 • The concept of Fundamental Duties was inspired by the Constitution of the USSR. 
 • They serve as a reminder to citizens that while they enjoy rights, they also have certain social and civic responsibilities.
 Additional Knowledge: 
 • Free legal aid (Option A): This is a Directive Principle of State Policy (DPSP) under Article 39A. 
 • Organizing village panchayats (Option C): This is a DPSP under Article 40. 
 • Separation of judiciary (Option D): This is a DPSP under Article 50.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which chemical element produces green colour in firework displays?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which chemical element produces green colour in firework displays?', '["Strontium", "Barium", "Sodium", "Copper"]'::jsonb, 1, 'The correct answer is (B) Barium 
 Explanation: 
 • The colors in fireworks are produced by the luminescence of metal salts when they are heated. 
 • Barium salts, such as barium chloride, are responsible for creating the bright green color in firework displays.
 • When these salts reach a high temperature, the electrons in the metal atoms absorb energy and jump to higher energy levels. As they fall back to
 their original state, they release energy in the form of light of a specific wavelength. 
 • For Barium, this wavelength corresponds to the green part of the visible spectrum. 
 • Other common barium compounds used include barium nitrate and barium chlorate, which also act as oxidizers in the firework mix.
 Information Booster: 
 • Pure colors are difficult to achieve; for instance, the green produced by Barium is often enhanced by adding chlorine-rich compounds.
 • Fireworks were first developed in ancient China using saltpeter, sulfur, and charcoal (gunpowder). 
 Additional Knowledge: 
 • Strontium (Option A): Used to produce deep red or crimson colors. 
 • Sodium (Option C): Responsible for yellow or gold colors, as seen in street lights. 
 • Copper (Option D): Produces blue colors, which are the most difficult for pyrotechnicians to create because copper compounds are unstable at
 high temperatures.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which river originates from the Amarkantak Plateau?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which river originates from the Amarkantak Plateau?', '["Godavari", "Narmada", "Krishna", "Kaveri"]'::jsonb, 1, 'The correct answer is (B) Narmada 
 Explanation: 
 • The Narmada River originates from the Amarkantak Plateau in the Maikal Hills of Madhya Pradesh. 
 • It is the longest west-flowing river in India and flows through a rift valley between the Vindhya and Satpura ranges.
 • The river creates famous landmarks such as the Dhuandhar Falls and the Marble Rocks near Jabalpur. 
 • It flows through the states of Madhya Pradesh, Maharashtra, and Gujarat before emptying into the Gulf of Khambhat in the Arabian Sea.
 • Unlike most major peninsular rivers, it does not form a delta but forms an estuary at its mouth. 
 Information Booster: 
 • The Son River also originates near the Amarkantak Plateau but flows north to join the Ganga. 
 • The Sardar Sarovar Dam, one of India''s largest, is built on the Narmada River in Gujarat. 
 Additional Knowledge: 
 • Godavari (Option A): Originates from Trimbakeshwar in the Nashik district of Maharashtra. It is the longest peninsular river.
 • Krishna (Option C): Originates near Mahabaleshwar in Maharashtra. 
 • Kaveri (Option D): Originates at Talakaveri in the Brahmagiri Hills of Karnataka.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the standard distance of a Marathon race?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the standard distance of a Marathon race?', '["21.09 km", "42.195 km", "50 km", "38.5 km"]'::jsonb, 1, 'The correct answer is (B) 42.195 km 
 Explanation: 
 • The standard length for a marathon is 42.195 kilometers (or 26 miles and 385 yards). 
 • This specific distance was first used at the 1908 London Olympics and was officially standardized by the International Amateur Athletic Federation
 (now World Athletics) in 1921. 
 • The marathon race honors the legend of Pheidippides, a Greek messenger who reportedly ran from the Battle of Marathon to Athens to announce
 victory. 
 • At the 1908 Olympics, the route was extended so that the race could start at Windsor Castle and finish in front of the Royal Box at the Olympic
 Stadium. 
 • This extra distance (approximately 2 miles) resulted in the modern 42.195 km standard. 
 Information Booster: 
 • The first Olympic marathon in 1896 was approximately 40 km. 
 • Major marathons like Tokyo, Boston, London, Berlin, Chicago, and New York City are known as the World Marathon Majors.
 Additional Knowledge: 
 • 21.09 km (Option A): This is the distance of a Half Marathon. 
 • 50 km (Option C): This is a common distance for Ultramarathons or competitive race-walking events. 
 • 38.5 km (Option D): This was the approximate distance from the town of Marathon to Athens, but it is not the modern competition standard.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following materials was primarily used for the construction of the ''Buland Darwaza'' at Fatehpur Sikri?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following materials was primarily used for the construction of the ''Buland Darwaza'' at Fatehpur Sikri?', '["White Marble", "Red and Buff Sandstone", "Granite", "Baked Bricks"]'::jsonb, 1, 'The correct answer is (B) Red and Buff Sandstone 
 Explanation: 
 • The Buland Darwaza (Gate of Victory) was built by the Mughal Emperor Akbar in 1601 AD at Fatehpur Sikri.
 • It was constructed primarily using red and buff sandstone, which was a signature material for most of Akbar''s architectural projects.
 • The structure is decorated with carvings and inlay work of white and black marble to provide a striking visual contrast.
 • It serves as the main entrance to the Jama Masjid at Fatehpur Sikri and stands as one of the highest gateways in the world, measuring about 54
 meters from the ground level. 
 • The architecture is a blend of Persian and Indian styles, featuring large kiosks (chhatris) and stylized battlements at the top.
 Information Booster: 
 • Akbar built this monumental gateway to commemorate his victory over Gujarat. 
 • An inscription on the gateway includes a famous message attributed to Jesus (Isa), emphasizing the transient nature of the world: "The world is a
 bridge, pass over it, but build no houses upon it." 
 Additional Knowledge: 
 • White Marble (Option A): While used for decoration in Buland Darwaza, it became the primary construction material later during Shah Jahan''s
 reign (e.g., the Taj Mahal). 
 • Granite (Option C): This stone was extensively used in South Indian temple architecture, such as the Brihadisvara Temple, but not typically in
 Mughal gateways. 
 • Baked Bricks (Option D): These were the primary material for Indus Valley Civilization structures and many Buddhist stupas like those at Nalanda.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Hornbill Festival is a major cultural event celebrated primarily in the state of ______.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Hornbill Festival is a major cultural event celebrated primarily in the state of ______.', '["Manipur", "Mizoram", "Nagaland", "Arunachal Pradesh"]'::jsonb, 2, 'The correct answer is (C) Nagaland 
 Explanation: 
 • The Hornbill Festival is held annually in the first week of December (1st to 10th December) in Nagaland.
 • It is organized by the State Tourism and Art & Culture Departments to encourage inter-tribal interaction and promote the cultural heritage of the
 state. 
 • The festival is known as the "Festival of Festivals" because it brings together all the ethnic tribes of Nagaland to showcase their traditions,
 dances, and crafts. 
 • The main venue for the celebrations is the Kisama Heritage Village, located near the capital city, Kohima.
 • It provides a platform for tourists to experience Naga food, traditional songs, indigenous sports like wrestling, and the famous Naga chili eating
 competition. 
 Information Booster: 
 • The festival is named after the Indian Hornbill, a bird that is widely revered and featured in the folklore and songs of most Naga tribes.
 • The first Hornbill Festival was held in the year 2000, and it has since grown into one of India''s most significant international tourism attractions.
 Additional Knowledge: 
 • Manipur (Option A): Famous for the Sangai Festival, named after the state''s rare brow-antlered deer.
 • Mizoram (Option B): Celebrates Chapchar Kut, a spring festival marked by the traditional bamboo dance called Cheraw.
 • Arunachal Pradesh (Option D): Known for festivals like Losar (Monpa tribe''s New Year) and Ziro Festival of Music.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In Hindustani Classical Music, the specific melodic framework is known as:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In Hindustani Classical Music, the specific melodic framework is known as:', '["Taal", "Laya", "Raga", "Gharana"]'::jsonb, 2, 'The correct answer is (C) Raga 
 Explanation: 
 • A Raga is the fundamental melodic framework in Indian classical music, consisting of a specific sequence of notes (swaras) and rules for their use.
 • It is designed to evoke a particular aesthetic emotion or Rasa in the listener. 
 • Every Raga must contain at least five notes and usually follows a specific ascending (Arohana) and descending (Avarohana) pattern.
 • In Hindustani music, Ragas are often associated with specific times of the day (e.g., morning or night) or specific seasons (e.g., Monsoon for Raga
 Megh). 
 • There are ten basic parent scales in Hindustani music known as Thaats, classified by Pandit Vishnu Narayan Bhatkhande.
 Information Booster: 
 • The seven basic notes are Sa, Re, Ga, Ma, Pa, Dha, and Ni, which correspond to the natural sounds of animals and birds (e.g., Sa for the peacock).
 • The concept of Raga is central to both the Hindustani (North Indian) and Carnatic (South Indian) systems of music.
 Additional Knowledge: 
 • Taal (Option A): Refers to the rhythmic cycle or beat pattern in music (e.g., Teental, Dadra). 
 • Laya (Option B): Refers to the tempo or speed of the music, which can be Vilambit (slow), Madhya (medium), or Drut (fast).
 • Gharana (Option D): Refers to a lineage or school of music that follows a specific style or tradition (e.g., Gwalior Gharana, Kirana Gharana).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who founded the Prarthana Samaj?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Who founded the Prarthana Samaj?', '["Atmaram Pandurang", "Jyotiba Phule", "Swami Dayanand Saraswati", "Henry Vivian Derozio"]'::jsonb, 0, 'The correct answer is (A) Atmaram Pandurang 
 Explanation: 
 • The Prarthana Samaj (Prayer Society) was founded by Dr. Atmaram Pandurang in 1867 in Bombay (now Mumbai).
 • The movement was inspired by the Brahmo Samaj and aimed at social and religious reform within Hinduism.
 • Its primary objectives included the abolition of the caste system, women''s education, widow remarriage, and the discouragement of child
 marriage. 
 • Unlike the Brahmo Samaj, the Prarthana Samaj was more focused on social action rather than philosophical debate and did not break away from the
 Hindu fold completely. 
 • Prominent leaders like Mahadev Govind Ranade (M.G. Ranade) joined later and helped the Samaj gain national importance by connecting it with
 other reform movements. 
 Information Booster: 
 • The visit of Keshab Chandra Sen to Bombay in 1867 played a major role in the establishment of this society.
 • The Samaj emphasized the worship of one God and social brotherhood. 
 Additional Knowledge: 
 • Jyotiba Phule (Option B): Founded the Satyashodhak Samaj (1873) for the upliftment of lower castes and women.
 • Swami Dayanand Saraswati (Option C): Founded the Arya Samaj (1875) and gave the slogan "Go back to the Vedas."
 • Henry Vivian Derozio (Option D): Leader of the Young Bengal Movement at Hindu College, Calcutta.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In the Union Budget 2024–25, which sector received the highest percentage increase in allocation to promote “Viksit Bharat”?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In the Union Budget 2024–25, which sector received the highest percentage increase in allocation to promote “Viksit Bharat”?', '["Infrastructure", "Rural Development", "Space Economy", "Tourism"]'::jsonb, 2, 'The correct answer is (C) Space Economy 
 Explanation: 
 • In the Union Budget 2024–25, the government announced a ₹1,000 crore Venture Capital (VC) fund specifically for the Space Economy.
 • This initiative is part of the broader vision of "Viksit Bharat" (Developed India) by 2047, aiming to expand the space sector by 5 times in the next
 decade. 
 • The fund is intended to support space-tech startups and private sector participation in satellite launches, manufacturing, and downstream
 applications. 
 • The budget also focused on other pillars like agricultural productivity, employment and skilling, and infrastructure development.
 • Promoting innovation in space technology is seen as a key driver for high-tech manufacturing and employment opportunities.
 Information Booster: 
 • India''s space economy is projected to reach $44 billion by 2033, and this fund is a strategic step toward that target.
 • The Indian National Space Promotion and Authorization Centre (IN-SPACe) plays a crucial role in facilitating private players in this sector.
 Additional Knowledge: 
 • Infrastructure (Option A): Received a high capital expenditure (Capex) allocation of ₹11.11 lakh crore (3.4% of GDP).
 • Rural Development (Option B): Focused on housing (PM Awas Yojana) and rural connectivity. 
 • Tourism (Option D): The budget proposed special development for spiritual tourism, including corridors for temples in Odisha and Bihar.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Under the Pitt’s India Act of 1784, the Board of Control supervised:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Under the Pitt’s India Act of 1784, the Board of Control supervised:', '["Commercial affairs only", "Civil and Military government and Revenues", "Judicial appointments only", "Religious and social reforms"]'::jsonb, 1, 'The correct answer is (B) Civil and Military government and Revenues 
 Explanation: 
 • The Pitt’s India Act of 1784 was enacted by the British Parliament to address the shortcomings of the Regulating Act of 1773 and established a
 system of dual control. 
 • It created a body called the Board of Control, consisting of six commissioners, to represent the British Government.
 • This Board was empowered to direct and control all operations of the civil and military government and the revenues of the British possessions
 in India. 
 • The Act distinguished between the political and commercial functions of the East India Company. 
 • While the Board of Control handled political matters, the Court of Directors was allowed to manage commercial affairs.
 Information Booster: 
 • This Act was named after William Pitt the Younger, the Prime Minister of Britain at the time. 
 • For the first time, the Company''s territories in India were officially called the "British possessions in India."
 Additional Knowledge: 
 • Commercial affairs only (Option A): This was the domain of the Court of Directors, not the Board of Control.
 • Judicial appointments (Option C): These were generally made through the Governor-General in Council or separate judicial charters, though the
 Board had oversight over the administration. 
 • Religious reforms (Option D): The British followed a policy of non-interference in religious and social matters during this period to avoid local
 backlash.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In Table Tennis service rules, the minimum height the ball must be thrown is:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In Table Tennis service rules, the minimum height the ball must be thrown is:', '["10 cm", "16 cm", "20 cm", "25 cm"]'::jsonb, 1, 'The correct answer is (B) 16 cm 
 Explanation: 
 • According to the official laws of Table Tennis set by the International Table Tennis Federation (ITTF), the ball must be thrown at least 16 cm
 (approx. 6 inches) high from the palm of the free hand. 
 • The ball must be thrown nearly vertically upwards and should not be spinning. 
 • This rule ensures that the opponent has a clear view of the ball and its movement, preventing the server from hiding the contact or using deceptive
 low tosses. 
 • The service must also start with the ball resting freely on the open, flat palm of the server''s stationary hand.
 • From the start of service until it is struck, the ball must be above the level of the playing surface and behind the server''s end line.
 Information Booster: 
 • If a service is deemed illegal by the umpire, a point is awarded to the opponent (after a warning in some cases).
 • A ''Let'' occurs if the ball touches the net during service but otherwise falls into the correct court.
 Additional Knowledge: 
 • Service Sequence: In singles, the ball must first bounce on the server''s court and then on the receiver''s court. In doubles, the service must be
 diagonal, starting from the server''s right half-court. 
 • Scoring: A game is won by the first player to reach 11 points, provided there is a 2-point lead. Service changes every 2 points.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The SI unit “Ohm” measures:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The SI unit “Ohm” measures:', '["Electric Current", "Potential Difference", "Electrical Resistance", "Capacitance"]'::jsonb, 2, 'The correct answer is (C) Electrical Resistance 
 Explanation: 
 • Ohm (symbol: Ω) is the SI unit of electrical resistance. 
 • Resistance is the property of a material that opposes the flow of electric current through it. 
 • According to Ohm''s Law (V = IR), one ohm is defined as the resistance of a conductor such that a potential difference of 1 volt across its ends
 causes a current of 1 ampere to flow. 
 • It was named after the German physicist Georg Simon Ohm, who discovered the relationship between voltage, current, and resistance.
 • Factors affecting resistance include the material''s nature, length, cross-sectional area, and temperature.
 Information Booster: 
 • Conductors (like copper) have low resistance, while insulators (like rubber) have very high resistance.
 • Specific resistance or resistivity is measured in Ohm-meters (Ω·m). 
 Additional Knowledge: 
 • Electric Current (Option A): Measured in Ampere (A) using an ammeter. 
 • Potential Difference (Option B): Also called Voltage, it is measured in Volt (V) using a voltmeter.
 • Capacitance (Option D): The ability of a system to store an electric charge, measured in Farad (F).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Ghoomar dance is traditionally performed by women of which community in Rajasthan?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Ghoomar dance is traditionally performed by women of which community in Rajasthan?', '["Meena", "Bhil", "Sahariya", "Garasia"]'::jsonb, 1, 'The correct answer is (B) Bhil 
 Explanation: 
 • Ghoomar is a traditional folk dance of Rajasthan that was originally developed and performed by the Bhil tribe.
 • It was performed to worship Goddess Saraswati and celebrate the joy of womanhood. 
 • Over time, it was embraced by other Rajasthani communities, including the Rajputs, and became associated with royalty and festive occasions.
 • The dance involves women moving in and out of a wide circle while pirouetting (twirling), which causes their flowing long skirts (Ghaghara) to flare
 out beautifully. 
 • The name ''Ghoomar'' is derived from the word ''ghoomna'' (twirling or spinning). 
 Information Booster: 
 • Ghoomar is often ranked among the most beautiful folk dances in the world and is performed during festivals like Gangaur and at weddings.
 • It is characterized by graceful hand movements and measured steps, traditionally performed with a veil (ghoonghat) covering the face.
 Additional Knowledge: 
 • Meena (Option A): This community is known for folk dances like ''Dhanacha'' and ''Sapera'', and they are one of the most populous tribes in
 Rajasthan. 
 • Sahariya (Option C): A tribe primarily residing in the Baran district of Rajasthan, known for the Swang dance.
 • Garasia (Option D): This tribe is famous for the Valar dance, which is performed without the accompaniment of musical instruments.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Match the festival with its significance: 
 1. Baisakhi 
 2. Pongal 
 3. Onam') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Match the festival with its significance: 
 1. Baisakhi 
 2. Pongal 
 3. Onam', '["1-Punjab (Harvest), 2-Tamil Nadu (Harvest), 3-Kerala (Harvest)", "1-Kerala, 2-Punjab, 3-Tamil Nadu", "1-Tamil Nadu, 2-Kerala, 3-Punjab", "1-Punjab, 2-Kerala, 3-Tamil Nadu"]'::jsonb, 0, 'The correct answer is (A) 1-Punjab (Harvest), 2-Tamil Nadu (Harvest), 3-Kerala (Harvest) 
 Explanation: 
 • Baisakhi is a major harvest festival celebrated in Punjab and Haryana. It marks the ripening of the rabi crops and also commemorates the
 formation of the Khalsa Panth by Guru Gobind Singh in 1699. 
 • Pongal is a four-day harvest festival celebrated in Tamil Nadu. It is dedicated to the Sun God (Surya) and marks the end of the winter solstice.
 • Onam is the biggest harvest festival of Kerala, celebrated in honor of the homecoming of the mythical King Mahabali. It is known for Pookalam
 (flower rangoli) and Vallam Kali (boat races). 
 • All these festivals are agricultural in origin, where farmers express gratitude for a bountiful harvest.
 • They are celebrated with traditional food, folk dances, and cultural gatherings. 
 Information Booster: 
 • Pongal is celebrated in mid-January, coinciding with Makar Sankranti in North India. 
 • Onam usually falls in the month of Chingam (August–September) according to the Malayali calendar. 
 Additional Knowledge: 
 • Lohri (Punjab): Another winter festival celebrated with a bonfire, marking the end of peak winter. 
 • Bihu (Assam): The harvest festival of Assam, celebrated three times a year (Rongali, Kongali, and Bhogali Bihu).
 • Vishu (Kerala): Marks the Malayali New Year and is celebrated with the ''Vishu Kani'' (auspicious sight).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Read the below statements marked as Assertion (A) and Reason (R). Mark the correct options: 
 Assertion (A): President is the formal head of executive. 
 Reason (R): Executive actions are taken in his/her name.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Read the below statements marked as Assertion (A) and Reason (R). Mark the correct options: 
 Assertion (A): President is the formal head of executive. 
 Reason (R): Executive actions are taken in his/her name.', '["Both true, R explains A", "Both true, R not explanation", "A true, R false", "A false, R true"]'::jsonb, 0, 'The correct answer is (A) Both true, R explains A 
 Explanation: 
 • According to Article 53 of the Indian Constitution, the executive power of the Union is vested in the President.
 • The President is the formal or titular head of the executive, meaning they hold the highest office but exercise powers primarily on the advice of
 the Council of Ministers headed by the Prime Minister (who is the ''real'' head). 
 • Article 77 specifically mandates that all executive actions of the Government of India shall be expressed to be taken in the name of the
 President. 
 • Therefore, the reason (R) directly explains why the President is called the formal head (A); the authority is legally centered in the President''s name
 even if the decisions are made by the Cabinet. 
 • The President is also the First Citizen of India and the Supreme Commander of the Armed Forces. 
 Information Booster: 
 • This system is modeled after the British parliamentary system, where the Monarch is the formal head and the PM is the real head.
 • The 42nd and 44th Amendments have clarified that the President must act according to the advice of the Council of Ministers.
 Additional Knowledge: 
 • Article 52: States that there shall be a President of India. 
 • Executive Actions: These include signing treaties, appointing high officials like Governors and Judges, and issuing ordinances.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who was the Governor-General of India during the Revolt of 1857?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Who was the Governor-General of India during the Revolt of 1857?', '["Lord Dalhousie", "Lord Canning", "Lord Curzon", "Lord Bentinck"]'::jsonb, 1, 'The correct answer is (B) Lord Canning 
 Explanation: 
 • Lord Canning served as the Governor-General of India from 1856 to 1862. 
 • He was in office when the Revolt of 1857 (often called the First War of Independence) broke out. 
 • Following the suppression of the revolt, the British Parliament passed the Government of India Act 1858, which transferred the administration of
 India from the East India Company to the British Crown. 
 • As a result of this Act, the title of Governor-General was replaced by ''Viceroy'' when acting as the representative of the Crown.
 • Thus, Lord Canning became the first Viceroy of India in 1858. 
 Information Booster: 
 • During his tenure, he withdrew the controversial Doctrine of Lapse introduced by his predecessor. 
 • He also passed the Indian Councils Act of 1861, which introduced the portfolio system in the executive council.
 Additional Knowledge: 
 • Lord Dalhousie (Option A): Famous for the Doctrine of Lapse and for introducing railways, telegraphs, and the postal system in India (1848–
 1856). 
 • Lord Curzon (Option C): Best known for the Partition of Bengal in 1905. 
 • Lord Bentinck (Option D): Known for social reforms like the abolition of Sati (1829) and the introduction of English as the medium of
 education.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which Indian city is known as the Silicon Valley of India?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which Indian city is known as the Silicon Valley of India?', '["Hyderabad", "Pune", "Bengaluru", "Noida"]'::jsonb, 2, 'The correct answer is (C) Bengaluru 
 Explanation: 
 • Bengaluru (formerly Bangalore) is known as the Silicon Valley of India because it is the nation''s leading Information Technology (IT) exporter.
 • The city is home to major Indian tech giants like Infosys and Wipro, as well as the Indian headquarters of global companies like Google, Microsoft,
 and Amazon. 
 • It earned this nickname due to its concentration of high-tech companies and startups, similar to the original Silicon Valley in California, USA.
 • Factors contributing to its growth include a pleasant climate, a high density of engineering colleges, and proactive government policies starting
 from the 1980s. 
 • It is also the hub for India''s aerospace and defense organizations like ISRO and HAL. 
 Information Booster: 
 • Bengaluru is also called the "Science City of India" and the "Garden City of India". 
 • The Electronic City township in Bengaluru was the first dedicated IT hub in India. 
 Additional Knowledge: 
 • Hyderabad (Option A): Known as ''Cyberabad'' or the ''City of Pearls'', it is a major competitor in the IT and pharmaceutical sectors.
 • Pune (Option B): Known as the ''Oxford of the East'', it is a significant center for the automobile and IT industries.
 • Noida (Option D): Part of the National Capital Region (NCR), it has emerged as a major hub for electronics manufacturing and software services.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In which year was the National Food Security Act passed?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In which year was the National Food Security Act passed?', '["2011", "2013", "2015", "2010"]'::jsonb, 1, 'The correct answer is (B) 2013 
 Explanation: 
 • The National Food Security Act (NFSA) was passed by the Parliament of India in 2013 (officially published on 10th September 2013).
 • The Act aimed to provide subsidized food grains to approximately two-thirds of India''s population. 
 • Under this Act, beneficiaries are entitled to 5 kg of food grains per person per month at highly subsidized prices: Rice at ₹3/kg, Wheat at ₹2/kg, and
 Coarse grains at ₹1/kg. 
 • It converts existing food security programs of the Government of India into legal entitlements, including the Mid-day Meal Scheme and the Public
 Distribution System (PDS). 
 • It also has a special focus on nutritional support for women and children, including maternity benefits for pregnant and lactating mothers.
 Information Booster: 
 • The Act covers up to 75% of the rural population and up to 50% of the urban population. 
 • The Antyodaya Anna Yojana (AAY) households, which represent the poorest of the poor, continue to receive 35 kg of food grains per household
 per month. 
 Additional Knowledge: 
 • The Act also includes provisions for grievance redressal mechanisms at the district and state levels.
 • In 2023, the government integrated all NFSA beneficiaries under the Pradhan Mantri Garib Kalyan Anna Yojana (PMGKAY) to provide free
 food grains.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which global agreement was specifically designed to protect the ozone layer by phasing out the production of numerous substances responsible
 for ozone depletion?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which global agreement was specifically designed to protect the ozone layer by phasing out the production of numerous substances responsible
 for ozone depletion?', '["Kyoto Protocol", "Montreal Protocol", "Paris Agreement", "Nagoya Protocol"]'::jsonb, 1, 'The correct answer is (b) Montreal Protocol 
 Explanation: 
 The Montreal Protocol on Substances that Deplete the Ozone Layer is a landmark international treaty adopted on September 16, 1987.
 It was designed to reduce the production and consumption of ozone-depleting substances (ODS) to reduce their abundance in the
 atmosphere. 
 The substances targeted include Chlorofluorocarbons (CFCs), Halons, and Hydrochlorofluorocarbons (HCFCs).
 It is considered one of the most successful environmental treaties, as it has led to the healing of the ozone layer and the significant reduction
 of potent greenhouse gases. 
 World Ozone Day is celebrated every year on September 16 to commemorate the signing of this protocol.
 Information Booster: 
 The Kigali Amendment (2016) to the Montreal Protocol aims to phase out Hydrofluorocarbons (HFCs), which are powerful greenhouse
 gases even though they do not deplete the ozone layer. 
 The Vienna Convention for the Protection of the Ozone Layer (1985) acted as a framework for the Montreal Protocol.
 India became a party to the Montreal Protocol in 1992 and has successfully met all its phase-out targets so far.
 Additional Knowledge:Kyoto Protocol (Option a) 
 Adopted in 1997, it is an international treaty that commits state parties to reduce greenhouse gas emissions (like CO2 and Methane) to
 combat global warming. 
 It is based on the principle of "common but differentiated responsibilities." 
 Paris Agreement (Option c) 
 A legally binding international treaty on climate change adopted in 2015. 
 Its goal is to limit global warming to well below 2 degrees Celsius, preferably to 1.5 degrees Celsius, compared to pre-industrial levels.
 Nagoya Protocol (Option d) 
 This is a 2010 supplementary agreement to the Convention on Biological Diversity (CBD). 
 It focuses on Access to Genetic Resources and the Fair and Equitable Sharing of Benefits Arising from their Utilization.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which Constitutional Amendment is known as the “Mini-Constitution”?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which Constitutional Amendment is known as the “Mini-Constitution”?', '["44th Amendment", "42nd Amendment", "73rd Amendment", "86th Amendment"]'::jsonb, 1, 'The correct answer is (B) 42nd Amendment 
 Explanation: 
 • The 42nd Amendment Act of 1976 is called the "Mini-Constitution" because it introduced massive changes to the Indian Constitution during
 the Emergency period. 
 • It added three new words to the Preamble: Socialist, Secular, and Integrity. 
 • It introduced Part IV-A (Fundamental Duties) to the Constitution (Article 51A). 
 • It attempted to give precedence to the Directive Principles of State Policy over Fundamental Rights.
 • It also transferred five subjects from the State List to the Concurrent List: Education, Forests, Weights and Measures, Protection of Wild Animals and
 Birds, and Administration of Justice. 
 Information Booster: 
 • The amendment was enacted during the Prime Ministership of Indira Gandhi based on the recommendations of the Swaran Singh Committee.
 • Many of its controversial provisions were later reversed or modified by the 44th Amendment Act, 1978 to restore democratic safeguards.
 Additional Knowledge: 
 • 44th Amendment (Option A): Known for removing the ''Right to Property'' from Fundamental Rights and changing ''Internal Disturbance'' to
 ''Armed Rebellion'' for National Emergency. 
 • 73rd Amendment (Option C): Provided constitutional status and protection to Panchayati Raj Institutions.
 • 86th Amendment (Option D): Made Education a Fundamental Right for children aged 6–14 years (Article 21A).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Rauf folk dance is associated with which State/UT?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Rauf folk dance is associated with which State/UT?', '["Ladakh", "Jammu & Kashmir", "Himachal Pradesh", "Uttarakhand"]'::jsonb, 1, 'The correct answer is (B) Jammu & Kashmir 
 Explanation: 
 • Rauf (also spelled Rouf) is one of the most famous traditional folk dances of the Jammu & Kashmir region.
 • It is primarily performed by women to celebrate the arrival of spring and during festivals like Eid-ul-Fitr and Ramzan.
 • The dance involves women forming two parallel rows facing each other, putting their arms around each other''s waists, and moving in a rhythmic
 back-and-forth motion. 
 • It is performed to the accompaniment of poetic songs, which often describe the beauty of the Kashmir valley or themes of love and nature.
 • The dancers wear traditional Kashmiri attire, including the embroidered Pheran and colorful headscarves.
 Information Booster: 
 • The footwork in Rauf, known as Chakri, is the highlight oCfo tphyer ipgehrtf o©rm 20a2n6ce A, dredqau2i4ri7ng perfect synchronization between the rows.
 • This dance form has been passed down through generations and is an integral part of the Kashmiri cultural identity.
 Additional Knowledge: 
 • Ladakh (Option A): Famous for the Jabro dance and the Shondol dance (known as the ''Royal Dance of Ladakh'').
 • Himachal Pradesh (Option C): Known for the Nati dance, which holds a Guinness World Record for the largest folk dance.
 • Uttarakhand (Option D): Celebrated for Choliya (a sword dance) and Jhora-Chanchri.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Ascorbic Acid is a water-soluble vitamin deficiency of which leads to scurvy. Identify the correct option.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Ascorbic Acid is a water-soluble vitamin deficiency of which leads to scurvy. Identify the correct option.', '["Vitamin A", "Vitamin B12", "Vitamin C", "Vitamin D"]'::jsonb, 2, 'The correct answer is (c) Vitamin C 
 Explanation: 
 Ascorbic acid is the chemical name for Vitamin C, a vital water-soluble nutrient required for various biological functions.
 It is essential for the synthesis of collagen, a protein that helps in the healing of wounds and provides structural support to blood vessels,
 skin, and bones. 
 A prolonged deficiency of Vitamin C leads to scurvy, a disease characterized by bleeding gums, skin spots, joint pain, and delayed wound
 healing. 
 Human bodies cannot synthesize Vitamin C; therefore, it must be obtained through dietary sources like citrus fruits (lemons, oranges),
 tomatoes, and green leafy vegetables. 
 Being water-soluble, it is not stored in the body in large amounts and is excreted in urine, necessitating regular intake.
 Information Booster: 
 Vitamin C acts as a powerful antioxidant, protecting cells from damage caused by free radicals and supporting the immune system.
 It significantly enhances the absorption of iron from plant-based foods (non-heme iron) in the digestive tract.
 Unlike fat-soluble vitamins (A, D, E, K), water-soluble vitamins (B-complex and C) are generally not toxic in high doses because the excess is
 flushed out of the body. 
 Additional Knowledge:Vitamin A (Option a) 
 Chemical name: Retinol. 
 It is a fat-soluble vitamin essential for maintaining healthy vision, skin, and immune function.
 Deficiency leads to Night Blindness (Nyctalopia) and Xerophthalmia. 
 Vitamin B12 (Option b) 
 Chemical name: Cobalamin. 
 It is a water-soluble vitamin involved in red blood cell formation, neurological function, and DNA synthesis.
 Deficiency primarily leads to Pernicious Anemia and nerve damage. 
 Vitamin D (Option d) 
 Chemical name: Calciferol. 
 It is a fat-soluble vitamin that helps the body absorb calcium and phosphorus for bone health. 
 Deficiency in children causes Rickets (soft bones) and in adults causes Osteomalacia.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following crops is correctly matched with its cropping season and sowing condition in India?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following crops is correctly matched with its cropping season and sowing condition in India?', '["Wheat \u2013 Kharif crop \u2013 Sown with onset of monsoon", "Mustard \u2013 Zaid crop \u2013 Sown in summer", "Maize \u2013 Kharif crop \u2013 Requires high temperature and rainfall", "Barley \u2013 Rabi crop \u2013 Requires heavy rainfall"]'::jsonb, 2, 'The correct answer is (c) Maize – Kharif crop – Requires high temperature and rainfall 
 Explanation: 
 Maize is a versatile Kharif crop in most parts of India, although in states like Bihar, it is also grown in the Rabi season.
 It requires a temperature range between 21°C to 27°C for optimal growth and grows well in old alluvial soil.
 As a Kharif crop, it is sown with the onset of the monsoon (June–July) and harvested in September–October.
 It requires moderate to high rainfall (50 cm to 100 cm), making it well-suited for the humid conditions of the Indian monsoon.
 Modern inputs like HYV seeds, fertilizers, and irrigation have contributed to increasing the production of maize significantly.
 Information Booster: 
 India has three distinct cropping seasons: Rabi (Winter), Kharif (Monsoon), and Zaid (Summer). 
 Kharif crops are harvested at the end of the monsoon season; other major Kharif crops include paddy (rice), jowar, bajra, tur (arhar),
 moong, urad, cotton, and jute. 
 The Zaid season is a short season between the Rabi and Kharif seasons (March to June), primarily involving water-intensive crops like
 watermelon, muskmelon, and cucumber. 
 Additional Knowledge:Wheat (Option a) 
 Wheat is a Rabi crop, not a Kharif crop. 
 It is sown in winter (October–December) and requires a cool growing season and bright sunshine at the time of ripening.
 It requires 50 to 75 cm of annual rainfall, evenly distributed over the growing season. 
 Mustard (Option b) 
 Mustard is a Rabi crop, belonging to the oilseeds category. 
 It is sown in late autumn (October–November) and harvested in spring. 
 It is not a Zaid crop; Zaid crops are typically those that grow in the peak summer heat before the monsoon starts.
 Barley (Option d) 
 Barley is indeed a Rabi crop, but it does not require heavy rainfall. 
 It is a drought-tolerant crop that can grow in areas with low rainfall and is often grown as an alternative to wheat in drier regions.
 Heavy rainfall or waterlogging can be detrimental to the barley crop, especially during the ripening stage.
 7 5 11 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Simplify: + ÷ − 
 (9 6 ) (12 5 )') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Simplify: + ÷ − 
 (9 6 ) (12 5 )', '["262/97", "272/53", "282/87", "290/93"]'::jsonb, 3, 'Given: 
 7 5 11 2 
 + ÷ − 
 (9 6 ) (12 5 ) 
 Solution: 
 7 5 11 2 
 + ÷ − 
 (9 6 ) (12 5 ) 
 ( ) 
 14 15 55 24 
 = + ÷ − 
 18 18 (60 60 ) 
 29 31 
 = ÷ 
 18 60 
 29 60 
 = × 
 18 31 
 29×10 
 = 
 31×3 
 290 
 = 
 93', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the value of: (√27 + √3)² - (√12 + √3)²') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the value of: (√27 + √3)² - (√12 + √3)²', '["21", "20", "22", "24"]'::jsonb, 0, 'Given: 
 ( 27+ 3)2 −( 12+ 3)2 
 Formula Used: 
 (a+b)2 = a2 +b2 +2ab 
 Solution: 
 ( 27+ 3)2 −( 12+ 3)2 
 = (27+3+2 81)−(12+3+2 36) 
 = (30+18)−(15+12) 
 = 48−27 
 = 21', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two distinct qualities of wheat, one priced at ₹90 per kilogram and the other at ₹135 per kilogram, are mixed in an undisclosed proportion. The
 resultant blend is sold at ₹150 per kilogram, securing a profit margin of 25% on the overall cost price. Determine the ratio in which the two wheat
 varieties were mixed.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two distinct qualities of wheat, one priced at ₹90 per kilogram and the other at ₹135 per kilogram, are mixed in an undisclosed proportion. The
 resultant blend is sold at ₹150 per kilogram, securing a profit margin of 25% on the overall cost price. Determine the ratio in which the two wheat
 varieties were mixed.', '["1:2", "2:3", "3:4", "1:5"]'::jsonb, 0, 'Given: 
 P = 90,P = 135 
 1 2 
 SP = 150,Profit = 25% 
 mix 
 Concept Used: 
 Mixture and Alligation. 
 Solution: 
 Step 1: Find Mean Cost Price (CP). 
 SP 150 
 CP = = = 120 
 1+ P% 1.25 
 100 
 Step 2: Apply Alligation. 
 Left (90) Right (135) 
 Mean (120) 
 ∣135−120∣ = 15 
 ∣120−90∣ = 30 
 Ratio = 15 : 30 = 1 : 2 
 Final Answer 
 1 : 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P, Q, and R invested ₹30,000, ₹45,000, and ₹50,000 respectively. P''s investment was for 14 months, Q''s for 10 months, and R''s for 8 months. The
 total profit is ₹70,000. What is Q''s share of the profit?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'P, Q, and R invested ₹30,000, ₹45,000, and ₹50,000 respectively. P''s investment was for 14 months, Q''s for 10 months, and R''s for 8 months. The
 total profit is ₹70,000. What is Q''s share of the profit?', '["\u20b928,125", "\u20b930,000", "\u20b924,803", "\u20b935,250"]'::jsonb, 2, 'Given: 
 P : 30,000(14months) 
 Q : 45,000(10months) 
 R : 50,000(8months) 
 TotalProfit = 70,000 
 Formula Used: 
 Profit Ratio = Investment×Time 
 Solution: 
 Calculate the ratio of profit shares: 
 P : Q : R 
 = (30×14) : (45×10) : (50×8) 
 = 420 : 450 : 400 
 = 42 : 45 : 40 
 Total parts = 42+45+40 = 127 
 45 
 Q’s Share = ×70,000 
 127 
 = 45×551.18 ≈ 24,803', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'There are 7 consecutive integers and 6 consecutive integers. The average of the 7 integers is 3 less than the average of the 6 integers. The sum of
 the 6 integers is 6 more than the sum of the 7 integers. Find the average of the 7 integers.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'There are 7 consecutive integers and 6 consecutive integers. The average of the 7 integers is 3 less than the average of the 6 integers. The sum of
 the 6 integers is 6 more than the sum of the 7 integers. Find the average of the 7 integers.', '["7", "8", "12", "10"]'::jsonb, 2, 'Given: 
 Average of 7 integers is 3 less than average of 6 integers 
 Sum of 6 integers is 6 more than sum of 7 integers 
 Concept Used: 
 Sum = Number of terms×Average 
 Formula Used: 
 Sum = n×Average 
 Solution: 
 Let average of 7 integers = A 
 Average of 6 integers = A+3 
 Sum of 7 integers = 7A 
 Sum of 6 integers = 6(A+3) 
 6(A+3) = 7A+6 
 6A+18 = 7A+6 
 A = 12 
 Final Answer: 
 12', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A camera is sold at an 18% discount on its marked price. This sale leads to a profit of 25% on its cost price. If the profit earned is ₹600, what would
 have been the selling price if the camera was sold at a 30% discount on its marked price?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A camera is sold at an 18% discount on its marked price. This sale leads to a profit of 25% on its cost price. If the profit earned is ₹600, what would
 have been the selling price if the camera was sold at a 30% discount on its marked price?', '["\u20b92,628.85", "\u20b92,560.90", "\u20b92,844.80", "\u20b92,920.50"]'::jsonb, 1, 'Given: 
 Profit = 600,Profit % = 25% 
 Solution: 
 Find Cost Price (CP). 
 0.25×CP = 600 ⟹ CP = 2400 
 Find Original Selling Price (SP1). 
 SP = 2400+600 = 3000 
 1 
 Find Marked Price (MP). 
 SP = MP ×(1−0.18) ⟹ 3000 = 0.82MP 
 1 
 3000 
 MP = 
 0.82 
 Find New Selling Price (SP2) at 30% discount. 
 3000 
 SP = MP ×(1−0.30) = ×0.70 
 2 
 0.82 
 210000 
 SP 
 2 
 = ≈ 2560.9 
 82', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The average weight of a team of 10 players increases by 2.5 kg when two players weighing 58 kg and 62 kg are replaced by two new players. What
 is the average weight of these two new players?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The average weight of a team of 10 players increases by 2.5 kg when two players weighing 58 kg and 62 kg are replaced by two new players. What
 is the average weight of these two new players?', '["70 kg", "72.5 kg", "75 kg", "77.5 kg"]'::jsonb, 1, 'Given: 
 Number of players = 10 
 Increase in average = 2.5 kg 
 Weights of replaced players = 58 kg and 62 kg 
 Concept Used: 
 Total Weight Increase = Number of Players×Increase in Average 
 Solution: 
 Total increase in team weight = 10×2.5 = 25 kg. 
 Sum of weights of old players = 58+62 = 120 kg. 
 Sum of weights of new players = Sum of old+Total Increase 
 = 120+25 = 145 kg. 
 145 
 Average weight of new players = = 72.5 kg. 
 2 
 Final Answer 
 72.5 kg', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A laptop is available for ₹25,800 in cash or for ₹4,200 as a down payment and three equal annual instalments. If the seller charges interest at 12%
 per annum compounded annually, calculate the amount of each instalment.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A laptop is available for ₹25,800 in cash or for ₹4,200 as a down payment and three equal annual instalments. If the seller charges interest at 12%
 per annum compounded annually, calculate the amount of each instalment.', '["\u20b98,993", "\u20b99,150", "\u20b99,452", "\u20b99,720"]'::jsonb, 0, 'Given: 
 Cash Price = 25,800 
 Down Payment = 4,200 
 Loan Principal(P) = 25,800−4,200 = 21,600 
 Rate(r) = 12% = 0.12 
 n = 3 years 
 Formula Used: 
 x x x 
 P = + + 
 (1+r) (1+r)2 (1+r)3 
 Solution: 
 1 1 1 
 21600 = x + + 
 [1.12 1.122 1.123 ] 
 Sum of factors: 0.8928+0.7972+0.7118 = 2.4018 
 21600 = x×2.4018 
 21600 
 x = ≈ 8,993 
 2.4018 
 Final Answer 
 ≈ 8,993', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A clothing retailer sells a shirt for ₹Q and earns a profit of 25%. For a clearance sale, he marks the same shirt at ₹1.6Q. At the sale, he provides a
 discount of 15%. What will be the percentage profit during the clearance sale?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A clothing retailer sells a shirt for ₹Q and earns a profit of 25%. For a clearance sale, he marks the same shirt at ₹1.6Q. At the sale, he provides a
 discount of 15%. What will be the percentage profit during the clearance sale?', '["68%", "70%", "72%", "75%"]'::jsonb, 1, 'Given: 
 Original SP = Q 
 Original Profit = 25% 
 New Marked Price (MP) = 1.6Q 
 Discount = 15% 
 Solution: 
 Find Cost Price (CP). 
 Q 
 Q = CP ×1.25 ⟹ CP = = 0.8Q 
 1.25 
 Find New Selling Price (SP2). 
 SP = MP ×(1−0.15) = 1.6Q×0.85 
 2 
 SP = 1.36Q 
 2 
 Calculate New Profit. 
 Profit = SP −CP = 1.36Q−0.8Q = 0.56Q 
 2 
 0.56Q 
 Profit % = ×100 = 0.7×100 = 70% 
 0.8Q 
 Final Answer 
 70%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A cylinder is melted and recast into 10 identical cones, each with radius 4 cm and height 6 cm. What was the radius of the original cylinder if its
 height was 8 cm?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A cylinder is melted and recast into 10 identical cones, each with radius 4 cm and height 6 cm. What was the radius of the original cylinder if its
 height was 8 cm?', '["7.75 cm", "8.25 cm", "6.32 cm", "9.45 cm"]'::jsonb, 2, 'Given: 
 Cones: n = 10,r = 4,h = 6.Cylinder: H = 8. 
 Formula Used: 
 Volume Cylinder = n×Volume Cone 
 1 
 πR2H = 10× πr2h 
 3 
 Solution: 
 1 
 R2(8) = 10× ×(16)×(6) 
 3 
 8R2 = 320 
 R2 = 40 ⟹ R = 40 ≈ 6.32 cm. 
 Final Answer 
 6.32 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Eighty percent of a number is 20 more than three-fifths of that number. Find the number.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Eighty percent of a number is 20 more than three-fifths of that number. Find the number.', '["80", "100", "120", "140"]'::jsonb, 1, 'Given: 
 3 
 80% of x = 20+ x 
 5 
 Solution: 
 Convert percentages and fractions to decimals: 
 0.8x = 20+0.6x 
 Subtract 0.6x from both sides: 
 0.2x = 20 
 20 
 x = = 100 
 0.2 
 Final Answer 
 100', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A person invested certain amounts in three different schemes A, B, and C at simple interest rates of 8% p.a., 10% p.a., and 13% p.a. respectively. If
 the total interest in one year was ₹3,360 and the amount invested in Scheme C was 300% of the amount in Scheme A and 400% of the amount in
 Scheme B, what was the amount invested in Scheme A?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A person invested certain amounts in three different schemes A, B, and C at simple interest rates of 8% p.a., 10% p.a., and 13% p.a. respectively. If
 the total interest in one year was ₹3,360 and the amount invested in Scheme C was 300% of the amount in Scheme A and 400% of the amount in
 Scheme B, what was the amount invested in Scheme A?', '["\u20b97,127", "\u20b97,500", "\u20b96,165", "\u20b98,500"]'::jsonb, 2, 'Given: 
 C = 3A and C = 4B. Total Interest = 3360. 
 Solution: 
 Let C = 12x. 
 12x 
 A = = 4x. 
 3 
 12x 
 B = = 3x. 
 4 
 Interest = (4x×0.08)+(3x×0.10)+(12x×0.13) 
 = 0.32x+0.30x+1.56x = 2.18x 
 2.18x = 3360 ⟹ x ≈ 1541.28 
 Amount A = 4x ≈ 6165. 
 Final Answer 
 ≈ 6165', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which line has slope -2 and passes through (3,5)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which line has slope -2 and passes through (3,5)?', '["y = -2x + 11", "y = 2x + 11", "y = -2x - 11", "y = 2x - 11"]'::jsonb, 0, 'Given: 
 m = −2,(x ,y ) = (3,5). 
 1 1 
 Formula Used: 
 y −y = m(x−x ) 
 1 1 
 Solution: 
 y −5 = −2(x−3) 
 y −5 = −2x+6 
 y = −2x+11 
 Final Answer 
 y = −2x+11', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A monument stands 60 meters tall. From its peak, the angles of depression to the top and bottom of a nearby statue are measured at 30° and 60°,
 respectively. Determine the approximate height of the statue and the horizontal distance separating the monument from the statue.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A monument stands 60 meters tall. From its peak, the angles of depression to the top and bottom of a nearby statue are measured at 30° and 60°,
 respectively. Determine the approximate height of the statue and the horizontal distance separating the monument from the statue.', '["height = 25.4 m, distance = 60 m", "height = 28.5 m, distance = 34.64 m", "height = 30 m, distance = 40 m", "height = 32 m, distance = 45 m"]'::jsonb, 1, 'Given: 
 Height of Monument (H) = 60. 
 Angle to bottom = 60∘. Angle to top = 30∘. 
 Solution: 
 Let distance = d and statue height = h. 
 60 
 tan(60∘) = 
 d 
 60 
 ⟹ 3 = 
 d 
 60 
 ⟹ d = = 20 3 ≈ 34.64 m. 
 3 
 60−h 
 tan(30∘) = 
 d 
 1 60−h 
 ⟹ = 
 3 20 3 
 20 3 
 = 60−h 
 3 
 ⟹ 20 = 60−h ⟹ h = 40. 
 Final Answer 
 h = 40,d = 34.64', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The area of a regular octagon is made of how many congruent triangles?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The area of a regular octagon is made of how many congruent triangles?', '["6", "7", "8", "9"]'::jsonb, 2, 'Given: 
 Regular Octagon. 
 Solution: 
 A regular n-sided polygon can be divided into n congruent isosceles triangles with their common vertex at the center.
 For an octagon, n = 8. 
 Final Answer 
 8', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A tent designed as a rectangular prism features a rectangular base with an area of 28 m² and a height of 5 m. What is the volume of this tent?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A tent designed as a rectangular prism features a rectangular base with an area of 28 m² and a height of 5 m. What is the volume of this tent?', '["120 m\u00b3", "130 m\u00b3", "140 m\u00b3", "150 m\u00b3"]'::jsonb, 2, 'Given: 
 Base Area = 28.Height = 5. 
 Formula Used: 
 V = Base Area×Height 
 Solution: 
 V = 28×5 = 140 m3. 
 Final Answer 
 140', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Simplify: √80 + √45 - √5.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Simplify: √80 + √45 - √5.', '["6\u221a5", "7\u221a5", "8\u221a5", "9\u221a5"]'::jsonb, 0, 'Given: 
 80+ 45− 5 
 Solution: 
 80 = 16×5 = 4 5 
 45 = 9×5 = 3 5 
 Expression = 4 5+3 5−1 5 
 = 6 5 
 Final Answer 
 6 5', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A circular pond with a radius of 9 m is surrounded by a walking path that is 4.5 m wide. Determine the ratio of the area of the walking path to the
 area of the pond.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A circular pond with a radius of 9 m is surrounded by a walking path that is 4.5 m wide. Determine the ratio of the area of the walking path to the
 area of the pond.', '["4:3", "5:4", "7:4", "9:5"]'::jsonb, 1, 'Given: 
 r = 9.Width = 4.5.Outer Radius(R) = 9+4.5 = 13.5. 
 Solution: 
 Area Pond = π(9)2 = 81π. 
 Total Area = π(13.5)2 = 182.25π. 
 Path Area = 182.25π −81π = 101.25π. 
 Ratio Path : Pond = 101.25 : 81. 
 Multiply by 4:405 : 324. 
 Divide by 81:5 : 4. 
 Final Answer 
 5 : 4', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P, Q, and R can complete a certain work in 24, 36, and 72 days, respectively. How many days will it take for P to finish the work if he receives help
 from Q and R every fourth day?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'P, Q, and R can complete a certain work in 24, 36, and 72 days, respectively. How many days will it take for P to finish the work if he receives help
 from Q and R every fourth day?', '["16 days", "17 days", "18 days", "19 days"]'::jsonb, 3, 'Given: 
 P = 24,Q = 36,R = 72 days. 
 Concept Used: 
 LCM Method for work. 
 Solution: 
 Total Work = LCM(24,36,72) = 72 units. 
 Efficiency: P = 3,Q = 2,R = 1 units/day. 
 Cycle (4 days): 
 Day 1, 2, 3: P works alone = 3×3 = 9 units. 
 Day 4: P+Q+R work = 3+2+1 = 6 units. 
 Total work in 4 days = 9+6 = 15 units. 
 72/15 = 4 cycles remainder 12. 
 Days = 4×4 = 16 days. Work left = 12. 
 Day 17: P does 3 (Rem 9). 
 Day 18: P does 3 (Rem 6). 
 Day 19: P does 3 (Rem 3). 
 Day 20: P+Q+R does 6. Finishes fraction of day. 
 Total approx 19 days. 
 Final Answer 
 19 days', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The ratio of the speeds of a train and a truck is 5 : 6. If the truck covers a distance of 450 km in 5 hours, what is the speed of the train in km/h?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The ratio of the speeds of a train and a truck is 5 : 6. If the truck covers a distance of 450 km in 5 hours, what is the speed of the train in km/h?', '["75 km/h", "80 km/h", "85 km/h", "90 km/h"]'::jsonb, 0, 'Given: 
 Speed Ratio (Train:Truck) = 5 : 6 
 Truck: 450 km in 5 hours. 
 Solution: 
 450 
 Truck Speed = = 90 km/h. 
 5 
 5 
 Train Speed = 90× 
 6 
 = 15×5 = 75 km/h. 
 Final Answer 
 75 km/h', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Four non-overlapping, non-touching circles are drawn in a plane. What is the maximum number of distinct common tangents that can be drawn
 to them in total?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Four non-overlapping, non-touching circles are drawn in a plane. What is the maximum number of distinct common tangents that can be drawn
 to them in total?', '["16", "18", "20", "24"]'::jsonb, 3, 'Given: 
 4 non-overlapping circles. 
 Solution: 
 Number of pairs of circles =4 C = 6. 
 2 
 For each pair of non-intersecting circles, 4 common tangents exist (2 direct, 2 transverse). 
 Total = 6×4 = 24. 
 Final Answer 
 24', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Evaluate: (0.06³ + 0.02³) + (0.3³ + 0.1³)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Evaluate: (0.06³ + 0.02³) + (0.3³ + 0.1³)', '["0.016", "0.028", "0.036", "0.048"]'::jsonb, 1, 'Given: 
 (0.063 +0.023)+(0.33 +0.13) 
 Formula Used: 
 a3 +b3 = (a+b)(a2 −ab+b2) 
 Solution: 
 (0.063 +0.023)+(0.33 +0.13) 
 = (0.06+0.02)(0.062 −0.06×0.02+0.022)+(0.3+0.1)(0.32 −0.3×0.1+0.12) 
 = (0.08)(0.0036−0.0012+0.0004)+(0.4)(0.09−0.03+0.01) 
 = (0.08)(0.0028)+(0.4)(0.07) 
 = 0.000224+0.028 
 = 0.028224', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If m : n = 8 : 3, find (7m + 4n) : (7m - 4n).') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If m : n = 8 : 3, find (7m + 4n) : (7m - 4n).', '["19 : 11", "17 : 13", "17 : 11", "34 : 22"]'::jsonb, 2, 'Given: 
 Ratio m : n = 8 : 3 
 Solution: 
 Let m = 8k and n = 3k. 
 Substitute these values into the expression (7m+4n) : (7m−4n) : 
 7(8k)+4(3k) 
 7(8k)−4(3k) 
 56k +12k 
 = 
 56k −12k 
 68k 
 = 
 44k 
 17 
 = 
 11 
 Final Answer 
 17 : 11', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A chord in a circle with radius 12 cm subtends an angle of 120° at the center. What is the area of the minor segment?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A chord in a circle with radius 12 cm subtends an angle of 120° at the center. What is the area of the minor segment?', '["(48\u03c0 \u221236 3) sq. cm", "(36\u03c0 \u221248 3) sq. cm", "(60\u03c0 \u221236 3) sq. cm", "(72\u03c0 \u221236 3) sq. cm"]'::jsonb, 0, 'Given: 
 r = 12,θ = 120∘. 
 Solution: 
 120 
 Area Sector = π(144) = 48π. 
 360 
 1 3 
 Area Triangle = r2sin(120∘) = 72× = 36 3. 
 2 2 
 Segment = 48π −36 3. 
 Final Answer 
 48π −36 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In a circle, chord PQ and chord RS intersect at T such that PT : TQ = 3 : 4 and RT : TS = 6 : 5. If PQ = p and RS = q, which of the following is true?
 p2 147') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In a circle, chord PQ and chord RS intersect at T such that PT : TQ = 3 : 4 and RT : TS = 6 : 5. If PQ = p and RS = q, which of the following is true?
 p2 147', '["= \n q2 242 \n p 7", "= \n q 11 \n p2 245", "= \n q2 242 \n p 12", "= \n q 11"]'::jsonb, 2, 'Given: 
 PT : TQ = 3 : 4,RT : TS = 6 : 5.PQ = p,RS = q. 
 Concept Used: 
 Intersecting Chords Theorem: PT ×TQ = RT ×TS. 
 Solution: 
 12x2 = 30y2 ⟹ x2/y2 = 2.5. 
 p = 7x,q = 11y. 
 p2/q2 = 49x2/121y2 = (49/121)×2.5 = 245/242. 
 Final Answer 
 245/242', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct phrasal verb: 
 The investigator was unable to _____ the truth from the conflicting reports.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct phrasal verb: 
 The investigator was unable to _____ the truth from the conflicting reports.', '["put off", "bring about", "sort out", "take over"]'::jsonb, 2, 'The correct option is (c). 
 In the given sentence, the investigator is trying to separate, clarify, and resolve the truth from multiple conflicting reports. The phrasal verb that
 means “to arrange, resolve, or make clear by separating and examining details” is sort out (meaning: resolve/clear up; Hindi meaning: सुलझाना/छाँटकर
 स्पष्ट करना). 
 Step-by-step reasoning: 
 The blank needs a verb that fits with “the truth from the conflicting reports,” implying separation and clarification.
 Sort out is used when we resolve confusion, identify correct facts, and arrange things properly.
 Therefore, “The investigator was unable to sort out the truth...” is grammatically and contextually correct.
 Why other options are incorrect: 
 put off = postpone/delay (Hindi: टालना), which does not mean separating truth from reports. 
 bring about = cause to happen (Hindi: घिटत कराना/लाना), which does not fit the idea of clarifying truth.
 take over = assume control (Hindi: का करना/िनयंत्रण लेना), unrelated to extracting truth. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Change the following from active to passive: 
 Someone must have altered the access codes.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Change the following from active to passive: 
 Someone must have altered the access codes.', '["The access codes must have been altered.", "The access codes must have altered by someone.", "The access codes must be altered by someone.", "The access codes must had been altered."]'::jsonb, 0, 'The correct option is (a). 
 The given sentence is in active voice: “Someone must have altered the access codes.” Here, the subject is indefinite (“Someone”), the verb phrase
 shows modal + perfect (“must have altered”), and the object is “the access codes.” To convert into passive voice, the object becomes the subject, and
 the verb changes to must have been + past participle. 
 Structure: 
 Active voice: Subject + Modal + have + V3 + Object 
 Passive voice: Object + Modal + have been + V3 (+ by + Subject) 
 Step-by-step conversion: 
 Object in active = “the access codes” → becomes subject in passive. 
 “must have altered” (Modal + perfect) → becomes “must have been altered” (Modal + perfect passive).
 Agent “by someone” is optional and usually omitted when the agent is unknown or unimportant. 
 Hence, “The access codes must have been altered.” is correct. 
 Why other options are incorrect: 
 (B) “must have altered by someone” is incorrect because passive needs “been” after “have.” 
 (C) “must be altered” changes the tense/aspect (simple passive), not the required perfect modal sense.
 (D) “must had been” is grammatically wrong; after a modal, we use base form “have,” not “had.” 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 A detailed plan has been prepared by the committee to address the issue.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 A detailed plan has been prepared by the committee to address the issue.', '["The committee had prepared a detailed plan to address the issue.", "The committee was preparing a detailed plan to address the issue.", "The committee prepared a detailed plan to address the issue.", "The committee has prepared a detailed plan to address the issue."]'::jsonb, 3, 'The correct option is (d). 
 The given sentence is in passive voice: “A detailed plan has been prepared by the committee...” The verb form “has been prepared” indicates present
 perfect passive. While converting passive to active, we must keep the same tense (present perfect) and make the agent (“the committee”) the subject.
 Structure: 
 Passive (Present Perfect): Object + has/have been + V3 + by + Subject 
 Active (Present Perfect): Subject + has/have + V3 + Object 
 Step-by-step conversion: 
 Agent in passive = “the committee” → becomes subject in active. 
 Passive verb = “has been prepared” → active becomes “has prepared.” 
 Object in passive subject position = “a detailed plan” → becomes object in active. 
 Remaining purpose phrase “to address the issue” stays unchanged. 
 Therefore, the correct active voice sentence is: “The committee has prepared a detailed plan to address the issue.”
 Why other options are incorrect: 
 (A) “had prepared” changes tense to past perfect, which is not equivalent. 
 (B) “was preparing” changes aspect to past continuous, not equivalent. 
 (C) “prepared” changes tense to simple past, not equivalent. 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitute for: “Something that cannot be read or understood because the writing is unclear.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Choose the correct one-word substitute for: “Something that cannot be read or understood because the writing is unclear.”', '["Illegible", "Decipherable", "Inaudible", "Imperceptible"]'::jsonb, 0, 'The correct option is (a). 
 The one-word substitute for “something that cannot be read or understood because the writing is unclear” is Illegible. It refers specifically to writing
 or print that is not clear enough to be read. (Hindi meaning: अपठनीय/जो पढ़ा न जा सके ). 
 Explanation: 
 If handwriting is messy or unclear, the text becomes illegible. 
 The word directly matches the idea of “cannot be read or understood due to unclear writing.” 
 Example: The doctor’s prescription was so illegible that the pharmacist asked for clarification. 
 Meanings of the other options: 
 B: Decipherable – capable of being understood or read (Hindi: समझने योग्य/पढ़ने योग्य). 
 C: Inaudible – cannot be heard (Hindi: अश्रव्य/जो सुनाई न दे). 
 D: Imperceptible – too slight to be noticed or seen (Hindi: अप्रत्यक्ष/जो महसूस न हो). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: LOQUACIOUS') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: LOQUACIOUS', '["Talkative", "Reticent", "Mute", "Hear"]'::jsonb, 0, 'The correct option is (a). 
 The word LOQUACIOUS means very talkative; someone who speaks a lot, often more than necessary. It is commonly used for people who are fluent
 and continuously speaking. (Hindi meaning: बातूनी/अिधक बोलने वाला). 
 Example (given word): The loquacious guest dominated the entire conversation at the dinner table. 
 The synonym that matches this meaning is Talkative, which means inclined to talk a lot; fond of conversation. (Hindi meaning: बातूनी).
 Example (correct synonym): She is talkative and easily makes friends in a new place. 
 Synonyms: garrulous, chatty, verbose, communicative. 
 Antonyms: reticent, taciturn, silent, reserved. 
 Meanings of the other options: 
 B: Reticent – not revealing one’s thoughts; quiet and reserved (Hindi: संकोची/कम बोलने वाला). 
 C: Mute – unable to speak; silent (Hindi: गूंगा/मौन). 
 D: Hear – perceive sound; listen (Hindi: सुनना). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 The discrepancy between predicted and observed results (1)/ raised questions not only about the methodology (2)/ but also about the premises
 that (3)/ underlied the entire proposal. (4)/') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 The discrepancy between predicted and observed results (1)/ raised questions not only about the methodology (2)/ but also about the premises
 that (3)/ underlied the entire proposal. (4)/', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 3, 'The correct option is (d). 
 Option (4) contains an error because the verb form underlied is incorrect. The correct past form (and past participle) of underlie is underlay (past)
 and underlain (past participle). In this sentence, we need the simple past because the clause is describing what supported the proposal in the past:
 “premises that underlay the entire proposal.” 
 Correct sentence: The discrepancy between predicted and observed results raised questions not only about the methodology but also about the
 premises that underlay the entire proposal. 
 Grammatical rule used: 
 Irregular verb forms must be used correctly. 
 underlie is irregular: underlie (V1) → underlay (V2) → underlain (V3). 
 “Underlied” is a non-standard, incorrect form in formal English. 
 Example: The assumptions that underlay the research were later challenged. 
 Information booster: Many verbs ending with “-lie” are irregular and often confused (e.g., lie–lay–lain; underlie–underlay–underlain). Always verify
 the correct V2 and V3 forms in exam questions. 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: Pungent') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: Pungent', '["Insipid", "Spicy", "Sharp", "Tangy"]'::jsonb, 0, 'The correct option is (a). 
 The word Pungent means having a strong, sharp smell or taste; it can also mean biting or caustic in expression. (Hindi meaning: तीखा/झनझनाता/तेज़
 गंध वाला). 
 Example (given word): The pungent smell of garlic filled the kitchen. 
 The antonym must express the opposite idea: bland, lacking strong taste or interest. Insipid means dull in taste; lacking flavor, excitement, or interest.
 (Hindi meaning: फीका/बेस्वाद). 
 Example (correct antonym): The soup was insipid and needed more seasoning. 
 Synonyms (for pungent): sharp, strong, acrid, biting. 
 Antonyms (for pungent): bland, insipid, mild, tasteless. 
 Meanings of the other options: 
 B: Spicy – containing strong spices; hot in taste (Hindi: मसालेदार/तीखा). 
 C: Sharp – having an edge or a strong piercing quality (Hindi: तीक्ष्ण/धारदार). 
 D: Tangy – having a sharp, slightly sour taste (Hindi: खा-तीखा). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 He explained the concept so ___ that even complex arguments appeared easy to grasp.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 He explained the concept so ___ that even complex arguments appeared easy to grasp.', '["clear", "clearly", "clarity", "clearness"]'::jsonb, 1, 'The correct option is (b). 
 The blank requires a word that modifies the verb “explained.” Words that modify verbs are typically adverbs. Here, we need an adverb form to
 describe how he explained the concept. Therefore, clearly (adverb) is correct. (Hindi meaning: स्पष्ट रूप से).
 Step-by-step reasoning: 
 Verb in the sentence: “explained.” 
 To describe the manner of an action (how he explained), we use an adverb. 
 “clearly” is the adverb form of “clear” and fits the structure “so clearly that...” which expresses cause-result.
 Example: The teacher explained the rules clearly, so the students made fewer mistakes. 
 Why other options are incorrect: 
 (A) clear is an adjective (Hindi: स्पष्ट); adjectives generally describe nouns, not verbs, so it is grammatically unsuitable here.
 (C) clarity is a noun (Hindi: स्पष्टता), not used to modify “explained.” 
 (D) clearness is a noun (Hindi: स्पष्टता), again not suitable for modifying a verb. 
 Information booster: In “so + adverb + that,” the adverb describes the verb and “that” introduces the result clause (e.g., so quickly that, so calmly
 that, so clearly that). 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: 
 Sell ice to an Eskimo') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: 
 Sell ice to an Eskimo', '["Offer something to someone who already has plenty of it", "Ask guidance from specialists", "Criticise without any reason", "Wander without a plan"]'::jsonb, 0, 'The correct option is (a). 
 The idiom “Sell ice to an Eskimo” refers to trying to sell something to a person who already has an abundance of it or does not need it, which
 highlights an unnecessary or absurd sales attempt. (Hindi idiom meaning: िजसके पास पहले से बहुत है, उसे वही चीज़ बेचना).
 Explanation: 
 Eskimos (Inuit people) are associated with extremely cold regions where ice is naturally abundant.
 Selling ice there would be pointless because the buyer already has plenty of ice. 
 Hence, the meaning matches option (A): offering something to someone who already has plenty of it.
 Example: Trying to sell umbrellas during a drought is like selling ice to an Eskimo. 
 Other related idioms and meanings: 
 Carry coals to Newcastle – to take something to a place where it is already plentiful. 
 Preach to the choir – to give advice or information to people who already agree or know it. 
 Teach fish to swim – to try to teach someone something they already know well. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The restorer traced a cartouche framing the monarch’s inscription.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the sentence containing the homonym of the highlighted word: 
 The restorer traced a cartouche framing the monarch’s inscription.', '["The museum displayed an ancient cartouche enclosing a ruler\u2019s name in hieroglyphs.", "The historian explained how a cartouche protected royal names on temple walls.", "The excavation revealed a broken cartouche beside the burial chamber.", "The designer added a cartouche of scrollwork to surround the portrait on the arch."]'::jsonb, 3, 'The correct option is (d). 
 In the question sentence, cartouche refers to an ornamental frame surrounding an inscription or design, commonly used in art/architecture and, in
 another sense, in Egyptian hieroglyphs as an oval enclosure for royal names. The question asks for the sentence containing the homonym of the
 highlighted word, i.e., the same-sounding/same-spelled word used with a different meaning/context. 
 Step-by-step reasoning: 
 Options (A), (B), and (C) use cartouche in the Egyptian-hieroglyph sense (enclosing a ruler’s name).
 Option (D) uses cartouche in the decorative design sense: an ornamental scrollwork frame around a portrait.
 This represents the alternative meaning of the same word, satisfying the idea of “homonym” usage in exam context (same word, different
 sense). 
 Why option (D) is best: 
 It clearly shifts the meaning from “hieroglyphic royal-name enclosure” to “ornamental decorative frame.”
 Thus it demonstrates the same term used in a distinct meaning. 
 Information booster: In many objective exams, “homonym” questions sometimes test the same spelling/word used in different senses (polysemy) in
 a practical way. Here, the word cartouche is being tested across its historical (Egyptian) and decorative (art/architecture) meanings.
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option for the Direct Speech conversion of the sentence below. 
 He remarked that, if market liquidity had disappeared completely, the exchange would have halted trading.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option for the Direct Speech conversion of the sentence below. 
 He remarked that, if market liquidity had disappeared completely, the exchange would have halted trading.', '["He said, \u201cIf market liquidity disappears completely, the exchange halts trading.\u201d", "He said, \u201cIf market liquidity had disappeared completely, the exchange would have halted trading.\u201d", "He said, \u201cThe exchange will halt trading if market liquidity had disappeared completely.\u201d", "He said, \u201cIf the exchange halted trading, it was because market liquidity disappeared completely.\u201d"]'::jsonb, 1, 'The correct option is (b). 
 The given sentence is in indirect speech and contains a conditional structure with past perfect in the “if-clause” and “would have + V3” in the result
 clause: “if market liquidity had disappeared..., the exchange would have halted...”. To convert to direct speech, we place the speaker’s exact words in
 quotation marks and keep the same tense structure as reported, because the original statement was about an unreal past condition (third
 conditional). 
 Rules applied (Indirect to Direct): 
 Remove the reporting conjunction “that” and place the reported clause inside quotation marks. 
 Keep the conditional form consistent: If + past perfect, would have + V3. 
 Change the reporting verb form to a suitable direct reporting verb like “said,” and use proper punctuation (comma before quotes).
 Why option (B) is correct: 
 It exactly preserves the tense and meaning: “If market liquidity had disappeared completely, the exchange would have halted trading.”
 This reflects a hypothetical past situation and its hypothetical past result. 
 Why other options are incorrect: 
 (A) changes the conditional to present simple (“disappears/halts”), altering meaning and time reference.
 (C) mixes “will” with “had disappeared,” creating tense inconsistency and wrong meaning. 
 (D) changes the structure and meaning; it no longer matches the third conditional form. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitute for: “A vast, profound depth that appears endless.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct one-word substitute for: “A vast, profound depth that appears endless.”', '["Crevasse", "Chasm", "Abyss", "Ravine"]'::jsonb, 2, 'The correct option is (c). 
 The one-word substitute for “a vast, profound depth that Capoppeyarirgsh etn ©dl e2s0s2”6 is A Adbdyas2s4. 7It means an extremely deep or seemingly bottomless space,
 often used literally for deep ocean trenches and figuratively for something immeasurable or unfathomable. (Hindi meaning: अथाह गहराई/खाई).
 Explanation: 
 The phrase “vast” and “appears endless” points to a depth that seems bottomless. 
 Abyss directly conveys the sense of an immeasurably deep gulf. 
 Example: The diver looked into the abyss below and felt a sudden fear of the unknown depths. 
 Meanings of the other options: 
 A: Crevasse – a deep crack in ice or a glacier (Hindi: िहम दरार). 
 B: Chasm – a deep cleft or gap, often between rocks or in the ground (Hindi: दरार/गहरी खाई), but not as strongly “bottomless/endless” as
 abyss. 
 D: Ravine – a narrow valley with steep sides (Hindi: घाटी/खड्ड). 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which is the correct spelling of a word meaning “independence in decision-making”?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Which is the correct spelling of a word meaning “independence in decision-making”?', '["Sovereignty", "Soverignty", "Soveriegnty", "Soverignity"]'::jsonb, 0, 'The correct option is (a). 
 Option (A) is the correctly spelt word: Sovereignty. It means supreme authority or independence in decision-making, especially the power of a state
 to govern itself without external control. (Hindi meaning: संप्रभुता/स्वतंत्र िनणय-क्षमता). 
 Example: The nation defended its sovereignty by maintaining independent foreign policies. 
 Meanings of all the given options: 
 A: Sovereignty – supreme power/independent authority (Hindi: संप्रभुता). 
 B: Soverignty – incorrect spelling; intended word is “sovereignty.” 
 C: Soveriegnty – incorrect spelling; letters are misplaced. 
 D: Soverignity – incorrect spelling; missing “e” after “v” in the correct form. 
 Parts of speech note: “Sovereignty” is a noun, used to denote the state or condition of being sovereign.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: 
 Follow the rules to the letter') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: 
 Follow the rules to the letter', '["Walk behind someone physically", "Enlist in the armed forces", "Obey instructions exactly and strictly", "Disagree with the majority view"]'::jsonb, 2, 'The correct option is (c). 
 The idiom “Follow the rules to the letter” means to obey instructions exactly, strictly, and without making any personal changes or interpretations. It
 emphasizes literal and precise compliance. (Hindi idiom meaning: िनयमो ंका अक्षरशः पालन करना). 
 Explanation: 
 “To the letter” means “exactly as written,” similar to following each word of a written instruction.
 Hence, it refers to strict obedience and accurate adChoepreynricgeh tto © ru 2le0s2.6 Adda247 
 Example: The accountant followed the rules to the letter while preparing the audit report. 
 Other related idioms and meanings: 
 By the book – according to the rules; strictly following procedures. 
 Dot the i’s and cross the t’s – pay attention to small details; be precise. 
 Stick to the rules – follow rules without deviation. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 She said, “I am watching a movie.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 She said, “I am watching a movie.”', '["She said she is watching a movie.", "She said that she was watching a movie.", "She said that she had watched a movie.", "She said she watched a movie."]'::jsonb, 1, 'The correct option is (b). 
 The given sentence is in direct speech: “She said, ‘I am watching a movie.’” The reporting verb is in the past (“said”), so while converting to indirect
 speech, the present continuous tense “am watching” generally shifts back to past continuous “was watching.” Also, the pronoun “I” changes to “she”
 because the speaker is “She.” 
 Rules applied (Direct to Indirect): 
 Remove quotation marks and use a conjunction like “that” (often optional but preferred in formal writing).
 Change pronouns according to the subject: “I” → “she.” 
 Apply backshift of tense when the reporting verb is past: Present Continuous → Past Continuous. 
 Maintain the meaning and time reference correctly. 
 Step-by-step conversion: 
 Direct: She said, “I am watching a movie.” 
 Pronoun change: “I” → “she.” 
 Tense change: “am watching” → “was watching.” 
 Indirect: She said that she was watching a movie. 
 Why other options are incorrect: 
 (A) keeps present continuous “is watching” despite past reporting verb; not standard in tense backshift.
 (C) changes meaning to past perfect (“had watched”), implying the action was completed earlier, which is different.
 (D) changes to simple past “watched,” losing the continuous/ongoing sense. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a meaningful passage: 
 1. Wind energy is considered a highly useful renewable resource. 
 2. It produces electricity without releasing large amounts of pollution. 
 3. Turbines convert wind force into electrical power. 
 4. However, inconsistent wind patterns remain a major limitation.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a meaningful passage: 
 1. Wind energy is considered a highly useful renewable resource. 
 2. It produces electricity without releasing large amounts of pollution. 
 3. Turbines convert wind force into electrical power. 
 4. However, inconsistent wind patterns remain a major limitation.', '["2-1-4-3", "1-2-4-3", "3-2-4-1", "4-1-2-3"]'::jsonb, 1, 'The correct option is (b). 
 To form a meaningful passage, we must arrange the sentences in a logical flow: introduction of the topic, benefit, limitation, and then supporting
 detail can follow depending on coherence. Sentence (1) introduces the subject “Wind energy” as a useful renewable resource. Sentence (2) naturally
 follows by explaining a key advantage of wind energy (low pollution). Sentence (4) begins with “However,” which signals contrast and must come
 after the positive points, so it fits after (1) and (2). Sentence (3) provides a technical explanation of how wind energy is converted into electricity and
 can logically follow as an elaboration after mentioning benefits and limitations, completing the idea.
 Correct sequence: 1-2-4-3 
 Explanation of the sequence: 
 1 starts the passage by introducing the main topic (wind energy). 
 2 supports (1) by giving a major benefit (electricity without heavy pollution). 
 4 uses the connector “However,” so it must follow the positive description and introduces the limitation (inconsistent wind).
 3 adds an explanatory detail about the mechanism (turbines converting wind force into power), which completes the informational flow.
 How to identify the order (parts of speech/connectors): 
 Look for contrast markers like “However,” which cannot begin the passage logically without a prior statement.
 Start with a general statement (topic sentence), then add supporting points and explanations. 
 Ensure pronoun reference: “It” in sentence (2) must refer back to “Wind energy” in sentence (1).
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correctly spelled term for the body’s 24-hour biological rhythm.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correctly spelled term for the body’s 24-hour biological rhythm.', '["Circedian", "Circadian", "Circadiann", "Circadain"]'::jsonb, 1, 'The correct option is (b). 
 Option (B) is the correctly spelt term: Circadian. It relates to the body’s natural 24-hour biological rhythm, such as the sleep-wake cycle regulated by
 internal biological clocks. (Hindi meaning: दैिनक जैिवक चक्र/24 घंटे की शरीर-घड़ी). 
 Example: Exposure to morning sunlight helps regulate the circadian rhythm and improves sleep quality.
 Meanings of all the given options: 
 A: Circedian – incorrect spelling; intended word is “circadian.” 
 B: Circadian – relating to a 24-hour biological cycle (Hindi: दैिनक जैिवक). 
 C: Circadiann – incorrect spelling due to unnecessary double “n.” 
 D: Circadain – incorrect spelling; letters are misplaced. 
 Parts of speech note: “Circadian” is generally used as an adjective (e.g., circadian rhythm, circadian cycle).
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He explained for me the procedure.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He explained for me the procedure.', '["explained me", "explained to me", "said me", "has explained to me"]'::jsonb, 1, 'The correct option is (b). 
 The highlighted part “explained for me” is grammatically incorrect because the verb explain typically takes an indirect object with the preposition to
 when we mention the person who receives the explanation. Therefore, the correct expression is explained to me.
 Explanation (grammatical): 
 With verbs like explain, we use the structure: explain something to someone. 
 “For me” generally indicates doing something on someone’s behalf, not giving information to someone.
 Hence, “He explained to me the procedure” is correct and formal. 
 Grammatical rule used: 
 Verb pattern: explain + object + to + person 
 Example: The trainer explained the safety rules to the new employees. 
 Information booster: Some verbs do not take a double-object structure directly without “to/for” (e.g., explain, describe, suggest). We say “explain to
 me,” not “explain me,” and “describe to me,” not “describe me.” 
 Why other options are incorrect: 
 (A) “explained me” is incorrect; “explain” does not usually take a person as a direct object in this meaning.
 (C) “said me” is incorrect; the correct structure is “said to me” or “told me.” 
 (D) changes tense to present perfect without necessity; the original context is simple past. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: Unremitting') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: Unremitting', '["Constant", "Unceasing", "Sporadic", "Perpetual"]'::jsonb, 2, 'The correct option is (c). 
 The word Unremitting means continuing without stopping; persistent and never relaxing in intensity. (Hindi meaning: अिवराम/िनरंतर).
 Example (given word): The region faced unremitting rainfall for several days, causing floods. 
 The antonym should convey the opposite meaning: occurring at intervals, not continuous. Sporadic means happening occasionally or irregularly; not
 consistent. (Hindi meaning: िछटपुट/कभी-कभी होने वाला). 
 Example (correct antonym): Sporadic showers were expected, so the event was not cancelled. 
 Synonyms (for unremitting): relentless, constant, incessant, persistent. 
 Antonyms (for unremitting): sporadic, intermittent, occasional, irregular. 
 Meanings of the other options: 
 A: Constant – continuous; unchanging (Hindi: िनरंतर). 
 B: Unceasing – not stopping; continuous (Hindi: अिवराम). 
 D: Perpetual – never ending; continuous (Hindi: अनंत/सदैव). 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Each of the employees have submitted the form.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Each of the employees have submitted the form.', '["has submitted the form", "have submit the form", "were submitting the form", "has submit the form"]'::jsonb, 0, 'The correct option is (a). 
 The highlighted part “have submitted the form” is incorrect because the subject “Each of the employees” is treated as singular in standard English.
 The word “each” refers to every individual one separately, so it takes a singular verb. Therefore, the correct verb phrase is has submitted (present
 perfect singular). 
 Explanation (grammatical): 
 Subject: “Each” is singular, even if it is followed by a plural noun (“employees”). 
 In present perfect tense, singular subjects take has and plural subjects take have. 
 Hence, “Each of the employees has submitted the form” is correct. 
 Grammatical rule used: 
 When each/every/either/neither is used as the subject, the verb is singular. 
 Example: Each of the students has completed the assignment. 
 Information booster: Words like “each,” “every,” “either,” and “neither” are singular determiners/pronouns and generally require singular verbs, even
 when the phrase after “of” is plural. 
 Why other options are incorrect: 
 (B) is incorrect because “have submit” is wrong; the past participle “submitted” is required, and subject agreement is also wrong.
 (C) changes tense to past continuous, which does not match the intended completed action. 
 (D) is incorrect because “has submit” is grammatically wrong; it must be “has submitted.” 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A shopkeeper buys 5 pens at ₹12 each and 3 pencils at ₹8 each. What is the total cost?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'A shopkeeper buys 5 pens at ₹12 each and 3 pencils at ₹8 each. What is the total cost?', '["\u20b984", "\u20b988", "\u20b990", "\u20b996"]'::jsonb, 0, 'Given: 
 A shopkeeper buys 5 pens at ₹12 each and 3 pencils at ₹8 each. 
 Solution: 
 Cost of 5 pens = 5 × ₹12 = ₹60 
 Cost of 3 pencils = 3 × ₹8 = ₹24 
 Total cost = ₹60 + ₹24 = ₹84 
 So, ₹84 is the total cost. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rani said, “The man in the photo is my mother’s brother.” How is the man related to Rani?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Rani said, “The man in the photo is my mother’s brother.” How is the man related to Rani?', '["Uncle", "Father", "Cousin", "Grandfather"]'::jsonb, 0, 'Given: 
 Rani said, “The man in the photo is my mother’s brother.” 
 From the given information blood relation diagram will be. 
 So, the man is the uncle of Rani. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If # = +, @ = ×, % = -, then find the value of: (6 @ 3) % 4 # 5?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If # = +, @ = ×, % = -, then find the value of: (6 @ 3) % 4 # 5?', '["17", "18", "19", "20"]'::jsonb, 2, 'Given: (6 @ 3) % 4 # 5? 
 Given Symbol#@% 
 New Sign +× - 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 New equation: (6 × 3) - 4 + 5 = ? 
 18 - 4 + 5 = ? 
 23 - 4 = ? 
 ? = 19 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What will come at the place of question mark (?) 
 1, 2, 6, 21, 88, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What will come at the place of question mark (?) 
 1, 2, 6, 21, 88, ?', '["440", "441", "442", "445"]'::jsonb, 3, 'Given: 1, 2, 6, 21, 88, ? 
 Logic: Numbers are multiply by natural number and add natural number from 1. 
 1 × 1 + 1 = 2 
 2 × 2 + 2 = 6 
 6 × 3 + 3 = 21 
 21 × 4 + 4 = 88 
 88 × 5 + 5 = 445 
 So, the missing term is 445. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Identify the assumptions that must hold true. 
 Statement: 
 Online education has expanded access to learning worldwide. 
 Assumptions: 
 I. Internet access is widely available. 
 II. Learners are willing to adapt to digital platforms.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Identify the assumptions that must hold true. 
 Statement: 
 Online education has expanded access to learning worldwide. 
 Assumptions: 
 I. Internet access is widely available. 
 II. Learners are willing to adapt to digital platforms.', '["Only I", "Only II", "Both I and II", "Neither I nor II"]'::jsonb, 2, 'Statement: 
 Online education has expanded access to learning worldwide. 
 Assumptions: 
 I. Internet access is widely available. 
 Without internet availability, online education cannot reach learners globally. 
 II. Learners are willing to adapt to digital platforms. 
 Even if internet access exists, expansion is not possible unless learners are ready to use online modes of learning.
 So, both I and II are implicit. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster that can replace (?) 
 HLPT, HOUA, HRZH, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Select the letter-cluster that can replace (?) 
 HLPT, HOUA, HRZH, ?', '["HUEO", "HUFO", "HVEO", "HUEP"]'::jsonb, 0, 'Given: HLPT, HOUA, HRZH, ? 
 Logic: 1st letter same, 2nd letter + 3, 3rd letter + 5 and 4th letter + 7 place. 
 For, 1st letter 
 H is same. 
 For, 2nd letter 
 L + 3 = O, O + 3 = R, R + 3 = U 
 For, 3rd letter 
 P + 5 = U, U + 5 = Z, Z + 5 = E 
 For, 4th letter 
 T + 7 = A, A + 7 = H, H + 7 = O 
 So, the missing term is HUEO. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which term is wrong in the series? 
 3, 6, 13, 18, 27, 38') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which term is wrong in the series? 
 3, 6, 13, 18, 27, 38', '["6", "13", "27", "38"]'::jsonb, 1, 'Given: 3, 6, 13, 18, 27, 38 
 Logic: Numbers are increasing consecutive odd numbers from 3. 
 3 + 3 = 6 
 6 + 5 = 11 = 13 
 11 + 7 = 18 
 18 + 9 = 27 
 27 + 11 = 38 
 So, the missing term is 13. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 6 # 3 = 18 and 8 # 4 = 32, then 10 # 5 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 6 # 3 = 18 and 8 # 4 = 32, then 10 # 5 = ?', '["40", "45", "50", "55"]'::jsonb, 2, 'Given: If 6 # 3 = 18 and 8 # 4 = 32 
 Logic: 1st number × 2nd number = 3rd number 
 For, 6 # 3 = 18 
 6 × 3 = 18 
 For, 8 # 4 = 32 
 8 × 4 = 32 
 Similarly, 
 10 # 5 = ? 
 10 × 5 = 50 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'How many meaningful four-letter English words can be formed using the first, second, third and fourth letters of the word “PLANT”, using each
 letter once?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'How many meaningful four-letter English words can be formed using the first, second, third and fourth letters of the word “PLANT”, using each
 letter once?', '["One", "Two", "Three", "Four"]'::jsonb, 0, 'Given: PLANT 
 Letters given (first four of PLANT): P, L, A, N 
 All possible meaningful 4-letter English words using each letter once: PLAN (meaningful) 
 No other meaningful English word can be formed from these four letters. 
 So, One words can be formed using the first, second, third and fourth letters of the word. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘×’ means ‘-’, ‘-’ means ‘+’, ‘+’ means ‘÷’ and ‘÷’ means ‘×’, which of the following is correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘×’ means ‘-’, ‘-’ means ‘+’, ‘+’ means ‘÷’ and ‘÷’ means ‘×’, which of the following is correct?', '["12 \u00d7 4 - 2 = 10", "15 - 3 + 6 = 18", "10 + 5 \u00f7 3 = 4", "8 \u00f7 4 \u00d7 2 = 6"]'::jsonb, 0, 'Given: 
 Given Sign×-+÷ 
 New Sign -+÷× 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 Now, we check each options. 
 Option (a): 12 × 4 - 2 = 10 
 New equation: 12 - 4 + 2 = 10 
 14 - 4 = 10 
 10 = 10 
 Option (b): 15 - 3 + 6 = 18 
 New equation: 15 + 3 ÷ 6 = 18 
 18 ÷ 6 = 18 
 3 = 18 
 Option (c): 10 + 5 ÷ 3 = 4 
 New equation: 10 ÷ 5 × 3 = 4 
 2 × 3 = 4 
 6 = 4 
 Option (d): 8 ÷ 4 × 2 = 6 
 New equation: 8 × 4 - 2 = 6 
 32 - 2 = 6 
 30 = 6 
 So, 12 × 4 - 2 = 10 is correct. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In the following question, a pair of letters is given with its product of alphabetical positions. Identify the correct product. CD : 12 :: EF : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In the following question, a pair of letters is given with its product of alphabetical positions. Identify the correct product. CD : 12 :: EF : ?', '["30", "36", "42", "48"]'::jsonb, 0, 'Given: CD : 12 :: EF : ? 
 Logic: Place value of 1st letter × 2nd number letter = Number 
 For, CD : 12 
 3 × 4 = 12 
 Similarly, 
 EF : ? 
 5 × 6 = 30 
 So, EF : 30 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If “APPLE” is coded as “CRRNG”, how is “GRAPE” written?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If “APPLE” is coded as “CRRNG”, how is “GRAPE” written?', '["ISCRG", "ITCRG", "ITCSG", "HSBRF"]'::jsonb, 1, 'Given: 
 If “APPLE” is coded as “CRRNG”. 
 Logic: Letters are increasing + 2 place. 
 For, APPLE - CRRNG 
 A + 2 = C, P + 2 = R, R + 2 = R, L + 2 = N, E + 2 = G 
 Similarly, 
 GRAPE - ? 
 G + 2 = I, R + 2 = T, A + 2 = C, P + 2 = R, E + 2 = G 
 So, GRAPE is coded as ITCRG. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘+’ means ‘×’, ‘-’ means ‘÷’, ‘×’ means ‘+’ and ‘÷’ means ‘-’, find the value of: 16 + 4 - 2 × 3') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘+’ means ‘×’, ‘-’ means ‘÷’, ‘×’ means ‘+’ and ‘÷’ means ‘-’, find the value of: 16 + 4 - 2 × 3', '["25", "30", "40", "35"]'::jsonb, 3, 'Given: 16 + 4 - 2 × 3? 
 Given Sign+-×÷ 
 New Sign×÷+- 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 New equation: 16 × 4 ÷ 2 + 3 = ? 
 16 × 2 + 3 = ? 
 32 + 3 = ? 
 ? = 35 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘+’ means ‘÷’, ‘-’ means ‘×’, ‘×’ means ‘+’ and ‘÷’ means ‘-’, then find the value of: 8 + 4 - 2 × 3 ÷ 1?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘+’ means ‘÷’, ‘-’ means ‘×’, ‘×’ means ‘+’ and ‘÷’ means ‘-’, then find the value of: 8 + 4 - 2 × 3 ÷ 1?', '["5", "6", "7", "8"]'::jsonb, 1, 'Given: 8 + 4 - 2 × 3 ÷ 1? 
 Given Sign+-×÷ 
 New Sign÷×+- 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 New equation: 8 ÷ 4 × 2 + 3 - 1 = ? 
 2 × 2 + 3 - 1 = ? 
 4 + 3 - 1 = ? 
 7 - 1 = ? 
 ? = 6 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If FLOWER is written as GMPXFS, how is GARDEN written in the same code?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If FLOWER is written as GMPXFS, how is GARDEN written in the same code?', '["HBSEFO", "HBTGFO", "HBSDFO", "HCTEFO"]'::jsonb, 0, 'Given: 
 If FLOWER is written as GMPXFS. 
 Logic: Letters are increasing + 1 place. 
 For, FLOWER - GMPXFS 
 F + 1 = G, L + 1 = M, O + 1 = P, W + 1 = X, E + 1 = F, R + 1 = S 
 Similarly, 
 GARDEN - ? 
 G + 1 = H, A + 1 = B, R + 1 = S, D + 1 = E, E + 1 = F, N + 1 = O 
 So, GARDEN is written as HBSEFO. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster that can replace (?) 
 GEA, LIH, QMO, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Select the letter-cluster that can replace (?) 
 GEA, LIH, QMO, ?', '["QVV", "VQU", "UQV", "VQV"]'::jsonb, 3, 'Given: GEA, LIH, QMO, ? 
 Logic: 1st letter + 5, 2nd letter + 4 and 3rd letter + 7 place. 
 For, 1st letter 
 G + 5 = L, L + 5 = Q, Q + 5 = V 
 For, 2nd letter 
 E + 4 = I, I + 4 = M, M + 4 = Q 
 For, 3rd letter 
 A + 7 = H, H + 7 = O, O + 7 = V 
 So, the missing term is VQV. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Read the statement and identify the conclusion. 
 Statement: 
 The company doubled its profits this year. 
 Conclusions: 
 I. The company performed better than last year. 
 II. Profits were lower in previous years.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Read the statement and identify the conclusion. 
 Statement: 
 The company doubled its profits this year. 
 Conclusions: 
 I. The company performed better than last year. 
 II. Profits were lower in previous years.', '["Only I follows", "Only II follows", "Both follow", "Neither follows"]'::jsonb, 0, 'Statement: 
 The company doubled its profits this year. 
 Conclusions: 
 I. The company performed better than last year. 
 If profits have doubled, performance is clearly better compared to the previous year. 
 This conclusion definitely follows. 
 II. Profits were lower in previous years. 
 The statement compares only this year with last year, not with all previous years. 
 This conclusion does not necessarily follow. 
 So, Only I follows. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A is the brother of B. C is the father of') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'A is the brother of B. C is the father of', '["D is the son of C. How is D related to B? \n A. Cousin", "Brother", "Uncle", "Nephew"]'::jsonb, 1, 'Given: 
 A is the brother of B. 
 C is the father of A. 
 D is the son of C. 
 From the given information blood relation diagram will be. 
 So, D is the brother of B. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘#’ means addition, ‘@’ means subtraction, ‘$’ means multiplication and ‘%’ means division, then find the value of: 5 # 3 $ 2 @ 4 % 2?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘#’ means addition, ‘@’ means subtraction, ‘$’ means multiplication and ‘%’ means division, then find the value of: 5 # 3 $ 2 @ 4 % 2?', '["6", "7", "8", "9"]'::jsonb, 3, 'Given: 5 # 3 $ 2 @ 4 % 2? 
 Given Symbol#@$% 
 New Sign +-×÷ 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 New equation: 5 + 3 × 2 - 4 ÷ 2 = ? 
 5 + 3 × 2 - 2 = ? 
 5 + 6 - 2 = ? 
 11 - 2 = ? 
 ? = 9 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If a geometric progression starts at 4 and the common ratio is 2, what is the 4th term?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If a geometric progression starts at 4 and the common ratio is 2, what is the 4th term?', '["16", "24", "32", "64"]'::jsonb, 2, 'Given: 
 First term (a = 4) 
 Common ratio (r = 2) 
 A geometric progression (GP) has the form: 
 a, ar, ar2, ar 3 ,.... 
 The 4th term is: 
 ar3 = 4 × 23 = 4 × 8 = 32 
 So, 32 is the 4th term. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statements: 
 1. No cats are dogs. 
 2. Some dogs are animals. 
 Conclusions: 
 I. Some animals are not cats. 
 II. No dog is a cat.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statements: 
 1. No cats are dogs. 
 2. Some dogs are animals. 
 Conclusions: 
 I. Some animals are not cats. 
 II. No dog is a cat.', '["Only I follows", "Only II follows", "Both follow", "Neither follows"]'::jsonb, 2, 'Statements: 
 1. No cats are dogs. 
 2. Some dogs are animals. 
 From the given statements possible diagram will be. 
 Conclusions: 
 I. Some animals are not cats. (True, no cats are dogs and some dogs are animals, so that means some animals are not cats).
 II. No dog is a cat. (True, no cats are dogs, so that means no dog is a cat). 
 So, Both follows. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Arrange the following Mughal rulers chronologically from earliest to latest: 1. Jahangir 2. Babur 3. Shah Jahan 4. Humayun') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Arrange the following Mughal rulers chronologically from earliest to latest: 1. Jahangir 2. Babur 3. Shah Jahan 4. Humayun', '["2-4-1-3", "4-2-1-3", "2-1-4-3", "1-2-4-3"]'::jsonb, 0, 'The correct answer is (A) 2-4-1-3 
 Explanation: 
 • Babur (2): Founded the Mughal Empire in 1526 after the First Battle of Panipat. (Reigned 1526–1530).
 • Humayun (4): The son of Babur. His reign was interrupted by Sher Shah Suri. (Reigned 1530–1540 and 1555–1556).
 • Akbar: (Not in list) The son of Humayun, who expanded the empire significantly. 
 • Jahangir (1): The son of Akbar. (Reigned 1605–1627). 
 • Shah Jahan (3): The son of Jahangir, famous for building the Taj Mahal. (Reigned 1628–1658). 
 Information Booster: 
 • Mnemonic: A common way to remember the Great Mughals is ''B-H-A-J-S-O'' (Babur, Humayun, Akbar, Jahangir, Shah Jahan, Aurangzeb).
 • Aurangzeb: He was the last of the powerful Mughal rulers (Reigned 1658–1707). 
 • Interregnum: The 15-year period between 1540 and 1555 saw the rule of the Suri Dynasty after Humayun was defeated at the Battle of Kannauj.
 Additional Knowledge: 
 • Baburnama: The autobiography of Babur, written in Chagatai Turkic. 
 • Golden Age: Shah Jahan''s reign is often considered the ''Golden Age'' of Mughal architecture. 
 • Din-i-Ilahi: The syncretic religion/philosophical system introduced by Akbar (who fits between Humayun and Jahangir).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which Constitutional Amendment introduced the Goods and Services Tax (GST)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which Constitutional Amendment introduced the Goods and Services Tax (GST)?', '["101st Amendment", "97th Amendment", "86th Amendment", "44th Amendment"]'::jsonb, 0, 'The correct answer is (A) 101st Amendment 
 Explanation: 
 • The 101st Constitutional Amendment Act, 2016, paved the way for the implementation of the Goods and Services Tax (GST) in India.
 • GST is an indirect tax that replaced many central and state taxes like excise duty, VAT, and service tax.
 • It was launched on the midnight of 1 July 2017. 
 • This amendment inserted Article 246A, which gave both Parliament and State Legislatures the power to make laws with respect to GST.
 Information Booster: 
 • GST Council: Provided for under Article 279A, it is the governing body that decides on tax rates and exemptions, chaired by the Union Finance
 Minister. 
 • Dual GST: India follows a dual GST model (CGST and SGST/UTGST) and an Integrated GST (IGST) for interstate trade.
 • One Nation, One Tax: The primary slogan for GST, aimed at creating a common national market by removing tax barriers between states.
 Additional Knowledge: 
 • 97th Amendment (Option B): Deals with the promotion of Co-operative Societies. 
 • 86th Amendment (Option C): Made education a Fundamental Right (Article 21A) for children aged 6-14.
 • 44th Amendment (Option D): Enacted in 1978 to undo many changes of the 42nd Amendment and strengthen democratic safeguards post-
 Emergency.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In cricket, what does the term ‘maiden over’ mean?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In cricket, what does the term ‘maiden over’ mean?', '["Over with a wicket", "Over with no runs conceded", "Over with six balls bowled fast", "Over ending a spell"]'::jsonb, 1, 'The correct answer is (B) Over with no runs conceded 
 Explanation: 
 • A ''maiden over'' occurs when a bowler bowls all six balls of an over without the batting side scoring any runs (runs from wides or no-balls would
 invalidate the maiden). 
 • It is a sign of disciplined bowling and significant pressure on the batsman. 
 • If a bowler takes a wicket in a maiden over, it is called a ''wicket maiden''. 
 • Leg-byes and byes do not count against the bowler''s figures, so an over can still be a maiden if such extras occur.
 Information Booster: 
 • Economy Rate: Maiden overs are the most effective way for a bowler to keep their economy rate low. 
 • Records: Bapu Nadkarni holds the record for the most consecutive maiden overs in a Test match (21 maidens, or 131 consecutive dot balls).
 • Dot Ball: Each individual ball in which no run is scored is called a dot ball. 
 Additional Knowledge: 
 • Wicket Over (Option A): While taking a wicket is great, it''s only a ''wicket maiden'' if zero runs are also conceded.
 • Fast Bowling (Option C): The speed of the balls is irrelevant to whether an over is a maiden. 
 • Ending a Spell (Option D): Any over could be the last in a spell, but ''maiden'' specifically refers to the scoring.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'How is urban India aiming to reduce vehicular pollution?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'How is urban India aiming to reduce vehicular pollution?', '["Promoting diesel cars", "Expanding electric mobility", "Removing emission norms", "Encouraging old vehicles"]'::jsonb, 1, 'The correct answer is (B) Expanding electric mobility 
 Explanation: 
 • To combat deteriorating air quality in cities, the Indian government is aggressively promoting Electric Vehicles (EVs) through schemes like FAME
 (Faster Adoption and Manufacturing of Electric Vehicles). 
 • EVs produce zero tailpipe emissions, significantly reducing the concentration of Particulate Matter (PM) and Nitrogen Oxides ($NO_{x}$) in urban
 areas. 
 • Urban centers are also expanding public transport through Metro Rail and electric bus fleets to reduce the number of private internal combustion
 engine (ICE) vehicles on the road. 
 Information Booster: 
 • BS-VI Norms: India skipped BS-V and moved directly to BS-VI emission standards in 2020 to align with global standards.
 • Scrappage Policy: The Vehicle Scrappage Policy aims to phase out old, polluting vehicles (over 15-20 years old) to encourage the purchase of
 newer, cleaner models. 
 • CAFE Norms: Corporate Average Fuel Efficiency norms require manufacturers to improve the average fuel economy of their vehicle fleet.
 Additional Knowledge: 
 • Diesel (Option A): Diesel vehicles are being restricted (e.g., the 10-year ban in Delhi-NCR) due to higher particulate emissions.
 • Emission Norms (Option C): These are being made stricter, not removed. 
 • Old Vehicles (Option D): These are the primary targets for removal from the road under the National Clean Air Programme (NCAP).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): GDP does not fully reflect income distribution. Reason (R): GDP measures total output, not equality.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Assertion (A): GDP does not fully reflect income distribution. Reason (R): GDP measures total output, not equality.', '["Both A and R are true and R explains A", "Both A and R are true but R does not explain A", "A is true but R is false", "A is false but R is true"]'::jsonb, 0, 'The correct answer is (A) Both A and R are true and R explains A 
 Explanation: 
 • GDP (Gross Domestic Product) is the market value of all final goods and services produced within a country in a specific period.
 • Because it is an aggregate measure, it sums up all production but does not show how the resulting income is distributed among the population.
 • For example, a country could have a high GDP growth rate while the majority of that wealth goes to a small percentage of the population, leaving
 others in poverty. 
 • Reason R correctly identifies that GDP''s definition and calculation focus on ''output'' rather than ''distribution'' or ''equity'', thus explaining Assertion A.
 Information Booster: 
 • Gini Coefficient: This is a standard measure used by economists to represent the income or wealth distribution of a nation''s residents.
 • GDP per capita: While slightly better, it is still an average and can be skewed by extreme wealth at the top.
 • Human Development Index (HDI): Provides a broader view of a country''s status by including life expectancy and education along with income.
 Additional Knowledge: 
 • Nominal vs. Real GDP: Nominal GDP is calculated at current prices, whereas Real GDP is adjusted for inflation.
 • Lorenz Curve: A graphical representation of the distribution of income or of wealth.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following best represents the key feature of the Hornbill Festival of Nagaland?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following best represents the key feature of the Hornbill Festival of Nagaland?', '["Exclusive religious rituals inside monasteries", "Display of tribal culture, dance, and traditional sports", "A harvest-only farming fair", "A coastal boat race festival"]'::jsonb, 1, 'The correct answer is (B) Display of tribal culture, dance, and traditional sports 
 Explanation: 
 • The Hornbill Festival is often called the ''Festival of Festivals'' and is organized by the State Government of Nagaland to promote inter-tribal
 interaction. 
 • It takes place annually from December 1st to 10th at Kisama Heritage Village, near Kohima. 
 • The festival showcases the traditional arts, dances, folk songs, and indigenous games of all the major tribes of Nagaland (around 17 tribes).
 • It aims to revive and protect the rich culture of Nagaland and display its extravaganza and traditions.
 Information Booster: 
 • The Bird: The festival is named after the Indian Hornbill, a bird that is deeply respected and featured in the folklore of most of the state''s tribes.
 • Attractions: Major highlights include the Naga chilly eating competition, stone pulling ceremonies, and traditional Naga wrestling.
 • Tourism: It is the largest cultural tourism event in Northeast India, attracting thousands of international and domestic tourists.
 Additional Knowledge: 
 • Monastery Rituals (Option A): This is more characteristic of festivals like Losar or Hemis in Ladakh/Sikkim.
 • Harvest Fair (Option C): While many Naga festivals are harvest-based (like Moatsu or Sekrenyi), Hornbill is a comprehensive cultural showcase.
 • Boat Race (Option D): This refers to events like ''Vallam Kali'' (Snake Boat Race) in Kerala.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): The Green Revolution increased wheat production. 
 Reason (R): High-yield variety seeds and irrigation were introduced.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Assertion (A): The Green Revolution increased wheat production. 
 Reason (R): High-yield variety seeds and irrigation were introduced.', '["Both A and R are true and R explains A", "Both true but R not explanation", "A true R false", "A false R true"]'::jsonb, 0, 'The correct answer is (A) Both A and R are true and R explains A 
 Explanation: 
 • The Green Revolution in India (started in the mid-1960s) led to a massive increase in the production of food grains, especially wheat and rice.
 • This transformation was primarily driven by the ''Package Technology'' which included High-Yielding Variety (HYV) seeds (like the semi-dwarf wheat
 varieties developed by Norman Borlaug). 
 • These seeds required assured irrigation, chemical fertilizers, and pesticides to achieve their full potential.
 • The implementation of these inputs (Reason R) was the direct cause of the surplus production (Assertion A).
 Information Booster: 
 • Father of Green Revolution: M.S. Swaminathan is known as the Father of the Green Revolution in India, while Norman Borlaug is the Father of the
 Green Revolution globally. 
 • Primary States: The benefits were initially concentrated in Punjab, Haryana, and Western Uttar Pradesh.
 • Impact: India shifted from being a ''begging bowl'' (dependent on food aid like PL-480) to being self-sufficient in food grains.
 Additional Knowledge: 
 • Second Green Revolution: Current efforts focus on sustainable agriculture, organic farming, and increasing productivity in Eastern India.
 • Negative Impacts: Long-term consequences include groundwater depletion, soil salinity, and loss of biodiversity due to monocropping.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Navigation satellites under India’s NavIC system are primarily placed in:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Navigation satellites under India’s NavIC system are primarily placed in:', '["Polar orbit", "Low Earth Orbit", "Geostationary/Geosynchronous orbit", "Sun-synchronous orbit"]'::jsonb, 2, 'The correct answer is (C) Geostationary/Geosynchronous orbit 
 Explanation: 
 • NavIC (Navigation with Indian Constellation), also known as IRNSS, consists of a constellation of seven satellites.
 • Out of these seven, three are in Geostationary Orbit (GEO) and four are in Geosynchronous Orbit (GSO).
 • GEO satellites stay fixed over a single point on the equator, while GSO satellites have an orbital period that matches Earth''s rotation, moving in an
 ''8'' shape pattern over a specific region. 
 • This configuration ensures that at least four satellites are always visible from any point in India to provide accurate positioning.
 Information Booster: 
 • Coverage: It covers the Indian mainland and a region extending up to 1,500 km around its borders. 
 • Services: It provides two services: Standard Positioning Service (SPS) for all users and Restricted Service (RS) for authorized (military) users.
 • Global vs. Regional: While GPS (USA) is a global system with 24+ satellites in Medium Earth Orbit (MEO), NavIC is a regional system specifically
 optimized for India. 
 Additional Knowledge: 
 • Polar Orbit (Option A): These satellites pass over the poles; used mainly for weather monitoring and mapping.
 • Low Earth Orbit (LEO) (Option B): Satellites like Starlink or the ISS orbit here; they move very fast relative to the ground.
 • Sun-synchronous Orbit (Option D): A type of polar orbit where the satellite passes over any given point of the Earth''s surface at the same local
 solar time.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Why does food cook faster in a pressure cooker?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Why does food cook faster in a pressure cooker?', '["Lower temperature inside cooker", "Increased boiling point of water", "Reduced heat transfer", "More evaporation"]'::jsonb, 1, 'The correct answer is (B) Increased boiling point of water 
 Explanation: 
 • In an open vessel, water boils at 
 100∘C 
 (at sea level) because the vapor pressure equals the atmospheric pressure. 
 • Inside a pressure cooker, the steam is trapped, which increases the internal pressure significantly.
 • According to the laws of physics, as pressure increases, the boiling point of the liquid also increases. In a typical cooker, water can reach
 temperatures of about 
 120∘C 
 before boiling. 
 • This higher temperature speeds up the chemical and physical changes in the food (like breaking down fibers), resulting in faster cooking times.
 Information Booster: 
 • Energy Efficiency: Because food cooks faster and less steam escapes, pressure cookers use significantly less energy than traditional boiling or
 steaming. 
 • High Altitudes: Pressure cookers are essential in mountain regions because low atmospheric pressure there makes water boil at lower
 temperatures 
 (e.g.,90∘C) 
 , making it hard to cook food properly. 
 • Safety: Modern cookers have multiple safety features like a pressure regulator (whistle), a safety valve, and a gasket release system.
 Additional Knowledge: 
 • Evaporation (Option D): Pressure cookers actually minimize evaporation, which is why they require less water than open-pot cooking.
 • Heat Transfer (Option C): Heat transfer is actually very efficient in a pressure cooker due to the high-temperature steam penetrating the food.
 • Vapor Pressure: The principle is based on the relationship between pressure and the phase change temperature of water.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Why are modern tennis rackets commonly made with graphite composites?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Why are modern tennis rackets commonly made with graphite composites?', '["They are heavier for powerful shots", "They reduce vibration and improve control", "They are cheaper than wood", "They do not bend at all"]'::jsonb, 1, 'The correct answer is (B) They reduce vibration and improve control 
 Explanation: 
 • Graphite (a form of carbon) is used because it provides a high ''stiffness-to-weight'' ratio. 
 • Unlike wood, which can warp or be inconsistent, graphite composites are highly engineered to absorb shock and vibration during a hit.
 • This reduction in vibration helps prevent injuries like ''tennis elbow'' and provides the player with much better control and ''feel'' for the ball.
 • Graphite is incredibly strong yet lightweight, allowing players to swing faster without losing structural integrity.
 Information Booster: 
 • Evolution: Tennis rackets evolved from wood to steel and aluminum, before settling on carbon fiber (graphite) composites in the 1980s.
 • Stiffness: Manufacturers can vary the stiffness of different parts of the frame to optimize power in the head and comfort in the handle.
 • Materials: Other modern materials used in conjunction with graphite include Kevlar, Titanium, and Tungsten to further enhance durability and
 dampening. 
 Additional Knowledge: 
 • Weight (Option A): Graphite rackets are actually much lighter than old wooden ones, allowing for higher head speeds.
 • Cost (Option C): High-end graphite composites are generally much more expensive to produce and purchase than wooden or aluminum frames.
 • Flexibility (Option D): Rackets actually *do* need to bend slightly to return energy to the ball; a completely rigid racket would be uncomfortable
 and inefficient.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In ancient Indian administration, the term ‘Nagaraka’ referred to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In ancient Indian administration, the term ‘Nagaraka’ referred to:', '["Village headman", "City superintendent", "Military commander", "Chief priest"]'::jsonb, 1, 'The correct answer is (B) City superintendent 
 Explanation: 
 • In the Mauryan administration, as described in Kautilya''s Arthashastra, the ''Nagaraka'' was the officer in charge of city administration.
 • His duties included maintaining law and order, keeping records of births and deaths, monitoring foreign visitors, and ensuring fire safety in the city.
 • He was assisted by subordinate officers called ''Gopa'' (who managed a group of households) and ''Sthanika'' (who managed sectors of the city).
 • The Nagaraka was essentially the equivalent of a modern-day Municipal Commissioner or City Mayor with police powers.
 Information Booster: 
 • Arthashastra: This ancient Indian treatise on statecraft and economic policy is the primary source for understanding Mauryan administration.
 • Megasthenes: The Greek ambassador Megasthenes also wrote about city administration, mentioning a committee of 30 members divided into six
 boards of five each. 
 • Cleanliness: The Nagaraka was also responsible for the cleanliness of the city and public health. 
 Additional Knowledge: 
 • Village Headman (Option A): Usually referred to as ''Gramika'' or ''Gramani'' in ancient texts. 
 • Military Commander (Option C): Known as ''Senapati'' or ''Nayaka'' in the Mauryan hierarchy. 
 • Chief Priest (Option D): Referred to as ''Purohita'', who held a position of great influence in the king''s council.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'India’s population is approximately what percentage of the world’s population?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'India’s population is approximately what percentage of the world’s population?', '["10%", "14%", "18%", "22%"]'::jsonb, 2, 'The correct answer is (C) 18% 
 Explanation: 
 • As of 2024-2026 data, India''s population is roughly 1.43 to 1.45 billion people. 
 • With the global population surpassing 8 billion, India accounts for approximately 17.5% to 18% of the world''s total inhabitants.
 • Interestingly, India occupies only about 2.4% of the world''s total land area, highlighting the immense population density.
 • India recently surpassed China to become the most populous country in the world. 
 Information Booster: 
 • Demographic Dividend: India has one of the youngest populations globally, with a median age around 28-29 years.
 • NFHS-5: The National Family Health Survey-5 showed that India''s Total Fertility Rate (TFR) has fallen below the replacement level of 2.1.
 • Density: According to the last official census, the population density was 382 persons per sq km, but this has increased significantly since.
 Additional Knowledge: 
 • 14% (Option B): This was closer to India''s share in the mid-20th century. 
 • China: Following India, China''s share is also around 17-18% but is currently on a declining trend. 
 • Projection: The UN projects that India''s population will peak around the 2060s before starting to decline.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement 1: CoWIN portal was used for vaccination management. 
 Statement 2: Aarogya Setu provided health risk alerts.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Statement 1: CoWIN portal was used for vaccination management. 
 Statement 2: Aarogya Setu provided health risk alerts.', '["Only Statement 1", "Only Statement 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 
 Explanation: 
 • Statement 1 is correct: CoWIN (Winning over COVID) is a platform owned by the Ministry of Health and Family Welfare, India, used for
 registration, appointment scheduling, and issuing digital vaccine certificates. 
 • Statement 2 is correct: Aarogya Setu is a contact tracing app that used Bluetooth and GPS to alert users if they had been in close proximity to
 someone who tested positive for COVID-19. 
 • Both digital tools were pillars of India''s response to the COVID-19 pandemic, leveraging technology to manage a massive public health crisis.
 Information Booster: 
 • Global Impact: The CoWIN technology has been offered by India as a ''Global Public Good'' to other countries for their vaccination programs.
 • Privacy: Aarogya Setu faced significant debate regarding data privacy, leading the government to open-source the app''s code for transparency.
 • Integration: Eventually, the functions of Aarogya Setu and CoWIN were integrated to provide a seamless user experience for health status and
 vaccine records. 
 Additional Knowledge: 
 • Digital India: These apps are considered prime examples of India''s digital public infrastructure (DPI).
 • Vikas: Post-pandemic, the infrastructure of CoWIN is being repurposed for the Universal Immunization Program (U-WIN) to track all vaccinations
 for children and pregnant women.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): A relay team was disqualified despite finishing first. 
 Reason (R): One runner crossed into another lane during baton exchange.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Assertion (A): A relay team was disqualified despite finishing first. 
 Reason (R): One runner crossed into another lane during baton exchange.', '["Both A and R are true and R explains A", "Both A and R are true but R does not explain A", "A is true but R is false", "A is false but R is true"]'::jsonb, 0, 'The correct answer is (A) Both A and R are true and R explains A 
 Explanation: 
 • In athletics, specifically relay races, strict rules govern lane discipline and the ''exchange zone''.
 • If a runner impedes another team or leaves their assigned lane (especially in rounds where lanes must be maintained), it is grounds for immediate
 disqualification (DQ). 
 • Crossing into another lane during a baton exchange is a common violation because runners are focused on the handoff and may lose spatial
 awareness. 
 • Therefore, the reason (crossing lanes) directly explains why the consequence (disqualification) occurred, despite the team''s speed.
 Information Booster: 
 • Exchange Zone: The baton must be passed within a 20-meter or 30-meter (depending on the event) ''takeover zone''. Passes outside this zone lead
 to DQ. 
 • Baton Drop: Dropping the baton is not an automatic DQ as long as the athlete who dropped it recovers it without interfering with other runners.
 • Rule 163.3: This is the specific World Athletics rule regarding lane infringement. 
 Additional Knowledge: 
 • Stepping on Line: Even stepping on the inside lane line during a curve can lead to disqualification in many track events.
 • Interference: If a runner jostles or obstructs another athlete, the referee has the power to disqualify the offending runner or team.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

END $$;

COMMIT;
