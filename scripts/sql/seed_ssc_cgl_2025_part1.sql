BEGIN;

DO $$
BEGIN

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A''s father''s wife''s only daughter is B. How is A related to B? (Assuming A is a male member)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'A''s father''s wife''s only daughter is B. How is A related to B? (Assuming A is a male member)', '["Sister", "Cousin", "Brother", "Uncle"]'::jsonb, 2, 'Information Given: 
 Statement: A''s father''s wife''s only daughter is B. 
 Final Answer: 
 A is the brother of B. 
 Final Correct Option: C', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct option to complete the series. 
 Growth : Stagnation :: Success : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct option to complete the series. 
 Growth : Stagnation :: Success : ?', '["Achievement", "Failure", "Progress", "Gain"]'::jsonb, 1, 'Information Given: 
 Growth : Stagnation :: Success : ? 
 Logic: 
 The relationship is opposites (antonyms). 
 Explanation: 
 Logic: Growth and Stagnation are opposite in meaning. 
 Similarly, the opposite of Success is Failure. 
 Option check (brief): 
 A Achievement → similar to success ❌ 
 B Failure → opposite of success ✔ 
 C Progress → similar to growth/success ❌ 
 D Gain → similar to success ❌ 
 Final Answer: 
 Failure 
 Final Correct Option: 
 (B)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 PRT, OQS, NPR, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 PRT, OQS, NPR, ?', '["GAS", "MJS", "GHA", "MOQ"]'::jsonb, 3, 'Information Given: 
 Series: PRT, OQS, NPR, ? 
 Options given. 
 Logic: 
 Each position follows a −1 alphabetical pattern. 
 Explanation: 
 Logic: Compare letters column-wise. 
 Step-by-step: 
 First letters: P(16) → O(15) → N(14) → M(13) 
 Second letters: R(18) → Q(17) → P(16) → O(15) 
 Third letters: T(20) → S(19) → R(18) → Q(17) 
 So the next term = MOQ. 
 Short Trick: 
 Read vertically; each column goes one step backward in the alphabet. 
 Final Answer: 
 MOQ 
 Final Correct Option: 
 (D)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Read the following statement carefully and identify the conclusion that follows. 
 Statement: Smoking is prohibited in public places as per the new law. 
 Conclusions: 
 I. People can smoke in private spaces. 
 II. Smoking harms public health.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Read the following statement carefully and identify the conclusion that follows. 
 Statement: Smoking is prohibited in public places as per the new law. 
 Conclusions: 
 I. People can smoke in private spaces. 
 II. Smoking harms public health.', '["Only Conclusion I follows", "Only Conclusion II follows", "Both I and II follow", "Neither I nor II follows"]'::jsonb, 1, 'Information Given: 
 Smoking is prohibited in public places as per the new law. 
 Conclusions: 
 I. People can smoke in private spaces. 
 II. Smoking harms public health. 
 Explanation: 
 Logic: Only what is directly implied by the statement can follow. 
 Step-by-step: 
 • Conclusion I: Not stated or implied → prohibition in public does not automatically allow private smoking ❌
 • Conclusion II: The law prohibiting smoking in public impCloiepsy rciognhct e©rn 2 f0o2r 6p uAbdldica h24e7alth ✔
 Final Answer: 
 Only Conclusion II follows 
 Final Correct Option: 
 (B)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If a $ b = 2, where a $ b = a² – b, what is the value of a and b?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If a $ b = 2, where a $ b = a² – b, what is the value of a and b?', '["2, 2", "8, 1", "4, 5", "9, 6"]'::jsonb, 0, 'Information Given: 
 Operation: a $ b = a² − b 
 Given: a $ b = 2 
 Options: (a, b) 
 Logic: 
 Substitute values from options into a² − b and check which equals 2. 
 Explanation: 
 Logic: a² − b = 2 
 Step-by-step: 
 A) 2² − 2 = 4 − 2 = 2 ✔ 
 B) 8² − 1 = 64 − 1 = 63 ✘ 
 C) 4² − 5 = 16 − 5 = 11 ✘ 
 D) 9² − 6 = 81 − 6 = 75 ✘ 
 Final Answer: 
 a = 2, b = 2 
 Final Correct Option: 
 (A)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P + Q means P is the husband of Q, P – Q means P is the sister of Q, P × Q means P is the mother of Q. Then what does A × B + C mean?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'P + Q means P is the husband of Q, P – Q means P is the sister of Q, P × Q means P is the mother of Q. Then what does A × B + C mean?', '["A is mother-in-law of C", "A is mother of C", "A is sister-in-law of C", "A is grandmother of C"]'::jsonb, 0, 'Information Given: 
 Symbols: 
 P + Q → P is the husband of Q 
 P – Q → P is the sister of Q 
 P × Q → P is the mother of Q 
 Expression: A × B + C 
 Final Answer: 
 A is the mother-in-law of C 
 Final Correct Option:', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Identify the odd number: 1, 8, 27, 64, 121, 216') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Identify the odd number: 1, 8, 27, 64, 121, 216', '["64", "121", "216", "27"]'::jsonb, 1, 'Information Given: 
 Numbers: 1, 8, 27, 64, 121, 216 
 Logic: 
 All numbers except one are perfect cubes. 
 Explanation: 
 Logic: Check cube values. 
 1 = 1³ 
 8 = 2³ 
 27 = 3³ 
 64 = 4³ 
 216 = 6³ 
 121 = 11² (not a cube) 
 Final Answer: 
 121 
 Final Correct Option: 
 (B)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Each of the letters in the word HARMONIOUS is arranged in alphabetical order. How many letters are there in the English alphabetical series
 between the letter that is first from the left and the one that is fourth from the right in the new letter-cluster formed?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Each of the letters in the word HARMONIOUS is arranged in alphabetical order. How many letters are there in the English alphabetical series
 between the letter that is first from the left and the one that is fourth from the right in the new letter-cluster formed?', '["12", "13", "15", "11"]'::jsonb, 1, 'Information Given: 
 Word: HARMONIOUS 
 Logic: 
 Arrange letters alphabetically → identify required positions → count letters between them in the English alphabet.
 Explanation: 
 Logic: Alphabetical arrangement + position counting. 
 Step-by-step: 
 • Letters in alphabetical order: 
 A, H, I, M, N, O, O, R, S, U 
 • 1st from the left = A 
 • 4th from the right = O 
 • Alphabet positions: 
 A = 1, O = 15 
 • Letters between A and O = 15 − 1 − 1 = 13 
 Short Trick: 
 Arrange → find letters → (higher position − lower position − 1). 
 Final Answer: 
 13 
 Final Correct Option: 
 (B)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Complete the series: 24, 120, 720, 5040, 40320, __________ ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Complete the series: 24, 120, 720, 5040, 40320, __________ ?', '["461291", "362880", "242880", "162770"]'::jsonb, 1, 'Information Given: 
 Series: 24, 120, 720, 5040, 40320, ? 
 Logic: 
 Each term is the factorial of consecutive integers. 
 Explanation: 
 Logic: n! pattern. 
 Step-by-step: 
 24 = 4! 
 120 = 5! 
 720 = 6! 
 5040 = 7! 
 40320 = 8! 
 Next term = 9! = 362880 
 Final Answer: 
 362880 
 Final Correct Option: 
 (B)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 XJL, YMK, ZPJ, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 XJL, YMK, ZPJ, ?', '["ASI", "ZOO", "AAP", "ZMP"]'::jsonb, 0, 'Information Given: 
 Series: XJL, YMK, ZPJ, ? 
 Logic: 
 Each letter position follows an independent alphabetical pattern. 
 Explanation: 
 Logic: Check column-wise letter movement. 
 Step-by-step: 
 • 1st letters: X → Y → Z → A ( +1, wrap after Z ) 
 • 2nd letters: J → M → P → S ( +3 each time ) 
 • 3rd letters: L → K → J → I ( −1 each time ) 
 So the missing cluster = ASI 
 Final Answer: 
 ASI 
 Final Correct Option: 
 (A)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In each of the following questions, a word is transformed by rearranging its letters according to a specific pattern. Apply the same pattern to the
 third word and choose the correct answer from the given alternatives. 
 EXCUSE : CXEESU :: ERODES : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'In each of the following questions, a word is transformed by rearranging its letters according to a specific pattern. Apply the same pattern to the
 third word and choose the correct answer from the given alternatives. 
 EXCUSE : CXEESU :: ERODES : ?', '["OREESD", "ORESED", "REOSDE", "ERODSE"]'::jsonb, 1, 'Information Given: 
 Word: EXCUSE → CXEESU 
 Same rearrangement pattern to be applied on ERODES. 
 Each word has 6 letters. 
 Formula Used: 
 Fixed position rearrangement pattern: 
 3, 2, 1, 6, 5, 4 
 Explanation: 
 Step 1: Verify the given pattern 
 Result: ORESED 
 Final Answer: 
 ORESED', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'X and Y are brothers. Z is the wife of Y. A is the father of X. B is the daughter of Z. How is B related to A?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'X and Y are brothers. Z is the wife of Y. A is the father of X. B is the daughter of Z. How is B related to A?', '["Daughter", "Granddaughter", "Niece", "Sister"]'::jsonb, 1, 'Information Given: 
 X and Y are brothers. 
 Z is the wife of Y. 
 A is the father of X. 
 B is the daughter of Z. 
 Final Answer: 
 B is the granddaughter of A 
 Final Correct Option: 
 (B)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Instruction: Identify the assumptions that must hold for the statement to be valid, then choose the correct option.
 Statement: The Himalayas act as a natural barrier that prevents the monsoon winds from reaching the northern plains, thereby creating a dry
 region in the rain shadow area. 
 Assumptions: 
 I. The Himalayas prevent monsoon winds from reaching certain areas. 
 II. The rain shadow effect leads to dry conditions in specific regions. 
 III. Monsoon winds are the sole cause of rainfall in the northern plains.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Instruction: Identify the assumptions that must hold for the statement to be valid, then choose the correct option.
 Statement: The Himalayas act as a natural barrier that prevents the monsoon winds from reaching the northern plains, thereby creating a dry
 region in the rain shadow area. 
 Assumptions: 
 I. The Himalayas prevent monsoon winds from reaching certain areas. 
 II. The rain shadow effect leads to dry conditions in specific regions. 
 III. Monsoon winds are the sole cause of rainfall in the northern plains.', '["Only I and II are implicit", "Only II and III are implicit", "Only I is implicit", "All assumptions are implicit"]'::jsonb, 0, 'Information Given: 
 Statement: 
 The Himalayas act as a natural barrier that prevents the monsoon winds from reaching the northern plains, thereby creating a dry region in the rain
 shadow area. 
 Assumptions: 
 I. The Himalayas prevent monsoon winds from reaching certain areas. 
 II. The rain shadow effect leads to dry conditions in specific regions. 
 III. Monsoon winds are the sole cause of rainfall in the northern plains. 
 Explanation: 
 Logic: An assumption must be taken for granted for the statement to hold. 
 Step-by-step: 
 • Assumption I: Directly stated and essential ✔ 
 • Assumption II: Implied by “dry region in the rain shadow area” ✔ 
 • Assumption III: Not required; rainfall can have other causes ❌ 
 Final Answer: 
 Only I and II are implicit 
 Final Correct Option: 
 (A)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sum becomes 2.5 times in 10 years under simple interest. Find the rate.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A sum becomes 2.5 times in 10 years under simple interest. Find the rate.', '["10%", "12.5%", "15%", "20%"]'::jsonb, 2, 'Information Given: 
 A sum becomes 2.5 times in 10 years 
 Simple Interest 
 Options given. 
 Formula Used: 
 Amount = Principal × (1 + RT/100) 
 Explanation: 
 Logic: Convert “times” into interest part. 
 Step-by-step: 
 2.5P = P(1 + RT/100) 
 => 1 + RT/100 = 2.5 
 => RT/100 = 1.5 
 Given T = 10 years 
 => R × 10 / 100 = 1.5 
 => R = 15% 
 Final Answer: 
 15% 
 Final Correct Option: 
 (C)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which letter in the word “TREATMENT” is equidistant from both ends?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which letter in the word “TREATMENT” is equidistant from both ends?', '["A", "T", "E", "M"]'::jsonb, 1, 'Information Given: 
 Word: TREATMENT 
 Letters count = 9 
 Logic: 
 Middle letter is equidistant from both ends. 
 Explanation: 
 Logic: In an odd-length word, the middle position is (n + 1)/2. 
 Step-by-step: 
 T R E A T M E N T 
 Positions: 1 2 3 4 5 6 7 8 9 
 Middle position = 5 → Letter = T 
 Final Answer: 
 T 
 Final Correct Option: 
 (B)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which one is different from the rest?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which one is different from the rest?', '["Rose", "Guava", "Banana", "Papaya"]'::jsonb, 0, 'Information Given: 
 Logic: 
 Three are fruits; one is a flower. 
 Explanation: 
 Logic: Identify category difference. 
 Step-by-step: 
 • Guava → Fruit 
 • Banana → Fruit 
 • Papaya → Fruit 
 • Rose → Flower 
 Final Answer: 
 Rose 
 Final Correct Option: 
 (A)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the word that does not fit in the series: 
 Silent, Muted, Tranquil, Clamorous, Calm') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the word that does not fit in the series: 
 Silent, Muted, Tranquil, Clamorous, Calm', '["Silent", "Muted", "Tranquil", "clamorous"]'::jsonb, 3, '1. Information Given: 
 A group of words related to sound or silence. 
 One word has a meaning opposite to the others. 
 2. Formula Used: 
 Odd one out based on meaning (antonym concept) 
 3. Explanation: 
 Meanings of the words: 
 Silent → no sound, quiet 
 Muted → low or softened sound 
 Tranquil → peaceful, calm, quiet 
 Calm → peaceful, without disturbance 
 Clamorous → loud, noisy 
 Four words indicate quietness, while Clamorous indicates loud noise. 
 4. Short Trick 
 Identify the word that is an antonym of the rest. 
 Quiet-related words vs loud-related word. 
 5. Final Answer: 
 Clamorous 
 Correct Option: (D)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following is/are identical to the address given: Priya Yadav B-22, Rosewood Heights, Sector 15, Gurgaon, 122002
 1. Priya Yadav B-22, Rosewood Heights, Sector 15, Gurgaon, 122002 
 2. Priya Yadav B-22, Rosewood Heights, Sector 15, Gurugram, 122002 
 3. Priya Yadav B-22, Rosewood Heights, Sector 15, Gurgaon, 122003 
 4. Priya Yadav B-22, Rosewood Heights, Sector 15, Gurgaon, 122001') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following is/are identical to the address given: Priya Yadav B-22, Rosewood Heights, Sector 15, Gurgaon, 122002
 1. Priya Yadav B-22, Rosewood Heights, Sector 15, Gurgaon, 122002 
 2. Priya Yadav B-22, Rosewood Heights, Sector 15, Gurugram, 122002 
 3. Priya Yadav B-22, Rosewood Heights, Sector 15, Gurgaon, 122003 
 4. Priya Yadav B-22, Rosewood Heights, Sector 15, Gurgaon, 122001', '["2 Only", "1 Only", "4 Only", "3 Only"]'::jsonb, 1, 'Name: Priya Yadav 
 House No.: B-22 
 Locality: Rosewood Heights 
 Sector: 15 
 City: Gurgaon 
 PIN Code: 122002 
 Explanation: 
 Check each statement: 
 Statement 1: 
 All details exactly match the given address ✔ 
 Statement 2: 
 Gurgaon ≠ Gurugram (different city name) ✘ 
 Statement 3: 
 PIN code 122003 ≠ 122002 ✘ 
 Statement 4: 
 PIN code 122001 ≠ 122002 ✘ 
 Only Statement 1 is completely identical.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Each of the letters in the word LAPTOP is arranged in alphabetical order. How many letters are there in the English alphabetical series between the
 letter that is fourth from the left and the one that is first from the right in the new letter-cluster formed?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Each of the letters in the word LAPTOP is arranged in alphabetical order. How many letters are there in the English alphabetical series between the
 letter that is fourth from the left and the one that is first from the right in the new letter-cluster formed?', '["Two", "Four", "Three", "One"]'::jsonb, 2, 'Information Given: 
 Word: LAPTOP 
 Explanation: 
 Logic: Alphabetical arrangement → positional identification → alphabet gap. 
 Step-by-step: 
 • Letters of LAPTOP arranged alphabetically: 
 A, L, O, P, P, T 
 • 4th from the left = P 
 • 1st from the right = T 
 • Alphabet positions: 
 P = 16, T = 20 
 • Letters between P and T = Q, R, S = 3 letters 
 Short Trick: 
 Arrange → pick letters → subtract positions − 1. 
 Final Answer: 
 Three 
 Final Correct Option: 
 (C)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the sum of 42 and 42 is multiplied by 4, what is the result?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If the sum of 42 and 42 is multiplied by 4, what is the result?', '["332", "336", "340", "348"]'::jsonb, 1, 'Information Given: 
 Sum of 42 and 42, then multiplied by 4. 
 Logic: 
 First add, then multiply. 
 Explanation: 
 Logic: (42 + 42) × 4 
 Step-by-step: 
 42 + 42 = 84 
 84 × 4 = 336 
 Final Answer: 
 336 
 Final Correct Option: 
 (B)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 2 @ 3 = 25 and 3 @ 4 = 49, what is 4 @ 5?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 2 @ 3 = 25 and 3 @ 4 = 49, what is 4 @ 5?', '["81", "100", "121", "91"]'::jsonb, 0, 'Information Given: 
 2 @ 3 = 25 
 3 @ 4 = 49 
 Find: 4 @ 5 
 Logic: 
 Operation follows square of sum. 
 Explanation: 
 Logic: (First number + Second number)² 
 Step-by-step: 
 2 @ 3 → (2 + 3)² = 5² = 25 
 3 @ 4 → (3 + 4)² = 7² = 49 
 4 @ 5 → (4 + 5)² = 9² = 81 
 Final Answer: 
 81 
 Final Correct Option: 
 (A)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ''READ'' is coded as ''SFBE'', how is ''BOOK'' coded?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If ''READ'' is coded as ''SFBE'', how is ''BOOK'' coded?', '["CPPL", "DQQM", "APPL", "AQQM"]'::jsonb, 0, 'Information Given: 
 READ → SFBE 
 Find code for: BOOK 
 Logic: 
 Each letter is shifted +1 forward in the alphabet. 
 Explanation: 
 Logic: Next alphabet letter for each character. 
 Step-by-step: 
 R → S 
 E → F 
 A → B 
 D → E 
 Apply same to BOOK: 
 B → C 
 O → P 
 O → P 
 K → L 
 Final Answer: 
 CPPL 
 Final Correct Option: 
 (A)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What will come at the place of question mark? 
 1, 9, 31, 73, 141, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What will come at the place of question mark? 
 1, 9, 31, 73, 141, ?', '["241", "398", "49", "155"]'::jsonb, 0, 'Information Given: 
 Series: 1, 9, 31, 73, 141, ? 
 Logic: 
 Difference pattern with increasing second differences. 
 Explanation: 
 Logic: Differences increase by +6 successively. 
 Step-by-step: 
 9 − 1 = 8 
 31 − 9 = 22 
 73 − 31 = 42 
 141 − 73 = 68 
 Second differences: 
 22 − 8 = 14 
 42 − 22 = 20 
 68 − 42 = 26 
 → increase by +6 
 Next second difference = 32 (26+6) 
 Next difference = 68 + 32 = 100 
 Next term = 141 + 100 = 241 
 Final Answer: 
 241 
 Final Correct Option: 
 (A)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Mineral-rich regions generally experience population growth because:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Mineral-rich regions generally experience population growth because:', '["They promote tourism only", "They ensure better rainfall", "They generate employment through industries", "They discourage migration"]'::jsonb, 2, 'The correct answer is (C) They generate employment through industries 
 Explanation: 
 • Regions with abundant mineral deposits attract mining and industrial activities. These industries require a large workforce, including skilled and
 unskilled labor. 
 • The availability of jobs acts as a significant ''Pull Factor'' for migration from other areas, leading to high population density and growth.
 • Examples include the Chhota Nagpur Plateau in India or the Ruhr region in Germany, where mining has led to massive urban-industrial clusters.
 • Secondary and tertiary sectors (services like transport, commerce, and housing) develop around these mines, further boosting population.
 Information Booster: 
 • Pull Factor: Economic opportunity is the primary pull factor in human geography for mineral regions.
 • Infrastructure Development: Mining often leads to the development of railways and roads, which further facilitates population settlement.
 • Urbanization: Many mineral-rich towns turn into ''Boomtowns'' characterized by rapid population increase.
 Additional Knowledge: 
 • Tourism (Option A): While some mining sites have geological tourism, it is not the primary driver of massive population growth compared to
 industrial jobs. 
 • Rainfall (Option B): There is no direct correlation between mineral deposits and rainfall; in fact, many mineral-rich areas (like parts of Australia or
 Rajasthan) are arid. 
 • Discourage migration (Option D): On the contrary, these regions are major ''destinations'' for migrants seeking better livelihoods.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which factor primarily causes orographic rainfall?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which factor primarily causes orographic rainfall?', '["Intense surface heating", "Air rising over mountain barriers", "Cyclonic convergence", "Cold polar winds"]'::jsonb, 1, 'The correct answer is (B) Air rising over mountain barriers 
 Explanation: 
 • Orographic rainfall (also known as relief rainfall) occurs when moist air is forced to rise over a physical barrier such as a mountain range.
 • As the air rises on the windward side, it expands and cools adiabatically. When the cooling reaches the dew point, water vapor condenses, forming
 clouds and precipitation. 
 • The leeward side (the side sheltered from the wind) receives very little rain and is known as the ''rain shadow'' area.
 • A classic example in India is the heavy rainfall on the Western Ghats vs the dry conditions in the Deccan Plateau.
 Information Booster: 
 • Windward Side: The side of the mountain facing the oncoming wind; it receives high rainfall. 
 • Leeward Side: The side away from the wind; characterized by descending air that warms up, resulting in dry conditions.
 • Adiabatic Cooling: The process where air temperature decreases as it rises and pressure drops, without losing heat to the surroundings.
 Additional Knowledge: 
 • Intense surface heating (Option A): This causes Conversational Rainfall, common in equatorial regions where air rises due to convection
 currents. 
 • Cyclonic convergence (Option C): This causes Frontal or Cyclonic Rainfall, where warm and cold air masses meet or air converges in a low-
 pressure center. 
 • Cold polar winds (Option D): While these contribute to temperature drops, they don''t primarily cause orographic rain unless they encounter a
 mountain barrier.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The bending of sound waves around obstacles is known as:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The bending of sound waves around obstacles is known as:', '["Reflection", "Refraction", "Diffraction", "Interference"]'::jsonb, 2, 'The correct answer is (C) Diffraction 
 Explanation: 
 • Diffraction is the property of waves (including sound and light) to bend around the corners of an obstacle or spread out through an opening.
 • Sound waves have relatively long wavelengths (ranging from centimeters to meters). Because these wavelengths are comparable to the size of
 everyday objects like doors or trees, sound diffracts easily. 
 • This is why you can hear someone speaking from around a corner even if you cannot see them. 
 • Higher frequency (shorter wavelength) sounds diffract less than lower frequency (longer wavelength) sounds.
 Information Booster: 
 • Wavelength vs Obstacle: For significant diffraction to occur, the size of the obstacle must be roughly the same as or smaller than the wavelength
 of the wave. 
 • Light vs Sound: Light has a very tiny wavelength (nanometers), so it doesn''t bend noticeably around large objects like walls, which is why we can''t
 see around corners. 
 Additional Knowledge: 
 • Reflection (Option A): The bouncing back of sound waves from a surface, which causes echoes or reverberation.
 • Refraction (Option B): The bending of sound waves when they pass from one medium to another or through layers of air with different
 temperatures (e.g., sound traveling further at night). 
 • Interference (Option D): The phenomenon where two sound waves meet and overlap, resulting in a new wave of greater (constructive) or lesser
 (destructive) amplitude.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The NISAR mission is particularly useful for studying:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'The NISAR mission is particularly useful for studying:', '["Ocean salinity variations", "Land surface deformation and earthquakes", "Solar radiation patterns", "Deep-space objects"]'::jsonb, 1, 'The correct answer is (B) Land surface deformation and earthquakes 
 Explanation: 
 • NISAR stands for NASA-ISRO Synthetic Aperture Radar. It is a joint Earth-observing mission between NASA (USA) and ISRO (India).
 • It uses dual-band radar (L-band and S-band) to map the entire globe every 12 days. 
 • Its primary purpose is to observe and measure Earth’s complex processes, including ecosystem disturbances, ice-sheet collapse, and natural hazards
 such as earthquakes, tsunamis, volcanoes, and landslides. 
 • It can detect very small movements of the land surface (down to fractions of an inch), which is critical for disaster management.
 Information Booster: 
 • Payload: ISRO is providing the S-band radar, the GSLV launch vehicle, and spacecraft bus. NASA is providing the L-band radar and communication
 subsystem. 
 • First of its kind: It is the first satellite mission to use two different radar frequencies (L-band and S-band) together.
 • Application: Besides disasters, it will monitor agricultural biomass, forest cover, and groundwater levels.
 Additional Knowledge: 
 • Ocean salinity (Option A): Missions like SMAP (Soil Moisture Active Passive) or Aquarius were designed for this, though NISAR may assist in
 coastal monitoring. 
 • Solar radiation (Option C): This is the domain of missions like Aditya-L1 or the Parker Solar Probe.
 • Deep-space (Option D): Space telescopes like James Webb (JWST) or Hubble are used for observing distant galaxies and nebulae, not Earth-
 observation radars.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who inaugurated the PM GatiShakti National Master Plan?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Who inaugurated the PM GatiShakti National Master Plan?', '["Nitin Gadkari", "Narendra Modi", "Piyush Goyal", "Amit Shah"]'::jsonb, 1, 'The correct answer is (B) Narendra Modi 
 Explanation: 
 • Prime Minister Narendra Modi inaugurated the PM GatiShakti - National Master Plan for Multi-modal Connectivity in October 2021.
 • It is a digital platform that brings together 16 Ministries, including Railways and Roadways, for integrated planning and coordinated implementation
 of infrastructure connectivity projects. 
 • The goal is to break silos between departments and ensure that projects are planned in a holistic manner to reduce logistics costs.
 • It covers various projects under the Bharatmala, Sagarmala, inland waterways, and dry/land ports initiatives.
 Information Booster: 
 • Six Pillars: Comprehensiveness, Prioritization, Optimization, Synchronization, Analytical, and Dynamic.
 • GIS-based: The plan utilizes ISRO imagery and GIS mapping for real-time monitoring and spatial planning.
 • Economic Goal: To make Indian products more competitive by reducing logistics costs from the current 13-14% of GDP to around 8%.
 Additional Knowledge: 
 • Nitin Gadkari (Option A): He is the Minister for Road Transport and Highways and a key executor of the plan, but he did not ''inaugurate'' the
 national-level master plan. 
 • Piyush Goyal (Option C): He heads the Ministry of Commerce and Industry which is involved in GatiShakti, but the launch was a PM-led initiative.
 • Amit Shah (Option D): As Home Minister, he is part of the Cabinet that approved it, but he was not the primary figure at the inauguration.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Ishwar Chandra Vidyasagar is best remembered for his role in:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Ishwar Chandra Vidyasagar is best remembered for his role in:', '["Leading peasant uprisings", "Reforming widow remarriage laws", "Establishing armed resistance groups", "Introducing English education alone"]'::jsonb, 1, 'The correct answer is (B) Reforming widow remarriage laws 
 Explanation: 
 • Ishwar Chandra Vidyasagar (1820–1891) was a legendary polymath and social reformer. His most significant contribution was his tireless campaign
 for the remarriage of widows. 
 • He used ancient Hindu scriptures to prove that widow remarriage was not forbidden, challenging the orthodox views of the time.
 • His efforts led to the enactment of the Hindu Widows'' Remarriage Act, 1856 (also known as Act XV, 1856) during the tenure of Lord Dalhousie.
 • He also worked extensively for women''s education and founded the Bethune School. 
 Information Booster: 
 • Title: The title ''Vidyasagar'' (Ocean of Knowledge) was conferred on him by the Sanskrit College, Calcutta, for his brilliance in Sanskrit and
 philosophy. 
 • Vernacular Education: He is known as the ''Father of Bengali Prose'' because he simplified the Bengali alphabet and writing style.
 • Barna Parichay: This primer written by him is still used to teach Bengali to beginners. 
 Additional Knowledge: 
 • Peasant uprisings (Option A): These were led by leaders like Sidhu-Kanhu (Santhal rebellion) or Sahajanand Saraswati, not Vidyasagar.
 • Armed resistance (Option C): Vidyasagar was an intellectual and social reformer, not a militant revolutionary like Surya Sen or Bhagat Singh.
 • English Education (Option D): While he supported modern education, Raja Ram Mohan Roy and Lord Macaulay are more closely associated with
 the ''introduction'' of English education in India.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Ranji Trophy is named after:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Ranji Trophy is named after:', '["Ranjit Singh of Kapurthala", "Ranjitsinhji of Nawanagar", "Ranjit Desai", "Ranjit Rathore"]'::jsonb, 1, 'The correct answer is (B) Ranjitsinhji of Nawanagar 
 Explanation: 
 • The Ranji Trophy is the premier domestic first-class cricket championship played in India. 
 • It is named after Sir Ranjitsinhji Vibhaji II (popularly known as ''Ranji''), the Maharaja Jam Sahib of Nawanagar.
 • He was the first Indian to play international cricket, representing England between 1896 and 1902. 
 • The competition was launched in 1934 by the Board of Control for Cricket in India (BCCI) and the first match was played between Madras and
 Mysore. 
 Information Booster: 
 • First Winner: Bombay (now Mumbai) won the first-ever Ranji Trophy in 1934-35. 
 • Most Successful Team: Mumbai has won the trophy a record 42 times. 
 • Duleep Trophy: Another major domestic trophy named after Ranji’s nephew, K.S. Duleepsinhji. 
 Additional Knowledge: 
 • Ranjit Singh of Kapurthala (Option A): He was a prominent Maharaja but not associated with the naming of the cricket trophy.
 • Ranjit Desai (Option C): A famous Marathi writer known for the novel ''Shriman Yogi''; he has no link to the cricket tournament.
 • Ranjit Rathore (Option D): This name does not correspond to a historical sports figure of this stature.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Aravalli Green Wall Project mainly focuses on:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Aravalli Green Wall Project mainly focuses on:', '["Coastal afforestation", "Desert irrigation", "Reviving degraded landscapes", "Urban forestry only"]'::jsonb, 2, 'The correct answer is (C) Reviving degraded landscapes 
 Explanation: 
 • The Aravalli Green Wall Project is an ambitious plan to create a 1,400 km long and 5 km wide green belt buffer around the Aravalli Mountain Range.
 • It covers states like Haryana, Rajasthan, Gujarat, and Delhi. Its primary goal is to combat desertification and land degradation.
 • By restoring ecological health to the Aravallis, it acts as a barrier against the eastward expansion of the Thar Desert.
 • It involves planting native species of trees and shrubs on scrublands, wastelands, and degraded forest land.
 Information Booster: 
 • Inspiration: The project is inspired by the ''Great Green Wall'' of Africa which stretches from Senegal to Djibouti.
 • UNCCD Goals: It helps India achieve its target of restoring 26 million hectares of degraded land by 2030, as part of the Bonn Challenge.
 • Ecological Benefits: It enhances biodiversity, improves groundwater recharge, and mitigates climate change impacts in the National Capital
 Region (NCR). 
 Additional Knowledge: 
 • Coastal afforestation (Option A): This usually involves Mangrove restoration (e.g., MISHTI scheme), not the Aravallis which are inland.
 • Desert irrigation (Option B): While irrigation is used in deserts (e.g., Indira Gandhi Canal), the Green Wall project is about nature-based
 restoration, not just water engineering. 
 • Urban forestry (Option D): While it may include urban parts of Delhi/Gurgaon, the scope is much larger, covering rural and mountainous terrain.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Read the below statements marked as Assertion (A) and Reason (R): 
 Assertion (A): Midnight’s Children explores India’s post-independence history through magical realism.
 Reason (R): The novel received the Booker Prize for its innovative narrative style.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Read the below statements marked as Assertion (A) and Reason (R): 
 Assertion (A): Midnight’s Children explores India’s post-independence history through magical realism.
 Reason (R): The novel received the Booker Prize for its innovative narrative style.', '["Both A and R are true, and R is the correct explanation of A", "Both A and R are true, but R is not the correct explanation of A", "A is true, but R is false", "A is false, but R is true"]'::jsonb, 1, 'The correct answer is (B) Both A and R are true, but R is not the correct explanation of A 
 Explanation: 
 • Assertion (A) is true: ''Midnight''s Children'' (1981) by Salman Rushdie is a seminal work that uses magical realism to tell the story of Saleem Sinai,
 who is born at the exact moment of India''s independence. His life is telepathically linked to 1,000 other children born at that hour.
 • Reason (R) is true: The novel did win the Booker Prize in 1981 and later the ''Booker of Bookers'' (1993) and the ''Best of the Booker'' (2008). Its
 innovative narrative style was a key reason for the acclaim. 
 • Relationship: While both statements are factual, the winning of a prize (R) is not the *reason* why the book explores history through magical
 realism (A). The exploration was the author''s creative choice, which subsequently led to the prize. 
 Information Booster: 
 • Magical Realism: A literary genre where realistic narrative is combined with surreal elements of dream or fantasy.
 • Saleem Sinai: The protagonist whose life parallels the major political events of post-1947 India and Pakistan.
 • Influence: The book is credited with popularizing the ''Indian English'' voice in global literature. 
 Additional Knowledge: 
 • If Statement A said ''Midnight''s Children is considered a masterpiece'' and R said ''Because it won the Booker of Bookers'', then R might be seen as an
 explanation for its status. But as phrased, the two are independent facts.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements about backstroke swimming technique is correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following statements about backstroke swimming technique is correct?', '["The swimmer breathes only on alternate laps", "Arms move alternately in a continuous circular motion", "Kicking is performed only during turns", "The swimmer faces downward in water"]'::jsonb, 1, 'The correct answer is (B) Arms move alternately in a continuous circular motion 
 Explanation: 
 • In backstroke, the swimmer lies on their back. The arms perform an alternating, windmill-like motion (one arm recovers while the other pulls
 underwater). 
 • It is the only competitive stroke that starts in the water (swimmers hold the starting blocks while facing the wall).
 • The legs perform a ''flutter kick'' (the same kick used in Freestyle) which is continuous throughout the swim.
 • Because the face is above water, breathing is easier than other strokes, though a regular rhythm is still maintained.
 Information Booster: 
 • Turn: Swimmers typically perform a flip-turn, rotating onto their stomachs for one stroke before reaching the wall.
 • History: It was the second stroke to be added to Olympic competitions after the front crawl (Freestyle).
 • Flags: Since swimmers cannot see where they are going, ''backstroke flags'' are hung across the pool (5 meters from the end) to warn them the wall
 is approaching. 
 Additional Knowledge: 
 • Breathe only on alternate laps (Option A): This is incorrect; swimmers breathe continuously as their nose/mouth are generally above water.
 • Kicking only during turns (Option C): Flutter kicking is vital for propulsion and buoyancy throughout the race, not just at turns.
 • Faces downward (Option D): This describes the Freestyle (Front Crawl), Breaststroke, or Butterfly, but not Backstroke.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The authority to certify a Bill as a Money Bill rests with the:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'The authority to certify a Bill as a Money Bill rests with the:', '["President of India", "Finance Secretary", "Speaker of the Lok Sabha", "Chairman of Rajya Sabha"]'::jsonb, 2, 'The correct answer is (C) Speaker of the Lok Sabha 
 Explanation: 
 • According to Article 110 of the Indian Constitution, if any question arises whether a Bill is a Money Bill or not, the decision of the Speaker of the
 Lok Sabha shall be final. 
 • When a Money Bill is transmitted to the Rajya Sabha and when it is presented to the President for assent, the Speaker must endorse on the Bill a
 certificate that it is a Money Bill. 
 • A Money Bill can only be introduced in the Lok Sabha on the recommendation of the President. 
 • The Rajya Sabha has limited powers regarding Money Bills; it can only recommend changes within 14 days, which the Lok Sabha may or may not
 accept. 
 Information Booster: 
 • Article 110: Defines a Money Bill as one containing only provisions dealing with taxation, borrowing of money by the government, the
 Consolidated Fund of India, etc. 
 • Finality: The Speaker''s decision cannot be questioned in any court of law or in either House of Parliament or even by the President.
 • Joint Sitting: There is no provision for a joint sitting of both Houses in the case of a Money Bill.
 Additional Knowledge: 
 • President (Option A): While his prior recommendation is needed to *introduce* the bill, he does not ''certify'' it as a Money Bill.
 • Finance Secretary (Option B): He is a civil servant in the Ministry of Finance and has no constitutional role in the legislative classification of bills.
 • Chairman of Rajya Sabha (Option D): Since Money Bills are primarily the domain of the Lok Sabha, the Chairman (Vice-President) has no power
 to certify or reject the classification of a Money Bill.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Under the Bharatiya Nyaya Sanhita (BNS), which offence would qualify as organized crime?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Under the Bharatiya Nyaya Sanhita (BNS), which offence would qualify as organized crime?', '["Single act of shoplifting", "Coordinated cyber fraud by a group", "Minor traffic violation", "Personal dispute assault"]'::jsonb, 1, 'The correct answer is (B) Coordinated cyber fraud by a group 
 Explanation: 
 • Section 111 of the Bharatiya Nyaya Sanhita (BNS) defines organized crime as any continuing unlawful activity including kidnapping, robbery, vehicle
 theft, extortion, land grabbing, contract killing, economic offences, cyber-crimes, or trafficking in persons.
 • For an activity to be classified as organized crime, it must be committed by a person or a group of persons acting in concert, singly or jointly, as a
 member of an organized crime syndicate or on behalf of such syndicate. 
 • The act must involve the use of violence, threat of violence, intimidation, coercion, or other unlawful means to obtain direct or indirect material
 benefit, including financial benefit. 
 • Cyber fraud coordinated by a group fits the criteria of ''economic offences'' and ''cyber-crimes'' carried out by a syndicate for financial gain.
 Information Booster: 
 • Syndicate Requirement: An ''organized crime syndicate'' refers to a group of two or more persons who, acting singly or collectively, indulge in
 activities of organized crime. 
 • Punishment: If organized crime results in the death of any person, it is punishable with death or imprisonment for life, and a fine of not less than
 ten lakh rupees. 
 • BNS vs IPC: Unlike the Indian Penal Code (IPC), the BNS explicitly defines and penalizes ''Organized Crime'' and ''Terrorist Acts'' at the central level.
 Additional Knowledge: 
 • Single act of shoplifting (Option A): This is generally treated as ''petty organized crime'' under Section 112 only if it is part of a series of such
 acts by a group; otherwise, it is simple theft. 
 • Minor traffic violation (Option C): These are regulatory offences governed by the Motor Vehicles Act and do not fall under the definition of
 organized crime. 
 • Personal dispute assault (Option D): This is categorized as an offence against the human body (hurt/grievous hurt) and lacks the
 syndicate/material benefit element required for organized crime.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who was the first Indian woman to win a medal at the Asian Games in athletics?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Who was the first Indian woman to win a medal at the Asian Games in athletics?', '["P.T. Usha", "M.L. Valsamma", "Kamaljeet Sandhu", "Anju Bobby George"]'::jsonb, 2, 'The correct answer is (C) Kamaljeet Sandhu 
 Explanation: 
 • Kamaljeet Sandhu became the first Indian woman athlete to win a gold medal at the Asian Games. 
 • She won the gold in the 400-meter race at the 1970 Bangkok Asian Games. 
 • She ran the distance in 57.3 seconds. 
 • This was a historic moment that paved the way for future female athletes in India. 
 Information Booster: 
 • Background: She hailed from Punjab and represented India at the 1972 Munich Olympics as well. 
 • Award: She was honored with the Padma Shri in 1971 for her contribution to sports. 
 • First Individual Woman Medalist (Olympics): This was Karnam Malleswari (Bronze in Weightlifting, 2000), distinct from the Asian Games record.
 Additional Knowledge: 
 • P.T. Usha (Option A): Known as the ''Payyoli Express'', she dominated the 1986 Asian Games but came much later than Kamaljeet Sandhu.
 • M.L. Valsamma (Option B): She was the second Indian woman to win an Asian Games gold medal (400m hurdles at the 1982 Delhi Asian Games).
 • Anju Bobby George (Option D): She is famous for winning India''s first-ever medal (Bronze) in the World Athletics Championships (2003) in Long
 Jump.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Read the below statements marked as Assertion (A) and Reason (R): 
 Assertion (A): The National Single Window System simplifies business approvals. 
 Reason (R): It integrates clearances from multiple ministries on one platform.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Read the below statements marked as Assertion (A) and Reason (R): 
 Assertion (A): The National Single Window System simplifies business approvals. 
 Reason (R): It integrates clearances from multiple ministries on one platform.', '["Both A and R are true, and R is the correct explanation of A", "Both A and R are true, but R is not the correct explanation of A", "A is true, but R is false", "A is false, but R is true"]'::jsonb, 0, 'The correct answer is (A) Both A and R are true, and R is the correct explanation of A 
 Explanation: 
 • Assertion (A) is true: The National Single Window System (NSWS) is a digital platform launched by the Government of India to improve the ''Ease
 of Doing Business''. It acts as a one-stop-shop for investors and businesses. 
 • Reason (R) is true: The fundamental reason it simplifies the process is that it eliminates the need for investors to visit multiple ministry websites or
 offices. It integrates various central and state-level clearances. 
 • Since the integration of clearances (R) is exactly what makes the system simple (A), R is the correct explanation of A.
 Information Booster: 
 • Launch: It was launched in September 2021 by the Department for Promotion of Industry and Internal Trade (DPIIT).
 • Know Your Approval (KYA) module: This feature allows users to identify the list of required approvals based on their specific business
 information. 
 • Scope: It aims to reduce the compliance burden and bring transparency and accountability to the approval process.
 Additional Knowledge: 
 • If R were true but described something else (like ''It was launched by DPIIT''), it would still be a true fact but wouldn''t explain *why* it simplifies
 approvals, leading to option B. 
 • This system is part of India''s broader push towards G2B (Government to Business) digital services.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The joint military exercise “Maitree” is conducted between India and which country?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The joint military exercise “Maitree” is conducted between India and which country?', '["Thailand", "Nepal", "Sri Lanka", "Myanmar"]'::jsonb, 0, 'The correct answer is (A) Thailand 
 Explanation: 
 • Exercise Maitree is an annual joint military training exercise conducted between the Indian Army and the Royal Thai Army.
 • It was started in 2006. The exercise aims to strengthen bilateral ties and improve coordination/interoperability between the two armies.
 • The training focuses on counter-terrorism operations in various terrains, including jungle and urban environments.
 • It helps in sharing best practices and tactical level techniques. 
 Information Booster: 
 • Air Force: India and Thailand also conduct a joint air exercise called ''Siam Bharat''. 
 • Navy: The two navies engage in ''Indo-Thai CORPAT'' (Coordinated Patrol). 
 • Location: The exercise alternates between India and Thailand each year. 
 Additional Knowledge: 
 • Surya Kiran (Option B): This is the joint military exercise between India and Nepal. 
 • Mitra Shakti (Option C): This is the joint military exercise between India and Sri Lanka. (Note the similarity in names: Maitree vs Mitra Shakti).
 • IMBAX (Option D): The India-Myanmar Bilateral Army Exercise is the name for drills between India and Myanmar.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Light pollution most severely affects observation of:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Light pollution most severely affects observation of:', '["Solar eclipses", "Meteors during daytime", "Faint galaxies and nebulae", "Moon phases"]'::jsonb, 2, 'The correct answer is (C) Faint galaxies and nebulae 
 Explanation: 
 • Light pollution is the excessive or misdirected artificial light caused by urban centers. It increases the ''sky glow'', which reduces the contrast between
 the stars and the background sky. 
 • Faint deep-sky objects like distant galaxies and nebulae have very low surface brightness. When the sky is bright due to light pollution, these
 objects become invisible to the naked eye and even to many telescopes. 
 • This is why major observatories (like the Indian Astronomical Observatory at Hanle) are built in remote, high-altitude locations far from cities.
 Information Booster: 
 • Bortle Scale: A nine-level numeric scale that measures the night sky''s brightness of a particular location (Class 1 is pristine dark; Class 9 is inner-
 city). 
 • Impact on Wildlife: Beyond astronomy, light pollution disrupts the migratory patterns of birds and the reproductive cycles of insects and sea
 turtles. 
 • Dark Sky Reserves: Hanle in Ladakh was recently designated as India''s first ''Dark Sky Reserve'' to protect the night sky from light pollution.
 Additional Knowledge: 
 • Solar eclipses (Option A): These occur during the day when the sun is very bright; urban streetlights have no impact on viewing them.
 • Meteors during daytime (Option B): Meteors are generally not visible during the day because the Sun''s light is overwhelmingly brighter than
 any artificial light or meteor trail. 
 • Moon phases (Option D): The Moon is the second brightest object in our sky. Its phases are easily visible even from the most light-polluted cities.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'According to recent tourism indices, strong infrastructure contributes to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'According to recent tourism indices, strong infrastructure contributes to:', '["Lower tourist inflow", "Higher tourism competitiveness", "Decline in service quality", "Reduced employment"]'::jsonb, 1, 'The correct answer is (B) Higher tourism competitiveness 
 Explanation: 
 • The Travel & Tourism Development Index (TTDI) by the World Economic Forum emphasizes that infrastructure (transport, air, port, and tourist
 services) is a core pillar of tourism competitiveness. 
 • Strong infrastructure reduces travel time, improves safety, and makes destinations more accessible and attractive to international and domestic
 travelers. 
 • It directly impacts the ''readiness'' of a country to host tourists, thereby improving its global ranking and economic potential.
 • India has been focusing on this through schemes like Swadesh Darshan and PRASHAD. 
 Information Booster: 
 • Pillars of TTDI: These include Enabling Environment, T&T Policy, Infrastructure, and T&T Demand Drivers (Natural/Cultural resources).
 • Last Mile Connectivity: It is crucial for taking tourists beyond major cities to rural or remote heritage sites.
 • Digital Infrastructure: Today, seamless internet and digital payment systems are also considered vital tourism infrastructure.
 Additional Knowledge: 
 • Lower tourist inflow (Option A): Better infrastructure always correlates with *higher* inflow as accessibility increases.
 • Decline in service quality (Option C): On the contrary, infrastructure development usually supports and enhances service quality (e.g., better
 hotels, cleaner airports). 
 • Reduced employment (Option D): Tourism is a labor-intensive sector; better infrastructure leads to more tourists, which *increases* job
 opportunities.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In Indian classical music, Sushira Vadya refers to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In Indian classical music, Sushira Vadya refers to:', '["Instruments producing sound by stretched membranes", "String instruments played with fingers or bow", "Wind instruments where sound is produced by air vibration", "Solid instruments struck together for rhythm"]'::jsonb, 2, 'The correct answer is (C) Wind instruments where sound is produced by air vibration 
 Explanation: 
 • Sushira Vadya is the category of wind instruments in the Natya Shastra''s classification of musical instruments.
 • In these instruments, sound is produced by the vibration of a column of air. The pitch is usually controlled by opening or closing holes on the body
 of the instrument. 
 • Common examples include the Bansuri (flute), Shehnai, Nadaswaram, and Shankh (conch). 
 • These instruments are integral to both Carnatic and Hindustani classical traditions. 
 Information Booster: 
 • Ancient Classification: Bharata Muni in Natya Shastra classified instruments into four groups: Avanaddha (Percussion), Tata (Stringed), Sushira
 (Wind), and Ghana (Solid/Idiophones). 
 • Mechanism: Some use reeds (Shehnai), while others are flute-type (Bansuri) or lip-blown (Shankh). 
 Additional Knowledge: 
 • Avanaddha Vadya (Option A): These are percussion instruments like the Tabla, Mridangam, or Dholak where a membrane is struck.
 • Tata Vadya (Option B): These are chordophones or string instruments like the Veena, Sitar, or Sarangi.
 • Ghana Vadya (Option D): These are idiophones or solid instruments that do not require tuning, like Cymbals (Manjira), Ghatam, or bells.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Replacement-level fertility refers to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Replacement-level fertility refers to:', '["Zero population growth", "Birth rate equal to death rate", "Fertility rate required to replace parents", "Fertility decline in old age"]'::jsonb, 2, 'The correct answer is (C) Fertility rate required to replace parents 
 Explanation: 
 • Replacement-level fertility is the Total Fertility Rate (TFR)—the average number of children born per woman—at which a population exactly replaces
 itself from one generation to the next. 
 • For most developed countries, this rate is roughly 2.1 children per woman. 
 • The ''0.1'' extra is to account for the possibility of children dying before they reach reproductive age or the slight imbalance in male-to-female birth
 ratios. 
 • If TFR falls below 2.1, the population will eventually start to decline (in the absence of migration).
 Information Booster: 
 • India''s Status: According to NFHS-5, India''s TFR has reached 2.0, which is below the replacement level of 2.1.
 • Demographic Momentum: Even if a country reaches 2.1, the population may continue to grow for a few decades because of a large young
 population entering reproductive years. 
 • Global Variation: In developing countries with high infant mortality, the replacement level may be as high as 2.3 or 3.0.
 Additional Knowledge: 
 • Zero population growth (Option A): This is a condition where the population size remains constant; it is the long-term result of maintaining
 replacement-level fertility. 
 • Birth rate equal to death rate (Option B): This is the definition of the ''Rate of Natural Increase'' being zero, which is a mathematical component
 of stable population size. 
 • Fertility decline (Option D): This refers to the physiological process of menopause or aging, not a demographic indicator.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Joint sector enterprises involve:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Joint sector enterprises involve:', '["Only private ownership", "Government and private ownership together", "Complete foreign ownership", "Cooperative societies only"]'::jsonb, 1, 'The correct answer is (B) Government and private ownership together 
 Explanation: 
 • Joint sector enterprises are industries that are owned and managed jointly by the government (state or central) and private individuals or business
 houses. 
 • The objective is to combine the financial resources and social responsibility of the state with the managerial expertise and efficiency of the private
 sector. 
 • Oil India Limited (OIL) is a classic example of a joint sector enterprise in India. 
 • Usually, the government holds a significant portion of the equity (often 26% or more), while the private partner and the public hold the rest.
 Information Booster: 
 • Management: While the government provides the policy framework, the day-to-day management is often left to the private partner to ensure
 efficiency. 
 • Origin: The concept gained prominence in India following the Industrial Policy Resolution of 1956 and later through the Dutt Committee report.
 • Goal: To prevent the concentration of economic power in a few hands while speeding up industrialization.
 Additional Knowledge: 
 • Private Ownership (Option A): This refers to ''Private Sector'' enterprises, where ownership rests solely with individuals or groups (e.g., TATA,
 Reliance). 
 • Foreign Ownership (Option C): These are usually Foreign Direct Investment (FDI) projects or Multi-National Corporations (MNCs).
 • Cooperative Societies (Option D): These are owned and operated by a group of people who are also the producers or consumers of the goods
 (e.g., AMUL).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Article 263 of the Indian Constitution relates to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Article 263 of the Indian Constitution relates to:', '["Emergency provisions", "Inter-State Council", "Finance Commission", "Election Commission"]'::jsonb, 1, 'The correct answer is (B) Inter-State Council 
 Explanation: 
 • Article 263 provides for the establishment of an Inter-State Council to effect coordination between the states and between the Centre and the
 states. 
 • The President can establish such a council if at any time it appears to him that the public interests would be served by its establishment.
 • The Council''s function is to inquire into and advise upon disputes between states, and to discuss subjects in which the states or the Union have a
 common interest. 
 • It was established for the first time in 1990 based on the recommendations of the Sarkaria Commission.
 Information Booster: 
 • Composition: The Prime Minister is the Chairman. It includes Chief Ministers of all states and UTs having legislative assemblies, and Administrators
 of UTs not having assemblies. 
 • Nature: It is a recommendatory body and not a permanent constitutional body (it is ''extra-constitutional'' in the sense that it is created by a
 Presidential Order). 
 • Secretariat: The Inter-State Council Secretariat was set up in 1991. 
 Additional Knowledge: 
 • Emergency provisions (Option A): These are covered under Articles 352 (National), 356 (President''s Rule), and 360 (Financial).
 • Finance Commission (Option C): Established under Article 280 to recommend the distribution of taxes between the Union and States.
 • Election Commission (Option D): Established under Article 324 to conduct and supervise elections in India.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which macromolecule primarily stores genetic information?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which macromolecule primarily stores genetic information?', '["Proteins", "Lipids", "Carbohydrates", "Nucleic acids"]'::jsonb, 3, 'The correct answer is (D) Nucleic acids 
 Explanation: 
 • Nucleic acids, specifically Deoxyribonucleic Acid (DNA) and Ribonucleic Acid (RNA), are the molecules responsible for the storage and expression of
 genetic information. 
 • DNA holds the ''blueprint'' for the development and function of all living organisms. It is composed of nucleotides (sugar, phosphate, and a
 nitrogenous base). 
 • RNA plays a crucial role in translating that genetic code into proteins. 
 • These molecules ensure that hereditary traits are passed from parents to offspring. 
 Information Booster: 
 • Double Helix: The structure of DNA was discovered by Watson and Crick in 1953. 
 • Components: DNA uses bases Adenine (A), Guanine (G), Cytosine (C), and Thymine (T). In RNA, Thymine is replaced by Uracil (U).
 • Genes: A gene is a specific segment of DNA that codes Cfoorp ay rsipgehcti f©ic 2p0ro2t6e Aind.da247
 Additional Knowledge: 
 • Proteins (Option A): These are the ''workhorses'' of the cell, providing structure, acting as enzymes, and facilitating transport, but they do not store
 hereditary info. 
 • Lipids (Option B): These are primarily used for long-term energy storage, insulation, and making up the cell membrane (phospholipids).
 • Carbohydrates (Option C): These are the primary source of immediate energy (glucose) and provide structural support in plants (cellulose).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Given below are two statements: 
 Statement I: The torana of a stupa serves as an ornamental gateway marking the sacred precinct. 
 Statement II: The torana functioned as the chamber where Buddhist relics were preserved. 
 Which of the following statements is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Given below are two statements: 
 Statement I: The torana of a stupa serves as an ornamental gateway marking the sacred precinct. 
 Statement II: The torana functioned as the chamber where Buddhist relics were preserved. 
 Which of the following statements is/are correct?', '["Both statements are true and Statement II is the correct explanation of Statement I", "Both statements are true but Statement II is not the correct explanation of Statement I", "Statement I is true but Statement II is false", "Statement II is true but Statement I is false"]'::jsonb, 2, 'The correct answer is (C) Statement I is true but Statement II is false 
 Explanation: 
 • Statement I is correct: Toranas are the ceremonial gateways positioned at the four cardinal points of a Buddhist Stupa (like the Sanchi Stupa).
 They mark the entrance to the sacred path (Pradakshina Patha). 
 • Statement II is incorrect: The chamber where Buddhist relics (like bone fragments or ash) are preserved is called the Harmika (a square railing
 on top of the dome) or is placed within the Anda (the hemispherical dome) itself. 
 • Toranas are often richly carved with Jataka stories and scenes from the life of the Buddha. 
 Information Booster: 
 • Parts of a Stupa: Anda (Dome), Harmika (Square railing), Yashti (Spire), Chhatri (Umbrella), and Medhi (Circular terrace).
 • Sanchi Toranas: Built during the Satavahana period, these are famous for their elaborate relief sculptures.
 • Symbolism: The Torana represents the passage from the mundane world to the spiritual realm of the Buddha.
 Additional Knowledge: 
 • Relic Casket: The physical remains of Buddha or monks were usually kept in a small casket inside the core of the Anda.
 • Vedika: The railing that surrounds the entire stupa structure, separating the sacred space from the outside world.
 • Pradakshina Patha: The circumambulatory path used by devotees to walk around the stupa in a clockwise direction.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which Veda is mainly concerned with chants and melodies used during sacrificial rituals?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which Veda is mainly concerned with chants and melodies used during sacrificial rituals?', '["Rigveda", "Yajurveda", "Samaveda", "Atharvaveda"]'::jsonb, 2, 'The correct answer is (C) Samaveda 
 Explanation: 
 • The Samaveda is the ''Veda of Melodies and Chants''. It is the third of the four Vedas and is a collection of verses largely taken from the Rigveda but
 set to music. 
 • These melodies (Saman) were intended to be sung by the Udgatri priests during the performance of various sacrifices.
 • It is often regarded as the root of Indian classical music and dance. 
 • It contains about 1,549 verses, all but 75 of which have been taken from the Rigveda. 
 Information Booster: 
 • Structure: It is divided into two parts: Archika (verse collection) and Gana (song books). 
 • Historical Significance: It reflects a transition from simple prayer to complex liturgical singing.
 • Upaveda: The Upaveda of Samaveda is Gandharva Veda, which deals with music and dance. 
 Additional Knowledge: 
 • Rigveda (Option A): The oldest Veda, consisting of 1,028 hymns (Suktas) dedicated to various deities.
 • Yajurveda (Option B): The ''Veda of Rituals''. It contains prose mantras and instructions for performing sacrifices.
 • Atharvaveda (Option D): The ''Veda of Magical Formulas''. It contains charms and spells to ward off evils and diseases.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which scheme focuses on improving soil fertility through balanced nutrient use?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which scheme focuses on improving soil fertility through balanced nutrient use?', '["PMFBY", "PKVY", "Soil Health Card Scheme", "PMKSY"]'::jsonb, 2, 'The correct answer is (C) Soil Health Card Scheme 
 Explanation: 
 • Launched in February 2015, the Soil Health Card (SHC) Scheme is a Ministry of Agriculture and Farmers Welfare initiative.
 • It provides farmers with customized information regarding the nutrient status of their soil and recommendations on the appropriate dosage of
 nutrients to be applied. 
 • The card contains the status of soil with respect to 12 parameters: pH, Electrical Conductivity (EC), Organic Carbon (OC), Nitrogen (N), Phosphorus
 (P), Potassium (K), Sulphur (S), Zinc (Zn), Iron (Fe), Copper (Cu), Manganese (Mn), and Boron (B). 
 • This helps in reducing the overuse of fertilizers like Urea and promotes balanced fertilization. 
 Information Booster: 
 • Cycle: Soil health cards are issued to farmers once every 2 years so that they can monitor changes in soil fertility.
 • Objective: To improve soil health and fertility, thereby increasing crop productivity and reducing the cost of cultivation.
 • Implementation: The state governments lead the implementation with technical support from ICAR and agricultural universities.
 Additional Knowledge: 
 • PMFBY (Option A): Pradhan Mantri Fasal Bima Yojana is an insurance scheme for crops against natural calamities and pests.
 • PKVY (Option B): Paramparagat Krishi Vikas Yojana focuses on promoting organic farming and chemical-free agriculture.
 • PMKSY (Option D): Pradhan Mantri Krishi Sinchayee Yojana focuses on expanding irrigation coverage (''Har Khet Ko Pani'') and improving water
 use efficiency (''Per Drop More Crop'').', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If x = √6 - √2, and y = √5 - √3, then which of the following is true?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If x = √6 - √2, and y = √5 - √3, then which of the following is true?', '["x = y", "x < y", "x > y", "Cannot be determined"]'::jsonb, 2, 'Given: 
 x = 6− 2 
 y = 5− 3 
 Formula Used: 
 ( a− b)2 = a+b−2 ab 
 Solution: 
 x2 = ( 6− 2)2 
 x2 = 6+2−2 12 
 x2 = 8−4 3 
 y2 = ( 5− 3)2 
 y2 = 5+3−2 15 
 y2 = 8−2 15 
 4 3 < 2 15 
 8−4 3 > 8−2 15 
 x2 > y2 => x > y 
 Final Answer: 
 C 
 1 1 1 8', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Evaluate: ÷ ÷ +1− 
 (5 3 ) (10 10 )') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Evaluate: ÷ ÷ +1− 
 (5 3 ) (10 10 )', '["4", "2", "6", "3"]'::jsonb, 1, 'Given: 
 1 1 1 8 
 ÷ ÷ +1− 
 (5 3 ) (10 10 ) 
 Solution: 
 1 1 1 8 
 ÷ ÷ +1− 
 (5 3 ) (10 10 ) 
 1 3 1 8 
 = × ÷ +1− 
 (5 1 ) (10 10 ) 
 3 1 8 
 = ÷ +1− 
 5 (10 10 ) 
 3 1 10 8 
 = ÷ + − 
 5 (10 10 10 ) 
 3 3 
 = ÷ 
 5 10 
 3 10 
 = × 
 5 3 
 30 
 = 
 15 
 = 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Red, blue, green balls are in ratio 2:3:5. If 15 red, 10 blue, unknown green are added, ratio becomes 3:4:6. Green balls added?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Red, blue, green balls are in ratio 2:3:5. If 15 red, 10 blue, unknown green are added, ratio becomes 3:4:6. Green balls added?', '["3", "5", "7", "0"]'::jsonb, 3, 'Given: 
 Red:Blue:Green = 2 : 3 : 5 
 After addition, ratio = 3 : 4 : 6 
 Red added = 15,Blue added = 10,Green added = x 
 Formula Used: 
 Actual quantity = Ratio×Common multiplier 
 Solution: 
 Let initial numbers be 2k,3k,5k 
 After addition: 2k +15,3k +10,5k +x 
 2k +15 3k +10 
 = 
 3 4 
 4(2k +15) = 3(3k +10) 
 8k +60 = 9k +30 
 k = 30 
 2k +15 5k +x 
 = 
 3 6 
 75 150+x 
 = 
 3 6 
 150+x 
 25 = 
 6 
 150+x = 150 
 x = 0 
 Final Answer: 
 0', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P invests ₹30,000 for 12 months, Q invests ₹40,000 for 9 months. What is P''s share of ₹28,000 profit?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'P invests ₹30,000 for 12 months, Q invests ₹40,000 for 9 months. What is P''s share of ₹28,000 profit?', '["\u20b912,000", "\u20b914,000", "\u20b916,000", "\u20b918,000"]'::jsonb, 1, 'Given: 
 P = 30000for 12months 
 Q = 40000for 9months 
 Total profit = 28000 
 Concept Used: 
 Profit is divided in the ratio of capital×time 
 Formula Used: 
 Share ratio = Capital×Time 
 Solution: 
 P’s ratio = 30000×12 = 360000 
 Q’s ratio = 40000×9 = 360000 
 P : Q = 360000 : 360000 = 1 : 1 
 1 
 P’s share = ×28000 
 2 
 P’s share = 14000 
 Final Answer: 
 ₹14000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'M and N start business with capital ratio 4:3. After 5 months, M withdraws ₹8,000, N doubles his. If M invested ₹40,000 and total profit of one year
 is ₹60,000, what is M''s share?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'M and N start business with capital ratio 4:3. After 5 months, M withdraws ₹8,000, N doubles his. If M invested ₹40,000 and total profit of one year
 is ₹60,000, what is M''s share?', '["\u20b928,800", "\u20b933,600", "\u20b925,600", "\u20b935,000"]'::jsonb, 2, 'Given: 
 M : N = 4 : 3 
 M invested 40000 
 Total profit = 60000 
 After 5 months, M withdraws 8000 
 After 5 months, N doubles his capital 
 Concept Used: 
 Partnership — capital×time 
 Formula Used: 
 Profit ratio = Capital×Time 
 Solution: 
 M initial capital = 40000 
 N initial capital = 30000 
 M = 40000×5+32000×7 
 M = 200000+224000 = 424000 
 N = 30000×5+60000×7 
 N = 150000+420000 = 570000 
 M : N = 424000 : 570000 = 212 : 285 
 212 
 M’s share = ×60000 
 212+285 
 212 
 = ×60000 = 25600 
 497 
 Final Answer: 
 ₹25600', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the average of all three-digit numbers divisible by 19?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the average of all three-digit numbers divisible by 19?', '["475", "525", "551", "575"]'::jsonb, 2, 'Given: 
 All three-digit numbers divisible by 19 
 Formula Used: 
 First term+Last term 
 Average = 
 2 
 Solution: 
 19×6 = 114 
 19×52 = 988 
 114+988 
 Average = 
 2 
 1102 
 = = 551 
 2 
 Final Answer: 
 551', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two containers of same volume are 35% and 60% full of water respectively. Then completely filled with milk. After mixing in larger vessel, what %
 is milk?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two containers of same volume are 35% and 60% full of water respectively. Then completely filled with milk. After mixing in larger vessel, what %
 is milk?', '["47.5%", "50%", "52.5%", "55%"]'::jsonb, 2, 'Given: 
 Two containers of equal volume 
 First container has 35% water 
 Second container has 60% water 
 Formula Used: 
 Quantity of milk 
 Percentage = ×100 
 Total mixture 
 Solution: 
 Assume each container = 100 units 
 Milk in first container = 65 
 Milk in second container = 40 
 Total milk = 65+40 = 105 
 Total mixture = 200 
 105 
 Milk % = ×100 
 200 
 = 52.5% 
 Final Answer: 
 52.5%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A shop ordered 8 dozen type-A pens and some dozen type-B pens. Type-A costs 2.5 times type-B per dozen. When delivered, quantities swapped,
 bill increased 50%. Ratio type-A:type-B original?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A shop ordered 8 dozen type-A pens and some dozen type-B pens. Type-A costs 2.5 times type-B per dozen. When delivered, quantities swapped,
 bill increased 50%. Ratio type-A:type-B original?', '["1:1", "4:11", "2:13", "13:12"]'::jsonb, 1, 'Given: 
 Type-A pens = 8dozen 
 Type-B pens = xdozen 
 Cost of A = 2.5×cost of B 
 Bill increases by 50% 
 Formula Used: 
 Cost = Quantity×Rate 
 Solution: 
 Let cost of B = 2 
 Cost of A = 5 
 Original bill = 8×5+x×2 = 40+2x 
 New bill = 8×2+x×5 = 16+5x 
 3 
 16+5x = (40+2x) 
 2 
 16+5x = 60+3x 
 2x = 44 
 x = 22 
 Original ratio = 8 : 22 = 4 : 11 
 Final Answer: 
 4 : 11', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A merchant bought 150 flowers for ₹600. 18 flowers withered. To earn 25% profit on total cost, selling price per flower?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A merchant bought 150 flowers for ₹600. 18 flowers withered. To earn 25% profit on total cost, selling price per flower?', '["\u20b95.26", "\u20b95.56", "\u20b95.68", "\u20b96.25"]'::jsonb, 2, 'Given: 
 Total flowers = 150 
 Total cost = 600 
 Flowers withered = 18 
 Required profit = 25% 
 Formula Used: 
 Profit 
 Selling Price = Cost Price× 1+ 
 ( 100 ) 
 Solution: 
 Flowers sold = 150−18 = 132 
 600 
 Cost price per flower = = 4 
 150 
 125 
 Total SP required = 600× = 750 
 100 
 750 
 SP per flower = 
 132 
 125 
 = 
 22 
 Final Answer: 
 125 
 ≈ ₹5.68 
 22', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A store sells item for ₹W at 20% profit. During sale, marked price becomes ₹1.5W, discount 15%. Profit % during sale?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A store sells item for ₹W at 20% profit. During sale, marked price becomes ₹1.5W, discount 15%. Profit % during sale?', '["27.5%", "32.5%", "42.5%", "53%"]'::jsonb, 3, 'Given: 
 Selling price = Wat 20% profit 
 Marked price = 1.5W 
 Discount = 15% 
 Formula Used: 
 SP−CP 
 Profit % = ×100 
 CP 
 Solution: 
 W 5W 
 CP = = 
 1.2 6 
 85 
 Sale SP = 1.5W × 
 100 
 255W 51W 
 = = 
 200 40 
 51W − 5W 
 Profit % = 40 6 ×100 
 5W 
 6 
 306−200 
 = 240 ×100 
 5 
 6 
 53 
 = ×100 
 100 
 = 53% 
 Final Answer: 
 53%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Solution has acid:water = 6:4. If 5L water added, new ratio is 6:5. Original acid quantity?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Solution has acid:water = 6:4. If 5L water added, new ratio is 6:5. Original acid quantity?', '["15L", "18L", "24L", "30L"]'::jsonb, 3, 'Given: 
 Acid:Water = 6 : 4 
 Water added = 5 
 New ratio = 6 : 5 
 Formula Used: 
 Actual quantity = Ratio×Common multiplier 
 Solution: 
 Let acid = 6x,water = 4x 
 After addition, water = 4x+5 
 6x 6 
 = 
 4x+5 5 
 30x = 24x+30 
 6x = 30 
 x = 5 
 Original acid = 6x = 30 
 Final Answer: 
 30L', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P completes job in 15 days, Q in 20 days. P and Q agree for ₹6,000. With R they finish in 4 days. R''s payment?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'P completes job in 15 days, Q in 20 days. P and Q agree for ₹6,000. With R they finish in 4 days. R''s payment?', '["\u20b91,800", "\u20b93,200", "\u20b92,400", "\u20b92,800"]'::jsonb, 1, 'Given: 
 P = 15days 
 Q = 20days 
 P +Q+R = 4days 
 Total wages = 6000 
 Formula Used: 
 Work = Efficiency×Time 
 Solution: 
 LCM of 15,20,4 = 60 
 Total work = 60units 
 60 
 P = = 4 
 15 
 60 
 Q = = 3 
 20 
 P +Q = 7 
 60 
 P +Q+R = = 15 
 4 
 R = 15−7 = 8 
 Work by P = 4×4 = 16 
 Work by Q = 4×3 = 12 
 Work by R = 4×8 = 32 
 P : Q : R = 16 : 12 : 32 = 4 : 3 : 8 
 8 
 R’s share = ×6000 
 15 
 = 3200 
 Final Answer: 
 ₹3200', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A tank contains liquids A, B, and C in the ratio 8:6:4. 30 liters of the mixture are drained out, after which 12 liters of A and 8 liters of C are added. In
 the final mixture, the quantity of A is 20 liters less than the quantity of B. Find the initial total volume of the mixture in the tank.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A tank contains liquids A, B, and C in the ratio 8:6:4. 30 liters of the mixture are drained out, after which 12 liters of A and 8 liters of C are added. In
 the final mixture, the quantity of A is 20 liters less than the quantity of B. Find the initial total volume of the mixture in the tank.', '["106L", "172L", "102L", "190L"]'::jsonb, 2, 'Given: 
 A : B : C = 8 : 6 : 4 
 30 L drained 
 12 L of A and 8 L of C added 
 Final B = A−20 
 Formula Used: 
 Quantity = Ratio part×Common factor 
 Solution: 
 Let initial total = x 
 Sum of ratio = 18 
 4x x 2x 
 A = ,B = ,C = 
 9 3 9 
 40 20 
 Drained: A = ,B = 10,C = 
 3 3 
 4x 40 4x 4 
 A = − +12 = − 
 9 3 9 3 
 x 
 B = −10 
 3 
 x 4x 64 
 −10 = − 
 3 9 3 
 3x 30 4x 64 
 − = − 
 9 3 9 3 
 34 x 
 = 
 3 9 
 x = 102 
 Final Answer: 
 102L', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Time ratio for X:Y to complete task is 5:3. Y alone takes 15 hours. X and Y together?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Time ratio for X:Y to complete task is 5:3. Y alone takes 15 hours. X and Y together?', '["8.5 hrs", "9.375 hrs", "10 hrs", "11 hrs"]'::jsonb, 1, 'Given: 
 Time ratio of X : Y = 5 : 3 
 Time taken by Y = 15hours 
 Concept Used: 
 Work and time — inverse relation 
 Formula Used: 
 1 
 Work rate = 
 Time 
 Solution: 
 Let time of X = 5k,time of Y = 3k 
 3k = 15 
 k = 5 
 Time of X = 25 
 1 1 
 X = ,Y = 
 25 15 
 1 1 
 X +Y = + 
 25 15 
 8 
 = 
 75 
 1 75 
 1 75 
 Time together = = 
 8/75 8 
 Final Answer: 
 75 
 = 9.375days 
 8', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Three runners on 2.5km circular track start at same point, speeds 8, 10, 12 km/h. From 9am to 3pm, how many times meet at start?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Three runners on 2.5km circular track start at same point, speeds 8, 10, 12 km/h. From 9am to 3pm, how many times meet at start?', '["1 time", "2 times", "5 times", "4 times"]'::jsonb, 2, 'Given: 
 Track length = 2.5 
 Speeds = 8,10,12 
 Time = 6hours 
 Concept Used: 
 Meeting at starting point using LCM 
 Formula Used: 
 Distance 
 Time per round = 
 Speed 
 Solution: 
 2.5 5 
 = 
 8 16 
 2.5 1 
 = 
 10 4 
 2.5 5 
 = 
 12 24 
 5 15 1 12 5 10 
 = , = , = 
 16 48 4 48 24 48 
 LCM of 15,12,10 = 60 
 60 5 
 LCM time = = 
 48 4 
 6 24 
 Meetings in 6 hours = = = 4.8 
 5/4 5 
 Total meetings = 4+1 = 5 
 Final Answer: 
 5', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Circular path 2m wide around park (radius 10m). Area of path?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Circular path 2m wide around park (radius 10m). Area of path?', '["131.1 m\u00b2", "138.2 m\u00b2", "144.5 m\u00b2", "150.7 m\u00b2"]'::jsonb, 1, 'Given: 
 Radius of park = 10 
 Width of path = 2 
 Formula Used: 
 Area of circular ring = π(R2 −r2) 
 Solution: 
 r = 10 
 R = 12 
 Area = π(122 −102) 
 = π(144−100) 
 = 44π 
 22 
 = 44× 
 7 
 968 
 = 
 7 
 Final Answer: 
 968 
 ≈ 138.2m2 
 7 
 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find slope of line perpendicular to y = x + 5 
 3') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Find slope of line perpendicular to y = x + 5 
 3', '["-3", "3", "-1/3", "1/3"]'::jsonb, 0, 'Given: 
 1 
 y = x+5 
 3 
 Concept Used: 
 Slopes of perpendicular lines 
 Formula Used: 
 1 
 m = − 
 ⊥ m 
 Solution: 
 1 
 m = 
 3 
 1 
 m = − 
 ⊥ 
 1/3 
 m = −3 
 ⊥ 
 Final Answer: 
 −3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert 3.2 radians to degrees.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Convert 3.2 radians to degrees.', '["151.25\u00b0", "160\u00b0", "183.27\u00b0", "200\u00b0"]'::jsonb, 2, 'Given: 
 Angle = 3.2radians 
 Concept Used: 
 Conversion of radians to degrees 
 Formula Used: 
 180 
 Degrees = Radians× 
 π 
 Solution: 
 180 
 3.2× 
 π 
 180×7 
 = 3.2× 
 22 
 1260 
 = 3.2× 
 22 
 4032 
 = 
 22 
 = 183.27∘ 
 Final Answer: 
 183.27∘', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the area of a sector of a circle with radius 12 cm and central angle π/5 radians.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Find the area of a sector of a circle with radius 12 cm and central angle π/5 radians.', '["30.16 cm\u00b2", "45.24 cm\u00b2", "60.48 cm\u00b2", "75.6 cm\u00b2"]'::jsonb, 1, 'Given: 
 r = 12 
 π 
 θ = 
 5 
 Formula Used: 
 1 
 Area of a sector in radians = r2θ 
 2 
 Solution: 
 1 π 
 Area = ×122 × 
 2 5 
 1 π 
 = ×144× 
 2 5 
 72 
 72π 
 = 
 5 
 Final Answer: 
 72π 
 = 45.24cm2 
 5', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If tan B = cot(4B - 45°), what is B?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If tan B = cot(4B - 45°), what is B?', '["20\u00b0", "25\u00b0", "30\u00b0", "27\u00b0"]'::jsonb, 3, 'Given: 
 tanB = cot(4B −45∘) 
 Concept Used: 
 cotθ = tan(90∘ −θ) 
 Formula Used: 
 tanA = tanB => A = B 
 Solution: 
 cot(4B −45∘) = tan(90∘ −(4B −45∘)) 
 = tan(135∘ −4B) 
 tanB = tan(135∘ −4B) 
 B = 135∘ −4B 
 5B = 135∘ 
 B = 27∘ 
 Final Answer: 
 27∘', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If two triangles are similar and the ratio of their corresponding altitudes is 3:7, find the ratio of their areas.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If two triangles are similar and the ratio of their corresponding altitudes is 3:7, find the ratio of their areas.', '["3:7", "9:49", "6:14", "9:14"]'::jsonb, 1, 'Given: 
 Ratio of altitudes = 3 : 7 
 Concept Used: 
 In similar triangles, area ratio is square of linear ratio 
 Formula Used: 
 Area ratio = (Linear ratio)2 
 Solution: 
 Linear ratio = 3 : 7 
 Area ratio = 32 : 72 
 = 9 : 49 
 Final Answer: 
 9 : 49', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Given b = √7, what is (b+2)² + (b-2)²?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Given b = √7, what is (b+2)² + (b-2)²?', '["18", "20", "22", "24"]'::jsonb, 2, 'Given: 
 b = 7 
 Formula Used: 
 (a+b)2 +(a−b)2 = 2(a2 +b2) 
 Solution: 
 (b+2)2 +(b−2)2 
 = 2(b2 +22) 
 = 2(7+4) 
 = 2×11 
 = 22 
 Final Answer: 
 22', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Simplify: √72 + √20 - √18') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Simplify: √72 + √20 - √18', '["5\u221a2", "3\u221a2 + 2\u221a5", "6\u221a2", "7\u221a2"]'::jsonb, 1, 'Given: 
 72+ 20− 18 
 Solution: 
 72+ 20− 18 
 = 36×2+ 4×5− 9×2 
 = 6 2+2 5−3 2 
 = (6 2−3 2)+2 5 
 = 3 2+2 5', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the maximum possible length of a chord in a circle with a diameter of 28 cm?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the maximum possible length of a chord in a circle with a diameter of 28 cm?', '["14cm", "21cm", "28cm", "56cm"]'::jsonb, 2, 'Given: 
 Diameter of circle = 28 
 Concept Used: 
 Maximum chord of a circle is its diameter 
 Formula Used: 
 Maximum chord length = Diameter 
 Solution: 
 Maximum chord length = 28 
 Final Answer: 
 28', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If cosA - sinA = √3cos A, what is tanA?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If cosA - sinA = √3cos A, what is tanA?', '["\u221a3", "1", "\u221a3 - 1", "1 - \u221a3"]'::jsonb, 3, 'Given: 
 cosA−sinA = 3cosA 
 Formula Used: 
 sinA 
 tanA = 
 cosA 
 Solution: 
 cosA−sinA = 3cosA 
 cosA− 3cosA = sinA 
 cosA(1− 3) = sinA 
 tanA = 1− 3 
 Final Answer: 
 1− 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitute for: 
 ‘A formal speech or writing that offers elaborate praise for someone’') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Choose the correct one-word substitute for: 
 ‘A formal speech or writing that offers elaborate praise for someone’', '["Dirge", "Panegyric", "Homily", "Monologue"]'::jsonb, 1, 'The correct option is (b). 
 Step-by-step explanation: 
 Panegyric means a formal public speech or written text that gives elaborate praise to a person (प्रशंसात्मक भाषण/लेख, अत्यिधक प्रशंसा).
 It is especially used for praising a leader, hero, or notable personality in a ceremonial or formal manner.
 Example: The writer delivered a panegyric honoring the scientist’s lifetime achievements. 
 Meanings of the other options: 
 Option (a) Dirge: A mournful song or poem for the dead (शोकगीत). 
 Option (c) Homily: A religious sermon or moral lecture (धािमक उपदेश). 
 Option (d) Monologue: A long speech by one person, especially in a play (एकल भाषण). 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 The circular stated that all staff must comply ______ the updated safety guidelines.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 The circular stated that all staff must comply ______ the updated safety guidelines.', '["to", "with", "for", "at"]'::jsonb, 1, 'The correct option is (b). 
 Step-by-step explanation: 
 The verb comply is followed by the preposition with when it means to obey a rule, order, or guideline.
 Correct structure: comply with + noun (िनयमो ंका पालन करना). 
 So the correct sentence is: “All staff must comply with the updated safety guidelines.” 
 Example: All employees must comply with the company’s code of conduct. 
 Why other options are incorrect: 
 Option (a) to: “comply to” is not standard English usage. 
 Option (c) for: “comply for” is incorrect in this context. 
 Option (d) at: “comply at” does not fit grammatically. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He is confident to clear the interview.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He is confident to clear the interview.', '["at clearing the interview", "for clearing the interview", "of clearing the interview", "to clearing the interview"]'::jsonb, 2, 'The correct option is (c). 
 Step-by-step explanation: 
 The sentence uses the adjective confident. After “confident”, the correct preposition is generally of when we talk about being sure of doing
 something. 
 Correct pattern: confident + of + noun/gerund (V1 + ing) / confident that-clause. 
 Therefore, “confident of clearing the interview” is grammatically correct and idiomatic. 
 Grammatical rule used: 
 Adjective + preposition collocation: confident of, afraid of, proud of, capable of, fond of, etc.
 Verb form after preposition: Prepositions are followed by a noun or a gerund (V1 + ing), not by an infinitive in such structures.
 Example: She is confident of winning the competition. 
 Why other options are incorrect: 
 Option (a): “confident at” is not the standard collocation for ability in this context. 
 Option (b): “confident for” is incorrect with this meaning. 
 Option (d): “to clearing” is ungrammatical because “to” here is a preposition-like marker, but the correct collocation is not used; also
 “confident to” is not standard in this structure. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 The committee’s recommendations, striking in both breadth and detail, (1)/ triggered reactions not only from the departments involved (2)/ but
 also from the reviewers who state they (3)/ had not been permitted to examine key files. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 The committee’s recommendations, striking in both breadth and detail, (1)/ triggered reactions not only from the departments involved (2)/ but
 also from the reviewers who state they (3)/ had not been permitted to examine key files. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 2, 'The correct option is (c). 
 Step-by-step explanation: 
 The error is in part (3): “reviewers who state they”. 
 The main verb of the sentence is in the past: “triggered”. Therefore, the reporting about reviewers should also maintain a consistent past-time
 narrative. 
 Using “state” (present tense) creates tense inconsistency in a past narration. It should be “stated” (past) or an equivalent past reporting verb.
 Correct form (one accepted correction): 
 The committee’s recommendations, striking in both breadth and detail, triggered reactions not only from the departments involved but also from the
 reviewers who stated they had not been permitted to examine key files. 
 Grammatical rule used: 
 Tense consistency: In a sentence narrating past events, reporting verbs generally follow past tense unless a universal truth or timeless fact is
 being stated. 
 Example: “The officer reported that the files had been missing for days.” 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 That several civic bodies have revived obsolete regulations (1)/ to curb public criticism does not only indicate administrative expediency (2)/ but
 also weakens the democratic spirit (3)/ that those provisions were intended to safeguard. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 That several civic bodies have revived obsolete regulations (1)/ to curb public criticism does not only indicate administrative expediency (2)/ but
 also weakens the democratic spirit (3)/ that those provisions were intended to safeguard. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 1, 'The correct option is (b). 
 Step-by-step explanation: 
 The error is in part (2): “does not only indicate”. 
 Rule: The correlative structure should be “not only ... but also ...” (or “not merely ... but also ...”). When we use “not only”, the position of “not”
 should directly pair with “only”. 
 In standard formal English, the correct expression is: “does not only” is awkward and non-idiomatic; it should be “not only ... but also ...”
 placed correctly. 
 Correct form: “... does not only indicate ... but also weakens ...” is still less preferred; the best correction is: “... not only indicates ... but also
 weakens ...” or “... indicates not only ... but also ...” depending on emphasis. 
 Improved corrected sentence (one accepted correction): 
 That several civic bodies have revived obsolete regulations to curb public criticism not only indicates administrative expediency but also weakens the
 democratic spirit that those provisions were intended to safeguard. 
 Example of the rule: “The decision not only affected employees but also harmed the company’s reputation.”
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 You must adapt with these changing circumstances.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 You must adapt with these changing circumstances.', '["to these changing circumstances", "adapt these changing circumstances", "adapt to these changing circumstances", "by these changing circumstances"]'::jsonb, 2, 'The correct option is (c). 
 Step-by-step explanation: 
 The highlighted part is: “adapt with these changing circumstances”, which is incorrect because the verb adapt takes the preposition to.
 Correct collocation: adapt to (adjust to) a situation (अनुकू ल होना / ढल जाना). 
 Therefore, the correct replacement is: adapt to these changing circumstances. 
 Grammatical rule used: 
 Verb + preposition pairing: Some verbs require fixed prepositions. “Adapt” is followed by “to”. 
 Example: Employees must adapt to new technology to stay productive. 
 Why other options are incorrect: 
 Option (a): It removes the verb “adapt” and does not give a complete grammatical replacement for the highlighted part.
 Option (b): “adapt these circumstances” is incorrect because “adapt” is generally intransitive in this meaning; we adapt to something.
 Option (d): “adapt by” is not correct for expressing adjustment to circumstances. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This helps a developer define both the structure and actions of an object-focused program. 
 2. Object-Oriented Programming (OOP) is an approach that organizes code around “objects” that bundle data and methods.
 3. A core idea in OOP is the “class,” which serves as a template to create objects. 
 4. The major benefit is that it mirrors real-world entities, making large systems easier to maintain and debug.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. This helps a developer define both the structure and actions of an object-focused program. 
 2. Object-Oriented Programming (OOP) is an approach that organizes code around “objects” that bundle data and methods.
 3. A core idea in OOP is the “class,” which serves as a template to create objects. 
 4. The major benefit is that it mirrors real-world entities, making large systems easier to maintain and debug.', '["2, 3, 1, 4", "3, 2, 1, 4", "2, 1, 3, 4", "4, 2, 3, 1"]'::jsonb, 0, 'The correct option is (a). 
 Step-by-step explanation: 
 A coherent paragraph usually starts with a clear definition or introduction of the topic. Sentence (2) introduces OOP and defines it, so it is the
 best opening. 
 After introducing OOP, the paragraph should explain a core concept of OOP. Sentence (3) naturally follows because it introduces “class” as a
 key idea. 
 Sentence (1) starts with “This”, which must refer to the immediately previous idea (the class as a template). It explains the usefulness of that
 concept, so it logically comes after (3). 
 Finally, sentence (4) gives the major overall benefit of OOP, acting as a concluding statement about why the approach is helpful.
 Logical flow: Definition of OOP (2) → Core concept “class” (3) → Reference-based explanation using “This” (1) → Concluding benefit (4).
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word. 
 DECEITFUL') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word. 
 DECEITFUL', '["Duplicitous", "Underhanded", "Candid", "Crafty"]'::jsonb, 2, 'The correct option is (c). 
 Step-by-step explanation: 
 Deceitful means dishonest and misleading; someone who tricks others intentionally (धोखेबाज़ / कपटी).
 Its antonym should express honesty, openness, and truthfulness. 
 Candid means frank, open, and truthful; speaking honestly without hiding facts (स्पष्टवादी / ईमानदार).
 Example (given word): His deceitful promises convinced many people to trust him wrongly. 
 Example (antonym): She gave a candid answer about her mistakes without making excuses. 
 Synonyms and antonyms set: 
 Synonyms of deceitful: dishonest, fraudulent, tricky, duplicitous. 
 Antonyms of deceitful: candid, honest, sincere, truthful. 
 Meanings of other options: 
 Option (a) Duplicitous: deceitful; two-faced (दोगला / कपटी). 
 Option (b) Underhanded: dishonest and secretive (छलपूण / गुप्त तरीके से बेईमान). 
 Option (d) Crafty: clever in a sly way; cunning (चालाक / धूत). 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Spot the correct spelling of a microchip patterning technique.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Spot the correct spelling of a microchip patterning technique.', '["Nanoimprint lithography", "Nanoimprient lithography", "Nanoimprint lithographie", "Nanoimprnt lithography"]'::jsonb, 0, 'The correct option is (a). 
 Step-by-step explanation: 
 We must identify the correctly spelt technical term used for a microchip patterning method. 
 Nanoimprint lithography is a standard term where: 
 nanoimprint refers to imprinting patterns at nanoscale, and 
 lithography refers to the patterning processC uospeydr iginh mt ©icr 2o0fa2b6r iAcdatdioa2n4.7
 Option (a) matches the accepted spelling: Nanoimprint lithography (नैनोइन्ट िलथोाफी). 
 Why other options are incorrect: 
 Option (b): “Nanoimprient” is misspelt; the correct form is “Nanoimprint”. 
 Option (c): “lithographie” is a wrong variant spelling in this context; the correct English spelling is “lithography”.
 Option (d): “Nanoimprnt” is missing the letter “i”, so it is incorrect. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This mechanism, central to evolution, ensures that individuals best suited to their surroundings survive to reproduce.
 2. Over vast periods, the variety of life emerges through slow and continuous change. 
 3. As a result, beneficial traits gradually become more common within the population. 
 4. The process begins with inherited differences, where certain individuals possess advantages over others.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. This mechanism, central to evolution, ensures that individuals best suited to their surroundings survive to reproduce.
 2. Over vast periods, the variety of life emerges through slow and continuous change. 
 3. As a result, beneficial traits gradually become more common within the population. 
 4. The process begins with inherited differences, where certain individuals possess advantages over others.', '["4, 2, 3, 1", "2, 4, 1, 3", "2, 1, 4, 3", "1, 4, 3, 2"]'::jsonb, 1, 'The correct option is (b). 
 Step-by-step explanation: 
 Sentence (2) sets the broad context of evolution over vast time, so it works best as the opening statement.
 Sentence (4) logically follows because it explains how the evolutionary process begins: inherited differences and advantages.
 Sentence (1) starts with “This mechanism”, which must refer to the mechanism described in (4) (natural selection based on advantages).
 Therefore, (1) comes after (4). 
 Sentence (3) begins with “As a result”, so it must come after the explanation of mechanism (1). It gives the final outcome: beneficial traits
 becoming common. 
 Linking words used for coherence: (1) “This mechanism” connects to (4); (3) “As a result” connects to (1).
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 She bought a ream of printer paper for the office.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the sentence containing the homonym of the highlighted word: 
 She bought a ream of printer paper for the office.', '["The author had to go through reams of notes to write her book.", "He produced reams of paperwork, but none of it was useful.", "The plumber had to ream out the pipes to remove the blockage.", "The admin ordered one ream of A4 sheets for the office."]'::jsonb, 2, 'The correct option is (c). 
 Step-by-step explanation: 
 The highlighted word ream in the question means a bundle of paper sheets, usually 500 sheets (कागज़ का बंडल).
 A homonym is a word that has the same pronunciation but a different meaning (and sometimes different spelling).
 Option (c) uses ream as a verb: “to ream out the pipes”, meaning to enlarge or clean out by boring or scraping (छेद को चौड़ा करना / अंदर से साफ़
 करना). 
 This verb “ream” is pronounced the same as the noun “ream” (paper bundle), so it functions as the homonym.
 Why other options are incorrect: 
 Option (a) and (b): “reams” still refers to large quantities of paper/documents, which is the same meaning category, not a different
 homonymous meaning. 
 Option (d): Uses “ream” in the same meaning as the highlighted word (paper bundle), so it is not the homonym usage.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Change the following from active to passive: 
 The committee has endorsed the revised guidelines.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Change the following from active to passive: 
 The committee has endorsed the revised guidelines.', '["The revised guidelines have been endorsed by the committee.", "The revised guidelines were being endorsed by the committee.", "The revised guidelines had been endorsed by the committee.", "The revised guidelines are endorsed by the committee."]'::jsonb, 0, 'The correct option is (a). 
 Step-by-step explanation: 
 The active sentence is: The committee has endorsed the revised guidelines. 
 The tense is Present Perfect: has/have + V3. 
 Rule for passive (Present Perfect): Object + has/have been + V3 + by + subject. 
 Object in the active sentence is “the revised guidelines”, so it becomes the subject in passive.
 Thus, the correct passive form is: The revised guidelines have been endorsed by the committee. 
 Why other options are incorrect: 
 Option (b): “were being endorsed” is past continuous passive, not present perfect passive. 
 Option (c): “had been endorsed” is past perfect passive, which changes the time reference. 
 Option (d): “are endorsed” is simple present passive, not present perfect passive. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The bridge is reported to have been shut down due to safety concerns.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The bridge is reported to have been shut down due to safety concerns.', '["It is reported that the engineers shut down the bridge due to safety concerns.", "Officials reportedly shut down the bridge because of safety concerns.", "Authorities report that they have shut down the bridge due to safety concerns.", "Safety concerns reportedly shut down the bridge."]'::jsonb, 2, 'The correct option is (c). 
 Step-by-step explanation: 
 The given sentence is in a passive reporting structure: “is reported to have been shut down”. Here, the real doer (agent) is not stated directly.
 To convert such passive reporting structures into an active form, we generally bring a logical subject such as authorities/officials and use a
 reporting verb in the active voice. 
 The phrase “to have been shut down” indicates a completed action in the past (passive perfect infinitive). In active conversion, we express it as a
 completed action, typically using “have shut down” when the reporting is in present relevance. 
 Option (c) correctly changes the structure to an active one: “Authorities report that they have shut down the bridge...” where:
 Subject (doer): Authorities 
 Reporting verb (active): report 
 Action (active): have shut down 
 Reason remains same: due to safety concerns 
 Why other options are incorrect: 
 Option (a): Though grammatically possible, it adds a specific agent “engineers” which is not implied clearly by the original sentence; the
 original is generic (“is reported”), so “authorities” is more suitable. 
 Option (b): This is close in meaning, but it removes the reporting structure clarity and does not mirror the “report” construction as precisely as
 option (c) does. 
 Option (d): It makes “safety concerns” the doer, which is illogical because concerns cannot literally “shut down” a bridge; they can only be the
 reason. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: 
 Rain on someone’s parade') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: 
 Rain on someone’s parade', '["To make something famous", "To spoil or discourage someone\u2019s excitement", "To remove worries completely", "To motivate with great enthusiasm"]'::jsonb, 1, 'The correct option is (b). 
 Meaning and explanation: 
 The idiom “rain on someone’s parade” means to spoil someone’s happiness, excitement, or plans by saying or doing something
 discouraging (िकसी की खुशी पर पानी फे रना). 
 Just as rain can ruin a parade celebration, negative comments or actions can ruin someone’s enthusiasm.
 Example: I was excited about my promotion, but he rained on my parade by pointing out the extra workload.
 Other related idioms and meanings: 
 Spill the beans: to reveal a secret (राज खोल देना). 
 Throw cold water on: to discourage an idea or plan (हतोािहत करना). 
 Down in the dumps: to feel very sad (बहुत उदास होना). 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 Rita said, "I had submitted the assignment."') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 Rita said, "I had submitted the assignment."', '["Rita said that she submitted the assignment.", "Rita said that she has submitted the assignment.", "Rita said that she had submitted the assignment.", "Rita said that she had been submitting the assignment."]'::jsonb, 2, 'The correct option is (c). 
 Step-by-step explanation: 
 The reporting verb is in the past: “Rita said”. Therefore, indirect speech usually requires backshifting of tenses where applicable.
 The direct speech clause is: “I had submitted the assignment.” This is in Past Perfect tense (had + V3).
 Rule: If the direct speech is already in Past Perfect, it generally remains Past Perfect in indirect speech (no further backshift is possible in
 standard rules). 
 Pronoun change: “I” changes to “she” because Rita is the speaker in reported speech. 
 Hence the correct indirect form becomes: Rita said that she had submitted the assignment. 
 Why other options are incorrect: 
 Option (a): Uses simple past “submitted”, which changes the meaning and removes the earlier-completed sense expressed by Past Perfect.
 Option (b): Uses present perfect “has submitted”, which is not consistent with the past reporting verb “said” and also changes the time
 reference. 
 Option (d): Uses past perfect continuous “had been submitting”, which indicates an ongoing action over time, not a completed action as in
 “had submitted”. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: 
 ZENITH') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: 
 ZENITH', '["Outset", "Summit", "Abyss", "Groundwork"]'::jsonb, 1, 'The correct option is (b). 
 Step-by-step explanation: 
 Zenith means the highest point, peak, or the time when something is at its greatest success or power (चरम िबंदु / सवच्च अवस्था).
 So the synonym should also mean the topmost or highest point. 
 Summit means the highest point of a hill/mountain; the peak (िशखर / चोटी), which matches the meaning of zenith.
 Example (given word): The athlete reached the zenith of her career after winning the world championship.
 Example (correct synonym): From the summit, we could see the entire valley clearly. 
 Synonyms and antonyms set: 
 Synonyms: peak, apex, acme, summit. 
 Antonyms: nadir, bottom, low point, base. 
 Meanings of all the other given options: 
 Option (a) Outset: the beginning or start (शुरुआत). 
 Option (c) Abyss: a deep or seemingly bottomless chasm; extreme depth (अथाह गहराई / खाई). 
 Option (d) Groundwork: basic foundation or preparatory work (आधार / तैयारी). 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Identify the misspelt word') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Identify the misspelt word', '["Ubiquitous", "Inconspicuous", "Fastidious", "Supercilous"]'::jsonb, 3, 'The correct option is (d). 
 Step-by-step explanation: 
 We must identify the incorrectly spelt word among the options. 
 Option (d) “Supercilous” is misspelt. The correct spelling is “Supercilious”. 
 Supercilious means behaving as if one is superior to others; proudly arrogant or haughty (अहंकारी / घमंडी).
 Example: His supercilious attitude made it difficult for others to work with him. 
 Parts of speech information: 
 Supercilious is an adjective (it describes a noun: attitude, look, tone, behaviour, etc.). 
 Meanings of all the given options: 
 Option (a) Ubiquitous: present everywhere; widespread (सवापी / हर जगह मौजूद). 
 Option (b) Inconspicuous: not easily seen or noticed; not attracting attention (अदृश्य-सा / ान न खीचं ने वाला).
 Option (c) Fastidious: very careful and particular about cleanliness and details; hard to please (बहुत चुजी / बारीकी पसंद).
 Option (d) Supercilous: incorrect spelling; correct is supercilious (अहंकारी / घमंडी). 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 Her conclusion was bold and diametrically _____ the earlier findings of the committee.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 Her conclusion was bold and diametrically _____ the earlier findings of the committee.', '["at odds with", "along with", "in tune with", "aside from"]'::jsonb, 0, 'The correct option is (a). 
 Step-by-step explanation: 
 The phrase “diametrically” means completely or totally, usually used with “opposed” or an expression showing strong disagreement.
 So the blank must take a phrase that conveys complete disagreement with the earlier findings. 
 “At odds with” means in conflict with / in disagreement with (मतभेद म / िवरोध म), which matches the idea of being diametrically opposed.
 Why other options are incorrect: 
 Option (b) “along with” means together with, which gives the opposite meaning. 
 Option (c) “in tune with” means in agreement with, which contradicts “diametrically”. 
 Option (d) “aside from” means except for, which does not express opposition. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The professor remarked that the sun rises in the east.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The professor remarked that the sun rises in the east.', '["\"The sun will rise in the east,\" remarked the professor.", "\"The sun rises in the east,\" the professor remarked.", "\"The sun had risen in the east,\" remarked the professor.", "\"The sun is rising in the east,\" remarked the professor."]'::jsonb, 1, 'The correct option is (b). 
 Step-by-step explanation: 
 The indirect sentence is: The professor remarked that the sun rises in the east. 
 This statement is a universal truth (a scientific fact). For universal truths, the tense generally does not change even in reported speech.
 While converting to direct speech, we express the universal truth in simple present: “The sun rises in the east.”
 Option (b) correctly uses the present tense and proper punctuation for direct speech. 
 Rule used (universal truth): Universal truths remain in simple present in both direct and indirect speech.
 Example: Indirect: He said that water boils at 100°C. Direct: He said, “Water boils at 100°C.” 
 Why other options are incorrect: 
 Option (a): “will rise” changes the statement into a future prediction, not a universal truth. 
 Option (c): “had risen” incorrectly shifts to past perfect and changes the sense. 
 Option (d): “is rising” is present continuous, which is not used for universal truths in this context.
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 The reporter declined to ______ her informants even after intense questioning.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 The reporter declined to ______ her informants even after intense questioning.', '["hand out", "turn over", "give away", "back down"]'::jsonb, 2, 'The correct option is (c). 
 Step-by-step explanation: 
 The sentence means the reporter refused to reveal the identity of her informants. 
 “Give away” means to reveal, disclose, or betray information (राज खोल देना / उजागर करना). 
 So “declined to give away her informants” correctly conveys that she did not disclose who they were.
 Why other options are incorrect: 
 Option (a) hand out: to distribute (िवतरत करना), not to reveal identities. 
 Option (b) turn over: to hand something to authorities / to flip (सौपं देना/पलटना); not the best fit for “reveal identities” in this context.
 Option (d) back down: to withdraw from a position (पीछे हटना), which does not fit the object “her informants”.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following will fill the blanks? 
 mn, op, __, st, uv') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which of the following will fill the blanks? 
 mn, op, __, st, uv', '["qr", "pq", "rs", "tu"]'::jsonb, 0, 'Given: mn, op, __, st, uv 
 Logic: Letters are increasing + 2 place. 
 m + 2 = o, o + 2 = q, q + 2 = s, s + 2 = u 
 n + 2 = p, p + 2 = r, r + 2 = t, t + 2 = v 
 So, the missing term is qr. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Arrange the following words in dictionary order and choose the second word. 
 apple, ape, april, ant') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Arrange the following words in dictionary order and choose the second word. 
 apple, ape, april, ant', '["ant", "ape", "apple", "april"]'::jsonb, 1, 'Given: apple, ape, april, ant 
 After common first letter, compare the next differing letter. 
 ant (a n t) 
 ape (a p e) 
 apple (a p p l e) 
 april (a p r i l) 
 The dictionary order: ant → ape → apple → april 
 So, ape is the second word. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Apply the same pattern: 
 DOG → FQI 
 CAT → ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Apply the same pattern: 
 DOG → FQI 
 CAT → ?', '["ECV", "ECW", "DBU", "EBU"]'::jsonb, 0, 'Given: 
 DOG → FQI 
 CAT → ? 
 Logic: Letters are increasing + 2 place. 
 For, DOG → FQI 
 D + 2 = F, O + 2 = Q, G + 2 = I 
 Similarly, 
 CAT → ? 
 C + 2 = E, A + 2 = C, T + 2 = V 
 So, CAT → ECV 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Complete the analogy: 
 Write : Pen :: Draw : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Complete the analogy: 
 Write : Pen :: Draw : ?', '["Brush", "Paper", "Color", "Board"]'::jsonb, 0, 'Given: Write : Pen :: Draw : ? 
 A pen is the tool used to write. 
 Similarly, 
 Draw : ? 
 A brush is a tool used to draw. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P is Q’s mother. R is P’s brother. How is R related to Q?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'P is Q’s mother. R is P’s brother. How is R related to Q?', '["Father", "Uncle", "Brother", "Cousin"]'::jsonb, 1, 'Given: 
 P is Q’s mother. 
 R is P’s brother. 
 From the given information blood relation diagram will be. 
 So, R is the uncle of Q. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the letters of the word IMPORTANT are arranged alphabetically, how many letters are between P and T (1st from left) ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'If the letters of the word IMPORTANT are arranged alphabetically, how many letters are between P and T (1st from left) ?', '["1", "2", "3", "4"]'::jsonb, 0, 'Given: IMPORTANT 
 Given Letters IMPORTANT 
 Alphabetical OrderA I MNOPRTT 
 New word: A, I, M, N, O, P, R, T, T 
 P → 6th position 
 T → 8th and 9th positions 
 Letters between P (6th) and first T (8th): 
 7th position → R 
 Number of letters between P and T = 1 
 So, 1 letters are between P and T. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Using the same logic: If A = 1, Z = 26, then CAT = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Using the same logic: If A = 1, Z = 26, then CAT = ?', '["24", "46", "48", "50"]'::jsonb, 0, 'Given: If A = 1, Z = 26, then CAT = ? 
 Logic: Add the place value of letters. 
 For, A = 1 
 A = Z 
 For, Z = 6 
 Z = 6 
 Similarly, 
 CAT = ? 
 C = 3, A = 1, T = 20 
 3 + 1 + 20 = 24 
 So, CAT = 24 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘+’ means ‘-’, ‘-’ means ‘×’, ‘×’ means ‘÷’ and ‘÷’ means ‘+’, then find the value of: 8 + 4 - 12 × 6 ÷ 3') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘+’ means ‘-’, ‘-’ means ‘×’, ‘×’ means ‘÷’ and ‘÷’ means ‘+’, then find the value of: 8 + 4 - 12 × 6 ÷ 3', '["6", "8", "3", "10"]'::jsonb, 2, 'Given: 8 + 4 - 12 × 6 ÷ 3? 
 Given Sign+-×÷ 
 New Sign -×÷+ 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 New equation: 8 - 4 × 12 ÷ 6 + 3 = ? 
 8 - 4 × 2 + 3 = ? 
 8 - 8 + 3 = ? 
 11 - 8 = ? 
 ? = 3 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: 
 The office remains open from 10 AM to 6 PM. 
 Conclusions: 
 I. Employees cannot enter before 10 AM. 
 II. Office is closed after 6 PM.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statement: 
 The office remains open from 10 AM to 6 PM. 
 Conclusions: 
 I. Employees cannot enter before 10 AM. 
 II. Office is closed after 6 PM.', '["Only I follows", "Only II follows", "Both I and II follow", "Neither I nor II follows"]'::jsonb, 2, 'Statement: 
 The office remains open from 10 AM to 6 PM. 
 Conclusions: 
 I. Employees cannot enter before 10 AM. 
 If the office opens at 10 AM, it implies it is not open before 10 AM → Conclusion I follows. 
 II. Office is closed after 6 PM. 
 If the office closes at 6 PM, it implies it is closed after 6 PM → Conclusion II follows. 
 So, Both I and II follows. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: 
 Online education is growing rapidly because of easy internet access. 
 Assumptions: 
 I. Internet access is available to many people. 
 II. People prefer online education over traditional methods.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statement: 
 Online education is growing rapidly because of easy internet access. 
 Assumptions: 
 I. Internet access is available to many people. 
 II. People prefer online education over traditional methods.', '["Only I is implicit", "Only II is implicit", "Both I and II are implicit", "Neither I nor II is implicit"]'::jsonb, 0, 'Statement: 
 Online education is growing rapidly because of easy internet access. 
 Assumptions: 
 I. Internet access is available to many people. (Implicit) 
 The statement directly mentions easy internet access as the reason for growth. This clearly assumes that internet access is widely available.
 II. People prefer online education over traditional methods. (Not implicit) 
 Growth due to internet access does not necessarily mean preference over traditional education. Online education may grow due to convenience or
 necessity, not preference. 
 So, Only I is implicit. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the odd one out.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Find the odd one out.', '["3 \u00d7 4 = 12", "5 \u00d7 6 = 30", "7 \u00d7 8 = 54", "9 \u00d7 2 = 18"]'::jsonb, 2, 'Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 Now, we check each options. 
 Option (a): 3 × 4 = 12 
 12 = 12 
 Option (b): 5 × 6 = 30 
 30 = 30 
 Option (c): 7 × 8 = 54 
 56 = 54 
 Option (d): 9 × 2 = 18 
 18 = 18 
 So, 7 × 8 = 54 is odd one out. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the person who does not belong to the group:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Find the person who does not belong to the group:', '["Isaac Newton", "Albert Einstein", "Marie Curie", "Leonardo da Vinci"]'::jsonb, 3, 'Isaac Newton, Albert Einstein and Marie Curie are primarily known as scientists (physics/chemistry).
 Leonardo da Vinci was a Renaissance artist, painter, and inventor, not primarily a scientist. 
 So, Leonardo da Vinci is odd one out. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘×’ means ‘+’ and ‘+’ means ‘-’, which equation is incorrect?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘×’ means ‘+’ and ‘+’ means ‘-’, which equation is incorrect?', '["8 \u00d7 3 + 2 = 9", "6 \u00d7 4 + 1 = 9", "7 \u00d7 2 + 3 = 8", "9 \u00d7 1 + 4 = 6"]'::jsonb, 2, 'Given: 
 Given Sign×+ 
 New Sign+- 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 Now, we check each options. 
 Option (a): 8 × 3 + 2 = 9 
 New equation: 8 + 3 - 2 = 9 
 11 - 2 = 9 
 9 = 9 
 Option (b): 6 × 4 + 1 = 9 
 New equation: 6 + 4 - 1 = 9 
 10 - 1 = 9 
 9 = 9 
 Option (c): 7 × 2 + 3 = 8 
 New equation: 7 + 2 - 3 = 8 
 9 - 3 = 8 
 6 = 8 
 Option (d): 9 × 1 + 4 = 6 
 New equation: 9 + 1 - 4 = 6 
 10 - 4 = 6 
 6 = 6 
 So, 7 × 2 + 3 = 8 is incorrect. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In a zoo, there are only deer and birds. Total heads = 36 and total legs = 100. How many birds are there?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In a zoo, there are only deer and birds. Total heads = 36 and total legs = 100. How many birds are there?', '["20", "16", "18", "22"]'::jsonb, 3, 'Given: 
 Total heads = 36 and total legs = 100. 
 In a zoo, there are only deer and birds. 
 Solution: 
 Deer = D (4 legs each) 
 Birds = B (2 legs each) 
 Heads equation: 
 D + B = 36 → (1) 
 Legs equation: 
 4D + 2B = 100 → (2) 
 Divide equation (2) by 2: 
 2D + B = 50 → (3) 
 Subtract (1) from (3): 
 (2D + B) - (D + B) = 50 - 36 
 D = 14 
 Now find birds: 
 B = 36 - 14 = 22 
 So, 22 birds are there. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Complete the pattern: 
 5, 11, 23, 47, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Complete the pattern: 
 5, 11, 23, 47, ?', '["93", "95", "96", "97"]'::jsonb, 1, 'Given: 5, 11, 23, 47, ? 
 Logic: Numbers are multiply by 2 and + 1. 
 5 × 2 + 1 = 11 
 11 × 2 + 1 = 23 
 23 × 2 + 1 = 47 
 47 × 2 + 1 = 95 
 So, the missing term is 95. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following will replace the question mark? 
 Alpha, Beta, Gamma, Delta, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which of the following will replace the question mark? 
 Alpha, Beta, Gamma, Delta, ?', '["Theta", "Epsilon", "Zeta", "Sigma"]'::jsonb, 1, 'Given: Alpha, Beta, Gamma, Delta, ? 
 Logic: These are Greek alphabets in correct sequence: 
 Alpha 
 Beta 
 Gamma 
 Delta 
 Epsilon 
 So, the missing term is Epsilon. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A says, “My father’s only daughter is B.” How is A related to B?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'A says, “My father’s only daughter is B.” How is A related to B?', '["Father", "Sister", "Brother", "Son"]'::jsonb, 2, 'Given: 
 A says, “My father’s only daughter is B.” 
 From the given information blood relation diagram will be. 
 So, A is the brother of B. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What comes next? 
 2, 8, 64, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What comes next? 
 2, 8, 64, ?', '["128", "256", "512", "1024"]'::jsonb, 3, 'Given: 2, 8, 64, ? 
 Logic: Each term is multiplied by the next power of 2. 
 2 × 4 = 8 
 8 × 8 = 64 
 64 × 16 = 1024 
 So, the missing term is 1024. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which is the 3rd last word in the sentence: "Learning new skills improves confidence steadily"?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Which is the 3rd last word in the sentence: "Learning new skills improves confidence steadily"?', '["improves", "confidence", "steadily", "skills"]'::jsonb, 0, 'Given: 
 "Learning new skills improves confidence steadily". 
 Solution: 
 Words in order: Learning, new, skills, improves, confidence, steadily 
 Counting from the end: 
 1st last → steadily 
 2nd last → confidence 
 3rd last → improves 
 So, improves is the 3rd last word in the sentence. 
 Thus, correct ption is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the value of middle if Left = 10, Right = 26, and Middle is the average of both?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the value of middle if Left = 10, Right = 26, and Middle is the average of both?', '["16", "18", "20", "22"]'::jsonb, 1, 'Given: 
 If Left = 10, Right = 26 
 Solution: 
 Middle is the average of Left and Right. 
 10+26 36 
 Middle = = = 18 
 2 2 
 So, 18 is the value of middle. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘@’ means ‘+’, ‘#’ means ‘×’, then find the value of: 6 @ 4 # 3?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘@’ means ‘+’, ‘#’ means ‘×’, then find the value of: 6 @ 4 # 3?', '["18", "30", "24", "36"]'::jsonb, 0, 'Given: 6 @ 4 # 3? 
 Given Symbol@# 
 New Sign +× 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 New equation: 6 + 4 × 3 = ? 
 6 + 12 = ? 
 ? = 18 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which feature is most associated with Baul folk music of Bengal?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which feature is most associated with Baul folk music of Bengal?', '["Strict classical grammar", "Devotional and philosophical lyrics", "Military band instruments", "Only instrumental pieces"]'::jsonb, 1, 'The correct answer is (B) Devotional and philosophical lyrics 
 Explanation: 
 • Baul is a group of mystic minstrels from the Bengal region (West Bengal and Bangladesh). 
 • Their music is characterized by soul-stirring lyrics that focus on themes of love, humanity, and the search for the ''Man of the Heart'' (Moner
 Manush). 
 • Baul philosophy transcends organized religion, focusing on a personal, internal connection with the divine.
 • They typically perform while wandering, using simple instruments like the Ektara (one-stringed instrument) and Dubki.
 Information Booster: 
 • UNESCO Recognition: The Baul tradition was included in the ''Proclamation of Masterpieces of the Oral and Intangible Heritage of Humanity'' by
 UNESCO in 2005. 
 • Lalon Shah: He is considered the most iconic Baul saint and composer in history. 
 • Influence: Baul music significantly influenced the poetry and music of Rabindranath Tagore. 
 Additional Knowledge: 
 • Strict classical grammar (Option A): Baul is a folk tradition; it is spontaneous and does not follow the rigid rules of Hindustani or Carnatic
 classical music. 
 • Military instruments (Option C): Bauls use simple, indigenous instruments like the Ektara and Khamak, not brass bands or military percussion.
 • Only instrumental (Option D): Baul music is primarily vocal; the instruments are used to provide a rhythmic and melodic accompaniment to the
 profound lyrics.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Kaladan Multi-Modal Project connects India with which neighboring country?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Kaladan Multi-Modal Project connects India with which neighboring country?', '["Nepal", "Bhutan", "Myanmar", "Sri Lanka"]'::jsonb, 2, 'The correct answer is (C) Myanmar 
 Explanation: 
 • The Kaladan Multi-Modal Transit Transport Project is designed to connect the eastern Indian seaport of Kolkata with Sittwe seaport in Rakhine State,
 Myanmar by sea. 
 • In Myanmar, it will then link Sittwe seaport to Paletwa in Chin State via the Kaladan river boat route, and then from Paletwa by road to Mizoram
 state in Northeast India. 
 • The project aims to reduce the distance from Kolkata to Mizoram and provide an alternative route to the Northeast, bypassing the congested
 ''Siliguri Corridor'' (Chicken''s Neck). 
 • It is a crucial part of India''s ''Act East Policy''. 
 Information Booster: 
 • Sittwe Port: This port in Myanmar was built with Indian assistance specifically for this project. 
 • Strategic Importance: It helps in the economic development of the landlocked North-Eastern states of India.
 • Route Components: Kolkata -> Sittwe (Sea) -> Paletwa (River) -> Mizoram (Road). 
 Additional Knowledge: 
 • Nepal (Option A): Connected via Integrated Check Posts (ICPs) and railway projects like Jaynagar-Kurtha, but doesn''t involve sea/river multi-
 modal transit like Kaladan. 
 • Bhutan (Option B): India helps with road and hydropower projects, but Kaladan is specific to the Myanmar route.
 • Sri Lanka (Option D): While maritime ties are strong, multi-modal connectivity projects like Kaladan are aimed at the land-linked Northeast.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which Indian leader received the Nobel Peace Prize in 2014?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which Indian leader received the Nobel Peace Prize in 2014?', '["Narendra Modi", "Kailash Satyarthi", "Manmohan Singh", "Amartya Sen"]'::jsonb, 1, 'The correct answer is (B) Kailash Satyarthi 
 Explanation: 
 • Kailash Satyarthi is an Indian social reformer and child rights activist who campaigned against child labor in India and advocated for the universal
 right to education. 
 • He was awarded the 2014 Nobel Peace Prize jointly with Malala Yousafzai of Pakistan ''for their struggle against the suppression of children and
 young people and for the right of all children to education''. 
 • He founded the Bachpan Bachao Andolan (Save the Childhood Movement) in 1980. 
 • His work has led to the rescue of tens of thousands of children from bonded labor and trafficking. 
 Information Booster: 
 • Global March Against Child Labour: Satyarthi led a global march in 1998 across 103 countries to demand a new international law on the worst
 forms of child labor. 
 • GoodWeave International: He also started ''GoodWeave'', a labeling system that guarantees rugs are made without child labor.
 • Nobel Lecture: In his speech, he famously said, ''I represent here the sound of silence'' and ''Let us democratize knowledge''.
 Additional Knowledge: 
 • Narendra Modi (Option A): While a prominent leader, he has not received the Nobel Peace Prize; he received the Seoul Peace Prize in 2018.
 • Manmohan Singh (Option C): Former PM of India; he has received various international honors for economics and governance but not a Nobel
 Prize. 
 • Amartya Sen (Option D): He received the Nobel Memorial Prize in Economic Sciences in 1998, not the Peace Prize in 2014.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Teesta River is a tributary of which river system?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The Teesta River is a tributary of which river system?', '["Ganga", "Brahmaputra", "Narmada", "Godavari"]'::jsonb, 1, 'The correct answer is (B) Brahmaputra 
 Explanation: 
 • The Teesta River originates from the Tso Lhamo Lake (Pahunri glacier) in the North Sikkim Himalayas.
 • It flows through Sikkim and West Bengal before entering Bangladesh. 
 • In Bangladesh, it joins the Brahmaputra River (known as the Jamuna in Bangladesh) as a right-bank tributary.
 • Historically, the Teesta used to flow into the Ganga, but after a major flood in 1787, it changed its course to join the Brahmaputra.
 Information Booster: 
 • Lifeline of Sikkim: Teesta is considered the lifeline of the state of Sikkim. 
 • Water Dispute: There is a long-standing water-sharing dispute between India and Bangladesh regarding the Teesta''s waters.
 • Course: It carves deep gorges in the Himalayas and provides fertile plains in North Bengal. 
 Additional Knowledge: 
 • Ganga (Option A): While Teesta was a tributary of the Ganga in the 18th century, it is now part of the Brahmaputra system.
 • Narmada (Option C): A west-flowing river in Central India, entirely unconnected to the Himalayan Teesta.
 • Godavari (Option D): A peninsular river flowing from Maharashtra to the Bay of Bengal, nowhere near the Teesta''s Himalayan drainage basin.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements is/are correct? 
 1.Money Bills can be introduced only in Lok Sabha. 
 2. Rajya Sabha can amend a Money Bill.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following statements is/are correct? 
 1.Money Bills can be introduced only in Lok Sabha. 
 2. Rajya Sabha can amend a Money Bill.', '["Only 1", "Only 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 0, 'The correct answer is (A) Only 1 
 Explanation: 
 • Statement 1 is correct: According to Article 110 of the Constitution, a Money Bill can only be introduced in the Lok Sabha (the Lower House) on
 the recommendation of the President. 
 • Statement 2 is incorrect: The Rajya Sabha has restricted powers regarding Money Bills. It cannot reject or amend a Money Bill. It can only make
 recommendations and must return the bill to the Lok Sabha within 14 days. 
 • If the Lok Sabha accepts any of the recommendations, the bill is deemed to have been passed by both Houses in the modified form. If the Lok
 Sabha does not accept any recommendations, it is deemed passed in its original form. 
 Information Booster: 
 • Speaker''s Authority: The Speaker of the Lok Sabha has the final authority to decide whether a bill is a Money Bill or not, and his decision cannot
 be questioned in court. 
 • Joint Sitting: There is no provision for a joint sitting of both houses in the case of a Money Bill.
 • Article 109: Lays down the special procedure in respect of Money Bills. 
 Additional Knowledge: 
 • Option B and C: These are incorrect because the Rajya Sabha is intentionally kept weaker in financial matters to ensure the executive (responsible
 to the Lok Sabha) can function effectively. 
 • Option D: Incorrect because Statement 1 is a fundamental constitutional fact regarding Indian legislative procedure.
 • President''s Role: The President cannot return a Money Bill for reconsideration; he can either give his assent or withhold it.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In basketball, which of the following is considered a violation?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In basketball, which of the following is considered a violation?', '["Dribbling the ball", "Passing to a teammate", "Running without dribbling the ball", "Shooting from outside the arc"]'::jsonb, 2, 'The correct answer is (C) Running without dribbling the ball 
 Explanation: 
 • Running with the ball without dribbling is a violation known as ''Traveling''. 
 • In basketball, a player must dribble (bounce) the ball with one hand while moving. If they stop dribbling, they can only take two steps before they
 must pass or shoot. 
 • Other common violations include ''Double Dribble'' (dribbling, stopping, and starting again) and ''Backcourt violation'' (taking the ball back over the
 center line after crossing it). 
 • Violations result in a loss of possession, and the ball is awarded to the opposing team for a throw-in from the sidelines.
 Information Booster: 
 • Three-Second Rule: An offensive player cannot remain in the opponent''s restricted area (the ''key'') for more than three seconds.
 • Shot Clock: Teams usually have 24 seconds to attempt a shot that hits the rim. 
 • Personal Foul: Unlike a violation, a foul involves illegal physical contact (like hitting or pushing) and can lead to free throws.
 Additional Knowledge: 
 • Dribbling (Option A): This is the fundamental way to move the ball and is perfectly legal. 
 • Passing (Option B): A core tactical move to move the ball between players. 
 • Shooting (Option D): This is the objective of the game. A shot from outside the three-point arc earns three points.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Regulating Act of 1773 mainly aimed to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Regulating Act of 1773 mainly aimed to:', '["End Company trade in India", "Strengthen parliamentary control over the Company", "Introduce local self-government", "Promote Indian industries"]'::jsonb, 1, 'The correct answer is (B) Strengthen parliamentary control over the Company 
 Explanation: 
 • The Regulating Act of 1773 was the first step taken by the British Government to control and regulate the affairs of the East India Company (EIC) in
 India. 
 • It recognized, for the first time, the political and administrative functions of the Company. 
 • It laid the foundations of central administration in India by making the Governors of Bombay and Madras subordinate to the Governor-General of
 Bengal. 
 • The act also sought to address the corruption of Company officials and the financial crisis the EIC was facing at the time.
 Information Booster: 
 • Governor-General: It designated the Governor of Bengal as the ''Governor-General of Bengal''. Warren Hastings was the first to hold this title.
 • Supreme Court: It provided for the establishment of a Supreme Court at Calcutta (1774), comprising one Chief Justice and three other judges.
 • Court of Directors: The governing body of the Company was required to report on its revenue, civil, and military affairs in India to the British
 Treasury. 
 Additional Knowledge: 
 • End Company trade (Option A): This did not happen until the Charter Act of 1833 (ending all trade) and the Charter Act of 1813 (ending the
 monopoly except for tea and China). 
 • Local self-government (Option C): This concept was popularized much later, notably by Lord Ripon in the 1880s.
 • Promote Indian industries (Option D): On the contrary, British acts during this era generally favored British trade and often led to the de-
 industrialization of traditional Indian sectors.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which harvest festival of Assam is celebrated with community feasts and bonfires in January?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which harvest festival of Assam is celebrated with community feasts and bonfires in January?', '["Rongali Bihu", "Kongali Bihu", "Bhogali Bihu", "Kati Bihu"]'::jsonb, 2, 'The correct answer is (C) Bhogali Bihu 
 Explanation: 
 • Bhogali Bihu, also known as Magh Bihu, is celebrated in mid-January. It marks the end of the harvesting season.
 • Since the granaries are full, the festival is characterized by feasting (the word ''Bhoga'' comes from ''Bhog'', meaning eating/enjoyment).
 • On the eve of the festival (Uruka), people build temporary huts called ''Meji'' and ''Bhelaghar'' from bamboo and thatch, where they cook and feast.
 • The next morning, the ''Meji'' is set on fire as an offering to Agni (the Fire God) to mark the start of the festival.
 Information Booster: 
 • Three Bihus: Assam celebrates three types of Bihu: Rongali (April - New Year), Kongali (October - Prayer for crops), and Bhogali (January - Harvest).
 • Similar Festivals: Bhogali Bihu coincides with Makar Sankranti in North India, Pongal in Tamil Nadu, and Lohri in Punjab.
 • Food: Special rice cakes called ''Pitha'' and sweets made of sesame (Til Pitha) and jaggery are prepared.
 Additional Knowledge: 
 • Rongali Bihu (Option A): The most important one, celebrated in mid-April to mark the Assamese New Year and the onset of spring.
 • Kongali/Kati Bihu (Option B/D): Celebrated in mid-October. It is a somber occasion as granaries are empty; people light lamps (Saki) in front of
 the Tulsi plant to pray for a good harvest.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Increased ionization in the ionosphere mainly affects:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Increased ionization in the ionosphere mainly affects:', '["Ocean tides", "Radio communication", "Soil fertility", "Rainfall"]'::jsonb, 1, 'The correct answer is (B) Radio communication 
 Explanation: 
 • The ionosphere is a region of the upper atmosphere (from about 60 km to 1,000 km) that is ionized by solar radiation.
 • This layer contains a high concentration of free electrons and ions. These charged particles have the property of reflecting radio waves back to
 Earth. 
 • This reflection (skywave propagation) allows for long-distance radio communication beyond the horizon.
 • Increased ionization, often caused by solar flares or sunspot activity, can disturb this layer, leading to radio blackouts or interference in
 communication signals. 
 Information Booster: 
 • Layers: The ionosphere includes the D, E, and F layers. The F layer (Appleton-Barnett layer) is most important for long-distance radio transmission.
 • Aurora: The ionosphere is also where beautiful light displays like the Aurora Borealis (Northern Lights) occur due to interactions with charged solar
 particles. 
 • GPS: Changes in the ionosphere can also cause delays in GPS signals, affecting navigation accuracy.
 Additional Knowledge: 
 • Ocean tides (Option A): Tides are caused by the gravitational pull of the Moon and the Sun, not atmospheric ionization.
 • Soil fertility (Option C): Determined by organic matter, minerals, and microbial activity in the lithosphere; the ionosphere has no direct impact on
 soil. 
 • Rainfall (Option D): This occurs in the troposphere (the lowest layer) and is driven by the water cycle, not the ionosphere.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements is/are correct? 
 1. Kuchipudi originated in Andhra Pradesh. 
 2. It is performed only by men.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following statements is/are correct? 
 1. Kuchipudi originated in Andhra Pradesh. 
 2. It is performed only by men.', '["Only 1", "Only 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 0, 'The correct answer is (A) Only 1 
 Explanation: 
 • Statement 1 is correct: Kuchipudi is one of the eight major Indian classical dances. It originated in a village named Kuchipudi in the Krishna
 district of Andhra Pradesh. 
 • Statement 2 is incorrect in the modern context: Historically, Kuchipudi was performed only by male Brahmins (known as Bhagavatulu).
 However, over time, women began to learn and perform it, and today, it is predominantly performed by female dancers. Therefore, saying it is
 performed ''only by men'' is factually incorrect for current times. 
 • The dance is known for its graceful movements and the use of both Lasya (graceful) and Tandava (vigorous) elements.
 Information Booster: 
 • Tarangam: A unique feature where the dancer performs while standing on the rim of a brass plate, often while balancing a pot of water on the
 head. 
 • Siddhendra Yogi: He is considered the founder/systematizer of the modern version of Kuchipudi. 
 • Language: The lyrics used in Kuchipudi are typically in Telugu. 
 Additional Knowledge: 
 • Option B: Incorrect because it ignores the significant participation of women in the last century. 
 • Option C: Incorrect because Statement 2 is too restrictive and outdated. 
 • Comparison: Like Bharatanatyam, it involves both Nritta (pure dance), Nritya (expression), and Natya (drama).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Mars Orbiter Mission of India is popularly known as:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Mars Orbiter Mission of India is popularly known as:', '["Chandrayaan", "Gaganyaan", "Mangalyaan", "Suryaan"]'::jsonb, 2, 'The correct answer is (C) Mangalyaan 
 Explanation: 
 • The Mars Orbiter Mission (MOM), also called Mangalyaan, was launched by the Indian Space Research Organisation (ISRO) on 5th November 2013.
 • It made India the first nation in the world to reach Mars orbit on its maiden attempt and the first Asian nation to do so.
 • The spacecraft was launched using a PSLV-C25 rocket from the Satish Dhawan Space Centre, Sriharikota.
 • The mission was highly praised globally for its cost-effectiveness, costing approximately $74 million, which was significantly less than Hollywood
 space movies like ''Gravity''. 
 Information Booster: 
 • Success: India became the 4th space agency to reach Mars, after Roscosmos, NASA, and the ESA. 
 • Objective: To explore Mars'' surface features, morphology, mineralogy, and the Martian atmosphere using indigenous scientific instruments.
 • Currency: The Mangalyaan mission was featured on the reverse side of the ₹2000 banknote. 
 Additional Knowledge: 
 • Chandrayaan (Option A): Refers to India''s Lunar (Moon) exploration program (Chandrayaan-1, 2, and 3).
 • Gaganyaan (Option B): India''s upcoming human spaceflight program intended to send astronauts into orbit.
 • Suryaan (Option D): Not an official name, but ISRO''s solar mission is named Aditya-L1.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The book ''Wings of Fire'' is primarily about:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The book ''Wings of Fire'' is primarily about:', '["Indian mythology", "Space science theories", "The life of A.P.J. Abdul Kalam", "Ancient wars"]'::jsonb, 2, 'The correct answer is (C) The life of A.P.J. Abdul Kalam 
 Explanation: 
 • ''Wings of Fire'' is the autobiography of Dr. A.P.J. Abdul Kalam, the 11th President of India and a renowned scientist.
 • It was co-written by Arun Tiwari and published in 1999. 
 • The book chronicles his humble beginnings in Rameswaram, his journey as a student, and his instrumental role in India''s missile and space
 programs. 
 • It provides deep insights into the management of large-scale scientific projects like the SLV-3, Agni, and Prithvi missiles.
 Information Booster: 
 • Missile Man of India: Dr. Kalam earned this title for his work on the development of ballistic missile technology.
 • Other Books: He also authored ''Ignited Minds'', ''India 2020'', and ''Indomitable Spirit''. 
 • Bharat Ratna: He was awarded India''s highest civilian honor, the Bharat Ratna, in 1997. 
 Additional Knowledge: 
 • Indian mythology (Option A): While Dr. Kalam often quoted the Gita or Thirukkural, the book is a personal and professional memoir, not a
 mythological text. 
 • Space science theories (Option B): The book discusses space projects practically, but it is not a theoretical physics textbook.
 • Ancient wars (Option D): No relation. The ''Fire'' in the title refers to the inner fire of ambition and the heat of missile launches.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Match the following Yoga terms: 1. Asana 2. Pranayama 3. Dhyana 4. Samadhi |') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Match the following Yoga terms: 1. Asana 2. Pranayama 3. Dhyana 4. Samadhi |', '["Meditation", "Breath control", "Posture", "Complete absorption\n A. 1-C, 2-B, 3-A, 4-D \n B. 1-B, 2-C, 3-D, 4-A \n C. 1-C, 2-A, 3-B, 4-D \n D. 1-D, 2-B, 3-A, 4-C"]'::jsonb, 0, 'The correct answer is (A) 1-C, 2-B, 3-A, 4-D 
 Explanation: 
 • These terms are part of the ''Ashtanga Yoga'' (Eight Limbs of Yoga) described by Sage Patanjali in the Yoga Sutras.
 • Asana (1-C): Refers to the physical postures or positions intended to improve health and prepare the body for meditation.
 • Pranayama (2-B): Consists of breathing techniques used to control ''prana'' (life force) and calm the mind.
 • Dhyana (3-A): The practice of meditation; an uninterrupted flow of concentration on an object. 
 • Samadhi (4-D): The final stage where the meditator''s consciousness merges with the object of meditation, leading to a state of bliss or spiritual
 absorption. 
 Information Booster: 
 • Eight Limbs: Yama (restraints), Niyama (observances), Asana, Pranayama, Pratyahara (withdrawal of senses), Dharana (concentration), Dhyana, and
 Samadhi. 
 • International Yoga Day: Celebrated on June 21st, a date proposed by India and recognized by the UN.
 • Patanjali: Known as the father of modern yoga for codifying the Yoga Sutras. 
 Additional Knowledge: 
 • Option B: Incorrectly pairs Asana with Breath control and Pranayama with Posture. 
 • Option C: Incorrectly pairs Dhyana with Breath control and Pranayama with Meditation. 
 • Dharana vs. Dhyana: Dharana is holding the mind on a specific object (concentration), while Dhyana is the sustained, effortless state of that
 concentration (meditation).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Where does oxygenated blood from the lungs enter the heart?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Where does oxygenated blood from the lungs enter the heart?', '["Right atrium", "Right ventricle", "Left atrium", "Left ventricle"]'::jsonb, 2, 'The correct answer is (C) Left atrium 
 Explanation: 
 • The human heart has four chambers: two upper atria and two lower ventricles. 
 • Oxygen-poor (deoxygenated) blood returns from the body to the right atrium and then moves to the right ventricle to be pumped to the lungs.
 • In the lungs, blood picks up oxygen and releases carbon dioxide. This oxygenated blood then returns to the heart via the pulmonary veins.
 • The pulmonary veins specifically empty into the Left Atrium. 
 • From the left atrium, the blood passes through the mitral valve into the left ventricle, which then pumps it to the rest of the body through the aorta.
 Information Booster: 
 • Pulmonary Veins: They are unique because, unlike most veins, they carry oxygenated blood. 
 • Double Circulation: Humans have double circulation—pulmonary (heart to lungs) and systemic (heart to body).
 • Valve: The bicuspid (mitral) valve prevents backflow of blood from the left ventricle to the left atrium.
 Additional Knowledge: 
 • Right atrium (Option A): Receives deoxygenated blood from the superior and inferior vena cava. 
 • Right ventricle (Option B): Pumps deoxygenated blood to the lungs via the pulmonary artery. 
 • Left ventricle (Option D): Receives oxygenated blood from the left atrium and pumps it to the entire body; it has the thickest muscular wall.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): Cotton textile industries are widespread in India. 
 Reason (R): India has diverse climatic conditions suitable for cotton cultivation.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Assertion (A): Cotton textile industries are widespread in India. 
 Reason (R): India has diverse climatic conditions suitable for cotton cultivation.', '["Both A and R true and R explains A", "Both true but R is not the correct explanation of A", "A is true but R is false", "A is false but R is true"]'::jsonb, 0, 'The correct answer is (A) Both A and R true and R explains A 
 Explanation: 
 • Assertion (A) is true: The cotton textile industry is one of the oldest and largest organized industries in India, with mills spread across many
 states, though concentrated in Maharashtra and Gujarat. 
 • Reason (R) is true: Cotton is a tropical/sub-tropical crop that requires specific climatic conditions: high temperature, light rainfall or irrigation, and
 210 frost-free days. India''s geography provides these conditions across various regions. 
 • Explanation: Because India is a major producer of raw cotton due to its favorable climate (especially the Black Soil/Regur soil regions), the raw
 material is easily available, which has led to the widespread establishment and growth of cotton textile industries across the country.
 Information Booster: 
 • Manchester of India: Ahmedabad is often called the ''Manchester of India'' due to its high concentration of cotton mills.
 • Soil: Black soil (Regur soil) is the most suitable for cotton cultivation because of its moisture-retention capacity.
 • Employment: After agriculture, the textile industry is the second-largest provider of employment in India.
 Additional Knowledge: 
 • Option B: Incorrect because the availability of raw material (produced due to climate) is indeed the primary reason for the industry''s spread.
 • Option C: Incorrect as R is a well-established geographical fact. 
 • Option D: Incorrect as A is a well-known economic fact about India''s industrial landscape.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'India’s first female Olympic medallist won her medal in which sport and at which Olympic Games?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'India’s first female Olympic medallist won her medal in which sport and at which Olympic Games?', '["Boxing \u2013 London 2012", "Badminton \u2013 London 2012", "Weightlifting \u2013 Sydney 2000", "Athletics \u2013 Los Angeles 1984"]'::jsonb, 2, 'The correct answer is (C) Weightlifting – Sydney 2000 
 Explanation: 
 • Karnam Malleswari became the first Indian woman to win an Olympic medal. 
 • She won the Bronze medal in the 69 kg weightlifting category at the 2000 Sydney Olympics. 
 • This was a historic breakthrough for Indian women in sports, paving the way for future champions. 
 • Before her win, India''s Olympic medals were primarily dominated by the Men''s Hockey team and individual male athletes like K.D. Jadhav.
 Information Booster: 
 • Nickname: She was often referred to as the ''Iron Lady'' of Indian sports. 
 • Awards: She was honored with the Rajiv Gandhi Khel Ratna (now Major Dhyan Chand Khel Ratna) in 1995 and the Padma Shri in 1999.
 • Current Role: In 2021, she was appointed as the Vice-Chancellor of Delhi Sports University. 
 Additional Knowledge: 
 • Boxing (Option A): Mary Kom won Bronze in London 2012, but this was 12 years after Malleswari. 
 • Badminton (Option B): Saina Nehwal won Bronze in London 2012, also after Malleswari. 
 • Athletics (Option D): P.T. Usha narrowly missed a medal in 1984, finishing 4th in the 400m hurdles.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'When light travels from air to glass, what happens to its speed?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'When light travels from air to glass, what happens to its speed?', '["Increases", "Decreases", "Remains same", "Becomes zero"]'::jsonb, 1, 'The correct answer is (B) Decreases 
 Explanation: 
 • Light travels at its maximum speed in a vacuum (approximately $3 \times 10^8$ m/s) and slightly slower in air.
 • When light enters a denser medium like glass, it interacts with the atoms of the medium, which causes its effective speed to decrease.
 • This change in speed when light moves from one medium to another is the fundamental cause of refraction (the bending of light).
 • The extent to which speed decreases is determined by the refractive index ($n$) of the medium ($n = c/v$).
 Information Booster: 
 • Refractive Index: The refractive index of glass is typically around 1.5, meaning light travels 1.5 times slower in glass than in a vacuum.
 • Frequency: When light changes medium, its speed and wavelength change, but its frequency remains constant.
 • Bending: When light travels from a rarer medium (air) to a denser medium (glass), it bends towards the normal.
 Additional Knowledge: 
 • Increases (Option A): This would happen if light moved from a denser medium (like water) to a rarer medium (like air).
 • Remains same (Option C): Speed only remains the same if the refractive indices of both media are identical.
 • Becomes zero (Option D): Light does not stop; it is either transmitted, reflected, or absorbed. If it were zero, the material would be perfectly
 opaque and non-interactive in a way that ''stops'' light entirely, which isn''t the case for glass.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): The Western Ghats receive heavy rainfall. 
 Reason (R): They intercept the southwest monsoon winds.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Assertion (A): The Western Ghats receive heavy rainfall. 
 Reason (R): They intercept the southwest monsoon winds.', '["Both A and R are true and R explains A", "Both true but R is not the correct explanation of A", "A is true but R is false", "A is false but R is true"]'::jsonb, 0, 'The correct answer is (A) Both A and R are true and R explains A 
 Explanation: 
 • The Western Ghats, also known as Sahyadri, run parallel to the western coast of the Indian peninsula.
 • During the monsoon season (June to September), moisture-laden southwest monsoon winds blow from the Arabian Sea toward the Indian
 landmass. 
 • These winds are forced to rise when they hit the high mountains of the Western Ghats. As the air rises, it cools, condenses, and results in heavy
 orographic rainfall on the windward side. 
 • Therefore, the physical barrier provided by the Western Ghats is the direct reason for the high precipitation in this region.
 Information Booster: 
 • Windward vs. Leeward: The western side (windward) receives heavy rain (over 250 cm), while the eastern side (leeward/rain-shadow area) like the
 Deccan Plateau receives significantly less rain. 
 • Biodiversity Hotspot: Due to high rainfall and tropical climate, the Western Ghats are one of the world''s eight ''hottest hotspots'' of biological
 diversity. 
 • Gap: The Palghat Gap is a major break in the Western Ghats that allows some moisture to pass through to the interior.
 Additional Knowledge: 
 • If R were false, it would mean the winds don''t hit the Ghats, which is incorrect. 
 • If R did not explain A, there would be another primary reason for the rain (like cyclonic rain), but in this case, the orographic effect is the dominant
 factor. 
 • Comparison: The Eastern Ghats are discontinuous and lower, so they do not intercept the southwest monsoon as effectively as the Western Ghats.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the statements: 
 1.Ordinances are issued by the President. 
 2. They require parliamentary approval later.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Consider the statements: 
 1.Ordinances are issued by the President. 
 2. They require parliamentary approval later.', '["Only 1", "Only 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 
 Explanation: 
 • Statement 1 is correct: Article 123 of the Constitution empowers the President to promulgate ordinances during the recess of Parliament. These
 have the same force and effect as an Act of Parliament but are temporary in nature. 
 • Statement 2 is correct: Every ordinance issued must be laid before both Houses of Parliament when they reassemble. It ceases to operate at the
 expiration of six weeks from the reassembly of Parliament unless approved before that. 
 • An ordinance can only be issued when at least one of the two houses is not in session and the President is satisfied that circumstances exist which
 render it necessary for him to take immediate action. 
 Information Booster: 
 • Maximum Life: The maximum life of an ordinance can be six months and six weeks (since the maximum gap between two sessions of Parliament
 is six months). 
 • Governor''s Power: Under Article 213, the Governor of a state has similar powers to issue ordinances when the state legislature is not in session.
 • Limitations: An ordinance cannot be used to amend the Constitution. 
 Additional Knowledge: 
 • Option A: While correct about the President, it ignores the essential constitutional requirement of parliamentary oversight.
 • Option B: While correct about the approval process, it ignores the primary authority (the President) who initiates the ordinance.
 • Judicial Review: The Supreme Court in the Cooper case (1970) held that the President''s satisfaction can be challenged in court on the ground of
 malafide intentions.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which region in India is famous for mangrove forests?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which region in India is famous for mangrove forests?', '["Thar Desert", "Sundarbans", "Deccan Plateau", "Aravalli Hills"]'::jsonb, 1, 'The correct answer is (B) Sundarbans 
 Explanation: 
 • The Sundarbans, located in the delta of the Ganga, Brahmaputra, and Meghna rivers on the Bay of Bengal, is the largest mangrove forest in the
 world. 
 • Mangroves are salt-tolerant vegetation (halophytes) found in intertidal regions. They have specialized roots called ''pneumatophores'' for breathing
 in waterlogged soil. 
 • The Sundarbans is a UNESCO World Heritage site and a Ramsar site, known for its unique biodiversity, including the Royal Bengal Tiger.
 • In India, the Sundarbans covers parts of West Bengal. Other significant mangrove areas include Bhitarkanika (Odisha), Pichavaram (Tamil Nadu), and
 the Andaman & Nicobar Islands. 
 Information Booster: 
 • Sundari Tree: The forest gets its name from the ''Sundari'' (Heritiera fomes) trees found abundantly in the region.
 • Ecosystem Services: Mangroves act as a natural barrier against cyclones and tsunamis, protecting coastal communities.
 • Vivipary: Many mangrove species exhibit vivipary, where seeds germinate while still attached to the parent plant.
 Additional Knowledge: 
 • Thar Desert (Option A): Located in Rajasthan, characterized by arid vegetation like xerophytes (cactus, acacia).
 • Deccan Plateau (Option C): Primarily features tropical dry deciduous forests and black soil suitable for cotton.
 • Aravalli Hills (Option D): One of the world''s oldest fold mountains; vegetation is mostly scrub and dry deciduous due to lower rainfall.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Santosh Trophy is associated with which sport?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Santosh Trophy is associated with which sport?', '["Hockey", "Football", "Cricket", "Volleyball"]'::jsonb, 1, 'The correct answer is (B) Football 
 Explanation: 
 • The Santosh Trophy is a prestigious Indian football tournament played between regional state associations and government institutions under the
 All India Football Federation (AIFF). 
 • It was started in 1941 and is named after the late Maharaja Sir Manmatha Nath Roy Chowdhary of Santosh (now in Bangladesh).
 • It is often considered the senior national football championship of India. 
 • West Bengal has historically been the most successful team in the history of the tournament. 
 Information Booster: 
 • AIFF: The All India Football Federation is the governing body for football in India, founded in 1937.
 • Other Football Trophies: Durand Cup (oldest in Asia), Rovers Cup, and Subroto Cup (for schools). 
 • Recent Trend: The final rounds of the Santosh Trophy have recently been played in international venues like Saudi Arabia to promote the
 tournament. 
 Additional Knowledge: 
 • Hockey (Option A): Famous trophies include the Beighton Cup, Aga Khan Cup, and Sultan Azlan Shah Cup.
 • Cricket (Option C): Notable domestic trophies are the Ranji Trophy, Duleep Trophy, Vijay Hazare Trophy, and Irani Cup.
 • Volleyball (Option D): Major tournaments include the Federation Cup and various National Championships; it doesn''t have a trophy named
 ''Santosh''.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The rock-cut temples at Mahabalipuram were primarily patronized by which dynasty?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'The rock-cut temples at Mahabalipuram were primarily patronized by which dynasty?', '["Cholas", "Pallavas", "Pandyas", "Satavahanas"]'::jsonb, 1, 'The correct answer is (B) Pallavas 
 Explanation: 
 • The rock-cut temples at Mahabalipuram (Mamallapuram) are masterpieces of Dravidian architecture, built during the 7th and 8th centuries.
 • They were primarily patronized by the Pallava dynasty, particularly under the reigns of Mahendravarman I and Narasimhavarman I (also known as
 Mamalla). 
 • The site is famous for the ''Rathas'' (monolithic temples carved from a single rock) and the Shore Temple, which is one of the oldest structural stone
 temples in South India. 
 • The Descent of the Ganges (Arjuna''s Penance) is a massive open-air relief carved on two monolithic boulders, representing the pinnacle of Pallava
 rock-cut art. 
 Information Booster: 
 • UNESCO World Heritage Site: The monuments at Mahabalipuram were designated a UNESCO World Heritage site in 1984.
 • Five Rathas: These are named after the Pandavas and Draupadi from the Mahabharata, although they have no historical link to the epic''s
 characters. 
 • Architecture Style: This period marked the transition from rock-cut cave temples to free-standing structural temples.
 Additional Knowledge: 
 • Cholas (Option A): Known for the Brihadisvara Temple in Thanjavur; their peak was later than the Pallavas (9th-13th century).
 • Pandyas (Option C): Ruled from Madurai and were known for the Meenakshi Amman Temple and massive gopurams, mainly in later periods.
 • Satavahanas (Option D): Early ancient dynasty (2nd century BCE to 2nd century CE) known for the Amaravati Stupa, predating the
 Mahabalipuram complex.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which Article deals with the Election Commission of India?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which Article deals with the Election Commission of India?', '["Article 280", "Article 324", "Article 356", "Article 370"]'::jsonb, 1, 'The correct answer is (B) Article 324 
 Explanation: 
 • Article 324 provides for the power of superintendence, direction, and control of elections to be vested in an Election Commission.
 • The Election Commission of India (ECI) is a permanent and independent body established to ensure free and fair elections in the country.
 • It conducts elections for the Parliament, State Legislatures, and the offices of the President and Vice-President of India.
 • Currently, the ECI consists of the Chief Election Commissioner (CEC) and two other Election Commissioners.
 Information Booster: 
 • Part XV: Articles 324 to 329 in Part XV of the Constitution deal with elections. 
 • Tenure: The CEC and ECs hold office for a term of 6 years or until they attain the age of 65 years, whichever is earlier.
 • National Voters'' Day: Celebrated on 25th January every year to mark the foundation day of the Election Commission (established in 1950).
 Additional Knowledge: 
 • Article 280 (Option A): Deals with the Finance Commission, which is constituted by the President every five years.
 • Article 356 (Option C): Pertains to ''President''s Rule'' in a state in case of failure of constitutional machinery.
 • Article 370 (Option D): Formerly provided special status to Jammu and Kashmir; its core provisions were revoked in August 2019.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Fundamental Duties were added to the Indian Constitution by:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Fundamental Duties were added to the Indian Constitution by:', '["42nd Amendment", "44th Amendment", "52nd Amendment", "61st Amendment"]'::jsonb, 0, 'The correct answer is (A) 42nd Amendment 
 Explanation: 
 • Fundamental Duties were not part of the original Constitution. They were added by the 42nd Constitutional Amendment Act, 1976.
 • They were incorporated based on the recommendations of the Swaran Singh Committee. 
 • Originally, there were 10 Fundamental Duties. The 11th Fundamental Duty was added later by the 86th Amendment Act in 2002.
 • These duties are listed in Part IV-A, Article 51A. They are non-justiciable, meaning they cannot be enforced by courts directly.
 Information Booster: 
 • Article 51A: This is the only article in Part IV-A. 
 • 11th Duty: To provide opportunities for education to his child or ward between the age of 6 and 14 years.
 • Source: The concept of Fundamental Duties was inspired by the Constitution of the USSR (now Russia).
 Additional Knowledge: 
 • 44th Amendment (Option B): Primarily known for reversing some changes made by the 42nd Amendment and deleting the Right to Property as
 a Fundamental Right. 
 • 52nd Amendment (Option C): Introduced the Anti-Defection Law (10th Schedule) in 1985. 
 • 61st Amendment (Option D): Lowered the voting age from 21 to 18 years in 1989.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '''Beti Bachao, Beti Padhao'' scheme focuses on:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', '''Beti Bachao, Beti Padhao'' scheme focuses on:', '["Agriculture", "Girl child welfare", "Elderly care", "Skill development"]'::jsonb, 1, 'The correct answer is (B) Girl child welfare 
 Explanation: 
 • ''Beti Bachao, Beti Padhao'' (Save the Daughter, Educate the Daughter) was launched by Prime Minister Narendra Modi on 22nd January 2015 at
 Panipat, Haryana. 
 • The primary objective is to address the declining Child Sex Ratio (CSR) and related issues of women empowerment over a life-cycle continuum.
 • It is a joint initiative of three ministries: Ministry of Women and Child Development, Ministry of Health and Family Welfare, and Ministry of Education
 (formerly HRD). 
 • The scheme focuses on preventing gender-biased sex-selective elimination, ensuring survival and protection of the girl child, and ensuring
 education and participation of the girl child. 
 Information Booster: 
 • Target: Initially launched in 100 districts with low CSR; now expanded to all districts of India. 
 • Sukanya Samriddhi Yojana: Launched alongside BBBP, this is a small deposit scheme for the girl child to encourage parents to build a fund for
 her future education and marriage. 
 • Nodal Ministry: The Ministry of Women and Child Development is the lead ministry for implementation.
 Additional Knowledge: 
 • Agriculture (Option A): Schemes like PM-KISAN or Pradhan Mantri Fasal Bima Yojana focus on this sector.
 • Elderly care (Option C): Schemes like PM Vaya Vandana Yojana or Rashtriya Vayoshri Yojana are designed for senior citizens.
 • Skill development (Option D): Pradhan Mantri Kaushal Vikas Yojana (PMKVY) is the flagship scheme for youth skill training.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following equals 20?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following equals 20?', '["(\u221a8 + \u221a2)\u00b2 - 4\u221a16", "(\u221a9 + \u221a11)\u00b2", "(\u221a6 + \u221a4)\u00b2 + 2\u221a24", "(\u221a13 + \u221a7)\u00b2 - 2\u221a91"]'::jsonb, 3, 'Concept Used: 
 (a+b)2 = a2 +b2 +2ab 
 Solution: 
 Check Option D: 
 Expression = ( 13+ 7)2 −2 91 
 = ( 13)2 +( 7)2 +2( 13)( 7)−2 91 
 = 13+7+2 91−2 91 
 = 20 
 Option D equals 20. 
 Final Answer 
 20', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A runner has to cover a distance of 100 km. After running for 5 hours and 20 minutes, he finds that he has completed 2/3rd of the total distance.
 What is his speed in km/h?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A runner has to cover a distance of 100 km. After running for 5 hours and 20 minutes, he finds that he has completed 2/3rd of the total distance.
 What is his speed in km/h?', '["12.5 km/h", "17.5 km/h", "16.25 km/h", "15.5 km/h"]'::jsonb, 0, 'Given: 
 2 
 Distance covered = ×100 = 66.67 km. 
 3 
 1 16 
 Time = 5 hours = hours. 
 3 3 
 Solution: 
 Distance 200/3 
 Speed = = 
 Time 16/3 
 200 
 = = 12.5 km/h. 
 16 
 Final Answer 
 12.5 km/h', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'C is four times more efficient as a worker than D, which allows C to complete a work in 45 days less than D. If they work together, they can finish
 the work in:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'C is four times more efficient as a worker than D, which allows C to complete a work in 45 days less than D. If they work together, they can finish
 the work in:', '["10 days", "12 days", "15 days", "18 days"]'::jsonb, 1, 'Given: 
 Efficiency E : E = 4 : 1 
 C D 
 Time T : T = 1 : 4 
 C D 
 Solution: 
 Time Difference = 3 units = 45 days. 
 1 unit = 15 days. 
 T = 15, T = 60. 
 C D 
 15×60 900 
 Time Together = = = 12 days. 
 15+60 75 
 Final Answer 
 12 days', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the average of all numbers between 2000 and 2400 that are divisible by 50?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the average of all numbers between 2000 and 2400 that are divisible by 50?', '["2200", "2175", "2250", "2300"]'::jsonb, 0, 'Given: 
 Range: 2000 to 2400, divisible by 50. 
 Formula Used: 
 First Term+Last Term 
 Average of an AP = 
 2 
 Solution: 
 First number(a) = 2000 
 Last number(l) = 2400 
 2000+2400 4400 
 Average = = = 2200. 
 2 2 
 Final Answer 
 2200', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '5 
 What is the value of ×3.6 ÷0.9 ? 
 (6 )') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', '5 
 What is the value of ×3.6 ÷0.9 ? 
 (6 )', '["4.5", "3.5", "10/3", "3"]'::jsonb, 2, 'Given: 
 5 
 ×3.6 ÷0.9 
 (6 ) 
 Solution: 
 5 
 ×3.6 ÷0.9 
 (6 ) 
 5 36 9 
 = × ÷ 
 6 10 10 
 5 36 10 
 = × × 
 6 10 9 
 5 36 
 = × 
 6 9 
 5 
 = ×4 
 6 
 20 
 = 
 6 
 10 
 = 
 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A merchant has two types of tea: one costing ₹70/kg and the other costing ₹100/kg. He mixes them and sells the mixture at ₹91/kg, earning a 25%
 profit. In what ratio did he mix the two types of tea?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A merchant has two types of tea: one costing ₹70/kg and the other costing ₹100/kg. He mixes them and sells the mixture at ₹91/kg, earning a 25%
 profit. In what ratio did he mix the two types of tea?', '["1 : 2", "68 : 7", "23 : 21", "1 : 3"]'::jsonb, 1, 'Given: 
 Cost price of tea 1 = 70 
 Cost price of tea 2 = 100 
 Selling price of mixture = 91 
 Profit = 25% 
 Concept Used: 
 Profit calculation and alligation 
 Formula Used: 
 25 
 SP = CP 1+ 
 ( 100 ) 
 Alligation ratio = (H −M) : (M −L) 
 Solution: 
 5 
 91 = CP × 
 4 
 91×4 
 CP = = 72.8 
 5 
 H = 100, M = 72.8, L = 70 
 Ratio = (100−72.8) : (72.8−70) 
 = 27.2 : 2.8 
 = 68 : 7 
 Final Answer: 
 68 : 7', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A retailer marked a product 40% above its cost price. She then offered two successive discounts of 12% and 15% to a buyer. If she made a profit of
 ₹50, at what price did she sell the product?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A retailer marked a product 40% above its cost price. She then offered two successive discounts of 12% and 15% to a buyer. If she made a profit of
 ₹50, at what price did she sell the product?', '["\u20b9850", "\u20b91109", "\u20b9950", "\u20b91020"]'::jsonb, 1, 'Given: 
 Marked price is 40% above cost price 
 Successive discounts = 12%, 15% 
 Profit = 50 
 Formula Used: 
 40 
 MP = CP 1+ 
 ( 100 ) 
 12 15 
 Net discount factor = 1− 1− 
 ( 100)( 100 ) 
 Solution: 
 Let CP = x 
 MP = 1.4x 
 Net discount factor = 0.88×0.85 = 0.748 
 SP = 1.4x×0.748 = 1.0472x 
 Profit equation: 
 1.0472x−x = 50 
 0.0472x = 50 
 x ≈ 1059.32 
 SP = x+50 ≈ 1109.32 
 Final Answer: 
 ≈ 1109', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'There are 6 consecutive even numbers M₁, M₂, M₃, M₄, M₅, M₆ and 5 consecutive odd numbers N₁, N₂, N₃, N₄, N₅. The average of the even numbers
 is 4 more than the average of the odd numbers. If the sum of the even numbers is 24 more than the sum of the odd numbers, find the average of
 the odd numbers.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'There are 6 consecutive even numbers M₁, M₂, M₃, M₄, M₅, M₆ and 5 consecutive odd numbers N₁, N₂, N₃, N₄, N₅. The average of the even numbers
 is 4 more than the average of the odd numbers. If the sum of the even numbers is 24 more than the sum of the odd numbers, find the average of
 the odd numbers.', '["7", "0", "9", "10"]'::jsonb, 1, 'Given: 
 Avg = Avg +4 
 even odd 
 Sum = Sum +24 
 even odd 
 Solution: 
 Let Avg = x. 
 odd 
 Sum = 5x. 
 odd 
 Avg = x+4 
 even 
 ⟹ Sum = 6(x+4) = 6x+24. 
 even 
 Difference in Sums: 
 (6x+24)−5x = 24 
 x+24 = 24 ⟹ x = 0. 
 Final Answer 
 0', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If p : q = 4 : 5, then find (8p + 3q) : (8p - 3q).') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If p : q = 4 : 5, then find (8p + 3q) : (8p - 3q).', '["47 : 17", "21 : 37", "15 : 33", "3 : 5"]'::jsonb, 0, 'Given: 
 p 4 
 = 
 q 5 
 Solution: 
 Let p = 4x and q = 5x. 
 8p+3q 
 Required Ratio = 
 8p−3q 
 8(4x)+3(5x) 
 = 
 8(4x)−3(5x) 
 32x+15x 
 = 
 32x−15x 
 47x 47 
 = = 
 17x 17 
 Final Answer 
 47 : 17', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Kavya invested amounts in three schemes P, Q, and R at simple interest rates of 11% p.a., 13% p.a., and 16% p.a. respectively. If the total interest in
 one year was ₹2,850 and the amount in Scheme R was 200% of Scheme P and 300% of Scheme Q, what was the amount invested in Scheme Q?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Kavya invested amounts in three schemes P, Q, and R at simple interest rates of 11% p.a., 13% p.a., and 16% p.a. respectively. If the total interest in
 one year was ₹2,850 and the amount in Scheme R was 200% of Scheme P and 300% of Scheme Q, what was the amount invested in Scheme Q?', '["\u20b93677", "\u20b92750", "\u20b93000", "\u20b93250"]'::jsonb, 0, 'Given: 
 Rate of P = 11% 
 Rate of Q = 13% 
 Rate of R = 16% 
 Total interest in 1 year = 2850 
 R = 200% of P and 300% of Q 
 Concept Used: 
 Simple Interest with ratio-based investments 
 Formula Used: 
 P ×R×T 
 SI = 
 100 
 Solution: 
 Let amount in Q = x 
 R = 3x 
 3x 
 P = 
 2 
 3x 
 ×11 33x 
 Interest from P = 2 = 
 100 200 
 13x 
 Interest from Q = 
 100 
 48x 
 Interest from R = 
 100 
 33x 13x 48x 
 + + = 2850 
 200 100 100 
 33x+26x+96x 
 = 2850 
 200 
 155x 
 = 2850 
 200 
 155x = 570000 
 570000 
 x = ≈ 3677 
 155 
 Final Answer: 
 3677', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'X and Y invest ₹60,000 and ₹80,000 respectively in a business. After 1 year, the total profit is distributed including simple interest at 8% per annum
 on the capital of each partner. If the total profit including interest is ₹22,400, what is X''s share of the profit?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'X and Y invest ₹60,000 and ₹80,000 respectively in a business. After 1 year, the total profit is distributed including simple interest at 8% per annum
 on the capital of each partner. If the total profit including interest is ₹22,400, what is X''s share of the profit?', '["\u20b99,600", "\u20b99,200", "\u20b99,800", "\u20b910,000"]'::jsonb, 0, 'Given: 
 C = 60,000, C = 80,000 
 x y 
 Total Profit = 22,400 
 Interest Rate = 8% 
 Solution: 
 Ratio of Capital = 60 : 80 = 3 : 4. 
 Interest for X = 8% of 60,000 = 4,800. 
 Interest for Y = 8% of 80,000 = 6,400. 
 Total Interest = 4,800+6,400 = 11,200. 
 Remaining Profit = 22,400−11,200 = 11,200. 
 3 
 X’s share of Remaining Profit = ×11,200 = 3×1,600 = 4,800. 
 7 
 Total Share of X = Interest+Profit Share = 4,800+4,800 = 9,600. 
 Final Answer 
 ₹9,600', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Evaluate: 75% of 400 - 32.5% of 200 + 18% of 300') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Evaluate: 75% of 400 - 32.5% of 200 + 18% of 300', '["350", "365", "289", "385"]'::jsonb, 2, 'Given: 
 75% of 400−32.5% of 200+18% of 300 
 Solution: 
 75% of 400−32.5% of 200+18% of 300 
 75 32.5 18 
 = ×400− ×200+ ×300 
 100 100 100 
 = 300−65+54 
 = 235+54 
 = 289', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Priya borrowed ₹40,000 from two lenders under simple-interest terms: 
 Lender M charges 8% p.a. (simple interest), 
 Lender N charges 5% p.a. (simple interest) 
 Priya kept both loans for exactly 5 years and then paid the accumulated interest, which was ₹14,000. If she had interchanged the principal amounts,
 her five-year interest outgo would have been ₹2,000 less. How much did she borrow from Lender M at 8% p.a.?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Priya borrowed ₹40,000 from two lenders under simple-interest terms: 
 Lender M charges 8% p.a. (simple interest), 
 Lender N charges 5% p.a. (simple interest) 
 Priya kept both loans for exactly 5 years and then paid the accumulated interest, which was ₹14,000. If she had interchanged the principal amounts,
 her five-year interest outgo would have been ₹2,000 less. How much did she borrow from Lender M at 8% p.a.?', '["\u20b925,000", "\u20b922,000", "\u20b926,667", "\u20b916,000"]'::jsonb, 2, 'Given: 
 M +N = 40,000 
 Case 1 Interest: 5(0.08M +0.05N) = 14,000 ⟹ 8M +5N = 280,000 
 Case 2 Interest: 14,000−2,000 = 12,000 
 5(0.05M +0.08N) = 12,000 ⟹ 5M +8N = 240,000 
 Solution: 
 Subtract Eq 2 from Eq 1: 
 (8M −5M)+(5N −8N) = 40,000 
 40,000 
 3M −3N = 40,000 ⟹ M −N = 
 3 
 Add Eq 1 and Eq 2: 
 13(M +N) = 520,000 ⟹ M +N = 40,000 
 Solving System: 
 40,000 160,000 
 2M = 40,000+ = 
 3 3 
 80,000 
 M = ≈ 26,666.67 
 3 
 Final Answer 
 ₹26,667', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A shop sells a watch for ₹ B, incurring a loss of 8%. During a clearance sale, they mark it up to ₹1.3B. At the sale, they offer a discount of 15% on
 this marked price. What will be the percentage profit or loss during the sale?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A shop sells a watch for ₹ B, incurring a loss of 8%. During a clearance sale, they mark it up to ₹1.3B. At the sale, they offer a discount of 15% on
 this marked price. What will be the percentage profit or loss during the sale?', '["3.8% Profit", "1.8% Loss", "1.6% Profit", "3.8% Loss"]'::jsonb, 2, 'Given: 
 SP = B ⟹ B = 0.92CP 
 1 
 MP = 1.3B 
 Solution: 
 SP = MP ×(1−0.15) = 1.3B ×0.85 = 1.105B 
 new 
 Substitute B = 0.92CP : 
 SP = 1.105×(0.92CP) 
 new 
 SP = 1.0166CP 
 new 
 Profit = 1.66% ≈ 1.6%. 
 Final Answer 
 1.6% Profit', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sector of a circle with radius 8 cm has a central angle of 45°. What is the area of the corresponding segment?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A sector of a circle with radius 8 cm has a central angle of 45°. What is the area of the corresponding segment?', '["(8\u03c0 - 16 2 ) cm\u00b2", "(8\u03c0 - 32) cm\u00b2", "(16\u03c0 - 32) cm\u00b2", "(16\u03c0 - 64) cm\u00b2"]'::jsonb, 0, 'Given: 
 Radius of the circle r = 8 
 Central angle θ = 45∘ 
 Concept Used: 
 Area of segment = Area of sector − Area of triangle 
 Formula Used: 
 θ 
 Area of sector = πr2 
 360∘ 
 1 
 Area of triangle = r2sinθ 
 2 
 Solution: 
 45 
 Area of sector = ×π ×82 
 360 
 1 
 = ×π ×64 
 8 
 = 8π 
 1 
 Area of triangle = ×82 ×sin45∘ 
 2 
 2 
 = 32× 
 2 
 = 16 2 
 Area of segment = 8π −16 2 
 Final Answer: 
 8π −16 2cm2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the lateral surface area of a cylinder is 320 cm² and height is 10 cm, what is the radius?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If the lateral surface area of a cylinder is 320 cm² and height is 10 cm, what is the radius?', '["4\u03c0 cm", "5 cm", "16/\u03c0 cm", "8 cm"]'::jsonb, 2, 'Given: 
 Lateral surface area of cylinder = 320 
 Height of cylinder h = 10 
 Formula Used: 
 Lateral surface area of a cylinder = 2πrh 
 Solution: 
 2πr×10 = 320 
 20πr = 320 
 320 
 r = 
 20π 
 16 
 r = 
 π 
 Final Answer: 
 16 
 cm 
 π', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Solve system: y = 3x - 2 and y = x + 4') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Solve system: y = 3x - 2 and y = x + 4', '["(3, 7)", "(2, 4)", "(1, 1)", "(4, 10)"]'::jsonb, 0, 'Given: 
 y = 3x−2 
 y = x+4 
 Solution: 
 3x−2 = x+4 
 3x−x = 4+2 
 2x = 6 
 x = 3 
 y = 3+4 = 7 
 Final Answer: 
 (3, 7)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the perimeter of a regular hexagon is 72 cm, what is the side length?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If the perimeter of a regular hexagon is 72 cm, what is the side length?', '["10 cm", "12 cm", "14 cm", "16 cm"]'::jsonb, 1, 'Given: 
 Perimeter of regular hexagon = 72 
 Concept Used: 
 All sides of a regular hexagon are equal 
 Formula Used: 
 Perimeter = 6×side length 
 Solution: 
 6s = 72 
 72 
 s = 
 6 
 s = 12 
 Final Answer: 
 12cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two chords, PQ and RS, are equal in length and are at a distance of 12 cm from the center of a circle. If the radius is 20 cm, what is the length of
 PQ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two chords, PQ and RS, are equal in length and are at a distance of 12 cm from the center of a circle. If the radius is 20 cm, what is the length of
 PQ?', '["16 cm", "24 cm", "32 cm", "40 cm"]'::jsonb, 2, 'Given: 
 Radius of circle r = 20 
 Distance of chord from center d = 12 
 Concept Used: 
 Perpendicular from center to a chord bisects the chord 
 Formula Used: 
 Half chord = r2 −d2 
 Solution: 
 Let length of chord PQ = 2x 
 x = 202 −122 
 x = 400−144 
 x = 256 
 x = 16 
 PQ = 2x = 2×16 = 32 
 Final Answer: 
 32', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A right circular cone has radius 8 cm and height 20 cm. A sphere is inscribed in the cone such that it touches the base and the lateral surface. Find
 the radius of the inscribed sphere.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A right circular cone has radius 8 cm and height 20 cm. A sphere is inscribed in the cone such that it touches the base and the lateral surface. Find
 the radius of the inscribed sphere.', '["3.35 cm", "5.42 cm", "2.8 cm", "4.21 cm"]'::jsonb, 1, 'Given: 
 Radius of cone R = 8 
 Height of cone h = 20 
 Concept Used: 
 Rh 
 Radius of inscribed sphere in a cone r = 
 R+l 
 Formula Used: 
 l = R2 +h2 
 Rh 
 r = 
 R+l 
 Solution: 
 l = 82 +202 
 l = 64+400 
 l = 464 = 4 29 
 8×20 
 r = 
 8+4 29 
 160 
 r = 
 4(2+ 29) 
 40 
 r = 
 2+ 29 
 40(2− 29) 
 r = 
 (2+ 29)(2− 29) 
 40( 29−2) 
 r = 
 25 
 8( 29−2) 
 r = 
 5 
 r ≈ 5.42 
 Final Answer: 
 5.42cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A vertical tower of height H stands on the ground. From point A on the ground, the angle of elevation to the top is 45°. From point B, located 15
 meters away from A (directly along the line extending from the base), the angle of elevation is 30°. What is the height of the tower?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A vertical tower of height H stands on the ground. From point A on the ground, the angle of elevation to the top is 45°. From point B, located 15
 meters away from A (directly along the line extending from the base), the angle of elevation is 30°. What is the height of the tower?', '["15(\u221a3 - 1) m \n 15(\u221a3+1)", "m \n 2", "20(\u221a3 - 1) m", "20(\u221a3 + 1) m"]'::jsonb, 1, 'Given: 
 Distance between points A and B = 15 
 Angle of elevation from A = 45∘ 
 Angle of elevation from B = 30∘ 
 Concept Used: 
 perpendicular 
 tanθ = 
 base 
 Formula Used: 
 tan45∘ = 1 
 1 
 tan30∘ = 
 3 
 Solution: 
 Let height of tower = H 
 Let distance of point A from base = x 
 H 
 tan45∘ = 
 x 
 H 
 1 = 
 x 
 H = x 
 H 
 tan30∘ = 
 x+15 
 1 H 
 = 
 3 x+15 
 x+15 
 H = 
 3 
 x+15 
 x = 
 3 
 3x = x+15 
 x( 3−1) = 15 
 15 
 x = 
 3−1 
 15( 3+1) 
 x = 
 2 
 Final Answer: 
 15( 3+1) 
 m 
 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A circular disc is divided into 6 equal sectors. If the area of one sector is 66 cm², what is the radius of the disc?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A circular disc is divided into 6 equal sectors. If the area of one sector is 66 cm², what is the radius of the disc?', '["10 cm", "15.32 cm", "11.22 cm", "13 cm"]'::jsonb, 2, 'Given: 
 Area of one sector = 66 
 Number of sectors = 6 
 22 
 π = 
 7 
 Concept Used: 
 Total area of circle = Sum of areas of all sectors 
 Formula Used: 
 Area of circle = πr2 
 Solution: 
 Total area = 6×66 = 396 
 22 
 r2 = 396 
 7 
 396×7 
 r2 = 
 22 
 r2 = 126 
 r = 126 = 3 14 
 r = 11.22 
 Final Answer: 
 11.22cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If two circles are touching externally how many common tangents do they have?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If two circles are touching externally how many common tangents do they have?', '["1", "2", "3", "4"]'::jsonb, 2, 'Concept Used: 
 For externally touching circles: 2 direct common tangents + 1 transverse common tangent. 
 Solution: 
 Total = 3. 
 Final Answer 
 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Express 0.363636... as a fraction.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Express 0.363636... as a fraction.', '["3/11", "6/11", "5/11", "4/11"]'::jsonb, 3, 'Given: 
 x = 0.363636… 
 Formula Used: 
 100x−x = repeating digits 
 Solution: 
 x = 0.363636… 
 100x = 36.363636… 
 100x−x = 36.363636…−0.363636… 
 99x = 36 
 36 
 x = 
 99 
 4 
 x = 
 11 
 Final Answer: 
 4 
 11', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Simplify: √72 - √18 + √50') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Simplify: √72 - √18 + √50', '["8\u221a2", "7\u221a2", "6\u221a2", "5\u221a2"]'::jsonb, 0, 'Given: 
 72− 18+ 50 
 Solution: 
 72− 18+ 50 
 = 36×2− 9×2+ 25×2 
 = 6 2−3 2+5 2 
 = (6−3+5) 2 
 = 8 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 Neither did the committee acknowledge the financial irregularities, (1)/ nor did they consider the repeated warnings (2)/ issued by auditors, which,
 according to reports, (3)/ has been ignored for a long time. (4)/') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 Neither did the committee acknowledge the financial irregularities, (1)/ nor did they consider the repeated warnings (2)/ issued by auditors, which,
 according to reports, (3)/ has been ignored for a long time. (4)/', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 3, 'The correct option is (d). 
 Explanation: 
 The error lies in part (4) because of subject-verb agreement. 
 The relative pronoun which refers to the nearest suitable noun phrase, i.e., the repeated warnings (plural). Therefore, the verb following it must also
 be plural. 
 In the sentence, the verb is written as has been ignored (singular), which does not agree with the plural antecedent warnings.
 Correct form: "...which, according to reports, have been ignored for a long time." 
 Grammatical rule used: 
 When a relative pronoun like which refers to a plural noun, the verb must be plural. 
 Plural antecedent + relative pronoun + plural verb (have/are/were), not singular (has/is/was). 
 Example (rule-based): 
 The instructions which were given yesterday have helped everyone. 
 Information booster: 
 If which refers to a singular noun, singular verb is correct (e.g., "the report which has been published").
 If it refers to a plural noun, plural verb is required (e.g., "the reports which have been published").
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the right collocation: 
 The report delivers a _____ evaluation of the new policy framework.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the right collocation: 
 The report delivers a _____ evaluation of the new policy framework.', '["threw going", "thorough-going", "comprehensive-go", "going-thorough"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: 
 The blank requires a word that naturally collocates with evaluation and also fits grammatically as an adjective before a noun.
 Thorough-going is a standard collocation meaning very complete, detailed, and careful. Hence, "a thorough-going evaluation" is grammatically
 correct and contextually precise. 
 Meaning of the correct collocation: 
 Thorough-going evaluation means an evaluation that examines all aspects in depth, leaving no important detail unchecked. (Hindi meaning: बहुत
 िवस्तृत और गहन मूांकन) 
 Example: 
 The committee conducted a thorough-going evaluation of the project before approving funds. 
 Why other options are incorrect: 
 A: threw going is meaningless and not a recognised collocation. 
 C: comprehensive-go is not a valid word form; it is incorrectly hyphenated and grammatically wrong.
 D: going-thorough is an incorrect order and not a recognised expression. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The monk carried a carved crosier into the sanctuary.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the sentence containing the homonym of the highlighted word: 
 The monk carried a carved crosier into the sanctuary.', '["The gardener admired the crosier ferns growing near the pond.", "The bishop held a silver crosier during the procession.", "The priest polished the wooden crosier before the ceremony.", "The cathedral displayed an antique crosier in a glass case."]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 The highlighted word crosier in the given sentence means a bishop’s pastoral staff (a curved staff carried by bishops or high clergy). However, the
 question asks for a sentence containing the homonym of the word. 
 A homonym is a word that has the same spelling or pronunciation but a different meaning. 
 In botany, crosier also refers to the coiled, curved young frond of a fern (often called a fiddlehead), because it resembles the curved shape of a staff.
 Option analysis: 
 A uses crosier with ferns, clearly indicating the botanical meaning (young curled fern fronds). This is a different meaning from the religious
 staff, so it correctly uses the homonym. 
 B, C, D all use crosier in the religious sense (bishop/priest/cathedral), which is the same meaning as the original sentence, not the homonym.
 Example (homonym usage): 
 In spring, the forest floor is covered with crosiers emerging from the soil. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 They are planning to go to abroad for training.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 They are planning to go to abroad for training.', '["are planning to go abroad", "plan going to abroad", "are planning to go to the abroad", "are planning to go for abroad"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 The error in the highlighted phrase is the use of "to" before abroad. The word abroad is an adverb and it does not take a preposition like to before it.
 Therefore, the correct expression is "go abroad", not "go to abroad". 
 Option (a) correctly removes the unnecessary preposition and keeps the sentence natural and grammatically correct.
 Grammatical rule used: 
 Abroad is an adverb of place; adverbs of place generally do not require a preposition before them in this structure.
 We say: go abroad, travel abroad, live abroad. 
 Example (rule-based): 
 She went abroad to complete her higher studies. 
 Why other options are incorrect: 
 B is grammatically awkward and still contains to abroad, which is incorrect. 
 C adds the unnecessarily; we do not say the abroad. 
 D uses for incorrectly; go for abroad is not a standard structure. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 She said, “I purchased a new smartphone.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 She said, “I purchased a new smartphone.”', '["She said that she had purchased a new smartphone.", "She said that she purchases a new smartphone.", "She said that she was purchasing a new smartphone.", "She said that she has purchased a new smartphone."]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 To convert direct speech into indirect speech, we apply standard narration rules. 
 Here, the reporting verb is said (past tense). Therefore, the tense of the reported speech generally shifts one step back (backshifting).
 The original sentence uses simple past ("purchased"). When reported with a past reporting verb, simple past changes to past perfect.
 Also, the pronoun I changes according to the subject of the reporting verb: I becomes she. 
 Correct indirect speech: 
 She said that she had purchased a new smartphone. 
 Rules used (detailed): 
 Reporting verb in the past (said) usually causes tense backshift. 
 Simple Past => Past Perfect. 
 Pronoun change: I => she (as per the speaker). 
 Example (rule-based): 
 He said, “I finished my work.” => He said that he had finished his work. 
 Why other options are incorrect: 
 B uses present tense (purchases), which does not match the required backshift. 
 C changes meaning to an ongoing action (was purchasing), which is not implied in the original statement.
 D uses present perfect (has purchased), which is not the correct backshifted form after "said". 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: INEXORABLE') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: INEXORABLE', '["Lenient", "Relentless", "Adaptable", "Tender"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: 
 The word inexorable means impossible to stop or prevent; not willing to change one’s mind; unyielding. It is often used for things like time, fate,
 rules, or a person’s strict attitude. (Hindi meaning: अटल / कठोर / न रुकने वाला) 
 Therefore, the synonym must convey the sense of being uncompromising and unstoppable. 
 Relentless means continuous, determined, and not easing or stopping. (Hindi meaning: अथक / िनरंतर / कठोर)
 Hence, Relentless is the closest synonym. 
 Example (given word): 
 The inexorable march of time changes everything. 
 Example (correct synonym): 
 The police conducted a relentless search until they found the missing child. 
 Synonyms (of inexorable): unyielding, relentless, implacable, unstoppable. 
 Antonyms (of inexorable): lenient, flexible, merciful, yielding. 
 Meanings of other options (why incorrect): 
 A: Lenient means not strict; tolerant. (Hindi meaning: उदार / नरम) 
 C: Adaptable means able to adjust to new conditions. (Hindi meaning: अनुकू लनशील) 
 D: Tender means gentle, soft, or sensitive. (Hindi meaning: कोमल / नम) 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: Get the jump on') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: Get the jump on', '["Admit defeat suddenly", "Gain an edge by moving first", "Turn against one\u2019s friends", "Avoid consequences"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: 
 The idiom get the jump on means to gain an advantage over someone by acting before they do or by surprising them with faster action.
 It commonly indicates being prepared earlier, starting earlier, or taking the first effective step, which gives a competitive advantage. (Hindi
 meaning/idiomatic sense: पहले कदम उठाकर बढ़त लेना / पहले से बढ़त बना लेना) 
 Example (idiom in a sentence): 
 We left early to get the jump on the traffic. 
 Why option (b) is correct: 
 Option (b) matches the exact sense of acting first to gain an edge. 
 Why other options are incorrect: 
 A relates to surrendering, which is unrelated to gaining advantage. 
 C means betrayal, which does not match the idiom. 
 D means escaping results of actions, which is a different idea. 
 Other related idioms (for exam enrichment): 
 Get a head start – begin earlier than others to gain advantage. 
 Beat someone to the punch – do something before someone else can. 
 One step ahead – having an advantage because of better preparation. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Spot the correct spelling of a term for involuntary repetition of others’ words.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Spot the correct spelling of a term for involuntary repetition of others’ words.', '["Echolalia", "Ecolalia", "Echolaelia", "Echolallia"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 The correct spelling of the term meaning involuntary repetition of others’ words is Echolalia. 
 Echolalia is a clinical/linguistic term (a noun) used for the repetitive echoing of words or phrases spoken by someone else, often observed in certain
 developmental or neurological conditions. (Hindi meaning: दूसरो ंके शब्दो ंको अनायास दोहराना) 
 Example: 
 In some cases of autism, echolalia may occur when a child repeats questions instead of answering them.
 Meanings of all the given options: 
 A: Echolalia – involuntary repetition/echoing of others’ words. (Hindi meaning: अनैक दोहराव) 
 B: Ecolalia – incorrect spelling; not the standard term. (Hindi meaning: मानक शब्द नही)ं 
 C: Echolaelia – incorrect spelling; extra letters disturb the standard form. (Hindi meaning: गलत वतनी)
 D: Echolallia – incorrect spelling; double “l” changes the standard medical spelling. (Hindi meaning: गलत वतनी)
 Information booster (exam tip): 
 The word breaks as echo + lalia, where “lalia” relates to speech. This helps remember the correct spelling.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: Sycophantic') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: Sycophantic', '["Self-assured", "Subservient", "Fawning", "Grovelling"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 The word sycophantic means excessively flattering someConoep yinri gohrtd ©er 2to0 2g6a iAnd addav2a4n7tage; it indicates a person who behaves like a flatterer or
 “bootlicker.” (Hindi meaning: चापलूस / खुशामदी) 
 An antonym should express the opposite idea: independent, confident, and not flattering others to please them.
 Self-assured means confident in one’s own abilities and decisions, without needing to flatter others for approval. (Hindi meaning: आत्मिवश्वासी)
 Hence, option (a) is the most appropriate antonym among the given choices. 
 Example (given word): 
 The sycophantic employee praised the manager excessively to secure a promotion. 
 Example (correct antonym): 
 She remained self-assured and spoke honestly, even in front of senior officials. 
 Synonyms (of sycophantic): fawning, servile, obsequious, flattering. 
 Antonyms (of sycophantic): self-assured, independent, outspoken, candid. 
 Meanings of other options (why incorrect): 
 B: Subservient means overly willing to obey; submissive. (Hindi meaning: अधीनस्थ / दू) This is close to sycophantic, not opposite.
 C: Fawning means giving exaggerated praise; flattering. (Hindi meaning: चापलूसी करना) This is a synonym, not an antonym.
 D: Grovelling means behaving in a very humble/shameful way to please someone. (Hindi meaning: िगड़िगड़ाना) This is also similar to
 sycophantic. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitute for: 
 “An exaggerated sense of one’s own importance.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct one-word substitute for: 
 “An exaggerated sense of one’s own importance.”', '["Caution", "Meekness", "Vanity", "Simplicity"]'::jsonb, 2, 'The correct option is (c). 
 Explanation: 
 The phrase “an exaggerated sense of one’s own importance” refers to a state in which a person is overly proud of themselves, excessively concerned
 with self-image, and believes themselves to be highly significant. 
 The one-word substitute that best matches this meaning is vanity, which means excessive pride in one’s appearance, qualities, or achievements.
 (Hindi meaning: घमंड / आत्ममुग्धता) 
 Example: 
 His vanity prevented him from accepting even constructive criticism. 
 Meanings of the other options: 
 A: Caution – carefulness to avoid danger or mistakes. (Hindi meaning: सावधानी) 
 B: Meekness – quiet, gentle, and submissive nature; lack of aggression. (Hindi meaning: नम्रता / दूपन)
 D: Simplicity – plainness; being uncomplicated or modest in lifestyle. (Hindi meaning: सरलता) 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option for the Direct Speech conversion of the sentence below. 
 The ecologist cautioned that the region’s carrying capacity might be surpassed if invasive organisms multiplied without control.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option for the Direct Speech conversion of the sentence below. 
 The ecologist cautioned that the region’s carrying capacity might be surpassed if invasive organisms multiplied without control.', '["The ecologist said, \u201cThe region\u2019s carrying capacity will be surpassed if invasive organisms multiply without control.\u201d", "The ecologist said, \u201cHad invasive organisms multiplied without control, the region\u2019s carrying capacity would be surpassed.\u201d", "The ecologist said, \u201cThe region\u2019s carrying capacity might be surpassed if invasive organisms multiply without control.\u201d", "The ecologist said, \u201cIf invasive organisms multiplied without control, the carrying capacity had been surpassed.\u201d"]'::jsonb, 2, 'The correct option is (c). 
 Explanation: 
 To convert the given reported statement into direct speech, we must restore the original quoted content while keeping the meaning unchanged.
 The indirect statement uses the modal might and a conditional clause: “might be surpassed if invasive organisms multiplied without control.” The
 most accurate direct speech will preserve this same modal meaning of possibility and the same conditional relationship.
 Option (c) reproduces the sentence inside quotation marks without changing its tense or meaning, making it the best direct-speech conversion
 among the options. 
 Rules used (direct speech reconstruction): 
 Keep the original modal meaning intact (might indicates possibility, not certainty). 
 Do not change the conditional structure unnecessarily. 
 Put the restored statement within quotation marks after a reporting expression. 
 Why other options are incorrect: 
 A changes might to will, converting possibility into certainty, which alters the meaning. 
 B changes the conditional into a third conditional form (“Had... would...”), which changes the time reference and meaning.
 D is grammatically incorrect and illogical (“had been surpassed” does not fit with the conditional pattern given).
 Information booster: 
 In narration questions, modals like might often remain the same when converting between forms if the intended meaning is preserved.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: Hammer and tongs') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: Hammer and tongs', '["With great intensity", "Without preparation", "In a concealed manner", "Without real effort"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 The idiom hammer and tongs means with great energy, force, or intensity. It is often used for actions such as working hard, fighting fiercely, or
 arguing aggressively. 
 The expression suggests the forceful, continuous striking action of a hammer used with tongs in metalwork, hence the sense of vigorous intensity.
 (Hindi meaning/idiomatic sense: पूरे जोर-शोर से / बहुत तीव्रता से) 
 Example (idiom in a sentence): 
 The teams went at each other hammer and tongs throughout the match. 
 Why other options are incorrect: 
 B means unprepared, which is a different idea. 
 C means secretly or hiddenly, which does not match intensity. 
 D means lazily or without seriousness, which is the opposite of the idiom’s meaning. 
 Other related idioms (exam enrichment): 
 At full tilt – with maximum effort or speed. 
 In full swing – happening actively and energetically. 
 Go all out – use maximum effort. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 The proposal, ___ was approved unanimously, will be implemented next month.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 The proposal, ___ was approved unanimously, will be implemented next month.', '["that", "which", "what", "whose"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: 
 The sentence contains a clause set off by commas: “The proposal, ___ was approved unanimously, will be implemented next month.”
 This is a non-defining (non-restrictive) relative clause because it adds extra information about “the proposal” and is separated by commas.
 For non-defining relative clauses, we use which (not that). Therefore, “The proposal, which was approved unanimously, will be implemented next
 month” is correct. 
 Grammatical rule used: 
 Which is used in non-defining relative clauses (with commas). 
 That is generally used in defining relative clauses (without commas) and is not preferred/used in non-defining clauses in standard exam
 grammar. 
 Example (rule-based): 
 My car, which I bought last year, runs very smoothly. 
 Why other options are incorrect: 
 A: that is not used for non-defining clauses with commas in standard usage. 
 C: what means “the thing which” and cannot follow a noun like “proposal” directly in this structure.
 D: whose shows possession and would require a possessive relationship (e.g., whose details/whose approval), which is not present here.
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which is the correct spelling for a word meaning “countless”?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Which is the correct spelling for a word meaning “countless”?', '["Innumerable", "Inumerable", "Innumerabel", "Innumerible"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 The correctly spelt word meaning “countless” is Innumerable. 
 Innumerable means too many to be counted; countless. It is used when something exists in a very large number. (Hindi meaning: असंख्य / अनिगनत)
 Example: 
 She faced innumerable difficulties but still achieved success. 
 Meanings of all the given options: 
 A: Innumerable – countless; too many to count. (Hindi meaning: असंख्य) 
 B: Inumerable – incorrect spelling; missing “nn”. (Hindi meaning: गलत वतनी) 
 C: Innumerabel – incorrect spelling; wrong ending. (Hindi meaning: गलत वतनी) 
 D: Innumerible – incorrect spelling; wrong vowel sequence. (Hindi meaning: गलत वतनी) 
 Information booster (spelling tip): 
 Remember: in + numer + able where “numer” relates to number; the standard spelling keeps double n in “innumerable.”
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He dislikes to speak in public.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He dislikes to speak in public.', '["dislikes to speaking", "dislikes from speaking", "dislikes speaking", "is disliking to speak"]'::jsonb, 2, 'The correct option is (c). 
 Explanation: 
 With the verb dislike, we generally use a gerund (verb + ing), not the infinitive “to + verb,” especially in standard exam grammar.
 Therefore, “He dislikes speaking in public” is the correct and natural structure. 
 Option (c) correctly replaces the highlighted part and makes the sentence grammatically accurate. 
 Grammatical rule used: 
 Verbs of liking/disliking (like, love, enjoy, dislike, hate) commonly take gerund as the object.
 Structure: Subject + dislike + V-ing + object/complement. 
 Example (rule-based): 
 She dislikes waking up early in winter. 
 Why other options are incorrect: 
 A is incorrect because “to speaking” is not a valid form. 
 B is incorrect because “from speaking” does not fit with “dislikes” in standard usage. 
 D is incorrect because “dislike” is a stative verb and generally not used in continuous form (“is disliking”) for such general preference.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitution for: 
 “Someone who challenges or resists the established system or authority.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct one-word substitution for: 
 “Someone who challenges or resists the established system or authority.”', '["Advocate", "Conformist", "Rebel", "Theist"]'::jsonb, 2, 'The correct option is (c). 
 Explanation: 
 A person who challenges or resists an established system, rules, or authority is called a rebel. 
 A rebel refuses to accept accepted control and may oppose government, institutions, or social norms. (Hindi meaning: िवोही / बाग़ी)
 Example: 
 The rebel openly spoke against the unfair policies of the regime. 
 Meanings of the other options: 
 A: Advocate – a person who supports or speaks in favour of something. (Hindi meaning: समथक / पक्षधर)
 B: Conformist – a person who follows rules and accepted behaviour; opposite of rebel. (Hindi meaning: परंपरानुसार चलने वाला)
 D: Theist – a person who believes in the existence of God. (Hindi meaning: ईश्वरवादी) 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The applicants were being interviewed by the panel members.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The applicants were being interviewed by the panel members.', '["The panel members interviewed the applicants.", "The panel members had interviewed the applicants.", "The applicants were interviewed by the panel members.", "The panel members were interviewing the applicants."]'::jsonb, 3, 'The correct option is (d). 
 Explanation: 
 The given sentence is in passive voice and in the past continuous form: “were being interviewed.” 
 To convert passive to active, we make the agent (the doer) the subject of the sentence. Here, the panel members are the doers.
 We also convert the tense according to the standard structure: 
 Passive (Past Continuous): was/were being + V3 
 Active (Past Continuous): was/were + V-ing 
 Therefore, “The panel members were interviewing the applicants” is the correct active form. 
 Structure: 
 Active voice: Subject (doer) + was/were + V-ing + object 
 Passive voice: Object + was/were being + V3 + by + subject 
 Why other options are incorrect: 
 A changes the tense to simple past (interviewed) and loses the continuous sense. 
 B changes the tense to past perfect, which is incorrect here. 
 C remains in passive voice and does not satisfy the requirement of active conversion. 
 Example (similar conversion): 
 Passive: The documents were being checked by the clerk. 
 Active: The clerk was checking the documents. 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. One effective approach is to broaden energy options by moving from fossil fuels to renewables such as solar, wind, and geothermal power.
 2. To limit the harshest impacts of climate change, the world must sharply cut dependence on carbon-heavy energy systems.
 3. This transition not only reduces greenhouse gases but also improves air quality and opens fresh economic pathways.
 4. In addition, policies that increase efficiency in buildings and transport can further reduce overall energy demand.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. One effective approach is to broaden energy options by moving from fossil fuels to renewables such as solar, wind, and geothermal power.
 2. To limit the harshest impacts of climate change, the world must sharply cut dependence on carbon-heavy energy systems.
 3. This transition not only reduces greenhouse gases but also improves air quality and opens fresh economic pathways.
 4. In addition, policies that increase efficiency in buildings and transport can further reduce overall energy demand.', '["2, 1, 3, 4", "1, 2, 3, 4", "4, 1, 2, 3", "2, 3, 1, 4"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 A coherent paragraph usually begins with the central idea/problem statement and then moves to solutions and supporting details.
 Sentence (2) introduces the main objective: reducing dependence on carbon-heavy energy to limit climate change impacts. This acts as the natural
 opening. 
 Sentence (1) logically follows by giving one effective approach to achieve that objective: shifting from fossil fuels to renewable energy.
 Sentence (3) must come next because it begins with “This transition,” which clearly refers to the shift described in sentence (1). It explains the benefits
 of the transition. 
 Sentence (4) finally adds an additional supporting strategy using “In addition,” which signals an extra measure beyond renewables—efficiency
 policies. 
 Order justification (step-by-step): 
 2 sets the context and the need (cut carbon-heavy energy). 
 1 provides the first concrete solution (move to renewables). 
 3 explains the results of that solution (“This transition”). 
 4 adds another supportive measure introduced by “In addition.” 
 Information booster (exam tip): 
 Linking words like “This,” “Therefore,” “In addition,” and “However” are strong indicators for sequencing. Here, “This transition” must follow the
 sentence that introduces the transition. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Change the following from active to passive: 
 Did the manager approve the revised budget plan?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Change the following from active to passive: 
 Did the manager approve the revised budget plan?', '["Was the revised budget plan approved from the manager?", "Had the revised budget plan been approved by the manager?", "Was the revised budget plan approved by the manager?", "Is the revised budget plan being approved by the manager?"]'::jsonb, 2, 'The correct option is (c). 
 Explanation: 
 The given sentence is an interrogative sentence in simple past active voice: “Did the manager approve the revised budget plan?”
 To convert an interrogative active sentence into passive: 
 Make the object of the active voice the subject of the passive voice: “the revised budget plan” becomes the subject.
 Use the correct auxiliary for simple past passive: was/were + V3. 
 Keep the question form by placing the auxiliary before the subject. 
 Use by to introduce the agent (the manager). 
 Correct passive structure (Simple Past Interrogative): 
 Was/Were + Object (as subject) + V3 + by + Agent? 
 Thus, “Was the revised budget plan approved by the manager?” is correct. 
 Why other options are incorrect: 
 A uses “from” instead of “by”; agent is introduced with by in passive voice. 
 B changes the tense to past perfect passive (had been approved), which is not required. 
 D changes the tense to present continuous passive (is being approved), which is incorrect. 
 Example (similar conversion): 
 Active: Did the teacher check the notebooks? 
 Passive: Were the notebooks checked by the teacher? 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: Somniferous') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: Somniferous', '["Energising", "Sleepy", "Tranquilising", "Lulling"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: 
 The word somniferous means sleep-inducing; causing drowsiness. It can describe medicines, speeches, music, or any influence that makes a person
 sleepy. (Hindi meaning: नीदं लाने वाला) 
 The antonym should express the opposite effect: making someone active, alert, and energetic. 
 Energising means giving energy; making someone feel more active and lively. (Hindi meaning: ऊजावान बनाने वाला)
 Hence, option (a) is the most appropriate antonym. 
 Example (given word): 
 The lecture was so somniferous that many students struggled to stay awake. 
 Example (correct antonym): 
 A short walk in fresh air can be energising after long hours of study. 
 Synonyms (of somniferous): sleep-inducing, soporific, drowsy-making, sedative. 
 Antonyms (of somniferous): energising, stimulating, invigorating, awakening. 
 Meanings of other options (why incorrect): 
 B: Sleepy – drowsy; inclined to sleep. (Hindi meaning: नीदं -सा / उनीदं ा) This is similar, not opposite.
 C: Tranquilising – calming; often making one relaxed or sleepy. (Hindi meaning: शांत करने वाला) This aligns with somniferous, not antonym.
 D: Lulling – soothing into sleep or calm. (Hindi meaning: सुलाने/सुस्त करने वाला) This is again similar to somniferous.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Complete the series: 
 A, D, I, P, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Complete the series: 
 A, D, I, P, ?', '["V", "U", "W", "Y"]'::jsonb, 3, 'Given: A, D, I, P, ? 
 Logic: Letters are increasing perfect square of natural number from 1. 
 12= 1 = A 
 22= 4 = D 
 32= 9 = I 
 42= 16 = P 
 52= 25 = Y 
 So, the missing term is Y. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If CAT → 24 and DOG → 26, then how is BIRD coded?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If CAT → 24 and DOG → 26, then how is BIRD coded?', '["26", "29", "33", "30"]'::jsonb, 2, 'Given: If CAT → 24 and DOG → 26. 
 Logic: Sum of place value of letters = Number 
 For, CAT → 24 
 3 + 1 + 20 = 24 
 For, DOG → 26 
 4 + 15 + 7 = 26 
 Similarly, 
 BIRD → ? 
 2 + 9 + 18 + 4 = 33 
 So, BIRD is coded as 33. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statements: 
 1. All pens are books. 
 2. Some books are papers. 
 Conclusions: 
 I. Some pens are papers. 
 II. Some books are pens.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statements: 
 1. All pens are books. 
 2. Some books are papers. 
 Conclusions: 
 I. Some pens are papers. 
 II. Some books are pens.', '["Only I follows", "Only II follows", "Both follow", "Neither follows"]'::jsonb, 1, 'Statements: 
 1. All pens are books. 
 2. Some books are papers. 
 From the given statements possible Venn diagram will be. 
 Conclusions: 
 I. Some pens are papers. (False, there is no relation between pens and papers). 
 II. Some books are pens. (True, all pens are books, so that means some books are pens). 
 So, Only II follows. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the average of 6 consecutive odd numbers starting from 15?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the average of 6 consecutive odd numbers starting from 15?', '["19", "20", "21", "22"]'::jsonb, 1, 'Solution: 
 Consecutive odd numbers starting from 15: 
 15, 17, 19, 21, 23, 25 
 Average of consecutive numbers = Middle term 
 Middle two terms are 19 and 21: 
 19+21 
 Average = = 20 
 2 
 So, 20 is the average of 6 consecutive odd numbers starting from 15. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A is the daughter of B. B is the brother of C. C is the daughter of D. How is C related to A?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'A is the daughter of B. B is the brother of C. C is the daughter of D. How is C related to A?', '["Father", "Uncle", "Aunt", "Grandfather"]'::jsonb, 2, 'Given: 
 A is the daughter of B. 
 B is the brother of C. 
 C is the daughter of D. 
 From the given information blood relation diagram will be. 
 So, C is the aunt of A. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘#’ means ‘+’, ‘@’ means ‘-’, ‘$’ means ‘×’, find the value of: 8 $ 3 @ 4 # 2 ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘#’ means ‘+’, ‘@’ means ‘-’, ‘$’ means ‘×’, find the value of: 8 $ 3 @ 4 # 2 ?', '["20", "22", "24", "26"]'::jsonb, 1, 'Given: 8 $ 3 @ 4 # 2 ? 
 Given Symbols#@$ 
 New Sign +-× 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 New equation: 8 × 3 - 4 + 2 = ? 
 24 - 4 + 2 = ? 
 26 - 4 = ? 
 ? = 22 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Evaluate: (6 + 4) × (8 - 3)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Evaluate: (6 + 4) × (8 - 3)', '["50", "45", "40", "55"]'::jsonb, 0, 'Given: 
 (6 + 4) × (8 - 3) 
 Solution: 
 = (6 + 4) × (8 - 3) 
 = 10 × 5 
 = 50 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: 
 The city received the highest rainfall in 20 years. 
 Conclusions: 
 I. The city experienced flooding. 
 II. Rainfall in previous years was lower.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statement: 
 The city received the highest rainfall in 20 years. 
 Conclusions: 
 I. The city experienced flooding. 
 II. Rainfall in previous years was lower.', '["Only I follows", "Only II follows", "Both follow", "Neither follows"]'::jsonb, 1, 'Statement: 
 The city received the highest rainfall in 20 years. 
 Conclusions: 
 I. The city experienced flooding. 
 Flooding is not necessarily implied. High rainfall may cause flooding, but it is not guaranteed. 
 II. Rainfall in previous years was lower. 
 If this is the highest rainfall in 20 years, then rainfall in all the previous 20 years must have been lower.
 So, Only II follows. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: 
 Digital payments reduce dependency on cash transactions. 
 Assumptions: 
 I. People have access to digital devices. 
 II. Internet connectivity is reliable.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statement: 
 Digital payments reduce dependency on cash transactions. 
 Assumptions: 
 I. People have access to digital devices. 
 II. Internet connectivity is reliable.', '["Only I is implicit", "Only II is implicit", "Both I and II are implicit", "Neither I nor II is implicit"]'::jsonb, 0, 'Statement: 
 Digital payments reduce dependency on cash transactions. 
 Assumptions: 
 I. People have access to digital devices. 
 Digital payments are possible only if people have access to digital devices (mobile phones, cards, etc.). This is a necessary condition, hence implicit.
 II. Internet connectivity is reliable. 
 While internet connectivity supports digital payments, the statement does not necessarily assume reliability (offline modes, intermittent access, etc.
 may exist). So this is not implicit. 
 So, only I is implicit. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster that can replace (?) 
 CDGH, FGJK, IJMN, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Select the letter-cluster that can replace (?) 
 CDGH, FGJK, IJMN, ?', '["LMNQ", "LNPQ", "LMPS", "LMPQ"]'::jsonb, 3, 'Given: CDGH, FGJK, IJMN, ? 
 Logic: Letters are increasing + 3 place. 
 C + 3 = F, F + 3 = I, I + 3 = L 
 D + 3 = G, G + 3 = J, J + 3 = M 
 G + 3 = J, J + 3 = M, M + 3 = P 
 H + 3 = K, K + 3 = N, N + 3 = Q 
 So, the missing term is LMPQ. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘$’ denotes addition, ‘×’ denotes multiplication, ‘÷’ denotes division, and ‘-’ denotes subtraction, find the value of: 36 ÷ 6 × 2 - 4 $ 3?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘$’ denotes addition, ‘×’ denotes multiplication, ‘÷’ denotes division, and ‘-’ denotes subtraction, find the value of: 36 ÷ 6 × 2 - 4 $ 3?', '["11", "12", "13", "14"]'::jsonb, 0, 'Given: 36 ÷ 6 × 2 - 4 $ 3? 
 Given Sign$×÷- 
 New Sign+×÷- 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 New equation: 36 ÷ 6 × 2 - 4 + 3 = ? 
 6 × 2 - 4 + 3 = ? 
 12 - 4 + 3 = ? 
 15 - 4 = ? 
 ? = 11 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What will come at the place of question mark (?) 
 2, 5, 11, 23, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What will come at the place of question mark (?) 
 2, 5, 11, 23, ?', '["45", "51", "49", "47"]'::jsonb, 3, 'Given: 2, 5, 11, 23, ? 
 Logic: Numbers are multiply by 2 and + 1. 
 2 × 2 + 1 = 5 
 5 × 2 + 1 = 11 
 11 × 2 + 1 = 23 
 23 × 2 + 1 = 47 
 So, the missing term is 47. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the missing term in series. 
 11, 22, 33, 44, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Find the missing term in series. 
 11, 22, 33, 44, ?', '["50", "66", "60", "55"]'::jsonb, 3, 'Given: 11, 22, 33, 44, ? 
 Logic: Numbers are multiple of 11. 
 11 × 1 = 11 
 11 × 2 = 22 
 11 × 3 = 33 
 11 × 4 = 44 
 11 × 5 = 55 
 So, the missing term is 55. 
 Thus, correctoption is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘+’ means ‘×’, ‘-’ means ‘÷’, ‘×’ means ‘+’, and ‘÷’ means ‘-’, find the value of: 10 + 4 - 2 × 3 ÷ 1?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘+’ means ‘×’, ‘-’ means ‘÷’, ‘×’ means ‘+’, and ‘÷’ means ‘-’, find the value of: 10 + 4 - 2 × 3 ÷ 1?', '["20", "22", "10", "11"]'::jsonb, 1, 'Given: 10 + 4 - 2 × 3 ÷ 1? 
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
 New equation: 10 × 4 ÷ 2 + 3 - 1 = ? 
 10 × 2 + 3 - 1 = ? 
 20 + 3 - 1 = ? 
 23 - 1 = ? 
 ? = 22 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘+’ = ‘÷’, ‘-’ = ‘×’, ‘×’ = ‘+’, ‘÷’ = ‘-’, which equation is incorrect?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘+’ = ‘÷’, ‘-’ = ‘×’, ‘×’ = ‘+’, ‘÷’ = ‘-’, which equation is incorrect?', '["12 + 4 - 2 = 5", "10 \u00d7 3 \u00f7 5 = 8", "8 \u00f7 4 + 2 = 6", "6 - 2 \u00d7 3 = 15"]'::jsonb, 0, 'Given: 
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
 Now, we check each options. 
 Option (a): 12 + 4 - 2 = 5 
 New equation: 12 ÷ 4 × 2 = 5 
 3 × 2 = 5 
 6 = 5 
 Option (b): 10 × 3 ÷ 5 = 8 
 New equation: 10 + 3 - 5 = 8 
 13 - 5 = 8 
 8 = 8 
 Option (c): 8 ÷ 4 + 2 = 6 
 New equation: 8 - 4 ÷ 2 = 6 
 8 - 2 = 6 
 6 = 6 
 Option (d): 6 - 2 × 3 = 15 
 New equation: 6 × 2 + 3 = 15 
 12 + 3 = 15 
 15 = 15 
 So, 12 + 4 - 2 = 5 is incorrect. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The ratio of two numbers is 7 : 9 and their sum is 160. Find the numbers.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The ratio of two numbers is 7 : 9 and their sum is 160. Find the numbers.', '["56 and 72", "70 and 90", "64 and 96", "80 and 100"]'::jsonb, 1, 'Given: 
 The ratio of two numbers is 7 : 9 and their sum is 160. 
 Solution: 
 Let the numbers be 7x and 9x: 
 7x + 9x = 160 
 16x = 160 
 x = 10 
 Numbers: 
 7x = 7 × 10 = 70 
 9x = 9 × 10 = 90 
 So, 70 and 90 the numbers. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

END $$;

COMMIT;
