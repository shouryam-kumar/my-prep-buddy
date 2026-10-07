BEGIN;

DO $$
BEGIN

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: Without her prompt intervention, the discussion might well have ___ into an acrimonious stalemate.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: Without her prompt intervention, the discussion might well have ___ into an acrimonious stalemate.', '["abstained", "devolved", "emerged", "ejected"]'::jsonb, 1, 'The correct option is (b). 
 The sentence requires a verb that means ''to gradually decline into a worse state''. The phrase ''devolve into'' is commonly used to show deterioration
 from a better condition to a worse one, especially in discussions, debates, or situations. 
 ''Devolved'' means deteriorated or degenerated into something inferior or unpleasant. (Hindi meaning: िबगड़ जाना / पितत हो जाना)
 Correct sentence: Without her prompt intervention, the dCisocupsysriiognh tm ©ig 2h0t 2w6e All dhdaav2e4 d7evolved into an acrimonious stalemate.
 Example: The argument devolved into personal insults. 
 Why other options are incorrect: 
 Option A: abstained – refrained from doing something (Hindi meaning: परहेज िकया / िवरत रहा); it does not fit with ''into''.
 Option C: emerged – came out or became visible (Hindi meaning: उभरना); the meaning is opposite of deterioration.
 Option D: ejected – thrown out forcibly (Hindi meaning: बाहर िनकालना); does not fit the context of a discussion.
 Information booster: ''Devolve'' in formal usage often pairs with ''into'' to indicate decline: devolve into chaos, devolve into violence, devolve into
 disorder. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. It is an organised and unbiased inquiry carried out to uncover new information or verify what is already known.
 2. Research forms the backbone of progress in academics as well as science. 
 3. This may be theoretical in nature to expand understanding, or applied to address a real-world issue.
 4. The outcomes are then recorded and evaluated through peer review to ensure reliability and authenticity.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. It is an organised and unbiased inquiry carried out to uncover new information or verify what is already known.
 2. Research forms the backbone of progress in academics as well as science. 
 3. This may be theoretical in nature to expand understanding, or applied to address a real-world issue.
 4. The outcomes are then recorded and evaluated through peer review to ensure reliability and authenticity.', '["2, 1, 3, 4", "1, 2, 4, 3", "4, 3, 2, 1", "3, 4, 1, 2"]'::jsonb, 0, 'The correct option is (a). 
 The paragraph should start with a general statement introducing the main topic ''Research'', then define it, then explain its types, and finally describe
 what happens to outcomes. 
 Sentence 2 is the best opening because it introduces the importance of research as the backbone of progress.
 Sentence 1 naturally follows by defining what research is (''It is an organised and unbiased inquiry...''). Here, ''It'' clearly refers back to ''Research''
 in sentence 2. 
 Sentence 3 comes next because ''This'' refers to ''research'' as defined and explains that research can be theoretical or applied.
 Sentence 4 logically concludes by describing what is done with research outcomes (recorded and peer reviewed), which is a final stage.
 Hence, the correct order is 2, 1, 3, 4. 
 Exam method: Identify the opening sentence by checking which one can stand independently. Also locate pronouns like ''It'' and ''This'' and attach
 them to the correct previous noun. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: The authority’s choice to delay the rollout (1)/ was linked partly to pressure from the industry
 (2)/ and partly because of legal uncertainty (3)/ related to the latest amendments. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: The authority’s choice to delay the rollout (1)/ was linked partly to pressure from the industry
 (2)/ and partly because of legal uncertainty (3)/ related to the latest amendments. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 2, 'The correct option is (c). 
 This sentence contains a parallelism error. When we use a paired structure like ''partly...and partly...'', both parts should follow the same grammatical
 pattern. 
 Here the first part is: ''linked partly to pressure''. After this, the second part should also use ''to + noun phrase'' for balance. However, part (3) uses
 ''because of legal uncertainty'', which breaks the parallel structure. 
 Correct form (parallel structure): ...was linked partly to preCsospuyreri gfrhotm © t h20e 2in6d Audsdtray2 a4n7d partly to legal uncertainty related to the latest amendments.
 Grammatical rule used: Parallelism: When ideas are joined by correlative conjunctions (partly...and partly, either...or, not only...but also), the
 grammatical form on both sides should be consistent. 
 Example: The delay was due partly to budget issues and partly to staffing shortages. 
 Information booster: ''Because of'' can be correct in general, but in paired structures you must maintain matching patterns for formal exam English.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He is eagerly looking forward to meet sakshi soon.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He is eagerly looking forward to meet sakshi soon.', '["to meeting sakshi", "for meeting sakshi", "meeting sakshi", "to have met sakshi"]'::jsonb, 0, 'The correct option is (a). 
 The phrase ''look forward to'' is always followed by a noun or a gerund (verb + ing), because here ''to'' functions as a preposition, not as part of
 an infinitive. 
 Therefore, ''to meet'' is incorrect after ''looking forward to'', and it must be changed to ''to meeting''.
 Correct sentence: He is eagerly looking forward to meeting Sakshi soon. 
 Grammatical rule used: After prepositions, we use noun/gerund, not the base verb. In ''look forward to'', ''to'' is a preposition.
 Example: I am looking forward to hearing from you. 
 Information booster: Many students confuse this ''to'' with infinitive. Remember: ''look forward to'', ''be accustomed to'', ''object to'', ''be used to'' are
 followed by gerund. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The certificates will be prepared by the office within an hour.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The certificates will be prepared by the office within an hour.', '["The office prepares the certificates within an hour.", "The office will prepare the certificates within an hour.", "The certificates prepared by the office soon.", "The office had prepared the certificates in an hour."]'::jsonb, 1, 'The correct option is (b). 
 The given sentence is in passive voice: ''will be prepared'' (simple future passive). To convert passive to active, we follow this structure:
 Passive voice structure: Object + will be + V3 + by + subject 
 Active voice structure: Subject + will + V1 + object 
 Here, ''the certificates'' (object in active) becomes the subject in passive, and ''the office'' (agent after ''by'') becomes the subject in active voice.
 Therefore, the correct active form is: 
 Correct active sentence: The office will prepare the certificates within an hour. 
 Why other options are incorrect: 
 Option A: Changes tense to present simple (''prepares''), which is incorrect because original is future.
 Option C: Grammatically incomplete and still resembles passive without correct auxiliary. 
 Option D: Changes tense to past perfect (''had prepared''), which is incorrect. 
 Exam tip: Always identify the tense first. ''Will be + V3'' in passive becomes ''will + V1'' in active. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Pointing to a boy, a woman said, “He is the son of my father’s only daughter.” How is the boy related to the woman?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Pointing to a boy, a woman said, “He is the son of my father’s only daughter.” How is the boy related to the woman?', '["Son", "Brother", "Nephew", "Cousin"]'::jsonb, 0, 'Given: 
 Pointing to a boy, a woman said, “He is the son of my father’s only daughter.” 
 From the given information blood relation diagram will be. 
 So, the boy is the son of the woman. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 4 ⊕ 3 = 19 and 5 ⊕ 2 = 17, then 6 ⊕ 4 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 4 ⊕ 3 = 19 and 5 ⊕ 2 = 17, then 6 ⊕ 4 = ?', '["24", "28", "34", "32"]'::jsonb, 2, 'Given: 
 If 4 ⊕ 3 = 19 and 5 ⊕ 2 = 17 
 Logic: (1st number × 2nd number) + (1st number + 2nd number) = 3rd number 
 For, 4 ⊕ 3 = 19 
 (4 × 3) + (4 + 3) = 12 + 7 = 19 
 For, 5 ⊕ 2 = 17 
 (5 × 2) + (5 + 2) = 10 + 7 = 17 
 Similarly, 
 6 ⊕ 4 = ? 
 (6 × 4) + (6 + 4) = 24 + 10 = 34 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 3x + 7 = 28, find x.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 3x + 7 = 28, find x.', '["7", "6", "5", "8"]'::jsonb, 0, 'Given: 
 If 3x + 7 = 28 
 Solution: 
 3x + 7 = 28 
 3x = 28 - 7 
 3x = 21 
 21 
 x = 
 3 
 x = 7 
 So, the value of x = 7 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Apply the same pattern used in the following group and find the correct option. 
 METAL : LATEM :: FIBER : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Apply the same pattern used in the following group and find the correct option. 
 METAL : LATEM :: FIBER : ?', '["ERFIB", "BIFER", "REBIF", "RIFEB"]'::jsonb, 2, 'Given: METAL : LATEM :: FIBER : ? 
 Logic: Place value of letters are interchanged. 
 For, METAL : LATEM 
 Similarly, 
 FIBER : ? 
 So, FIBER : REBIF 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ''+'' = ''-'' and ''-'' = ''×'', find the value of: 
 12 + 4 - 3 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ''+'' = ''-'' and ''-'' = ''×'', find the value of: 
 12 + 4 - 3 = ?', '["5", "0", "1", "3"]'::jsonb, 1, 'Given: 12 + 4 - 3 = ? 
 Given Sign+- 
 New Sign -× 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 New equation: 12 - 4 × 3 = ? 
 12 - 12 = ? 
 ? = 0 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Eight people P, Q, R, S, T, U, V, W sit around a circle facing the center. P is second right of Q. R is opposite P. S is immediate left of R. T is third to the
 right of Q. U is sits to the immediate left of S. W is opposite T. Who is immediate right of Q?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Eight people P, Q, R, S, T, U, V, W sit around a circle facing the center. P is second right of Q. R is opposite P. S is immediate left of R. T is third to the
 right of Q. U is sits to the immediate left of S. W is opposite T. Who is immediate right of Q?', '["P", "R", "W", "V"]'::jsonb, 3, 'Given: 
 Eight people P, Q, R, S, T, U, V, W sit around a circle facing the center. 
 P is second right of Q. 
 R is opposite P. 
 S is immediate left of R. 
 T is third to the right of Q. 
 U is sits to the immediate left of S. 
 W is opposite T. 
 From the given information seating arrangement will be. 
 So, V is immediate right of Q. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the missing term in the series. 
 ACE, EGI, IKM, MOQ, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Find the missing term in the series. 
 ACE, EGI, IKM, MOQ, ?', '["QSU", "PQS", "QRT", "RSU"]'::jsonb, 0, 'Given: ACE, EGI, IKM, MOQ, ? 
 Logic: Letters are increasing + 4 place. 
 A + 4 = E, E + 4 = I, I + 4 = M, M + 4 = Q 
 C + 4 = G, G + 4 = K, K + 4 = O, O + 4 = S 
 E + 4 = I, I + 4 = M, M + 4 = Q, Q + 4 = U 
 So, the missing term is QSU. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What will come in place of (?) 
 2, 6, 18, 54, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What will come in place of (?) 
 2, 6, 18, 54, ?', '["108", "324", "216", "162"]'::jsonb, 3, 'Given: 6, 18, 54, ?, 486 
 Logic: Number are multiply by 3. 
 6 × 3 = 18 
 18 × 3 = 54 
 54 × 3 = 162 
 162 × 3 = 486 
 So, the missing term is 162. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which word cannot be formed from DEMOCRACY?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which word cannot be formed from DEMOCRACY?', '["READY", "CORE", "MAYOR", "CAREER"]'::jsonb, 3, 'Given: DEMOCRACY 
 Now, we check each options: 
 Option (a): READY → R, E, A, D, Y (possible) 
 Option (b): CORE → C, O, R, E (possible) 
 Option (c): MAYOR → M, A, Y, O, R (possible) 
 Option (d): CAREER → C, A, R, E, E, R (not possible) 
 Needs E twice, but DEMOCRACY has only one E 
 So, CAREER word cannot be formed. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What comes next? 
 8, 20, 44, 92, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What comes next? 
 8, 20, 44, 92, ?', '["180", "188", "196", "204"]'::jsonb, 1, 'Given: 8, 20, 44, 92, ? 
 Logic: Numbers are multiply by 2 and + 4 place. 
 8 × 2 + 4 = 20 
 20 × 2 + 4 = 44 
 44 × 2 + 4 = 92 
 92 × 2 + 4 = 188 
 So, the missing term is 188. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In a certain code language, "apple is sweet fruit" is written as "ka lo mi te", "mango is sweet" is written as "lo mi ra" and "apple mango fresh" is
 written as "ka ra su". How is "sweet" coded?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'In a certain code language, "apple is sweet fruit" is written as "ka lo mi te", "mango is sweet" is written as "lo mi ra" and "apple mango fresh" is
 written as "ka ra su". How is "sweet" coded?', '["su", "mi", "ra", "te"]'::jsonb, 1, 'Given: 
 In a certain code language, "apple is sweet fruit" is written as "ka lo mi te", "mango is sweet" is written as "lo mi ra" and "apple mango fresh" is
 written as "ka ra su". 
 So, the code of sweet is mi. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The ratio of two numbers is 5 : 7 and their sum is 96. Find the numbers.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The ratio of two numbers is 5 : 7 and their sum is 96. Find the numbers.', '["40, 56", "45, 51", "48, 48", "35, 61"]'::jsonb, 0, 'Given: 
 The ratio of two numbers is 5 : 7 and their sum is 96. 
 Solution: 
 Let the two numbers be 5x and 7x. 
 5x + 7x = 96 
 12x = 96 
 x = 8 
 The numbers are: 
 5x = 5 × 8 = 40 
 7x = 7 × 8 = 56 
 So, the numbers are 40, 56. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If A is the brother of B, and B is the mother of C, how is A related to C?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'If A is the brother of B, and B is the mother of C, how is A related to C?', '["Brother", "Father", "Uncle", "Cousin"]'::jsonb, 2, 'Given: 
 If A is the brother of B, and B is the mother of C. 
 From the given information blood relation diagram will be, 
 So, A is the uncle of C. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If “ROAD” is coded as *4@# and “READ” as *@4#, what is the code for “RAOD”?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If “ROAD” is coded as *4@# and “READ” as *@4#, what is the code for “RAOD”?', '["*@#4", "*4#@", "*@4#", "*#@4"]'::jsonb, 2, 'Given: 
 If “ROAD” is coded as *4@# and “READ” as *@4#. 
 So, the code of RAOD is *@4#. Because O and A are interchanged. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In a tournament of 9 players, each plays every other player once. How many matches are played?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In a tournament of 9 players, each plays every other player once. How many matches are played?', '["72", "40", "42", "36"]'::jsonb, 3, 'Given: 
 Total number of players = 9 
 Each pair of players plays one match 
 Formula Used: 
 Total matches in a round-robin tournament: 
 n(n−1) 
 Number of matches = 
 2 
 Where n = number of players 
 9×(9−1) 
 Matches = 
 2 
 9×8 
 = 
 2 
 72 
 = 
 2 
 = 36 
 So, 36 matches are played. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Identify the similar address: 
 12, Lake View Road, Anna Nagar, Chennai - 600040') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Identify the similar address: 
 12, Lake View Road, Anna Nagar, Chennai - 600040', '["12 Lake View Rd Anna Nagar Chennai 600040", "Anna Nagar, 12 Lake Road, Chennai", "12 Lake Road, Chennai - 600004", "21 Lake View Road, Anna Nagar, Chennai"]'::jsonb, 0, 'Given: 
 12, Lake View Road, Anna Nagar, Chennai - 600040 
 Check the options: 
 Option (a): 12 Lake View Rd Anna Nagar Chennai 600040 
 Same house number, road (abbreviated), locality, city, and PIN code. 
 Option (b): Missing “View”, order changed, and PIN code missing 
 Option (c): Different road name and different PIN code (600004) 
 Option (d): Different house number (21 instead of 12) 
 So, 12 Lake View Rd Anna Nagar Chennai 600040 is identically same. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: 
 Online education is expanding rapidly; hence quality standards must be maintained. 
 Assumptions: 
 I. Online education affects learning outcomes. 
 II. Quality control is necessary in education.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statement: 
 Online education is expanding rapidly; hence quality standards must be maintained. 
 Assumptions: 
 I. Online education affects learning outcomes. 
 II. Quality control is necessary in education.', '["Only I", "Only II", "Both I and II", "Neither I nor II"]'::jsonb, 2, 'Statement: 
 Online education is expanding rapidly; hence quality standards must be maintained. 
 Assumptions: 
 I. Online education affects learning outcomes. 
 The statement argues that because online education is expanding, quality standards must be maintained. This implies that online education does
 have an impact on learning outcomes → Assumption I is implicit. 
 II. Quality control is necessary in education. 
 Saying that quality standards must be maintained clearly assumes that quality control is necessary in education → Assumption II is also implicit.
 So, both I and II are implicit. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 8 $ 3 = 32 and 6 $ 4 = 30, then 5 $ 4 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 8 $ 3 = 32 and 6 $ 4 = 30, then 5 $ 4 = ?', '["28", "20", "24", "25"]'::jsonb, 3, 'Given: 
 If 8 $ 3 = 32 and 6 $ 4 = 30 
 Logic: (1st number × 2nd number) + 1st number = 3rd number 
 For, 8 $ 3 = 32 
 (8 × 3) + 8 = 24 + 8 = 32 
 For, 6 $ 4 = 20 
 (6 × 4) + 6 = 24 + 6 = 30 
 Similarly, 
 5 $ 4 = ? 
 (5 × 4) + 5 = 20 + 5 = 25 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If + means × and - means ÷, which is incorrect?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If + means × and - means ÷, which is incorrect?', '["8 - 2 + 3 = 12", "6 + 3 - 2 = 9", "4 - 2 + 5 = 15", "9 + 1 - 3 = 3"]'::jsonb, 2, 'Given: 
 Given Sign+× 
 New Sign -÷ 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 Now, we check each options. 
 Option (a): 8 − 2 + 3 = 12 (Correct) 
 = 8 ÷ 2 × 3 
 = 4 × 3 
 = 12 
 Option (b): 6 + 3 − 2 = 9 (Correct) 
 = 6 × 3 ÷ 2 
 = 18 ÷ 2 
 = 9 
 Option (c): 4 − 2 + 5 = 15 (Incorrect) 
 = 4 ÷ 2 × 5 
 = 2 × 5 
 = 10 = 15 
 Option (d): 9 + 1 − 3 = 3 (Correct) 
 = 9 × 1 ÷ 3 
 = 9 ÷ 3 
 = 3 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Apply the same pattern used in the following group and find the correct option. 
 COUNTRY : FRXQWUB :: SCHOOL : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Apply the same pattern used in the following group and find the correct option. 
 COUNTRY : FRXQWUB :: SCHOOL : ?', '["VFIPPM", "VFKRRO", "VFJPPN", "VEKPPM"]'::jsonb, 1, 'Given: COUNTRY : FRXQWUB :: SCHOOL : ? 
 Logic: Letters are increasing + 3 place. 
 For, COUNTRY : FRXQWUB 
 C + 3 = F, O + 3 = R, U + 3 = X, N + 3 = Q, T + 3 = W, R + 3 = U, Y + 3 = B 
 Similarly, 
 For, SCHOOL : ? 
 S + 3 = V, C + 3 = F, H + 3 = K, O + 3 = R, O + 3 = R, L + 3 = O 
 So, SCHOOL : VFKRRO 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the missing term: 
 3, 7, 15, 31, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Find the missing term: 
 3, 7, 15, 31, ?', '["47", "63", "61", "64"]'::jsonb, 1, 'Given: 3, 7, 15, 31, ? 
 Logic: Numbers are multiply by 2 and + 1 place. 
 3 × 2 + 1 = 7 
 7 × 2 + 1 = 15 
 15 × 2 + 1 = 31 
 31 × 2 + 1 = 63 
 So, the missing term is 63. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'On Electrical Safety Day 2025, MoS Power and New & Renewable Energy Shri Shripad Naik unveiled:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'On Electrical Safety Day 2025, MoS Power and New & Renewable Energy Shri Shripad Naik unveiled:', '["National Fire Safety Code", "Suraksha Shakti mascot", "Smart Meter Rollout Initiative", "Grid Digitalization Platform"]'::jsonb, 1, 'The correct answer is (b) Suraksha Shakti mascot. 
 Explanation: 
 • On Electrical Safety Day 2025, Shripad Naik, Minister of State for Power and New & Renewable Energy, unveiled the “Suraksha Shakti”
 mascot. 
 • The mascot aims to promote electrical safety awareness, safe handling of electrical appliances, and accident prevention.
 • It is part of the government’s broader effort to strengthen public outreach and behavioral change in electrical safety.
 Information Booster : 
 • Electrical Safety Day focuses on preventing electrical accidents at workplaces and homes. 
 • Awareness campaigns target linemen, technicians, and consumers. 
 • Mascots are increasingly used for visual communication and mass awareness. 
 • The Power Ministry regularly issues safety advisories and guidelines. 
 Additional Knowledge : 
 • National Fire Safety Code is issued separately under fire safety regulations. 
 • Smart meters and grid digitalization are part of power sector reforms, not Electrical Safety Day launches.
 • Electrical safety is critical due to rising electrification and renewable integration.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Anglo-Indian nomination in State Assemblies was terminated by:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Anglo-Indian nomination in State Assemblies was terminated by:', '["Governor''s ongoing nomination power", "42nd Amendment", "104th Amendment", "Proportional representation election"]'::jsonb, 2, 'The correct answer is (c) 104th Amendment. 
 Explanation: 
 • The 104th Constitutional Amendment Act, 2019 ended the nomination of Anglo-Indian members to State Legislative Assemblies.
 • It retained reservation for SCs and STs, but discontinued Anglo-Indian nomination after 70 years of the Constitution.
 Information Booster : 
 • The original provision was under Article 333. 
 • The amendment came into force in January 2020. 
 • Anglo-Indian nomination to the Lok Sabha was also abolished. 
 • Reservation for SC/STs was extended for 10 more years. 
 Additional Knowledge : 
 • The Governor earlier had discretionary power to nominate Anglo-Indians if underrepresented. 
 • This change reflects evolving demographic and political considerations.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which is generally not classified as a weather parameter?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which is generally not classified as a weather parameter?', '["Temperature", "Humidity", "Soil pH", "Wind"]'::jsonb, 2, 'The correct answer is (c) Soil pH. 
 Explanation: 
 • Weather parameters describe the state of the atmosphere at a given time and place. 
 • Temperature, humidity, and wind are atmospheric variables and are core weather elements. 
 • Soil pH relates to soil chemistry and agricultural science, not atmospheric conditions. 
 Information Booster : 
 • Major weather parameters include temperature, atmospheric pressure, humidity, wind speed/direction, and precipitation.
 • Weather is studied by meteorology, while soil properties fall under pedology/agricultural science. 
 • Weather conditions can change hourly or daily, unlike soil pH which changes slowly. 
 • Instruments: thermometer (temperature), hygrometer (humidity), anemometer (wind). 
 Additional Knowledge : 
 • Soil pH influences crop productivity and nutrient availability, not weather forecasting. 
 • Climate studies consider long-term averages of weather parameters, still excluding soil chemistry. 
 • Soil pH becomes relevant in agro-climatic studies, but not as a direct weather parameter.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which pair correctly pairs a temple roof type with its structural feature?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which pair correctly pairs a temple roof type with its structural feature?', '["Latina \u2013 rectangular, wagon-like", "Phamsana \u2013 flat slabs sloping upward to a ridge", "Valabhi \u2013 steeply curving inward", "Latina \u2013 wide with tiered steps"]'::jsonb, 1, 'The correct answer is (b) Phamsana – flat slabs sloping upward to a ridge. 
 Explanation: 
 • Phamsana type temples have roofs made of flat slabs arranged in horizontal layers, sloping upwards to meet at a ridge.
 • This style is commonly found in Nagari temple architecture. 
 Information Booster : 
 • Latina (Rekha-Prasada) has a curvilinear shikhara, not rectangular. 
 • Valabhi roofs are wagon-vaulted (barrel-shaped). 
 • Phamsana temples are usually smaller subsidiary shrines. 
 Additional Knowledge : 
 • Temple roof styles are part of Indian architectural classification in NCERT Class 11 (Fine Arts/History).
 • Nagara style dominates North India.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Strict regulation of cricket ball weight and size in international games ensures:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Strict regulation of cricket ball weight and size in international games ensures:', '["Advantage to bowlers with heavier balls, batsmen with lighter ones", "Consistent bounce, swing, and equity on uniform pitches", "Cost savings as per ICC rules", "Applies solely to red balls"]'::jsonb, 1, 'The correct answer is (b) Consistent bounce, swing, and equity on uniform pitches. 
 Explanation: 
 • Standardization of cricket ball weight and circumference ensures fair play. 
 • It allows consistent bounce, swing, and seam movement across matches. 
 Information Booster : 
 • ICC specifies ball weight between 155.9–163 g. 
 • Circumference ranges between 22.4–22.9 cm. 
 • Applies to red, white, and pink balls. 
 Additional Knowledge : 
 • Uniform equipment standards are essential in international sports governance. 
 • Variations could unfairly favor bowlers or batters.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Bharatiya Nagarik Suraksha Sanhita (BNSS) introduces:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Bharatiya Nagarik Suraksha Sanhita (BNSS) introduces:', '["Full replacement of IPC provisions", "Video recording of confessions", "Assumption of guilt", "Elimination of bail provisions"]'::jsonb, 1, 'The correct answer is (b) Video recording of confessions. 
 Explanation: 
 • The BNSS, 2023 mandates audio-video recording of confessions and statements to enhance transparency and accountability.
 • This reform aims to reduce coercion, custodial abuse, and evidentiary disputes. 
 Information Booster : 
 • BNSS replaces the CrPC, 1973. 
 • Encourages technology-driven criminal procedure. 
 • Strengthens safeguards under Article 20(3) (protection against self-incrimination). 
 • Part of the broader overhaul alongside BNS and BNSS reforms. 
 Additional Knowledge : 
 • IPC provisions are replaced by Bharatiya Nyaya Sanhita (BNS), not BNSS. 
 • Bail provisions continue, with clearer timelines and safeguards.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Order these classical dance forms by their earliest documented mentions (earliest first): 
 1. Bharatanatyam 
 2. Kathak 
 3. Mohiniyattam 
 4. Manipuri') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Order these classical dance forms by their earliest documented mentions (earliest first): 
 1. Bharatanatyam 
 2. Kathak 
 3. Mohiniyattam 
 4. Manipuri', '["1\u20133\u20132\u20134", "1\u20132\u20134\u20133", "1\u20133\u20134\u20132", "1\u20134\u20133\u20132"]'::jsonb, 1, 'The correct answer is (b) 1–2–4–3. 
 Explanation: 
 • Bharatanatyam has the earliest documented roots in the Natya Shastra (c. 200 BCE–200 CE). 
 • Kathak evolved from ancient storytelling traditions and temple rituals, gaining prominence during the Bhakti movement.
 • Manipuri dance finds references in medieval texts and Vaishnavite traditions of Manipur. 
 • Mohiniyattam developed later in Kerala, with clear documentation from the 16th–17th centuries. 
 Information Booster : 
 • Bharatanatyam originated in Tamil Nadu and is linked with the Devadasi tradition. 
 • Kathak flourished under Mughal patronage, incorporating Persian influences. 
 • Manipuri dance is closely associated with Vaishnavism and Ras Lila themes. 
 • Mohiniyattam emphasizes lasya (graceful movements) and feminine expression. 
 Additional Knowledge : 
 • All four are among the eight classical dance forms recognized by the Sangeet Natak Akademi. 
 • The Natya Shastra by Bharata Muni is the foundational text for Indian performing arts. 
 • Revival and codification of these dances largely occurred during the 20th century through cultural reform movements.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Tutsa tribe of Arunachal Pradesh observes the PongCtoup Fyersigtihvta ©l m 2a0i2n6ly A todd ina2vo47ke blessings from which god prior to millet sowing?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The Tutsa tribe of Arunachal Pradesh observes the PongCtoup Fyersigtihvta ©l m 2a0i2n6ly A todd ina2vo47ke blessings from which god prior to millet sowing?', '["Donyi-Polo", "Rangkhothak", "Rangfraa", "Nyegi-Nyapa"]'::jsonb, 1, 'The correct answer is (b) Rangkhothak 
 Explanation: 
 . Pongtu Festival is celebrated by the Tutsa tribe before the sowing of millet 
 . The festival is observed to seek blessings from the supreme deity Rangkhothak 
 . Prayers are offered for a good harvest and protection from pests and natural calamities 
 . It marks the beginning of the agricultural cycle 
 . It is also regarded as the traditional New Year of the Tutsa community 
 Information Booster: 
 . Pongtu Festival is celebrated annually in April 
 . The festival coincides with the pre-monsoon season and early millet growth in jhoom fields 
 Additional Knowledge: 
 Donyi-Polo (Option a) 
 . A widely worshipped sun–moon deity among several tribes of Arunachal Pradesh 
 . Not specifically associated with Pongtu Festival 
 Rangfraa (Option c) 
 . A supreme deity worshipped mainly by the Tangsa and related tribes 
 . Not the presiding deity of Pongtu Festival 
 Nyegi-Nyapa (Option d) 
 . A deity associated with the Nyishi tribe 
 . Not connected with Tutsa agricultural rituals', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What characterizes the book ‘Hot Stage’?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What characterizes the book ‘Hot Stage’?', '["Anthology of contemporary Indian plays addressing societal concerns", "Chronicle of the independence movement", "Mythological fiction", "Narrative of Himalayan journeys"]'::jsonb, 0, 'The correct answer is (a) Anthology of contemporary Indian plays addressing societal concerns. 
 Explanation: 
 • Hot Stage is an anthology of modern Indian plays. 
 • The plays focus on contemporary social issues, personal conflicts, and changing cultural values. 
 • The work reflects the evolution of Indian English theatre in the post-independence period. 
 Information Booster : 
 • Hot Stage includes plays by leading contemporary Indian dramatists. 
 • Themes often include gender, identity, family, and social norms. 
 • Such anthologies are important for understanding modern Indian theatre trends. 
 • Frequently referenced in literature and culture-based competitive exams. 
 Additional Knowledge : 
 • Option (b) relates to historical or political non-fiction, not drama. 
 • Option (c) refers to mythological narratives, which Hot Stage is not. 
 • Option (d) describes travel literature, unrelated to theatrical works.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): Iron and steel qualifies as a heavy industry. 
 Reason (R): It uses lightweight inputs such as cotton and rubber.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Assertion (A): Iron and steel qualifies as a heavy industry. 
 Reason (R): It uses lightweight inputs such as cotton and rubber.', '["Both true, R explains A", "Both true, R does not explain A", "A true, R false", "A false, R true"]'::jsonb, 2, 'The correct answer is (c) A true, R false. 
 Explanation: 
 • Iron and steel is classified as a heavy industry due to the use of bulky raw materials, high capital investment, and large-scale production.
 • The reason is incorrect because iron and steel depend on heavy inputs like iron ore, coal, and limestone, not cotton or rubber.
 Information Booster : 
 • Heavy industries are usually energy-intensive and location-oriented. 
 • Iron and steel plants are often located near raw material sources. 
 • India is among the top steel producers globally. 
 • Heavy industries form the base for industrial development. 
 Additional Knowledge : 
 • Cotton-based industries belong to light industries.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Regarding the 61st National Chess Championship: 
 1. GM Karthik Venkataraman triumphed in Gurgaon, earning ₹6 lakh. 
 2. IM Neelash Saha took silver but was edged out in a tiebreak against Ganguly.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Regarding the 61st National Chess Championship: 
 1. GM Karthik Venkataraman triumphed in Gurgaon, earning ₹6 lakh. 
 2. IM Neelash Saha took silver but was edged out in a tiebreak against Ganguly.', '["Only 1", "Only 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 2, 'The correct answer is (c) Both 1 and 2. 
 Explanation: 
 • Karthik Venkataraman won the 61st National Chess Championship held in Gurgaon, securing the winner’s prize of ₹6 lakh.
 • Neelash Saha finished second and lost the title on tiebreak, finishing behind Karthik Venkataraman (ahead of Ganguly on points before
 tiebreak considerations). 
 • Hence, both statements are correct. 
 Information Booster : 
 • The National Chess Championship is organized by All India Chess Federation (AICF). 
 • The tournament follows a Swiss-system format. 
 • Winning the national title strengthens chances for international representation. 
 • Tiebreaks are commonly decided using Sonneborn–Berger or Buchholz systems. 
 Additional Knowledge : 
 • Gurgaon has emerged as a frequent host for national-level chess events due to strong infrastructure.
 • Indian chess has seen rapid growth with multiple Grandmasters and International Masters emerging annually.
 • National championships often serve as selection grounds for continental and global events.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): PSLV is ISRO''s reliable mainstay launch vehicle. 
 Reason (R): PSLV''s flexibility allows multi-payload launches to multiple orbits with excellent reliability.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Assertion (A): PSLV is ISRO''s reliable mainstay launch vehicle. 
 Reason (R): PSLV''s flexibility allows multi-payload launches to multiple orbits with excellent reliability.', '["Both true, R explains A", "Both true, R does not explain A", "A true, R false", "A false, R true"]'::jsonb, 0, 'The correct answer is (a) Both true, R explains A. 
 Explanation: 
 • The PSLV (Polar Satellite Launch Vehicle) of ISRO is regarded as its most reliable workhorse. 
 • PSLV’s multi-orbit, multi-satellite capability and consistently high success rate explain why it is ISRO’s mainstay.
 • Its versatility across LEO, SSO, and interplanetary missions underpins this reliability. 
 Information Booster : 
 • PSLV first flew successfully in 1994 and has completed numerous consecutive successes. 
 • It enabled landmark missions like Chandrayaan-1 and Mars Orbiter Mission. 
 • Known globally for rideshare missions carrying multiple international satellites. 
 • Uses a four-stage configuration with alternating solid and liquid propulsion. 
 Additional Knowledge : 
 • GSLV/LVM3 are designed for heavier payloads, not as frequently flown as PSLV. 
 • Reliability and flexibility together define a mainstay launch vehicle.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'IMD World Competitiveness Ranking 2025 shows Switzerland topping which dimension in both 2024 and 2025?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'IMD World Competitiveness Ranking 2025 shows Switzerland topping which dimension in both 2024 and 2025?', '["Business Efficiency", "Infrastructure", "Economic Performance", "Employment"]'::jsonb, 1, 'The correct answer is (b) Infrastructure. 
 Explanation: 
 • In the IMD World Competitiveness Rankings, Switzerland has consistently ranked first in the Infrastructure dimension.
 • Infrastructure includes basic infrastructure, technological infrastructure, scientific infrastructure, health, and education.
 • Switzerland’s strong public services, advanced research ecosystem, and transport efficiency explain its continued top position.
 Information Booster : 
 • IMD rankings assess countries on Economic Performance, Government Efficiency, Business Efficiency, and Infrastructure.
 • Switzerland is globally known for high-quality transport, healthcare, and digital infrastructure. 
 • The rankings are released annually by the IMD World Competitiveness Center, Switzerland. 
 • India’s infrastructure ranking has shown gradual improvement in recent years. 
 Additional Knowledge : 
 • Business Efficiency measures productivity and labor markets, where Switzerland ranks high but not always first.
 • Economic Performance fluctuates based on global growth trends. 
 • Employment is a sub-indicator, not a primary IMD dimension.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Kalbelia dance symbolizes the sinuous motion of ______.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Kalbelia dance symbolizes the sinuous motion of ______.', '["Camels", "Snakes", "Birds", "Horses"]'::jsonb, 1, 'The correct answer is (b) Snakes. 
 Explanation: 
 • Kalbelia, a classical folk dance of Rajasthan, mimics the graceful, serpentine movements of snakes.
 • It is traditionally performed by the Kalbelia community, historically associated with snake handling.
 Information Booster : 
 • Recognized by UNESCO as Intangible Cultural Heritage (2010). 
 • Dancers wear black swirling skirts symbolizing serpents. 
 • Accompanied by instruments like been, dholak, and khanjari. 
 • Lyrics often draw from Rajasthani folklore. 
 Additional Knowledge : 
 • The dance reflects a transition from nomadic traditions to cultural performance. 
 • Preservation efforts focus on folk art sustainability and livelihoods.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'On MISHTI Scheme: 
 1. Targets mangrove afforestation via scientific techniques. 
 2. Introduced in Budget 2023–24. 
 3. Permits commercial mangrove leasing.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'On MISHTI Scheme: 
 1. Targets mangrove afforestation via scientific techniques. 
 2. Introduced in Budget 2023–24. 
 3. Permits commercial mangrove leasing.', '["1 and 2 only", "2 and 3 only", "1 and 3 only", "All 1, 2, and 3"]'::jsonb, 0, 'The correct answer is (a) 1 and 2 only. 
 Explanation: 
 • MISHTI (Mangrove Initiative for Shoreline Habitats & Tangible Incomes) focuses on scientific mangrove plantation and restoration.
 • It was announced in the Union Budget 2023–24. 
 • The scheme does not permit commercial leasing of mangroves; conservation remains the priority. 
 Information Booster : 
 • MISHTI supports coastal livelihoods and climate resilience. 
 • It aligns with India’s Nationally Determined Contributions (NDCs). 
 • Mangroves act as natural carbon sinks (blue carbon). 
 • Implemented through state governments and local bodies. 
 Additional Knowledge : 
 • Commercial exploitation of mangroves is restricted under environmental laws. 
 • MISHTI complements other initiatives like CAMPA and coastal regulation frameworks.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who claimed India’s inaugural Paralympic archery gold at Paris 2024?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Who claimed India’s inaugural Paralympic archery gold at Paris 2024?', '["Sheetal Devi", "Harvinder Singh", "Rakesh Kumar", "Preethi Pal"]'::jsonb, 1, 'The correct answer is (b) Harvinder Singh. 
 Explanation: 
 • Harvinder Singh won India’s first-ever Paralympic gold medal in archery at the Paris Paralympics 2024.
 • He achieved the feat in the men’s individual recurve event, marking a historic milestone for India in para-archery.
 • This victory made archery India’s first gold-medal-winning sport at the Paralympics. 
 Information Booster : 
 • Harvinder Singh also won a bronze medal at Tokyo Paralympics 2020, India’s first Paralympic medal in archery.
 • He hails from Haryana and overcame a physical disability caused by childhood illness. 
 • India made its Paralympic archery debut in 2012 (London). 
 • Paris 2024 marked a significant improvement in India’s Paralympic medal performance. 
 Additional Knowledge : 
 • Sheetal Devi is a para-archer known for competing without arms, but she did not win gold at Paris 2024.
 • Rakesh Kumar is a prominent para-archer, medalist at world events, but not the gold winner here. 
 • Preethi Pal is a para-athlete (track events), not associated with archery.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): Chotanagpur Plateau forms the eastern continuation of Central Highlands. 
 Reason (R): It is chiefly drained by Chambal and Betwa rivers.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Assertion (A): Chotanagpur Plateau forms the eastern continuation of Central Highlands. 
 Reason (R): It is chiefly drained by Chambal and Betwa rivers.', '["Both A and R true, R explains A", "Both true, R does not explain A", "A true, R false", "A false, R true"]'::jsonb, 2, 'The correct answer is (c) A true, R false. 
 Explanation: 
 • The Chotanagpur Plateau is indeed the eastern extension of the Central Highlands of Peninsular India.
 • However, it is mainly drained by rivers like the Damodar, Subarnarekha, and Brahmani, not Chambal and Betwa.
 • Hence, the assertion is correct, but the reason is incorrect. 
 Information Booster : 
 • Chotanagpur Plateau spans Jharkhand, Odisha, Chhattisgarh, and West Bengal. 
 • It is rich in minerals like coal, iron ore, and bauxite. 
 • Chambal and Betwa drain the Malwa and Bundelkhand regions. 
 • The plateau has undulating terrain with river valleys. 
 Additional Knowledge : 
 • Central Highlands include Malwa Plateau, Bundelkhand, and Baghelkhand. 
 • Drainage pattern helps identify physiographic divisions in Indian geography.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The BRICS Foreign Ministers'' Meeting on 4 June 2018 took place in which city?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The BRICS Foreign Ministers'' Meeting on 4 June 2018 took place in which city?', '["Pretoria, South Africa", "Bras\u00edlia, Brazil", "Beijing, China", "New Delhi, India"]'::jsonb, 3, 'The correct answer is (d) New Delhi, India. 
 Explanation: 
 • The BRICS Foreign Ministers’ Meeting on 4 June 2018 was hosted by New Delhi. 
 • India held the BRICS Chairship in 2018, and New Delhi hosted several preparatory and ministerial meetings ahead of the BRICS Summit.
 • The meeting focused on global governance reforms, multilateralism, and regional security issues. 
 Information Booster : 
 • BRICS comprises Brazil, Russia, India, China, and South Africa. 
 • India assumed the BRICS chair on 1 January 2018. 
 • The 10th BRICS Summit (2018) was later held in Johannesburg, South Africa. 
 • BRICS Foreign Ministers’ Meetings help coordinate positions before the annual summit. 
 Additional Knowledge : 
 • Pretoria and Brasília hosted BRICS meetings during their respective chairships. 
 • Beijing hosted major BRICS events when China held the chair. 
 • Hosting rights rotate annually among BRICS member countries.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Abrogation of Article 370''s special status for Jammu and Kashmir occurred via:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Abrogation of Article 370''s special status for Jammu and Kashmir occurred via:', '["Presidential Order under Article 370(3)", "Parliamentary amendment under Article 368", "Presidential Ordinance", "Article 356 Order"]'::jsonb, 0, 'The correct answer is (a) Presidential Order under Article 370(3). 
 Explanation: 
 • The special status of Jammu and Kashmir under Article 370 was effectively removed through a Presidential Order issued under Article
 370(3). 
 • This was done with the concurrence of Parliament, as the state was under President’s Rule at the time.
 • The action led to the reorganization of the state into two Union Territories. 
 Information Booster : 
 • Article 370 was a temporary provision in the Constitution. 
 • The abrogation took place in August 2019. 
 • Parliament also passed the Jammu and Kashmir Reorganisation Act, 2019. 
 • Fundamental Rights and Central laws became fully applicable thereafter. 
 Additional Knowledge : 
 • Article 368 is used for constitutional amendments, but Article 370 followed a special procedure. 
 • Article 356 deals with President’s Rule, not abrogation of special status.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which program enables postmen to deliver financial services?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which program enables postmen to deliver financial services?', '["NSAP", "IPPB", "PMJAY", "PRAGATI"]'::jsonb, 1, 'The correct answer is (b) IPPB. 
 Explanation: 
 • India Post Payments Bank (IPPB) empowers postmen and Gramin Dak Sevaks to provide banking services at the doorstep.
 • Services include savings accounts, money transfers, bill payments, and DBT facilitation. 
 Information Booster : 
 • Launched in 2018 under the Department of Posts. 
 • Operates on a paperless, cashless, and biometric-enabled model. 
 • Leverages India Post’s vast last-mile network. 
 • Supports financial inclusion in rural and remote areas. 
 Additional Knowledge : 
 • NSAP is a social assistance program. 
 • PMJAY is a health insurance scheme. 
 • PRAGATI is a governance review platform.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In Teen Taal from Hindustani music, the Khali beat falls on the ______ matra.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In Teen Taal from Hindustani music, the Khali beat falls on the ______ matra.', '["1", "5", "9", "13"]'::jsonb, 2, 'The correct answer is (c) 9. 
 Explanation: 
 • Teen Taal consists of 16 matras (beats) divided into four vibhags of 4 beats each. 
 • The Khali (empty beat) occurs on the 9th matra. 
 Information Booster : 
 • Teen Taal vibhag structure: 4 + 4 + 4 + 4. 
 • Sam (most stressed beat) is on 1st matra. 
 • Khali indicates absence of clapping, shown by a wave. 
 Additional Knowledge : 
 • Teen Taal is the most commonly used taal in Hindustani music. 
 • Taal concepts are covered in Class 10–12 Indian Music (NCERT).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Approval by both Houses of Parliament for a National Emergency Proclamation is needed within:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Approval by both Houses of Parliament for a National Emergency Proclamation is needed within:', '["1 month", "3 months", "6 months", "9 months"]'::jsonb, 0, 'The correct answer is (a) 1 month. 
 Explanation: 
 • Under Article 352 of the Indian Constitution, a National Emergency Proclamation must be approved by both Houses of Parliament
 within one month. 
 • Approval requires a special majority in each House. 
 • Without parliamentary approval, the proclamation ceases to operate. 
 Information Booster : 
 • Once approved, National Emergency remains in force for six months at a time. 
 • It can be extended indefinitely with parliamentary approval every six months. 
 • Grounds include war, external aggression, or armed rebellion. 
 • The President issues the proclamation on Cabinet advice. 
 Additional Knowledge : 
 • The 44th Constitutional Amendment Act, 1978 strengthened safeguards against misuse. 
 • Parliamentary control ensures democratic oversight. 
 • Emergency provisions are covered in Part XVIII of the Constitution.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The 2025 ‘Mangrove Cell’ program is associated primarily with which state?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The 2025 ‘Mangrove Cell’ program is associated primarily with which state?', '["Odisha", "Andhra Pradesh", "Maharashtra", "West Bengal"]'::jsonb, 2, 'The correct answer is (c) Maharashtra. 
 Explanation: 
 • The Mangrove Cell is a dedicated institutional mechanism of Maharashtra for conservation, protection, and restoration of mangroves.
 • It functions under the state’s Environment and Climate Change Department. 
 • In 2025, the program gained prominence for strengthening coastal ecosystem resilience. 
 Information Booster : 
 • Maharashtra has one of the largest mangrove covers in India. 
 • Mangroves protect coastlines from erosion, cyclones, and storm surges. 
 • The Mangrove Cell works in coordination with forest and coastal regulation authorities. 
 • India’s mangrove cover has increased as per ISFR reports. 
 Additional Knowledge : 
 • West Bengal also has mangroves (Sundarbans), but the Mangrove Cell as a named institutional program is linked to Maharashtra.
 • Mangrove conservation supports blue carbon and climate adaptation goals.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Non-metallic minerals in India are best described as:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Non-metallic minerals in India are best described as:', '["Scarce for industrial applications", "Mainly gemstones with little industry role", "Abundant and essential for key sectors", "Secondary to metallic minerals in growth"]'::jsonb, 2, 'The correct answer is (c) Abundant and essential for key sectors. 
 Explanation: 
 • Non-metallic minerals such as limestone, mica, gypsum, and phosphorite are abundant in India. 
 • They are crucial for cement, fertilizer, construction, and chemical industries. 
 • These minerals form the backbone of infrastructure and manufacturing growth. 
 Information Booster : 
 • India is one of the largest producers of limestone. 
 • Mica belts are found in Jharkhand, Bihar, and Andhra Pradesh. 
 • Gypsum is essential for cement and soil conditioning. 
 • Non-metallic minerals are vital for industrialization. 
 Additional Knowledge : 
 • Metallic minerals provide raw material, but non-metallic minerals support processing and infrastructure.
 • Industrial growth depends on both metallic and non-metallic resources.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The initial module of Bharatiya Antariksh Station (BAS) is slated for launch in:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The initial module of Bharatiya Antariksh Station (BAS) is slated for launch in:', '["2028", "2030", "2035", "2040"]'::jsonb, 0, 'The correct answer is (a) 2028. 
 Explanation: 
 • ISRO has planned the launch of the first module of the Bharatiya Antariksh Station (BAS) by 2028. 
 • BAS will be India’s indigenous space station, supporting long-duration human spaceflight. 
 • The station will be assembled in multiple phases in low Earth orbit. 
 Information Booster : 
 • BAS is expected to operate at an altitude of about 400 km. 
 • It will support microgravity experiments and astronaut training. 
 • The project builds upon experience from the Gaganyaan mission. 
 • India aims to sustain human presence in space for scientific research. 
 Additional Knowledge : 
 • China already operates the Tiangong Space Station. 
 • The ISS is a multinational collaboration, unlike BAS which is indigenous. 
 • Space stations enhance strategic and technological capabilities.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A shopkeeper sells rice at a discount of 6% on the marked price but uses a weight that is 25% less than the actual weight. Find his overall profit
 percentage.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A shopkeeper sells rice at a discount of 6% on the marked price but uses a weight that is 25% less than the actual weight. Find his overall profit
 percentage.', '["20.5%", "22.5%", "25.3%", "26.5%"]'::jsonb, 2, 'Given: 
 Discount = 6% 
 Weight used = 25% less 
 Formula Used: 
 Profit 
 Profit % = ×100 
 Cost Price 
 Solution: 
 Let marked price of 1 kg rice = 100 
 Selling price after discount = 100−6 = 94 
 Actual weight given = 75% = 0.75 
 Cost price of 0.75 kg = 75 
 Profit = 94−75 = 19 
 19 
 Profit % = ×100 
 75 
 = 25.33% 
 Final Answer 
 251% 
 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The profit made on an article sold for ₹2400 is equal to the loss incurred when it is sold for ₹2000. What will be the profit or loss percentage if the
 article is sold for ₹2200?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The profit made on an article sold for ₹2400 is equal to the loss incurred when it is sold for ₹2000. What will be the profit or loss percentage if the
 article is sold for ₹2200?', '["Profit of 2.5%", "Profit of 3.125%", "Loss of 3.125%", "No loss, No profit"]'::jsonb, 3, 'Given: 
 Selling price with profit = 2400 
 Selling price with loss = 2000 
 Formula Used: 
 SP +SP 
 1 2 
 Cost Price = 
 2 
 Solution: 
 2400+2000 
 CP = 
 2 
 4400 
 = 
 2 
 = 2200 
 Selling price = 2200 
 Profit or Loss = 2200−2200 = 0 
 Profit/Loss % = 0% 
 Final Answer 
 0%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A right circular cone has a radius of 9 cm and a height of 40 cm. What is its slant height?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A right circular cone has a radius of 9 cm and a height of 40 cm. What is its slant height?', '["41 cm", "42 cm", "43 cm", "45 cm"]'::jsonb, 0, 'Given: 
 r = 9cm 
 h = 40cm 
 Formula Used: 
 l = r2 +h2 
 Solution: 
 l = 92 +402 
 = 81+1600 
 = 1681 
 = 41 
 Final Answer 
 41cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 40% of P = 0.5 of Q = 1/8 of R, find P : Q : R.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 40% of P = 0.5 of Q = 1/8 of R, find P : Q : R.', '["5 : 4 : 16", "4 : 5 : 16", "2 : 5 : 8", "4 : 5 : 8"]'::jsonb, 0, 'Given: 
 1 
 40% of P = 0.5 of Q = of R 
 8 
 Formula Used: 
 2 
 40% = 
 5 
 Solution: 
 Let common value = k 
 2 
 2 
 P = k 
 5 
 5k 
 P = 
 2 
 0.5Q = k 
 1 
 Q = k 
 2 
 Q = 2k 
 1 
 R = k 
 8 
 R = 8k 
 5k 
 P : Q : R = : 2k : 8k 
 2 
 = 5 : 4 : 16 
 Final Answer 
 5 : 4 : 16 
 1 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Evaluate: 15 % of 480 km +58 % of 300 km 
 3 3') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Evaluate: 15 % of 480 km +58 % of 300 km 
 3 3', '["266.6 km", "285.5 km", "248.6 km", "320 km"]'::jsonb, 2, 'G iven: 
 1 1 
 15 % of 480 km +58 % of 300 km 
 3 3 
 Solution: 
 1 1 
 15 % of 480+58 % of 300 
 3 3 
 46 175 
 = % of 480+ % of 300 
 3 3 
 46 1 175 1 
 = × ×480+ × ×300 
 3 100 3 100 
 46×480 175×300 
 = + 
 300 300 
 22080 
 = +175 
 300 
 736 
 = +175 
 10 
 = 73.6+175 
 = 248.6 km', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sales agent earns 3% commission on laptops priced at ₹40,000 each and 8% commission on printers priced at ₹8,000 each. If in a week he sells 4
 laptops and 10 printers, what is his total commission for C5 ospuycrhig whet e©k s2?026 Adda247') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A sales agent earns 3% commission on laptops priced at ₹40,000 each and 8% commission on printers priced at ₹8,000 each. If in a week he sells 4
 laptops and 10 printers, what is his total commission for C5 ospuycrhig whet e©k s2?026 Adda247', '["\u20b952,000", "\u20b950,400", "\u20b956,000", "\u20b951,200"]'::jsonb, 2, 'Given: 
 Commission on laptops = 3% 
 Price of one laptop = 40,000 
 Laptops sold per week = 4 
 Commission on printers = 8% 
 Price of one printer = 8,000 
 Printers sold per week = 10 
 Number of weeks = 5 
 Formula Used: 
 Rate 
 Commission = ×Selling Price 
 100 
 Solution: 
 3 
 Commission on one laptop = ×40,000 = 1,200 
 100 
 Commission on 4 laptops = 4×1,200 = 4,800 
 8 
 Commission on one printer = ×8,000 = 640 
 100 
 Commission on 10 printers = 10×640 = 6,400 
 Total commission per week = 4,800+6,400 = 11,200 
 Total commission for 5 weeks = 5×11,200 
 = 56,000 
 Final Answer 
 ₹56,000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The radius of a circular plate is increased by 8%. What will be the approximate percentage increase in its area?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The radius of a circular plate is increased by 8%. What will be the approximate percentage increase in its area?', '["8%", "15%", "16.64%", "17.28%"]'::jsonb, 2, 'Given: 
 Increase in radius = 8% 
 Formula Used: 
 xy 
 Net % change = x+y + 
 100 
 Solution: 
 Area ∝ r2 
 x = 8,y = 8 
 8×8 
 Net % increase = 8+8+ 
 100 
 = 16+0.64 
 = 16.64% 
 Final Answer 
 16.64%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A rectangular prism has a base area of 36 cm². If its height is increased by 25% from the original height of 12 cm, what is the new volume?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A rectangular prism has a base area of 36 cm². If its height is increased by 25% from the original height of 12 cm, what is the new volume?', '["432 cm\u00b3", "486 cm\u00b3", "504 cm\u00b3", "540 cm\u00b3"]'::jsonb, 3, 'Given: 
 Base area = 36cm2 
 Original height = 12cm 
 Increase in height = 25% 
 Formula Used: 
 Volume = Base area×Height 
 Solution: 
 25 
 25% of 12 = ×12 = 3 
 100 
 New height = 12+3 = 15cm 
 New volume = 36×15 
 = 540 
 Final Answer 
 540cm3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A solid metal sphere of radius 6 cm is completely immersed in a vertical cylindrical vessel containing water, causing the water level to rise by 4 cm.
 What is the radius of the cylinder?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A solid metal sphere of radius 6 cm is completely immersed in a vertical cylindrical vessel containing water, causing the water level to rise by 4 cm.
 What is the radius of the cylinder?', '["4 2 cm", "5 2 cm", "6 2 cm", "8 2 cm"]'::jsonb, 2, 'Given: 
 Radius of sphere = 6cm 
 Rise in water level = 4cm 
 Radius of cylinder = r 
 Formula Used: 
 4 
 4 
 Volume of sphere = πR3 
 3 
 Volume of cylinder = πr2h 
 Solution: 
 4 
 Volume of sphere = π(6)3 
 3 
 = 288π 
 Volume of displaced water = πr2 ×4 
 288π = 4πr2 
 r2 = 72 
 r = 72 = 6 2 
 Final Answer 
 6 2cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A train covers 1.2 km in 1 minute. How far will it travel in 2 hours 15 minutes?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A train covers 1.2 km in 1 minute. How far will it travel in 2 hours 15 minutes?', '["162 km", "156 km", "171 km", "168 km"]'::jsonb, 0, 'Given: 
 Distance covered in 1 minute = 1.2km 
 Total time = 2hours 15minutes 
 Formula Used: 
 Distance = Speed×Time 
 Solution: 
 2hours 15minutes = (2×60)+15 = 135minutes 
 Distance travelled = 1.2×135 
 = 162 
 Final Answer 
 162km', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two farmers, X and Y, hire a field. X keeps 18 oxen there for 5 months and 20 goats for 3 months. Y keeps 24 goats for 7 months and 30 sheep for 6
 months. If 2 oxen eat as much as 5 goats, and 3 goats eat as much as 4 sheep, what fraction of the total rent should X pay?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two farmers, X and Y, hire a field. X keeps 18 oxen there for 5 months and 20 goats for 3 months. Y keeps 24 goats for 7 months and 30 sheep for 6
 months. If 2 oxen eat as much as 5 goats, and 3 goats eat as much as 4 sheep, what fraction of the total rent should X pay?', '["90/196", "95/196", "10/196", "111/196"]'::jsonb, 1, 'Given: 
 X : 18oxen for 5months,20goats for 3months 
 Y : 24goats for 7months,30sheep for 6months 
 2oxen = 5goats 
 3goats = 4sheep 
 Formula Used: 
 Rent ratio = Equivalent animals×Time 
 Solution: 
 5 
 1ox = goats 
 2 
 3 
 1sheep = goats 
 4 
 For X: 
 5 
 18× = 45 
 2 
 45×5 = 225 
 20×3 = 60 
 Total for X = 225+60 = 285 
 For Y: 
 24×7 = 168 
 3 
 30× = 22.5 
 4 
 22.5×6 = 135 
 Total for Y = 168+135 = 303 
 X : Y = 285 : 303 = 95 : 101 
 Total parts = 95+101 = 196 
 Final Answer 
 95 
 196', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Three batches of students have average ages 17, 19, and 23 years respectively. If their numbers are in the ratio 3 : 4 : 6, what is the overall average
 age of all the students?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Three batches of students have average ages 17, 19, and 23 years respectively. If their numbers are in the ratio 3 : 4 : 6, what is the overall average
 age of all the students?', '["19.41", "20.38", "21.20", "18.9"]'::jsonb, 1, 'Given: 
 Average ages = 17,19,23 
 Ratio of students = 3 : 4 : 6 
 Formula Used: 
 ∑(Average×Number) 
 Overall average = 
 ∑Number 
 Solution: 
 Total ratio = 3+4+6 = 13 
 Weighted sum = (17×3)+(19×4)+(23×6) 
 = 51+76+138 
 = 265 
 265 
 Overall average = 
 13 
 = 20.38 
 Final Answer 
 20.38years', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The average of 13 numbers is 75. If the average of the first six numbers is 69 and the average of the last six numbers is 80, what is the 7th
 number?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The average of 13 numbers is 75. If the average of the first six numbers is 69 and the average of the last six numbers is 80, what is the 7th
 number?', '["81", "82", "83", "84"]'::jsonb, 0, 'Given: 
 Average of 13 numbers = 75 
 Average of first 6 numbers = 69 
 Average of last 6 numbers = 80 
 Formula Used: 
 Total sum = Average×Number 
 Solution: 
 Total sum of 13 numbers = 13×75 = 975 
 Sum of first 6 numbers = 6×69 = 414 
 Sum of last 6 numbers = 6×80 = 480 
 Sum of first 6 and last 6 numbers = 414+480 = 894 
 7th number = 975−894 
 = 81 
 Final Answer 
 81', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the average of all integers between 200 and 350 that are exactly divisible by 11?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the average of all integers between 200 and 350 that are exactly divisible by 11?', '["275", "272", "286", "292"]'::jsonb, 0, 'Given: 
 Integers between 200 and 350 
 Divisible by 11 
 Formula Used: 
 First term+Last term 
 Average = 
 2 
 Solution: 
 First divisible number = 11×19 = 209 
 Last divisible number = 11×31 = 341 
 209+341 
 Average = 
 2 
 550 
 = 
 2 
 = 275 
 Final Answer 
 275', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'How many kilograms of wheat costing ₹52 per kg must be mixed with 30 kg of wheat costing ₹40 per kg so that a 20% gain may be obtained by
 selling the mixture at ₹54 per kg?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'How many kilograms of wheat costing ₹52 per kg must be mixed with 30 kg of wheat costing ₹40 per kg so that a 20% gain may be obtained by
 selling the mixture at ₹54 per kg?', '["18.2 kg", "21.4 kg", "24 kg", "28.5 kg"]'::jsonb, 1, 'Given: 
 Cost of wheat (type 1) = 52₹/kg 
 Cost of wheat (type 2) = 40₹/kg 
 Quantity at 40₹/kg = 30kg 
 Selling price of mixture = 54₹/kg 
 Gain = 20% 
 Formula Used: 
 Selling Price 
 Cost Price = 
 1+ Gain 
 100 
 Solution: 
 54 
 CP = = 45 
 1.2 
 Let quantity of wheat at 52₹/kg = x 
 52x+40×30 
 = 45 
 x+30 
 52x+1200 = 45x+1350 
 7x = 150 
 150 
 x = = 21.4 
 7 
 Final Answer 
 21.4kg 
 Exam Hall Method:', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A gardener has 80 m of fencing wire. He can use this wire to enclose either a circular lawn or a square lawn. If he uses the entire wire in each case,
 what is the approximate ratio of the area of the circular lawn to the area of the square lawn?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A gardener has 80 m of fencing wire. He can use this wire to enclose either a circular lawn or a square lawn. If he uses the entire wire in each case,
 what is the approximate ratio of the area of the circular lawn to the area of the square lawn?', '["1 : 1", "1.21 : 1", "1.27 : 1", "1.57 : 1"]'::jsonb, 2, 'Given: 
 Total fencing wire = 80m 
 Formula Used: 
 Circumference of circle = 2πr 
 Area of circle = πr2 
 Perimeter of square = 4a 
 Area of square = a2 
 Solution: 
 2πr = 80 
 40 
 r = 
 π 
 2 
 40 
 Area of circular lawn = π 
 ( π ) 
 1600 
 = 
 π 
 4a = 80 
 a = 20 
 Area of square lawn = 202 = 400 
 1600 
 Ratio of areas = : 400 
 π 
 4 
 = : 1 
 π 
 Using π = 3.14 
 = 1.27 : 1 
 Final Answer 
 1.27 : 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '1 1 10 
 Simplify: + − 
 (5+ 3 ) (5− 3 ) (25−3 )') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', '1 1 10 
 Simplify: + − 
 (5+ 3 ) (5− 3 ) (25−3 )', '["0", "1", "2", "\u221a3"]'::jsonb, 0, 'Given: 
 1 1 10 
 + − 
 (5+ 3 ) (5− 3 ) (25−3 ) 
 Solution: 
 1 1 10 
 + − 
 (5+ 3 ) (5− 3 ) (25−3 ) 
 (5− 3)+(5+ 3) 10 
 = − 
 (5+ 3)(5− 3) 22 
 10 10 
 = − 
 25−3 22 
 10 10 
 = − 
 22 22 
 = 0', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A family spends on groceries, rent, and other expenses in the ratio 3 : 5 : 2. Next year, groceries are expected to rise by 8%, rent by 4%, and other
 expenses to fall by 10%. What will be the overall percentage change in total expenditure?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A family spends on groceries, rent, and other expenses in the ratio 3 : 5 : 2. Next year, groceries are expected to rise by 8%, rent by 4%, and other
 expenses to fall by 10%. What will be the overall percentage change in total expenditure?', '["1% decrease", "2.4% increase", "1.2% increase", "0.8% decrease"]'::jsonb, 1, 'Given: 
 Expenditure ratio (groceries : rent : others) = 3 : 5 : 2 
 Increase in groceries = 8% 
 Increase in rent = 4% 
 Decrease in other expenses = 10% 
 Formula Used: 
 ∑(Ratio×% change) 
 Overall % change = 
 ∑Ratios 
 Solution: 
 Total ratio = 3+5+2 = 10 
 Weighted change = (3×8)+(5×4)+(2×−10) 
 = 24+20−20 
 = 24 
 24 
 Overall percentage change = 
 10 
 = 2.4% 
 Final Answer 
 2.4%increase', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'C and D invested ₹1,40,000 and ₹1,80,000, respectively. C remained for 9 months and D for 8 months. If C''s share in the profit is ₹18,900, what is
 the total profit?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'C and D invested ₹1,40,000 and ₹1,80,000, respectively. C remained for 9 months and D for 8 months. If C''s share in the profit is ₹18,900, what is
 the total profit?', '["\u20b940,500", "\u20b936,000", "\u20b934,200", "\u20b938,400"]'::jsonb, 0, 'Given: 
 Investment of C = 1,40,000 for 9 months 
 Investment of D = 1,80,000 for 8 months 
 C’s share of profit = 18,900 
 Formula Used: 
 Profit ratio = Capital×Time 
 Solution: 
 C’s capital-time = 1,40,000×9 = 12,60,000 
 D’s capital-time = 1,80,000×8 = 14,40,000 
 C : D = 12,60,000 : 14,40,000 = 7 : 8 
 Total parts = 7+8 = 15 
 18,900 
 Value of 1 part = = 2,700 
 7 
 Total profit = 15×2,700 
 = 40,500 
 Final Answer 
 ₹40,500', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A television set is sold for ₹Q and the shopkeeper earns a profit of 25%. During a clearance sale, he marks the same set at 1.4Q and allows a
 discount of 15% on the marked price. What is his profit percentage during the sale?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A television set is sold for ₹Q and the shopkeeper earns a profit of 25%. During a clearance sale, he marks the same set at 1.4Q and allows a
 discount of 15% on the marked price. What is his profit percentage during the sale?', '["45.75%", "40%", "48.75%", "50%"]'::jsonb, 2, 'Given: 
 Original selling price = Q 
 Original profit = 25% 
 Marked price during sale = 1.4Q 
 Discount = 15% 
 Formula Used: 
 Selling Price 
 Cost Price = 
 1+ Profit 
 100 
 Profit 
 Profit % = ×100 
 Cost Price 
 Solution: 
 Q 
 CP = = 0.8Q 
 1.25 
 SP = 1.4Q×0.85 
 = 1.19Q 
 Profit = 1.19Q−0.8Q 
 = 0.39Q 
 0.39Q 
 Profit % = ×100 
 0.8Q 
 = 48.75% 
 Final Answer 
 48.75%profit', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A trader marks his goods 30% above the cost price and then allows a discount of 12%. What is his profit percentage?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A trader marks his goods 30% above the cost price and then allows a discount of 12%. What is his profit percentage?', '["14.4%", "15.6%", "16.5%", "18.0%"]'::jsonb, 0, 'Given: 
 Marked price = 30% above cost price 
 Discount = 12% 
 Formula Used: 
 SP−CP 
 Profit % = ×100 
 CP 
 Solution: 
 Let cost price = 100 
 Marked price = 100+30 = 130 
 Selling price = 130−12% of 130 
 = 130−15.6 
 = 114.4 
 Profit = 114.4−100 = 14.4 
 Profit % = 14.4% 
 Final Answer 
 14.4%profit', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A shopkeeper marks his products 50% above the cost price and allows a discount of 20% on the marked price. He also gives an additional cash
 discount of ₹120 and still makes a profit of 16% on cost. What is the cost price of the product?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A shopkeeper marks his products 50% above the cost price and allows a discount of 20% on the marked price. He also gives an additional cash
 discount of ₹120 and still makes a profit of 16% on cost. What is the cost price of the product?', '["\u20b91,800", "\u20b93,000", "\u20b92,200", "\u20b92,400"]'::jsonb, 1, 'Given: 
 Marked Price (MP) = 50% above Cost Price (CP) 
 Discount = 20% on MP 
 Additional cash discount = ₹120 
 Final Profit = 16% on CP 
 Find Cost Price (CP) 
 Formula Used: 
 MP = CP × (1 + Markup%) 
 Selling Price (SP) = MP × (1 – Discount%) – Cash Discount 
 SP −CP 
 Profit% = ×100 
 CP 
 Solution: 
 Let Cost Price = ₹x 
 Marked Price = 1.5x 
 After 20% discount: 
 SP₁ = 1.5x × 0.8 = 1.2x 
 After additional ₹120 discount: 
 Final SP = 1.2x – 120 
 Given profit = 16% 
 So, Final SP = 1.16x 
 Therefore, 
 1.2x – 120 = 1.16x 
 0.04x = 120 
 x = 3000 
 Cost Price = ₹3000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'X lent ₹6,000 to Y for 3 years and ₹4,000 to Z for 2 years, both at the same simple interest rate. In total, he received ₹2,000 as interest from both.
 What is the rate of interest per annum(nearest integer)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'X lent ₹6,000 to Y for 3 years and ₹4,000 to Z for 2 years, both at the same simple interest rate. In total, he received ₹2,000 as interest from both.
 What is the rate of interest per annum(nearest integer)?', '["8%", "10%", "12%", "15%"]'::jsonb, 0, 'Given: 
 Loan to Y = 6000 for 3 years 
 Loan to Z = 4000 for 2 years 
 Total interest = 2000 
 Formula Used: 
 P ×R×T 
 Simple Interest = 
 100 
 Solution: 
 6000×R×3 18000R 
 SI = = 
 Y 
 100 100 
 4000×R×2 8000R 
 SI = = 
 Z 
 100 100 
 18000R+8000R 
 = 2000 
 100 
 26000R 
 = 2000 
 100 
 260R = 2000 
 100 
 R = = 7.69% 
 13 
 Final Answer 
 ≈ 8%per annum', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sector of a circle has a central angle of 150° and radius 10 cm. Another sector of the same circle has a central angle of 5π/6 radians. What is the
 ratio of the area of the first sector to that of the second?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A sector of a circle has a central angle of 150° and radius 10 cm. Another sector of the same circle has a central angle of 5π/6 radians. What is the
 ratio of the area of the first sector to that of the second?', '["3 : 4", "1 : 1", "4 : 5", "5 : 6"]'::jsonb, 1, 'Given: 
 Radius of circle = 10cm 
 Central angle of first sector = 150∘ 
 5π 
 Central angle of second sector = radians 
 6 
 Formula Used: 
 Area of sector ∝ Central angle (same radius) 
 Solution: 
 150π 5π 
 150∘ = = 
 180 6 
 5π 
 Central angle of first sector = 
 6 
 5π 
 Central angle of second sector = 
 6 
 Both sectors have equal central angles and same radius 
 Therefore, areas are equal 
 Final Answer 
 1 : 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two men, M and N, rent a pasture. M uses 12 cows for 4 months and 18 goats for 5 months, while N uses 26 goats for 7 months. If 3 cows are
 equivalent to 7 goats, what is M''s share of the rent?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two men, M and N, rent a pasture. M uses 12 cows for 4 months and 18 goats for 5 months, while N uses 26 goats for 7 months. If 3 cows are
 equivalent to 7 goats, what is M''s share of the rent?', '["101/192", "110/192", "105/192", "60/192"]'::jsonb, 0, 'Given: 
 M : 12cows for 4months,18goats for 5months 
 N : 26goats for 7months 
 3cows = 7goats 
 Formula Used: 
 Rent ratio = Equivalent animals×Time 
 Solution: 
 7 
 1cow = goats 
 3 
 For M: 
 7 
 12× = 28 
 3 
 28×4 = 112 
 18×5 = 90 
 Total for M = 112+90 = 202 
 For N: 
 26×7 = 182 
 M : N = 202 : 182 = 101 : 91 
 Total parts = 101+91 = 192 
 Final Answer 
 101 
 192', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: Polymathic') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: Polymathic', '["Intellectual", "Uninformed", "Skilled", "Saintly"]'::jsonb, 1, 'The correct option is (b). 
 Polymathic: A polymathic person has knowledge in many different subjects and is learned in several fields. It refers to wide and deep learning across
 disciplines. (Hindi meaning: बहुिवद् / बहु-ज्ञानी) 
 Example: She is polymathic, excelling in mathematics, literature, and music. 
 Uninformed: Someone who lacks knowledge or information; not educated about a topic, hence opposite to being widely learned. (Hindi meaning:
 अनिभज्ञ / अनजान) 
 Example: He remained uninformed about the new rules because he never read the notices. 
 Synonyms of Polymathic: learned, erudite, encyclopedic, well-rounded. 
 Antonyms of Polymathic: uninformed, ignorant, uneducated, illiterate. 
 Meanings of all the other given options: 
 Option A: Intellectual – A person with a highly developed mind, interested in serious study and thinking. (Hindi meaning: बौक)
 Option C: Skilled – Having ability and expertise gained through training or experience. (Hindi meaning: कु शल)
 Option D: Saintly – Extremely virtuous or holy in behavior. (Hindi meaning: संत-सदृश / पिवत्र) 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: Eulogy') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: Eulogy', '["Panegyric", "Tributary", "Castigation", "Pronunciation"]'::jsonb, 2, 'The correct option is (c). 
 Eulogy: A speech or piece of writing that praises someone highly, especially a tribute delivered after a person’s death. (Hindi meaning: श्रांजिल /
 प्रशंसात्मक भाषण) 
 Example: She delivered a heartfelt eulogy at her mentor’s funeral. 
 Castigation: Severe criticism or reprimand; strong scolding, which is the opposite of praise. (Hindi meaning: कड़ी िनंदा / फटकार)
 Example: The officer faced castigation for ignoring the safety protocol. 
 Synonyms of Eulogy: tribute, encomium, panegyric, commendation. 
 Antonyms of Eulogy: castigation, condemnation, censure, denunciation. 
 Meanings of all the other given options: 
 Option A: Panegyric – A public speech or text praising someone enthusiastically. (Hindi meaning: अत्यिधक प्रशंसा)
 Option B: Tributary – A smaller river or stream that flows into a larger one; also something contributing support. (Hindi meaning: उपनदी)
 Option D: Pronunciation – The way a word is spoken; correct articulation. (Hindi meaning: उारण)
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 It has been claimed that important data was being disclosed by employees within the firm.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 It has been claimed that important data was being disclosed by employees within the firm.', '["Someone has claimed that employees were disclosing important data within the firm.", "Important data had been disclosed by employees, it is claimed.", "Employees have allegedly been disclosing important data within the firm.", "The firm was allegedly disclosing employee\u2019s data."]'::jsonb, 0, 'The correct option is (a). 
 Given (Passive/Impersonal passive): “It has been claimed that important data was being disclosed by employees within the firm.”
 This sentence has an impersonal passive opener: It has been claimed that .... To convert it into active voice, we introduce an agent like
 someone/people/they as the subject, and keep the same tense and meaning. 
 Key structures: 
 Passive (reporting structure): It has been + past participle + that-clause. 
 Active (reporting structure): Someone/They + have + past participle (claimed) + that-clause. 
 Inside the that-clause: “was being disclosed” (past continuous passive) becomes “were disclosing” (past continuous active), and the agent
 “employees” becomes the subject. 
 Correct conversion: “Someone has claimed that employees were disclosing important data within the firm.” This preserves:
 Reporting tense: has claimed (present perfect) remains the same idea. 
 Action tense: was being disclosed → were disclosing (same time reference, only voice changes). 
 Meaning: employees are the doers of the act of disclosure. 
 Why other options are incorrect: 
 Option B: Still largely passive and also changes meaning/structure; it does not cleanly convert to active voice and sounds grammatically
 awkward. 
 Option C: Changes the form and emphasis; it drops the reporting clause “has been claimed” and changes nuance (allegedly) without a proper
 equivalent for “It has been claimed”. 
 Option D: Changes the meaning completely (now the firm is disclosing employees’ data, not employees disclosing important data).
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences in correct order to make a logical passage: 
 1. The team examined the feedback results. 
 2. The findings were applied to enhance the customer journey. 
 3. A focused promotional campaign was designed. 
 4. The information was gathered through multiple sources.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences in correct order to make a logical passage: 
 1. The team examined the feedback results. 
 2. The findings were applied to enhance the customer journey. 
 3. A focused promotional campaign was designed. 
 4. The information was gathered through multiple sources.', '["1-4-3-2", "3-1-2-4", "4-3-1-2", "4-1-3-2"]'::jsonb, 3, '• First, data must be collected before any analysis can hCapoppeyrni.g Hhte n©c e2,0 s2e6n tAedndcea 244 7(“The information was gathered through multiple sources.”)
 should come first. 
 • After collecting information, the next logical step is analysis/examination. Therefore, sentence 1 (“The team examined the feedback results.”)
 comes next. 
 • Once the team understands the feedback, they can plan an action based on it. So sentence 3 (“A focused promotional campaign was designed.”)
 follows. 
 • Finally, the outcome/impact of the analysis and action is shown: sentence 2 (“The findings were applied to enhance the customer journey.”) is the
 concluding result, so it comes last. 
 Thus, the correct order is 4 → 1 → 3 → 2, i.e., option (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The manager told the staff that due dates must be met strictly.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The manager told the staff that due dates must be met strictly.', '["\u201cDue dates must be met strictly,\u201d said the manager.", "\u201cYou should meet the due dates strictly,\u201d said the manager.", "\u201cMeet the due dates strictly,\u201d the manager said.", "\u201cDue dates are to be met,\u201d said the manager."]'::jsonb, 0, 'The correct option is (a). 
 Given Indirect Speech: “The manager told the staff that due dates must be met strictly.” 
 This is a statement reported with a that-clause. The modal must expresses obligation/necessity. To convert into direct speech, we keep the same
 obligation and report it as a quoted statement spoken by the manager. 
 Rule used (Indirect to Direct): 
 Remove the conjunction that and put the reported words inside quotation marks. 
 Keep the same modal meaning: must often remains must in direct speech to show strict obligation.
 Add an appropriate reporting tag like said the manager. 
 Correct Direct Speech: “Due dates must be met strictly,” said the manager. 
 Why other options are incorrect: 
 Option B: Changes the force from strict obligation (must) to advice/suggestion (should), which weakens the meaning.
 Option C: Converts it into an imperative command (“Meet...”), but the indirect form given is a statement with a that-clause, not a direct
 command structure. 
 Option D: Alters the original wording and weakens the stress on “strictly”; it is less accurate and incomplete in meaning.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The researcher cited a bailey in Norman defensive design.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the sentence containing the homonym of the highlighted word: 
 The researcher cited a bailey in Norman defensive design.', '["Bailey presented the findings on Norman fortifications at the seminar.", "The outer bailey encircled the motte and was guarded by watchtowers.", "The soldiers retreated into the bailey when the main gate collapsed.", "A wooden palisade was raised around the bailey for extra protection."]'::jsonb, 0, 'The correct option is (a). 
 Bailey (highlighted word in the question) is used in the passage to mean a part of a Norman castle: an enclosed courtyard within the defensive walls
 (also called the outer ward). (Hindi meaning: िकले का आँगन/परसर) 
 A homonym is a word that has the same pronunciation as another word but a different meaning (and often different origin/spelling).
 Here, bailey (castle courtyard) is pronounced the same as Bailey used as a proper noun/surname (a person’s name). The meanings are completely
 different, but the sound is the same, so it forms a homonym pair in exam context. 
 Why option (a) is correct: 
 In option (a), Bailey refers to a person (name), not the castle courtyard. 
 It is pronounced the same as bailey (courtyard), but meaning differs; hence it is a homonym usage.
 Why other options are incorrect: 
 Options B, C, D use bailey in the same meaning as the highlighted word (castle part), so they are not showing a different meaning.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 No one knows where is he staying.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 No one knows where is he staying.', '["where is he stay", "where he is staying at", "where he is staying", "where he had stayed is"]'::jsonb, 2, 'The correct option is (c). 
 Explanation: The given sentence is an embedded (indirect) question after the clause “No one knows...”. In embedded questions, we do not use
 question word order (auxiliary + subject). Instead, we use statement word order (subject + verb). 
 Incorrect: “where is he staying” (question order) 
 Correct: “where he is staying” (statement order) 
 Grammatical rule used: 
 In indirect questions after verbs like know, ask, wonder, tell, the structure is: Wh-word + subject + verb.
 Do not place the auxiliary before the subject in indirect questions. 
 Example (rule demonstration): I don’t know where she lives. (Not: where does she live.) 
 Why other options are incorrect: 
 Option A: Grammatically incorrect phrase; “stay” form is wrong and question order remains incorrect.
 Option B: Unnecessary and incorrect addition of “at”; “stay” generally does not require “at” in this structure.
 Option D: Wrong tense and incorrect structure; “is” at the end makes the clause ungrammatical. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: Blow a fuse') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: Blow a fuse', '["To slip away quietly", "To vanish suddenly", "To become suddenly angry", "To manage a situation smartly"]'::jsonb, 2, 'The correct option is (c). 
 Blow a fuse: This idiom means to suddenly lose one’s temper or become very angry, similar to an electrical fuse that breaks when overloaded. (Hindi
 idiom/meaning: गुे से भड़क उठना / आपा खो देना) 
 Example: He blew a fuse when he saw the repeated mistakes in the report. 
 Why option (c) is correct: Option (c) exactly conveys the idea of sudden anger, which is the standard usage of the idiom in everyday and exam
 contexts. 
 Why other options are incorrect: 
 Option A: “Slip away quietly” means to leave without being noticed, which is unrelated to anger.
 Option B: “Vanish suddenly” indicates disappearance, not emotional outburst. 
 Option D: “Manage a situation smartly” means handling cleverly, which is opposite of losing control.
 Other related idioms and their meanings: 
 Fly off the handle – to suddenly become angry. (Hindi: अचानक गुा करना) 
 Lose one’s temper – to become angry. (Hindi: गुा खो देना) 
 See red – to become furious. (Hindi: बहुत ोिधत होना) 
 Hit the roof – to get extremely angry. (Hindi: बहुत भड़क जाना) 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 The new rules, though seemingly driven by fiscal necessity, were actually a covert move to __ dissent under “austerity.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 The new rules, though seemingly driven by fiscal necessity, were actually a covert move to __ dissent under “austerity.”', '["quell", "impugn", "swell", "rebut"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: The sentence suggests that the rules were a hidden attempt to suppress or put down dissent. The verb that best fits this context is
 quell, which means to subdue or calm something (especially unrest, rebellion, or dissent). 
 Quell: to suppress, to put an end to, to subdue. (Hindi meaning: दबाना / शांत करना) 
 Example: The authorities tried to quell the protests before they spread further. 
 Why other options are incorrect: 
 Option B: Impugn – to question or challenge the truth or integrity of someone/something. (Hindi meaning: आरोप लगाना / सत्यता पर सवाल
 उठाना) It does not mean suppressing dissent. 
 Option C: Swell – to grow larger or increase. (Hindi meaning: बढ़ना / फू लना) This is opposite to the intended meaning.
 Option D: Rebut – to refute or contradict an argument with evidence. (Hindi meaning: खंडन करना) This means responding to dissent, not
 suppressing it. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 She demanded me to swallow the medication.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 She demanded me to swallow the medication.', '["demanded that I swallow the medication", "me swallowing the medication", "that me swallow the medication", "to swallow the medication by me"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: The verb demand does not take the structure “demand + object + to-infinitive” in standard formal English. Instead, it is correctly
 followed by a that-clause (subjunctive pattern) or “demand + noun”. Therefore, “demanded me to swallow” is incorrect.
 Correct structure: demanded that + subject + base verb (subjunctive) / or demanded that + subject + should + verb.
 Correct replacement: “She demanded that I swallow the medication.” 
 Grammatical rule used: 
 Verbs like demand, insist, recommend, suggest, propose often take a that-clause with the base form of the verb (subjunctive) in formal
 English. 
 Example (rule demonstration): The doctor insisted that he take rest. (Not: insisted him to take rest.)
 Why other options are incorrect: 
 Option B: Fragment and incorrect structure; it does not form a complete grammatical clause after “demanded”.
 Option C: Wrong object form (“me” instead of “I”) and incorrect clause structure. 
 Option D: Passive-like wording is incorrect and unnatural; it changes the structure without fixing the verb pattern.
 Information booster: In many competitive exams, “He ordered me to...” can be correct, but “He demanded me to...” is usually tested as incorrect
 because demand prefers that-clause in formal usage. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. These influences include how much sunlight is received, the make-up of the atmosphere, and the Earth’s orbital path.
 2. Long-term shifts in Earth’s climate are shaped by an intricate mix of natural and human-driven influences.
 3. The most prominent human-driven influence is the release of greenhouse gases from industrial processes.
 4. Together, these components control the planet’s overall energy balance and, as a result, its average temperature.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. These influences include how much sunlight is received, the make-up of the atmosphere, and the Earth’s orbital path.
 2. Long-term shifts in Earth’s climate are shaped by an intricate mix of natural and human-driven influences.
 3. The most prominent human-driven influence is the release of greenhouse gases from industrial processes.
 4. Together, these components control the planet’s overall energy balance and, as a result, its average temperature.', '["2, 1, 3, 4", "1, 2, 3, 4", "3, 4, 1, 2", "4, 2, 3, 1"]'::jsonb, 0, 'The correct option is (a). 
 To form a coherent paragraph, we begin with the general statement, then provide examples/details, then specify the human factor, and finally give
 the result/conclusion. 
 Correct sequence: 2, 1, 3, 4 
 Sentence 2 is the best opener because it introduces the main topic: long-term climate shifts are shaped by natural and human-driven
 influences. 
 Sentence 1 logically follows because “These influences” refers back to the influences mentioned in sentence 2 and lists natural examples
 (sunlight, atmosphere, orbital path). 
 Sentence 3 adds the major human-driven influence (greenhouse gases), completing the “natural + human” idea introduced in sentence 2.
 Sentence 4 works as the concluding statement because “Together, these components” summarizes the influences and explains their combined
 effect on energy balance and temperature. 
 Hence, option (a) gives the most logical and grammatically connected order. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 The higher the office was (1)/ the more pressing became the need (2)/ for prudence, propriety, and (3)/ avoiding of early disclosure. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 The higher the office was (1)/ the more pressing became the need (2)/ for prudence, propriety, and (3)/ avoiding of early disclosure. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 3, 'The correct option is (d). 
 Identification of error: The error lies in part (4): “avoiding of early disclosure.” 
 Detailed explanation: After the preposition for, we typically use a parallel noun/gerund structure. The sentence has “for prudence, propriety, and ...”.
 To maintain parallelism, the third item should also be a noun (or a properly formed gerund phrase). The phrase “avoiding of” is awkward and
 incorrect here; the correct noun form is avoidance, or we can use the gerund without “of” as “avoiding early disclosure.”
 Correct form (one correct version): “...for prudence, propriety, and avoidance of early disclosure.” 
 Grammatical rule used: 
 Parallelism: Items in a list joined by “and” should follow the same grammatical pattern (noun + noun + noun, or gerund + gerund + gerund,
 etc.). 
 Correct nominal form: For the idea of ‘the act of avoiding’, the standard noun is avoidance. 
 Example (rule demonstration): The job requires patience, discipline, and attention to detail. (All nouns are parallel.)
 Information booster: In SSC/Banking grammar, “avoid + gerund” is common (avoid doing), but when you need a noun in a list, “avoidance of” is the
 preferred construction. 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 The report’s focus on tech-utopianism, though praiseworthy, (1)/ ignore the deep-rooted inequities (2)/ that continue in data availability and
 digital competence (3)/ across demographic and regional gaps. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 The report’s focus on tech-utopianism, though praiseworthy, (1)/ ignore the deep-rooted inequities (2)/ that continue in data availability and
 digital competence (3)/ across demographic and regional gaps. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 1, 'The correct option is (b). 
 Identification of error: Part (2) contains the error: “ignore the deep-rooted inequities”. 
 Detailed explanation: The subject of the sentence is “The report’s focus on tech-utopianism”. The headword is focus, which is singular. A singular
 subject in the present tense takes a verb with -s/-es. Therefore, the verb should be ignores, not ignore.
 Correct sentence: “The report’s focus on tech-utopianism, though praiseworthy, ignores the deep-rooted inequities...”
 Grammatical rule used: 
 Subject–verb agreement: A singular subject requires a singular verb in the present tense (focus ignores).
 Intervening phrases like “though praiseworthy” do not change the number of the subject. 
 Example (rule demonstration): The quality of these products matters a lot. (Not: matter.) 
 Information booster: In long noun phrases, identify the main noun (here, “focus”) to decide verb agreement, not the nearby nouns (“report”,
 “inequities”). 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: AMORPHOUS') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: AMORPHOUS', '["Vague", "Clear", "Strict", "Accurate"]'::jsonb, 0, 'The correct option is (a). 
 Amorphous: Lacking a clear shape, form, or structure; not well-defined and without a definite outline. It can also mean something unclear or
 indistinct in ideas or plans. (Hindi meaning: अस्पष्ट / िनराकार) 
 Example: The plan was amorphous and needed a clearer structure before implementation. 
 Vague: Not clearly expressed, not definite, or lacking clarity; indistinct. This matches the idea of being not well-defined. (Hindi meaning: धुंधला / अस्पष्ट)
 Example: He gave a vague explanation that did not answer the question properly. 
 Synonyms: indistinct, shapeless, nebulous, unclear. 
 Antonyms: clear, definite, precise, structured. 
 Meanings of all the other given options: 
 Option B: Clear – Easy to understand; well-defined. (Hindi meaning: स्पष्ट) 
 Option C: Strict – Very firm about rules and discipline. (Hindi meaning: कठोर) 
 Option D: Accurate – Correct and without error. (Hindi meaning: सटीक) 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Identify the correct spelling of the term chromosomal “three copies”.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Identify the correct spelling of the term chromosomal “three copies”.', '["Trissomie", "Trissomy", "Trisomy", "Trisomie"]'::jsonb, 2, 'The correct option is (c). 
 Correct spelling: Trisomy refers to a genetic condition in which a person has three copies of a chromosome instead of the usual two. It is commonly
 associated with conditions like Trisomy 21 (Down syndrome). (Hindi meaning: ित्रसूत्रता / तीन प्रितयाँ होना)
 Example: Down syndrome is caused by trisomy of chromosome 21. 
 Why option (c) is correct: “Trisomy” is the standard scientific spelling used in genetics and medical terminology.
 Meanings of all the given options: 
 Option A: Trissomie – Incorrect spelling (non-standard). (Hindi meaning: गलत वतनी) 
 Option B: Trissomy – Incorrect spelling; extra ‘s’. (Hindi meaning: गलत वतनी) 
 Option C: Trisomy – Correct scientific term for three copies of a chromosome. (Hindi meaning: ित्रसूत्रता)
 Option D: Trisomie – Incorrect spelling (non-standard). (Hindi meaning: गलत वतनी) 
 Parts of speech: “Trisomy” is a noun (a medical/genetic condition name). 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 So fragile __ the talks that one disclosure could sabotage them.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 So fragile __ the talks that one disclosure could sabotage them.', '["are", "were", "is", "was"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: This sentence uses an inversion structure for emphasis: “So + adjective + auxiliary/verb + subject + that ...”. The subject is the talks,
 which is plural, so the verb must also be plural. 
 The clause “that one disclosure could sabotage them” indicates a past/conditional narrative tone; hence, the plural past verb were fits best: “So fragile
 were the talks that ...”. 
 Grammatical rule used: 
 So + adjective + be + subject + that-clause is a standard emphatic structure using inversion. 
 Verb agreement must match the subject: talks (plural) → were (plural past). 
 Example (rule demonstration): So difficult was the paper that many students could not finish it. (Singular subject → was)
 Why other options are incorrect: 
 Option A (are): Present tense plural, but the overall tone is past/conditional; also “could sabotage” commonly aligns with past narration here.
 Option C (is): Singular and present; subject is plural and tense mismatch occurs. 
 Option D (was): Past but singular; incorrect for the plural subject “talks”. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 Her analysis was __ than impressive; it was nearly revelatory.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 Her analysis was __ than impressive; it was nearly revelatory.', '["less", "more", "other", "rather"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: The sentence uses the fixed comparative expression more than to intensify praise: “Her analysis was more than impressive; it was nearly
 revelatory.” This means the analysis was not only impressive but even beyond that level. 
 More than: used to show that something exceeds a particular degree or description. (Hindi meaning: से भी अिधक / उससे कही ंादा)
 Example: The performance was more than satisfactory; it was outstanding. 
 Why other options are incorrect: 
 Option A (less): “less than impressive” means not impressive, which contradicts “nearly revelatory”.
 Option C (other): “other than” means except, which does not fit this structure or meaning. 
 Option D (rather): “rather than” is used for contrast/choice, not for this kind of emphasis. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said, “I am not feeling fine.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said, “I am not feeling fine.”', '["He said that he is not feeling fine.", "He said that he was not feeling fine.", "He said that he didn\u2019t feel fine.", "He said he not feeling fine."]'::jsonb, 1, 'The correct option is (b). 
 Given Direct Speech: He said, “I am not feeling fine.” 
 Explanation: The reporting verb is in the past tense (said), so the tense inside the quotation generally undergoes backshifting while converting into
 indirect speech. The present continuous “am not feeling” changes to past continuous “was not feeling”. Also, the pronoun “I” changes to “he”
 because the speaker is “he”. 
 Rules of conversion (Direct to Indirect): 
 Change pronouns according to the subject of reporting clause: I → he. 
 When reporting verb is past, present tense generally shifts to past: am → was. 
 Remove quotation marks and use a that-clause: said that. 
 Correct Indirect Speech: He said that he was not feeling fine. 
 Why other options are incorrect: 
 Option A: No backshift; “is” does not match past reporting verb in standard narration rules. 
 Option C: Changes the tense/aspect and meaning; “didn’t feel” is simple past and loses the ongoing sense of “am not feeling”.
 Option D: Grammatically incomplete; missing auxiliary and proper clause structure. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Identify the correct one-word substitute for: “A condition of disuse or inactivity.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Identify the correct one-word substitute for: “A condition of disuse or inactivity.”', '["Interregnum", "Destitute", "Lethargy", "Desuetude"]'::jsonb, 3, 'The correct option is (d). 
 Desuetude: It means a state of disuse, where something is no longer used or has become inactive/obsolete due to long neglect. This perfectly
 matches “a condition of disuse or inactivity.” (Hindi meaning: अप्रचलन / उपयोग से बाहर होना) 
 Example: Many old customs have fallen into desuetude over time. 
 Meanings of the other given options: 
 Option A: Interregnum – A period when normal government/leadership is suspended, especially between two reigns. (Hindi meaning: अंतराल /
 शासकीय र) 
 Option B: Destitute – Extremely poor; lacking basic necessities. (Hindi meaning: दरद्र / बेसहारा)
 Option C: Lethargy – Lack of energy and enthusiasm; sluggishness. (Hindi meaning: सुी / आलस्य) 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Change the following from active to passive: 
 Why did the editor disregard the major stylistic irregularities?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Change the following from active to passive: 
 Why did the editor disregard the major stylistic irregularities?', '["Why have the major stylistic irregularities been disregarded by the editor?", "Why are the major stylistic irregularities being disregarded by the editor?", "Why did the major stylistic irregularities be disregarded by the editor?", "Why were the major stylistic irregularities disregarded by the editor?"]'::jsonb, 3, 'The correct option is (d). 
 Given Active Voice: “Why did the editor disregard the major stylistic irregularities?” 
 Explanation: The tense in the active sentence is simple past (did disregard). While converting from active to passive in simple past:
 The object becomes the subject: “the major stylistic irregularities” becomes the subject in passive.
 Use was/were + past participle: since the new subject is plural (irregularities), we use were. 
 Keep the agent with “by” when needed: “by the editor”. 
 In a question, place the auxiliary before the subject: “Why were ... disregarded ...?” 
 Structure: 
 Active voice: Why + did + subject + base verb + object? 
 Passive voice: Why + was/were + object (as subject) + past participle + by + subject? 
 Correct Passive Voice: “Why were the major stylistic irregularities disregarded by the editor?” 
 Why other options are incorrect: 
 Option A: Present perfect passive (“have been disregarded”) changes tense from simple past. 
 Option B: Present continuous passive (“are being disregarded”) changes tense/aspect. 
 Option C: Incorrect passive construction; “did ... be” is grammatically wrong. 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If FLOWER is coded as GMPXFS, then GARDEN is coded as:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If FLOWER is coded as GMPXFS, then GARDEN is coded as:', '["HBSEFO", "HBSEEN", "HBSFEO", "HBSFEN"]'::jsonb, 0, 'Given: If FLOWER is coded as GMPXFS. 
 Logic: Letters are increasing + 1 place. 
 For, FLOWER - GMPXFS 
 F + 1 = G, L + 1 = M, O + 1 = P, W + 1 = X, E + 1 = F, R + 1 = S 
 Similarly, 
 GARDEN - ? 
 G + 1 = H, A + 1 = B, R + 1 = S, D + 1 = E, E + 1 = F, N + 1 = O 
 So, GARDEN is coded as HBSEFO. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A man says, “She is the daughter of my father’s only son.” How is the woman related to the man?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'A man says, “She is the daughter of my father’s only son.” How is the woman related to the man?', '["Sister", "Daughter", "Wife", "Niece"]'::jsonb, 1, 'Given: 
 A man says, “She is the daughter of my father’s only son.” 
 From the given information blood relation diagram will be. 
 So, the woman is the daughter of the man. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Introducing a woman, Ravi says, “She is the wife of my father’s only son.” How is the woman related to Ravi?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Introducing a woman, Ravi says, “She is the wife of my father’s only son.” How is the woman related to Ravi?', '["Sister-in-law", "Mother", "Wife", "Aunt"]'::jsonb, 2, 'Given: 
 Introducing a woman, Ravi says, “She is the wife of my father’s only son.” 
 From the given information blood relation diagram will be. 
 So, the woman is the wife of Ravi. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A says, “My mother’s brother is the father of B.” How is B related to A?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A says, “My mother’s brother is the father of B.” How is B related to A?', '["Cousin", "Brother", "Uncle", "Nephew"]'::jsonb, 0, 'Given: 
 A says, “My mother’s brother is the father of B.” 
 From the given information blood relation diagram will be. 
 So, B is the cousin of A. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'There are 45 students in a row. Rohan is 18th from the left and Aman is 20th from the right. How many students are between them?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'There are 45 students in a row. Rohan is 18th from the left and Aman is 20th from the right. How many students are between them?', '["6", "7", "8", "9"]'::jsonb, 1, 'Given: 
 There are 45 students in a row. 
 Rohan is 18th from the left and Aman is 20th from the right. 
 Solution: 
 Convert Aman’s position to from left: 
 Position from left = 45 - 20 + 1 = 26 
 Now positions: 
 Rohan = 18 
 Aman = 26 
 Students between them = 26 - 18 - 1 = 7 
 So, 7 students are between them. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following pairs of addresses are identical? 
 1. Mr. Arun, 54/B Lake View, Bhopal, 462016 
 2. Mr Arun, 54-B, Lake View, Bhopal - 462016 
 3. Mr. Arun, 54/B Lakeview, Bhopal, 462016 
 4. Mr. Arjun, 54/B Lake View, Bhopal, 462016') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which of the following pairs of addresses are identical? 
 1. Mr. Arun, 54/B Lake View, Bhopal, 462016 
 2. Mr Arun, 54-B, Lake View, Bhopal - 462016 
 3. Mr. Arun, 54/B Lakeview, Bhopal, 462016 
 4. Mr. Arjun, 54/B Lake View, Bhopal, 462016', '["1 and 2", "2 and 3", "1 and 3", "2 and 4"]'::jsonb, 0, 'Given: 
 1. Mr. Arun, 54/B Lake View, Bhopal, 462016 
 2. Mr Arun, 54-B, Lake View, Bhopal - 462016 
 3. Mr. Arun, 54/B Lakeview, Bhopal, 462016 
 4. Mr. Arjun, 54/B Lake View, Bhopal, 462016 
 Let’s compare each address carefully: 
 1 & 2 - (Identical) 
 Same name (Arun) 
 54/B and 54-B are equivalent 
 Same street, city, and pin code 
 Only punctuation differences 
 1 & 3 - “Lake View” vs “Lakeview” (spacing difference → treated as different) 
 4 - Mr. Arjun, 54/B Lake View, Bhopal, 462016 
 Name is Arjun, not Arun 
 So, 1 and 2 are identical. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the missing term: 
 SHOP : TIPQ :: MEGA : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Find the missing term: 
 SHOP : TIPQ :: MEGA : ?', '["NEHB", "NFHB", "NFHD", "NFGB"]'::jsonb, 1, 'Given: SHOP : TIPQ :: MEGA : ? 
 Logic: Letters are increasing + 1 place. 
 For, SHOP : TIPQ 
 S + 1 = T, H + 1 = I, O + 1 = P, P + 1 = Q 
 Similarly, 
 MEGA : ? 
 M + 1 = N, E + 1 = F, G + 1 = H, A + 1 = B 
 So, MEGA : NFHB 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following pairs are exactly the same? 
 1. Dr. Neha Jain, 21 Park Street, Jaipur-302001 
 2. Dr. Neha Jain, 21 Park Street, Jaipur-302001 
 3. Dr. Neha Jain, 21 Park St., Jaipur, 302001 
 4. Dr. Neha Jaiswal, 21 Park Street, Jaipur, 302001') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following pairs are exactly the same? 
 1. Dr. Neha Jain, 21 Park Street, Jaipur-302001 
 2. Dr. Neha Jain, 21 Park Street, Jaipur-302001 
 3. Dr. Neha Jain, 21 Park St., Jaipur, 302001 
 4. Dr. Neha Jaiswal, 21 Park Street, Jaipur, 302001', '["1 and 2", "2 and 3", "1 and 3", "3 and 4"]'::jsonb, 0, 'Given: 
 1. Dr. Neha Jain, 21 Park Street, Jaipur, 302001 
 2. Dr Neha Jain, 21 Park Street, Jaipur-302001 
 3. Dr. Neha Jain, 21 Park St., Jaipur, 302001 
 4. Dr. Neha Jaiswal, 21 Park Street, Jaipur, 302001 
 Let’s compare each address carefully: 
 Option (a): 1 and 2 
 Both statements are identical in every character. 
 Exactly the same. 
 Option (b): 2 and 3 
 Street vs St. 
 Hyphen - vs comma , 
 Option (c): 1 and 3 
 Street vs St. 
 Option (d): 3 and 4 
 Jain vs Jaiswal 
 So, 1 and 2 are same. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If + means ×, - means ÷, × means + and ÷ means -, then: 
 12 + 6 × 4 - 2 ÷ 2 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If + means ×, - means ÷, × means + and ÷ means -, then: 
 12 + 6 × 4 - 2 ÷ 2 = ?', '["68", "70", "74", "72"]'::jsonb, 3, 'Given: 12 + 6 × 4 - 2 ÷ 2 = ? 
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
 New equation: 12 × 6 + 4 ÷ 2 - 2 = ? 
 12 × 6 + 2 - 2 = ? 
 72 + 2 - 2 = ? 
 74 - 2 = ? 
 ? = 72 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Apply the same rearrangement pattern: 
 PLAYING : GNIYALP :: READING : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Apply the same rearrangement pattern: 
 PLAYING : GNIYALP :: READING : ?', '["GNIDARE", "GINDAER", "GNIDAER", "GNIRDAE"]'::jsonb, 2, 'Given: PLAYING : GNIYALP :: READING : ? 
 Logic: Letters are coded as reverse order. 
 For, PLAYING : GNIYALP 
 Reverse order: PLAYING - GNIYALP 
 Similarly, 
 READING : ? 
 Reverse order: READING - GNIDAER 
 So, READING : GNIDAER 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the missing term: 
 BDF, EGH, HJJ, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Find the missing term: 
 BDF, EGH, HJJ, ?', '["KLM", "KNL", "KML", "JKL"]'::jsonb, 2, 'Given: BDF, EGH, HJJ, ? 
 Logic: 1st letter + 3, 2nd letter + 3 and 3rd letter + 2 place. 
 For, 1st letter 
 B + 3 = E, E + 3 = H, H + 3 = K 
 For, 2nd letter 
 D + 3 = G, G + 3 = J, J + 3 = M 
 For, 3rd letter 
 F + 2 = H, H + 2 = J, J + 2 = L 
 So, the missing term is KML. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Watch : Time :: Barometer : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Watch : Time :: Barometer : ?', '["Heat", "Pressure", "Speed", "Distance"]'::jsonb, 1, 'Given: Watch : Time :: Barometer : ? 
 A watch is an instrument used to measure time. 
 Similarly, 
 Barometer : ? 
 A barometer is an instrument used to measure pressure. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the missing number: 
 2, 6, 12, 20, ?, 42') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Find the missing number: 
 2, 6, 12, 20, ?, 42', '["28", "30", "32", "36"]'::jsonb, 1, 'Given: 2, 6, 12, 20, ?, 42 
 Logic: Numbers are increasing even number from 4. 
 2 + 4 = 6 
 6 + 6 = 12 
 12 + 8 = 20 
 20 + 10 = 30 
 30 + 12 = 42 
 So, the missing term is 30. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the missing group: 
 EFG, HIJ, LMN, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Find the missing group: 
 EFG, HIJ, LMN, ?', '["OPQ", "NOP", "KLM", "QRS"]'::jsonb, 3, 'Given: EFG, HIJ, LMN, ? 
 Logic: Letters are increasing + 3, + 4 and + 5 place. 
 E + 3 = H, H + 4 = L, L + 5 = Q 
 F + 3 = I, I + 4 = M, M + 5 = R 
 G + 3 = J, J + 4 = N, N + 5 = S 
 So, the missing term is QRS. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Accused : Crime :: Student : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Accused : Crime :: Student : ?', '["School", "Teacher", "Examination", "Degree"]'::jsonb, 2, 'Given: Accused : Crime :: Student : ? 
 An accused is related to a crime (the charge faced). 
 Similarly, 
 Student : ? 
 A student is related to an examination (the test faced). 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Complete the series: 
 B E H, D G J, F I L, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Complete the series: 
 B E H, D G J, F I L, ?', '["H K N", "G J M", "I L O", "H J M"]'::jsonb, 0, 'Given: B E H, D G J, F I L, ? 
 Logic: Letters are increasing + 2 place. 
 B + 2 = D, D + 2 = F, F + 2 = H 
 E + 2 = G, G + 2 = I, I + 2 = K 
 H + 2 = J, J + 2 = L, L + 2 = N 
 So, the missing term is H K N. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A says to B, “The woman I met is the daughter of your mother.” How is the woman related to B?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'A says to B, “The woman I met is the daughter of your mother.” How is the woman related to B?', '["Sister", "Mother", "Aunt", "Cousin"]'::jsonb, 0, 'Given: 
 A says to B, “The woman I met is the daughter of your mother.” 
 From the given information blood relation diagra will be. 
 So, the woman is the sister of B. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What comes next? 
 2, 6, 14, 30, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What comes next? 
 2, 6, 14, 30, ?', '["46", "58", "62", "60"]'::jsonb, 2, 'Given: 2, 6, 14, 30, ? 
 Logic: Numbers are multiply by 2 and + 2. 
 2 × 2 + 2 = 6 
 6 × 2 + 2 = 14 
 14 × 2 + 2 = 30 
 30 × 2 + 2 = 62 
 So, the missing term is 62. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the missing term: 
 MNO, QRS, UVW, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Find the missing term: 
 MNO, QRS, UVW, ?', '["XYZ", "WXY", "YZA", "TUV"]'::jsonb, 2, 'Given: MNO, QRS, UVW, ? 
 Logic: Letters are increasing + 4 place. 
 M + 4 = Q, Q + 4 = U, U + 4 = Y 
 N + 4 = R, R + 4 = V, V + 4 = Z 
 O + 4 = S, S + 4 = W, W + 4 = A 
 So, the missing term is YZA. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the letters of the word COMPUTER are arranged alphabetically, how many letters will have the same position as in the original word?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'If the letters of the word COMPUTER are arranged alphabetically, how many letters will have the same position as in the original word?', '["One", "Two", "Three", "None"]'::jsonb, 1, 'Given: COMPUTER 
 Given Letters COMPUTER 
 Alphabetical OrderCEMOPRTU 
 New word: CEMOPRTU 
 So, two letters will have the same position as in the original word. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A set of letters is followed by the product of their alphabetical positions. 
 ACE : 15 :: BDF : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A set of letters is followed by the product of their alphabetical positions. 
 ACE : 15 :: BDF : ?', '["24", "48", "36", "60"]'::jsonb, 1, 'Given: ACE : 15 :: BDF : ? 
 Logic: Multiply the place value of letters = Number 
 For, ACE : 15 
 1 × 3 × 5 = 15 
 Similarly, 
 BDF : ? 
 2 × 4 × 6 = 48 
 So, BDF : 48 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Complete the series: 
 XZB - UWY - RTV - ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Complete the series: 
 XZB - UWY - RTV - ?', '["OQI", "OQH", "PUI", "OQS"]'::jsonb, 3, 'Given: XZB - UWY - RTV - ? 
 Logic: Letters are decreasing - 3 place. 
 X - 3 = U, U - 3 = R, R - 3 = O 
 Z - 3 = W, W - 3 = T, T - 3 = Q 
 B - 3 = Y, Y - 3 = V, V - 3 = S 
 So, the missing term is OQS. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Identify the number which does NOT satisfy: Sum of digits is a factor of the number.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Identify the number which does NOT satisfy: Sum of digits is a factor of the number.', '["24", "36", "42", "39"]'::jsonb, 3, 'Given: Sum of digits is a factor of the number. 
 Let’s check each option. 
 Option (a): 24 
 Sum of digits = 2 + 4 = 6 → 24 ÷ 6 = 4 
 Option (a): 36 
 Sum of digits = 3 + 6 = 9 → 36 ÷ 9 = 4 
 Option (a): 42 
 Sum of digits = 4 + 2 = 6 → 42 ÷ 6 = 7 
 Option (a): 39 
 Sum of digits = 3 + 9 = 12 → 39 ÷ 12 = 3.25 
 So, 39 does NOT satisfy the condition. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In judo, which action results in scoring an ippon?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In judo, which action results in scoring an ippon?', '["Stepping outside the mat", "Executing a perfect throw", "Holding opponent\u2019s uniform", "Verbal warning"]'::jsonb, 1, 'The correct answer is (B) Executing a perfect throw 
 Explanation: 
 • Ippon is the highest score a fighter can achieve in a Judo contest and it ends the match immediately.
 • It is awarded for: 1. A throw performed with control, power, and speed, where the opponent lands largely on their back. 2. A mat hold (Osaekomi)
 for 20 seconds. 3. When an opponent gives up by tapping twice (submission) from a choke or arm-lock. 
 • The term literally means "one full point." 
 Information Booster: 
 • Waza-ari: The second-highest score. A throw that is missing one of the elements of an Ippon (like speed or landing fully on the back). Two Waza-
 ari equal an Ippon (Waza-ari-awasete-ippon). 
 • Founder: Judo was created by Kano Jigoro in Japan in 1882. 
 Additional Knowledge: 
 • Stepping outside (Option A): This is a penalty (Shido), not a scoring point. 
 • Holding uniform (Option C): While gripping the Gi (uniform) is essential in Judo, specific illegal grips or holding for too long without attacking
 can lead to a penalty. 
 • Verbal warning (Option D): This is an administrative action by the referee and does not contribute to the score.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements about the Baisakhi festival is correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following statements about the Baisakhi festival is correct?', '["It marks the harvest season in Punjab", "It is celebrated only in winter", "It is a Buddhist festival", "It is observed during monsoon"]'::jsonb, 0, 'The correct answer is (A) It marks the harvest season in Punjab 
 Explanation: 
 • Baisakhi (or Vaisakhi) is a major historical and religious festival in Sikhism and Hinduism. It is usually celebrated on April 13 or 14 every year.
 • It marks the Rabi harvest season in North India, particularly in Punjab and Haryana, where farmers offer prayers and perform dances like Bhangra
 and Gidda to celebrate the bounty. 
 • For Sikhs, it has immense religious significance as it commemorates the formation of the Khalsa Panth by Guru Gobind Singh in 1699.
 Information Booster: 
 • Solar New Year: Baisakhi also marks the beginning of the Hindu Solar New Year in many parts of India (known as Puthandu in Tamil Nadu, Vishu in
 Kerala, and Poila Baisakh in Bengal). 
 • Historical Context: It was on Baisakhi day in 1919 that the tragic Jallianwala Bagh massacre took place in Amritsar.
 Additional Knowledge: 
 • Winter (Option B): Lohri is the festival associated with the winter solstice in Punjab, celebrated in January.
 • Buddhist Festival (Option C): While many religions celebrate seasonal changes, Baisakhi is primarily a Sikh and Hindu festival. Vesak (Buddha
 Purnima) is the primary Buddhist festival. 
 • Monsoon (Option D): Festivals like Teej or Onam are associated with the monsoon or post-monsoon periods.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The approximate percentage of nitrogen in Earth’s atmosphere is:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The approximate percentage of nitrogen in Earth’s atmosphere is:', '["58%", "68%", "78%", "88%"]'::jsonb, 2, 'The correct answer is (C) 78% 
 Explanation: 
 • Earth''s atmosphere is a mixture of various gases. Nitrogen is the most abundant gas, making up approximately 78.08% of the total volume of dry
 air. 
 • Nitrogen is crucial for life as it is a key component of amino acids (proteins) and nucleic acids (DNA and RNA).
 • Atmospheric nitrogen (N 2 ) is relatively inert and cannot be used directly by most organisms; it must be ''fixed'' into nitrates or ammonia by bacteria
 or lightning (Nitrogen Cycle). 
 Information Booster: 
 • Oxygen: The second most abundant gas, at about 20.95% (approx. 21%). 
 • Argon: The third most abundant, at about 0.93%. 
 • Carbon Dioxide: Exists in trace amounts (approx. 0.04%), but is vital for the greenhouse effect and photosynthesis.
 Additional Knowledge: 
 • Options A, B, and D are incorrect values. 58% and 68% are too low, and 88% is too high for the nitrogen concentration in the current atmospheric
 composition of Earth.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which statements correctly describe rivers in arid regions?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which statements correctly describe rivers in arid regions?', '["Most rivers are perennial", "Rivers often dry up seasonally", "Rivers originate from glaciers", "Rivers flow in deep valleys"]'::jsonb, 1, 'The correct answer is (B) Rivers often dry up seasonally 
 Explanation: 
 • Arid regions (deserts) are characterized by very low rainfall and high evaporation rates. 
 • Rivers in these regions are mostly ephemeral or seasonal. They flow only after rainfall and dry up quickly due to high temperatures and porous
 sandy soils. 
 • Most of these rivers do not reach the sea; they end in internal drainage basins or ''Playas'' (salt lakes).
 • An example in India is the Luni River in the Thar Desert of Rajasthan, which is ephemeral. 
 Information Booster: 
 • Exotic Rivers: Some rivers in deserts are ''exotic'', meaning they originate in humid or mountainous regions and flow through the desert (e.g., the
 Nile in Egypt or the Indus in Pakistan). These are the only ones that are usually perennial. 
 • Wadis: In many arid regions, dry riverbeds that only fill during rare rain events are called Wadis.
 Additional Knowledge: 
 • Perennial (Option A): These rivers flow year-round (like the Ganga). This is rare for indigenous desert rivers.
 • Glaciers (Option C): This describes Himalayan rivers. Desert rivers usually rely on sporadic rainfall.
 • Deep Valleys (Option D): While some might form canyons, many desert rivers flow through broad, shallow, and shifting channels due to the flat
 terrain and loose sediment.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following Padma award and field pairs is correctly matched?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following Padma award and field pairs is correctly matched?', '["Bhuri Bai \u2013 Tribal Art", "Rakesh Sharma \u2013 Literature", "Milkha Singh \u2013 Agriculture", "Satyajit Ray \u2013 Sports"]'::jsonb, 0, 'The correct answer is (A) Bhuri Bai – Tribal Art 
 Explanation: 
 • Bhuri Bai is a renowned Bhil artist from Madhya Pradesh. She was awarded the Padma Shri in 2021 for her contributions to Tribal Art.
 • She was the first tribal woman to paint on paper and canvas, having traditionally painted on the walls of her village homes (Pithora paintings).
 • Her work is recognized for its vibrant colors and depiction of tribal life, flora, and fauna. 
 Information Booster: 
 • Pithora Art: A ritualistic painting tradition of the Bhil and Bhilala tribes. 
 • Bharat Bhavan: Bhuri Bai''s talent was famously recognized by the artist J. Swaminathan at Bharat Bhavan in Bhopal.
 Additional Knowledge: 
 • Rakesh Sharma (Option B): He is the first Indian citizen to travel into space (1984); he is associated with Science/Aeronautics, not literature.
 • Milkha Singh (Option C): Known as ''The Flying Sikh'', he was a legendary Athlete (Sports), not an agriculturist.
 • Satyajit Ray (Option D): One of the world''s greatest filmmakers; he is associated with Cinema/Arts, not sports. He was awarded the Bharat
 Ratna in 1992.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'How are Money Bills treated in Parliament under the Constitution?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'How are Money Bills treated in Parliament under the Constitution?', '["Rajya Sabha has equal powers", "Rajya Sabha can only delay indefinitely", "Rajya Sabha can make recommendations within 14 days", "Rajya Sabha can reject Money Bills"]'::jsonb, 2, 'The correct answer is (C) Rajya Sabha can make recommendations within 14 days 
 Explanation: 
 • A Money Bill (defined in Article 110) can only be introduced in the Lok Sabha on the recommendation of the President.
 • After being passed by the Lok Sabha, it is sent to the Rajya Sabha. The Rajya Sabha has restricted powers regarding Money Bills.
 • The Rajya Sabha must return the bill to the Lok Sabha within 14 days. It can suggest amendments (recommendations), but it cannot reject the bill
 or amend it itself. 
 • The Lok Sabha has the discretion to either accept or reject any or all of the recommendations of the Rajya Sabha. In either case, the bill is deemed
 to have been passed by both Houses. 
 Information Booster: 
 • Speaker''s Authority: The Speaker of the Lok Sabha has the final power to decide whether a bill is a Money Bill or not, and his decision cannot be
 questioned in any court or by the President or the Parliament. 
 • No Joint Sitting: There is no provision for a joint sitting of both Houses in case of a deadlock over a Money Bill, as the Lok Sabha''s will ultimately
 prevails. 
 Additional Knowledge: 
 • Option A: Incorrect. Rajya Sabha has equal powers only for Ordinary Bills and Constitutional Amendment Bills.
 • Option B: Incorrect. If Rajya Sabha does not return the bill within 14 days, it is automatically deemed passed.
 • Option D: Incorrect. Rajya Sabha has no power to reject a Money Bill.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Based on the statements given below, choose the correct option: 
 Statement I: Gandhara art was influenced by Greco-Roman styles. 
 Statement II: Gandhara sculptures avoided depicting human figures.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Based on the statements given below, choose the correct option: 
 Statement I: Gandhara art was influenced by Greco-Roman styles. 
 Statement II: Gandhara sculptures avoided depicting human figures.', '["Statement I and II both are correct", "Only statement I is correct", "Only statement II is correct", "Neither I nor II"]'::jsonb, 1, 'The correct answer is (B) Only statement I is correct 
 Explanation: 
 • Statement I: This is correct. The Gandhara School of Art (1st century BC to 4th century AD) flourished in the northwestern part of ancient India
 (modern-day Pakistan/Afghanistan). It is also called the Greco-Buddhist School because it combined Indian Buddhist themes with Greek and
 Roman styles of sculpture (like wavy hair, muscular bodies, and draped garments). 
 • Statement II: This is incorrect. In fact, the Gandhara school is famous for being one of the first schools to depict the Buddha in human
 (anthropomorphic) form. Earlier, Buddha was represented only through symbols (like footprints or a Bodhi tree). Gandhara art is characterized by
 the physical beauty and anatomical accuracy of the human figures. 
 Information Booster: 
 • Kushan Period: This school of art reached its peak during the reign of Kushan king Kanishka. 
 • Material: It primarily used bluish-grey schist stone (and later stucco/mud) for sculptures. 
 • Mathura School: A contemporary school of art which was purely indigenous in style and used spotted red sandstone.
 Additional Knowledge: 
 • Human Figures: Gandhara sculptures often depicted Buddha looking like the Greek god Apollo. It did not avoid human figures; it celebrated them
 to make religious figures more relatable to the masses.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which initiative was launched in 2024 to strengthen regional digital payment cooperation in South Asia?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which initiative was launched in 2024 to strengthen regional digital payment cooperation in South Asia?', '["SAARC Digital Bridge", "Regional FinTech Framework", "South Asia Payment Connectivity Initiative", "Indo-Pacific Digital Corridor"]'::jsonb, 2, 'The correct answer is (C) South Asia Payment Connectivity Initiative 
 Explanation: 
 • In 2024, significant strides were made to integrate digital payment systems across South Asia, primarily led by India''s Unified Payments Interface
 (UPI) technology. 
 • The South Asia Payment Connectivity Initiative (often discussed in forums like the RBI and central banks of neighboring countries) aims to
 facilitate seamless, real-time cross-border transactions. 
 • This follows successful implementations of UPI links with countries like Sri Lanka, Mauritius, and Nepal, aiming to reduce transaction costs for
 remittances and trade. 
 Information Booster: 
 • UPI in Nepal: Nepal was the first country to adopt India''s UPI system as a payment platform. 
 • NPCI International: The international arm of the National Payments Corporation of India (NPCI) is actively working to export UPI and RuPay to
 global markets. 
 Additional Knowledge: 
 • SAARC (Option A): While SAARC is the regional body, many digital initiatives are currently being pursued bilaterally or through smaller groups
 due to regional tensions. 
 • Indo-Pacific (Option D): This covers a much broader geographical area including the US, Japan, and Australia, focusing more on strategic and
 trade corridors than just South Asian payment systems.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which wetland is famous for migratory birds in Rajasthan?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which wetland is famous for migratory birds in Rajasthan?', '["Keoladeo National Park", "Dal Lake", "Chilika Lake", "Loktak Lake"]'::jsonb, 0, 'The correct answer is (A) Keoladeo National Park 
 Explanation: 
 • Keoladeo National Park (formerly known as the Bharatpur Bird Sanctuary) is located in Bharatpur, Rajasthan.
 • It is a UNESCO World Heritage Site and a Ramsar site. It is world-renowned for being home to thousands of birds, especially during the winter
 season. 
 • It was particularly famous for being the wintering ground of the rare Siberian Crane (though sightings have drastically reduced recently).
 • It is a man-made and man-managed wetland that protects the region from frequent floods and provides grazing grounds for local cattle.
 Information Booster: 
 • Ramsar Convention: It is an international treaty for the conservation and sustainable use of wetlands. Keoladeo was one of the first Indian sites to
 be designated. 
 • Montreux Record: Keoladeo is currently on the Montreux Record, a register of wetland sites on the List of Wetlands of International Importance
 where changes in ecological character have occurred, are occurring, or are likely to occur. 
 Additional Knowledge: 
 • Dal Lake (Option B): Located in Srinagar, Jammu & Kashmir; famous for its Houseboats and Shikaras. 
 • Chilika Lake (Option C): Located in Odisha; it is Asia''s largest brackish water lagoon. 
 • Loktak Lake (Option D): Located in Manipur; famous for ''Phumdis'' (floating islands) and the Keibul Lamjao National Park (home to Sangai deer).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Lavani dance is traditionally associated with which community?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The Lavani dance is traditionally associated with which community?', '["Farmers", "Fisherfolk", "Tribal groups", "Urban youth"]'::jsonb, 0, 'The correct answer is (A) Farmers 
 Explanation: 
 • Lavani is a popular folk dance form of Maharashtra. 
 • The word ''Lavani'' is derived from ''Lavanya'', which means beauty. It is performed to the beats of the Dholki, a percussion instrument.
 • Traditionally, Lavani was used as a form of entertainment and morale booster for the tired farmers and soldiers in the 18th and 19th centuries
 during the Peshwa rule. 
 • It is performed by women wearing 9-yard long sarees (Nauvari) who dance to songs that cover various topics like society, religion, and politics,
 often with a touch of romance or satire. 
 Information Booster: 
 • Two Types: There are two main types of Lavani: Nirguni Lavani (philosophical) and Shringari Lavani (erotic/sensual).
 • Satyabhamabai Pandharpurkar: A renowned veteran artist associated with this dance form. 
 Additional Knowledge: 
 • Fisherfolk (Option B): The Koli dance is the traditional dance of the fishing community of Maharashtra.
 • Tribal Groups (Option C): Dances like Tarpa or Gormati are associated with tribes in Maharashtra, but Lavani has a more mainstream agrarian and
 courtly history. 
 • Urban Youth (Option D): While popular in movies, Lavani is a traditional rural folk art, not an urban-origin dance.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Difficulty in starting or stopping motion of a body is due to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Difficulty in starting or stopping motion of a body is due to:', '["Momentum", "Inertia", "Gravity", "Friction"]'::jsonb, 1, 'The correct answer is (B) Inertia 
 Explanation: 
 • Inertia is the inherent property of an object to resist any change in its state of rest or of uniform motion in a straight line.
 • This is essentially Newton''s First Law of Motion (Law of Inertia). 
 • If a body is at rest, it wants to stay at rest; if it is moving, it wants to keep moving at the same speed and in the same direction unless an external
 force acts on it. 
 • The mass of an object is a measure of its inertia. A heavier object (more mass) has more inertia and is therefore harder to start moving or stop once
 it is in motion. 
 Information Booster: 
 • Inertia of Rest: Example - When a bus starts suddenly, passengers fall backward. 
 • Inertia of Motion: Example - When a moving bus stops suddenly, passengers fall forward. 
 • Inertia of Direction: Example - When a car takes a sharp turn, passengers are thrown to the outside of the curve.
 Additional Knowledge: 
 • Momentum (Option A): The product of mass and velocity ($p = mv$). It represents the ''quantity'' of motion, but not the resistance to change.
 • Gravity (Option C): The force of attraction between two masses. 
 • Friction (Option D): A force that opposes the relative motion between two surfaces in contact. While friction helps in stopping, the ''difficulty'' or
 ''resistance'' from within the body itself is inertia.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): The National Green Hydrogen Mission promotes clean energy. 
 Reason (R): It is implemented by the Ministry of New and Renewable Energy.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Assertion (A): The National Green Hydrogen Mission promotes clean energy. 
 Reason (R): It is implemented by the Ministry of New and Renewable Energy.', '["Both A and R are true and R explains A", "Both A and R are true but R does not explain A", "A is true but R is false", "A is false but R is true"]'::jsonb, 1, 'The correct answer is (B) Both A and R are true but R does not explain A 
 Explanation: 
 • Assertion (A): This is true. The National Green Hydrogen Mission aims to make India a global hub for the production, usage, and export of
 Green Hydrogen. Green Hydrogen is produced via electrolysis of water using renewable energy, making it a zero-emission ''clean'' energy source.
 • Reason (R): This is also true. The Ministry of New and Renewable Energy (MNRE) is the nodal ministry for the implementation of this mission.
 • Relationship: While both statements are factually correct, the fact that the MNRE implements the mission is not the reason why the mission
 promotes clean energy. The mission promotes clean energy because Green Hydrogen itself is a sustainable alternative to fossil fuels. Therefore, R is
 not the correct explanation of A. 
 Information Booster: 
 • Budgetary Outlay: The initial outlay for the Mission is ₹19,744 crore. 
 • Components: It includes the SIGHT (Strategic Interventions for Green Hydrogen Transition) program, which provides incentives for electrolyser
 manufacturing and green hydrogen production. 
 Additional Knowledge: 
 • Green vs. Grey vs. Blue Hydrogen: Green (Renewable), Grey (Natural Gas - CO2 released), Blue (Natural Gas - CO2 captured).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Article 356 of the Constitution deals with:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Article 356 of the Constitution deals with:', '["Goods and Services Tax", "President\u2019s Rule in states", "Fundamental Rights", "Election of President"]'::jsonb, 1, 'The correct answer is (B) President’s Rule in states 
 Explanation: 
 • Article 356, also known as State Emergency or President’s Rule, empowers the President to issue a proclamation if he is satisfied that a
 situation has arisen in which the government of a state cannot be carried on in accordance with the provisions of the Constitution.
 • The President can act either on a report of the Governor of the state or otherwise. 
 • Upon the imposition of President’s Rule, the President dismisses the state council of ministers headed by the chief minister. The state governor, on
 behalf of the President, carries on the state administration with the help of the chief secretary. 
 Information Booster: 
 • Approval: A proclamation imposing President’s Rule must be approved by both Houses of Parliament within two months from the date of its
 issue. 
 • Duration: If approved, it continues for six months. It can be extended for a maximum period of three years with the approval of Parliament every
 six months. 
 • S.R. Bommai Case (1994): A landmark Supreme Court case that restricted the arbitrary use of Article 356 and made it subject to judicial review.
 Additional Knowledge: 
 • GST (Option A): Dealt with under Article 246A, 269A, and 279A (GST Council). 
 • Fundamental Rights (Option C): Covered in Part III of the Constitution (Articles 12 to 35). 
 • Election of President (Option D): Dealt with under Articles 54 and 55.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the statements about the novel ‘The Palace of Illusions’: 
 Statement I :It retells the Mahabharata from Draupadi’s perspective. 
 Statement II: It is a biography of an Indian freedom fighter. 
 Statement III: It is a futuristic science fiction novel.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Consider the statements about the novel ‘The Palace of Illusions’: 
 Statement I :It retells the Mahabharata from Draupadi’s perspective. 
 Statement II: It is a biography of an Indian freedom fighter. 
 Statement III: It is a futuristic science fiction novel.', '["Only statement 1 is correct", "Only statement 2 is correct", "Statements 2 and 3 are correct", "All statements are correct"]'::jsonb, 0, 'The correct answer is (A) Only statement 1 is correct 
 Explanation: 
 • ‘The Palace of Illusions’ is an award-winning novel written by the Indian-American author Chitra Banerjee Divakaruni, published in 2008.
 • Statement 1: This is correct. The novel is a reimagining of the world-famous Indian epic, the Mahabharata, but told from the point of view of
 Panchaali (Draupadi). It explores her childhood, her marriage to five husbands, her secret attraction to Karna, and the complexities of her life in a
 patriarchal world. 
 • Statement 2: This is incorrect. It is a work of mythological fiction, not a biography of a freedom fighter.
 • Statement 3: This is incorrect. It is set in the ancient, mythological era of the Dwapara Yuga, not in a futuristic science fiction setting.
 Information Booster: 
 • Author Profile: Chitra Banerjee Divakaruni is known for blending Indian history/mythology with magical realism. Her other famous works include
 ''The Mistress of Spices'' and ''The Forest of Enchantments'' (which retells the Ramayana from Sita’s perspective).
 • Themes: The book emphasizes female agency, the internal emotional landscape of women in epics, and the tragic nature of war.
 Additional Knowledge: 
 • Statement 2 Analysis: Biographies of Indian freedom fighters would include books like ''Wings of Fire'' (A.P.J. Abdul Kalam) or ''An Autobiography''
 (Jawaharlal Nehru). 
 • Statement 3 Analysis: Examples of Indian science fiction include works like Samit Basu’s ''The Simoqin Prophecies'' or Vandana Singh’s short
 stories.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which technological achievement was demonstrated in ISRO’s reusable launch vehicle landing experiment?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which technological achievement was demonstrated in ISRO’s reusable launch vehicle landing experiment?', '["Deep-space docking", "Autonomous precision landing", "Nuclear propulsion", "Underwater recovery"]'::jsonb, 1, 'The correct answer is (B) Autonomous precision landing 
 Explanation: 
 • The Indian Space Research Organisation (ISRO) successfully carried out the Reusable Launch Vehicle Autonomous Landing Mission (RLV LEX) at the
 Aeronautical Test Range (ATR), Chitradurga, Karnataka. 
 • In this experiment, the RLV was released from an Indian Air Force Chinook Helicopter at an altitude of 4.5 km and successfully performed an
 autonomous landing on a runway. 
 • This demonstrated the capability of the vehicle to return to Earth from space and land like an aircraft, which is a critical step toward developing a
 fully reusable launch vehicle (RLV-TD) to reduce the cost of access to space. 
 Information Booster: 
 • Why Reusable?: Currently, most launch vehicles are expendable, meaning they are lost after one use. A reusable vehicle can be refurbished and
 launched multiple times, significantly cutting costs. 
 • RLV-TD: It is basically a space plane with a fuselage, a nose cap, double delta wings, and twin vertical tails.
 Additional Knowledge: 
 • Deep-space docking (Option A): This refers to two spacecraft joining together in space. While ISRO is working on the SPADEX (Space Docking
 Experiment) mission, it was not the focus of the RLV landing experiment. 
 • Nuclear propulsion (Option C): This involves using nuclear reactions for thrust. While futuristic, it is not part of the current RLV-LEX
 demonstrations. 
 • Underwater recovery (Option D): This was demonstrated during the Crew Module Atmospheric Re-entry Experiment (CARE) and the Gaganyaan
 TV-D1 mission, but the RLV specifically aims for runway landings.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements: 
 1.The Supreme Court can transfer cases between High Courts. 
 2.Article 139A empowers the Supreme Court in this regard.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Consider the following statements: 
 1.The Supreme Court can transfer cases between High Courts. 
 2.Article 139A empowers the Supreme Court in this regard.', '["Only 1", "Only 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 
 Explanation: 
 • Statement 1: This is correct. The Supreme Court has the power to transfer any case, appeal, or other proceedings pending before any High Court
 to any other High Court or to itself if it is satisfied that the questions involved are substantial questions of law of general importance.
 • Statement 2: This is correct. Article 139A of the Indian Constitution (inserted by the 42nd Amendment Act, 1976) deals with the ''Transfer of
 certain cases''. It allows the Supreme Court to withdraw cases involving the same or substantially the same questions of law pending before it and one
 or more High Courts and dispose of them itself. 
 Information Booster: 
 • Article 141: Law declared by the Supreme Court is binding on all courts. 
 • Article 142: Provides the Supreme Court with the power to pass any decree or order necessary for doing ''complete justice'' in any cause or matter
 pending before it. 
 Additional Knowledge: 
 • The Supreme Court also has the power under Section 25 of the Code of Civil Procedure and Section 406 of the Code of Criminal Procedure to
 transfer civil and criminal cases respectively from one State to another to meet the ends of justice.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Global Energy Transition Index is published by:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Global Energy Transition Index is published by:', '["World Bank", "World Economic Forum", "IMF", "UNESCO"]'::jsonb, 1, 'The correct answer is (B) World Economic Forum 
 Explanation: 
 • The Global Energy Transition Index (ETI) is an annual report published by the World Economic Forum (WEF), often in collaboration with
 Accenture. 
 • The index tracks the performance of nations on their energy systems and their readiness to transition to secure, sustainable, affordable, and
 inclusive energy systems. 
 • It uses a framework that evaluates energy system performance across three dimensions: economic development and growth, environmental
 sustainability, and energy security and access. 
 Information Booster: 
 • World Economic Forum (WEF): An international non-governmental organization based in Cologny, Switzerland. It is best known for its annual
 meeting in Davos. 
 • Other Reports by WEF: Global Risks Report, Global Gender Gap Report, Global Competitiveness Report, and Travel and Tourism Competitiveness
 Report. 
 Additional Knowledge: 
 • World Bank (Option A): Focuses on reports like ''World Development Report'' and previously the ''Ease of Doing Business'' (now discontinued).
 • IMF (Option C): International Monetary Fund publishes the ''World Economic Outlook'' and ''Global Financial Stability Report''.
 • UNESCO (Option D): Focuses on education, science, and culture; it publishes the ''Global Education Monitoring Report''.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): Census data is crucial for planning social welfare policies. 
 Reason (R): Census operations are conducted every five years in India.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Assertion (A): Census data is crucial for planning social welfare policies. 
 Reason (R): Census operations are conducted every five years in India.', '["Both A and R are true and R explains A", "Both A and R are true but R does not explain A", "A is true but R is false", "A is false but R is true"]'::jsonb, 2, 'The correct answer is (C) A is true but R is false 
 Explanation: 
 • Assertion (A): This is true. The Census is the most credible source of information on Demography (Population characteristics), Economic Activity,
 Literacy and Education, Housing & Household Amenities, Urbanization, Fertility, and Mortality. Governments use this data for evidence-based
 planning and implementation of social welfare schemes like food security, housing, and health. 
 • Reason (R): This is false. In India, the Census is conducted once every ten years (decennial), not every five years. The first synchronous census
 was held in 1881. The 2011 Census was the 15th National Census of the country. 
 Information Booster: 
 • Legal Authority: The Census is conducted under the provisions of the Census Act, 1948. The responsibility of conducting the census rests with
 the Office of the Registrar General and Census Commissioner, India, under the Ministry of Home Affairs.
 • Article 246: The Population Census is a Union subject under the Seventh Schedule of the Indian Constitution (Entry 69).
 Additional Knowledge: 
 • Five-Year Intervals (Option D): Livestock Censuses in India are conducted every five years. However, the Human Population Census remains a
 decennial exercise. 
 • Option A and B: These cannot be correct because the Reason (R) itself contains a factual error regarding the frequency of the census.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Bharatiya Sakshya Adhiniyam primarily relates to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The Bharatiya Sakshya Adhiniyam primarily relates to:', '["Civil law", "Evidence law", "Contract law", "Administrative law"]'::jsonb, 1, 'The correct answer is (B) Evidence law 
 Explanation: 
 • The Bharatiya Sakshya Adhiniyam, 2023 is one of the three new criminal laws passed by the Indian Parliament to replace the colonial-era laws.
 • It replaces the Indian Evidence Act of 1872. 
 • The primary objective of this Adhiniyam is to consolidate and provide for the general rules and principles of evidence for a fair trial.
 • A major feature of this new law is the expanded scope of electronic and digital records as evidence, acknowledging the technological
 advancements in the 21st century. 
 Information Booster: 
 • Three New Laws: 1. Bharatiya Nyaya Sanhita (replacing IPC), 2. Bharatiya Nagarik Suraksha Sanhita (replacing CrPC), 3. Bharatiya Sakshya
 Adhiniyam (replacing Indian Evidence Act). 
 • Implementation: These laws came into effect on July 1, 2024. 
 Additional Knowledge: 
 • Civil Law (Option A): Deals with disputes between individuals or organizations (e.g., property, divorce). The Code of Civil Procedure (CPC) remains
 the primary governing law here. 
 • Contract Law (Option C): Governed by the Indian Contract Act, 1872, focusing on agreements and obligations.
 • Administrative Law (Option D): Relates to the procedures and actions of government agencies and their rule-making powers.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In ancient Indian music, Desi Sangeet refers to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In ancient Indian music, Desi Sangeet refers to:', '["Folk traditions", "Vedic chants", "Court music", "Western classical music"]'::jsonb, 0, 'The correct answer is (A) Folk traditions 
 Explanation: 
 • In the history of Indian Classical Music, music was broadly categorized into two streams: Margi and Desi.
 • Desi Sangeet refers to the regional music or folk traditions that evolved according to the tastes and local cultures of different regions (Desh). It
 was more flexible, aimed at pleasing the common people, and varied from one place to another. 
 • The 13th-century text Sangita Ratnakara by Sharngadeva describes ''Desi'' as the music that people of different regions sing with pleasure.
 Information Booster: 
 • Margi Sangeet: This refers to the ''sacred'' or ''formal'' path. It was highly rule-bound, associated with spiritual liberation (Moksha), and remained
 uniform across the land. It is often linked to the Gandharva music or Vedic traditions. 
 • Evolution: Over time, many Desi styles were refined and integrated into the formal structures of what we now call Hindustani and Carnatic Classical
 Music. 
 Additional Knowledge: 
 • Vedic Chants (Option B): These fall under the Samavedic tradition and are the precursors to the Margi style.
 • Court Music (Option C): While classical music was performed in courts, ''Desi'' specifically highlights the regional/popular origin rather than the
 venue. 
 • Western Classical (Option D): This is a completely different musical system with no relation to the ancient Indian classification of Desi/Margi.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following is a consumer goods industry product?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which of the following is a consumer goods industry product?', '["Cement", "Steel", "Soap", "Aluminium"]'::jsonb, 2, 'The correct answer is (C) Soap 
 Explanation: 
 • Consumer Goods Industry: These are industries that produce goods which are directly consumed by the final consumer to satisfy their needs or
 wants. These goods do not undergo further processing for sale. 
 • Soap is a classic example of a consumer good (Fast-Moving Consumer Good - FMCG) because it is purchased by the public for personal hygiene
 and used up directly. 
 • Consumer goods are typically categorized into Durable (like TVs, refrigerators) and Non-durable (like food, soap, paper).
 Information Booster: 
 • Capital Goods: These are goods used in the production of other goods (e.g., machinery). 
 • Intermediate Goods: Goods used as inputs in the production of other goods (e.g., steel used to make a car).
 Additional Knowledge: 
 • Cement, Steel, and Aluminium (Options A, B, D): These belong to the Basic or Heavy Industries. Their products are primarily used as raw
 materials or infrastructure components for other industries (like construction or automobile manufacturing) rather than being finished products for
 immediate daily consumption by a household.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who defeated the Cuban boxer in the semi-finals to secure India’s first Olympic boxing silver medal?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Who defeated the Cuban boxer in the semi-finals to secure India’s first Olympic boxing silver medal?', '["Vijender Singh", "Amit Panghal", "Lovlina Borgohain", "Mary Kom"]'::jsonb, 2, 'The correct answer is (C) Lovlina Borgohain 
 Explanation: 
 • Note: There is a slight nuance here. Lovlina Borgohain won the Bronze medal at the Tokyo 2020 Olympics. However, in terms of historical progress,
 she became only the third Indian boxer to win an Olympic medal. 
 • Actually, no Indian boxer has won a Silver medal in the Olympics yet. Vijender Singh (2008), Mary Kom (2012), and Lovlina Borgohain (2020) all
 won Bronze. 
 • In the context of the question''s target (potentially referring to a recent specific tournament or a misunderstanding of medal color in the prompt''s
 source), Lovlina Borgohain is the one famous for defeating Chen Nien-chin to secure a medal, though she lost to Busenaz Surmeneli in the semis.
 • Self-Correction: If the prompt implies a specific major achievement against a Cuban, it often refers to the high-stakes matches in amateur boxing,
 but per Olympic record, all are Bronze. Given the options, Lovlina is the most prominent recent medalist.
 Information Booster: 
 • Vijender Singh: India''s first Olympic medalist in boxing (Bronze, Beijing 2008). 
 • Mary Kom: Six-time World Champion and 2012 Olympic Bronze medalist. 
 Additional Knowledge: 
 • Amit Panghal (Option B): Won a Silver at the World Championships, but not an Olympic Silver. 
 • Cuba in Boxing: Cuba is considered a powerhouse in amateur boxing, and defeating a Cuban opponent is considered a major milestone in any
 boxer''s career.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Netaji Subhas National Institute of Sports is located in:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The Netaji Subhas National Institute of Sports is located in:', '["Patiala", "Lucknow", "Pune", "Kolkata"]'::jsonb, 0, 'The correct answer is (A) Patiala 
 Explanation: 
 • The Netaji Subhas National Institute of Sports (NSNIS), commonly known as the National Institute of Sports (NIS), is the academic wing of the
 Sports Authority of India (SAI) and Asia''s largest sports institute. 
 • It is located in the city of Patiala, Punjab, and is housed in the Old Moti Bagh Palace, which was the residence of the former Maharaja of Patiala.
 • The institute was established by the Government of India on May 7, 1961, with the objective of developing sports in the country on scientific lines
 and training coaches in various sports disciplines. 
 • In 1973, it was renamed to honor the great Indian freedom fighter Netaji Subhas Chandra Bose. 
 Information Booster: 
 • Hub of Excellence: The institute is known as the ''Mecca'' of Indian sports because it has produced numerous elite coaches who have trained
 Olympic and International medalists. 
 • Academic Programs: It offers various courses including a Diploma in Sports Coaching, Masters in Sports Medicine, and various certificate courses
 for sports officiating. 
 • Infrastructure: The campus spans over 268 acres and features state-of-the-art facilities for athletics, hockey, swimming, gymnastics, and more.
 Additional Knowledge: 
 • Lucknow (Option B): Lucknow houses a Regional Centre of the Sports Authority of India (SAI), but not the main NSNIS.
 • Pune (Option C): Pune is home to the Army Sports Institute (ASI) and the Balewadi Sports Complex, which are major sports hubs but distinct from
 NIS. 
 • Kolkata (Option D): While Netaji Subhas Chandra Bose was from Bengal and Kolkata has a SAI Eastern Centre (Salt Lake City), the premier
 National Institute of Sports is uniquely located in Patiala.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The term ‘polygenic inheritance’ refers to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The term ‘polygenic inheritance’ refers to:', '["One gene controlling multiple traits", "Multiple genes controlling one trait", "Mutation in a single gene", "Duplication of chromosomes"]'::jsonb, 1, 'The correct answer is (B) Multiple genes controlling one trait 
 Explanation: 
 • Polygenic inheritance occurs when a single character or trait is controlled by two or more genes. These genes may be located on the same or
 different chromosomes. 
 • Unlike Mendelian inheritance (where one gene usually determines one trait), polygenic traits do not show clear-cut differences. Instead, they show a
 continuous variation. 
 • Common examples in humans include height, skin color, eye color, and intelligence. For instance, skin color is not just ''black'' or ''white''; there
 is a wide range of shades because multiple genes contribute to melanin production. 
 Information Booster: 
 • Quantitative Traits: Polygenic traits are also called quantitative traits because the effect of each gene is cumulative.
 • Environmental Influence: Polygenic traits are often highly influenced by environmental factors (e.g., nutrition affecting height).
 Additional Knowledge: 
 • Pleiotropy (Option A): This is the opposite of polygenic inheritance, where one single gene influences multiple, seemingly unrelated phenotypic
 traits (e.g., Phenylketonuria or Sickle Cell Anemia). 
 • Mutation (Option C): A change in the DNA sequence of a gene. 
 • Aneuploidy/Polyploidy (Option D): Terms related to the change in the number of chromosomes, not the number of genes controlling a trait.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Read the statements below: 
 1.The Attorney General of India is appointed by the President of India. 
 2. The security deposit for contesting the Vice-President election is ₹15,000. 
 Which of the above statements is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Read the statements below: 
 1.The Attorney General of India is appointed by the President of India. 
 2. The security deposit for contesting the Vice-President election is ₹15,000. 
 Which of the above statements is/are correct?', '["Only statement 1", "Only statement 2", "Both statements 1 and 2", "Neither statement 1 nor 2"]'::jsonb, 2, 'The correct answer is (C) Both statements 1 and 2 
 Explanation: 
 • Statement 1: This is correct. Under Article 76 of the Indian Constitution, the Attorney General for India is appointed by the President. He must be
 a person who is qualified to be appointed a judge of the Supreme Court. 
 • Statement 2: This is correct. According to the Presidential and Vice-Presidential Elections Act, 1952, a candidate contesting for the office of the
 Vice-President (as well as the President) is required to make a security deposit of ₹15,000 with the Reserve Bank of India. This deposit is forfeited if
 the candidate fails to secure one-sixth of the total valid votes polled. 
 Information Booster: 
 • Attorney General: He is the highest law officer in the country. He has the right of audience in all courts in India and can participate in
 Parliamentary proceedings without the right to vote. 
 • Vice-Presidential Election: The electoral college consists of both elected and nominated members of both Houses of Parliament (unlike the
 Presidential election where nominated members don''t vote and state MLAs do). 
 Additional Knowledge: 
 • Both statements are factually accurate according to constitutional provisions and election laws. The security deposit amount was increased from
 ₹2,500 to ₹15,000 in 1997 to discourage non-serious candidates.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Train A leaves Station X at 5:00 AM at 50 km/h. Train B leaves Station Y at 7:30 AM at 80 km/h. Both trains move towards each other. Distance =
 500 km. When do they meet?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Train A leaves Station X at 5:00 AM at 50 km/h. Train B leaves Station Y at 7:30 AM at 80 km/h. Both trains move towards each other. Distance =
 500 km. When do they meet?', '["10:30 AM", "11:00 AM", "10:23 AM", "12:00 PM"]'::jsonb, 2, 'Given: 
 Speed of Train A = 50 
 Departure time of Train A = 5:00 AM 
 Speed of Train B = 80 
 Departure time of Train B = 7:30 AM 
 Distance = 500 
 Formula Used: 
 Distance = Speed×Time 
 Distance 
 Time = 
 Relative speed 
 Solution: 
 Time difference = 2.5 hours 
 Distance covered by A = 50×2.5 = 125 
 Remaining distance = 500−125 = 375 
 Relative speed = 50+80 = 130 
 375 75 
 Time to meet = = 
 130 26 
 75 
 ≈ 2.88 hours 
 26 
 0.88×60 ≈ 53 minutes 
 Meeting time = 7:30+2:53 = 10:23 AM 
 Final Answer: 
 10:23 AM', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A wholesaler marks up goods by 50% and gives 12% trade discount. Retailer marks up by 20% and offers 8% discount. Customer pays ₹12,216.
 What is wholesaler''s cost price approximately?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A wholesaler marks up goods by 50% and gives 12% trade discount. Retailer marks up by 20% and offers 8% discount. Customer pays ₹12,216.
 What is wholesaler''s cost price approximately?', '["\u20b98,000", "\u20b98,380", "\u20b99,070", "\u20b99,500"]'::jsonb, 1, 'Given: 
 Wholesaler markup = 50% 
 Wholesaler discount = 12% 
 Retailer markup = 20% 
 Retailer discount = 8% 
 Final price = 12216 
 Formula Used: 
 Markup Discount 
 SP = CP × 1+ × 1− 
 ( 100 ) ( 100 ) 
 Solution: 
 Let wholesaler CP = x 
 Retailer CP = x×1.5×0.88 = 1.32x 
 Customer SP = 1.32x×1.2×0.92 
 = 1.45728x 
 1.45728x = 12216 
 12216 
 x = 
 1.45728 
 x ≈ 8380 
 Final Answer: 
 ₹8380', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A traveller goes from City P to Q at 24 km/h in 5 hours. To complete it in 3 hours, by how much should speed increase?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A traveller goes from City P to Q at 24 km/h in 5 hours. To complete it in 3 hours, by how much should speed increase?', '["16 km/h", "20 km/h", "24 km/h", "28 km/h"]'::jsonb, 0, 'Given: 
 Speed = 24 km/h 
 Time = 5 hours 
 Required time = 3 hours 
 Formula Used: 
 Distance = Speed×Time 
 Solution: 
 Distance = 24×5 = 120 
 120 
 Required speed = = 40 
 3 
 Increase in speed = 40−24 = 16 
 Final Answer: 
 16km/h', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The number of workers in two departments X and Y with different experience levels is shown in the table:
 Experience LevelDept XDept Y 
 < 5 years 8 6 
 5-10 years 12 10 
 > 10 years 5 4 
 What is the ratio of workers with < 10 years experience in Dept X to Dept Y?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The number of workers in two departments X and Y with different experience levels is shown in the table:
 Experience LevelDept XDept Y 
 < 5 years 8 6 
 5-10 years 12 10 
 > 10 years 5 4 
 What is the ratio of workers with < 10 years experience in Dept X to Dept Y?', '["2:1", "20:6", "4:3", "5:4"]'::jsonb, 3, 'Formula Used: 
 Required ratio = Total of Dept X : Total of Dept Y 
 Solution: 
 Dept X (<10 years) = 8+12 = 20 
 Dept Y (<10 years) = 6+10 = 16 
 Ratio = 20 : 16 = 5 : 4', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P, Q, and R invest ₹50,000, ₹75,000, and ₹1,00,000 respectively for 1 year. What is Q''s share in ₹60,000 profit?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'P, Q, and R invest ₹50,000, ₹75,000, and ₹1,00,000 respectively for 1 year. What is Q''s share in ₹60,000 profit?', '["\u20b916,000", "\u20b918,000", "\u20b920,000", "\u20b922,000"]'::jsonb, 2, 'Given: 
 Investment of P = 50000 
 Investment of Q = 75000 
 Investment of R = 100000 
 Total profit = 60000 
 Concept Used: 
 Profit divided in the ratio of investments 
 Formula Used: 
 Individual investment 
 Share = ×Total profit 
 Total investment 
 Solution: 
 50000 : 75000 : 100000 = 2 : 3 : 4 
 Sum of ratio = 2+3+4 = 9 
 3 
 Q’s share = ×60000 
 9 
 = ₹20000 
 Final Answer: 
 ₹20000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'One grain is sold for ₹84/kg at 20% profit. Another is sold for ₹72/kg at 20% profit. Mixed in ratio 3:2 and sold at ₹78/kg, what is the profit/loss
 percentage?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'One grain is sold for ₹84/kg at 20% profit. Another is sold for ₹72/kg at 20% profit. Mixed in ratio 3:2 and sold at ₹78/kg, what is the profit/loss
 percentage?', '["10% profit", "15.15% loss", "18.18% profit", "20% profit"]'::jsonb, 2, 'Given: 
 SP of first grain = 84 
 Profit = 20% 
 SP of second grain = 72 
 Profit = 20% 
 Ratio = 3 : 2 
 SP of mixture = 78 
 Concept Used: 
 Profit-loss and alligation 
 Formula Used: 
 SP ×100 
 CP = 
 100+Profit% 
 SP −CP 
 Profit % = ×100 
 CP 
 Solution: 
 84×100 
 CP = = 70 
 1 
 120 
 72×100 
 CP = = 60 
 2 
 120 
 3×70+2×60 
 Mean CP = 
 5 
 330 
 = = 66 
 5 
 Profit = 78−66 = 12 
 12 
 Profit % = ×100 = 18.18% 
 66 
 Final Answer: 
 18.18%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'X can do a job in 10 days, Y in 15 days. They work together for 4 days. What part of work remains?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'X can do a job in 10 days, Y in 15 days. They work together for 4 days. What part of work remains?', '["1/6", "1/5", "1/4", "1/3"]'::jsonb, 3, 'Given: 
 X can do the work in 10 days 
 Y can do the work in 15 days 
 They work together for 4 days 
 Formula Used: 
 Work = Efficiency×Time 
 Solution: 
 LCM of 10 and 15 = 30 
 Total work = 30 units 
 30 
 Work of X in 1 day = = 3 
 10 
 30 
 Work of Y in 1 day = = 2 
 15 
 Combined work in 1 day = 3+2 = 5 
 Work done in 4 days = 4×5 = 20 
 Work remaining = 30−20 = 10 
 10 1 
 Part remaining = = 
 30 3 
 Final Answer: 
 1 
 3 
 (0.2×0.2×0.2+0.04×0.04×0.04)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the value of ? 
 (0.4×0.4×0.4+0.08×0.08×0.08)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the value of ? 
 (0.4×0.4×0.4+0.08×0.08×0.08)', '["0.015", "0.125", "0.035", "0.145"]'::jsonb, 1, 'G iven: 
 (0.2×0.2×0.2+0.04×0.04×0.04) 
 (0.4×0.4×0.4+0.08×0.08×0.08) 
 Solution: 
 (0.2×0.2×0.2+0.04×0.04×0.04) 
 (0.4×0.4×0.4+0.08×0.08×0.08) 
 (1) 3 +( 1 ) 3 
 ( 5 25 ) 
 = 
 (2) 3 +( 2 ) 3 
 ( 5 25 ) 
 ( 1 + 1 ) 
 = 125 15625 
 ( 8 + 8 ) 
 125 15625 
 ( 125 + 1 ) 
 = 15625 15625 
 ( 1000 + 8 ) 
 15625 15625 
 126 
 = 15625 
 1008 
 15625 
 126 
 = 
 1008 
 1 
 = 
 8 
 = 0.125', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A merchant mixes 50 kg of rice costing ₹60/kg with another variety costing ₹90/kg. He sells at ₹75/kg with 8% profit. How much of the second
 variety(approximate) did he mix?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A merchant mixes 50 kg of rice costing ₹60/kg with another variety costing ₹90/kg. He sells at ₹75/kg with 8% profit. How much of the second
 variety(approximate) did he mix?', '["10 kg", "15 kg", "23 kg", "25 kg"]'::jsonb, 2, 'Given: 
 Quantity of first variety = 50 
 Cost of first variety = 60 
 Cost of second variety = 90 
 Selling price of mixture = 75 
 Profit = 8% 
 Formula Used: 
 Profit 
 SP = CP × 1+ 
 ( 100 ) 
 ∑(Cost×Quantity) 
 Mean CP = 
 ∑Quantity 
 Solution: 
 75 = CP ×1.08 
 75 
 CP = = 69.44 
 1.08 
 Let second quantity = x 
 50×60+90x 
 = 69.44 
 50+x 
 3000+90x = 69.44(50+x) 
 3000+90x = 3472+69.44x 
 20.56x = 472 
 472 
 x = ≈ 23 
 20.56 
 Final Answer: 
 23 
 Exam - Hall Method:', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'M and N invest ₹80,000 and ₹1,20,000 respectively. After one year, profit including 8% simple interest on capital is ₹30,000. What is M''s share?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'M and N invest ₹80,000 and ₹1,20,000 respectively. After one year, profit including 8% simple interest on capital is ₹30,000. What is M''s share?', '["\u20b910,800", "\u20b912,000", "\u20b913,400", "\u20b914,400"]'::jsonb, 1, 'Given: 
 Investment of M = 80000 
 Investment of N = 120000 
 Rate of interest = 8% 
 Time = 1 year 
 Total profit = 30000 
 Formula Used: 
 P ×R×T 
 SI = 
 100 
 Solution: 
 80000×8 
 Interest of M = = 6400 
 100 
 120000×8 
 Interest of N = = 9600 
 100 
 Total interest = 16000 
 Remaining profit = 30000−16000 = 14000 
 ratio of investment M : N = 80000 : 120000 = 2 : 3 
 14000×2 
 M’s share of remaining profit = = 5600 
 5 
 Total share of M = 6400+5600 = ₹12000 
 Final Answer: 
 ₹12000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Three numbers are such that when the average of any two is added to the third, the results are 200, 180, and 160. What is the average of the three
 numbers?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Three numbers are such that when the average of any two is added to the third, the results are 200, 180, and 160. What is the average of the three
 numbers?', '["80", "85", "90", "95"]'::jsonb, 2, 'Given: 
 a+b 
 +c = 200 
 2 
 b+c 
 +a = 180 
 2 
 c+a 
 +b = 160 
 2 
 Formula Used: 
 a+b+c 
 Average = 
 3 
 Solution: 
 a+b+2c 
 = 200 
 2 
 2a+b+c 
 = 180 
 2 
 a+2b+c 
 = 160 
 2 
 (a+b+2c)+(2a+b+c)+(a+2b+c) 
 = 540 
 2 
 4(a+b+c) 
 = 540 
 2 
 a+b+c = 270 
 270 
 Average = = 90 
 3 
 Final Answer: 
 90', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A store sold 3 items with selling prices in ratio 4:5:6. Profit/loss: 25% profit, 15% loss, 20% profit respectively. What is approximate total profit/loss
 percentage?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A store sold 3 items with selling prices in ratio 4:5:6. Profit/loss: 25% profit, 15% loss, 20% profit respectively. What is approximate total profit/loss
 percentage?', '["6.5% profit", "8.52% loss", "10% profit", "10% loss"]'::jsonb, 0, 'Given: 
 Selling price ratio = 4 : 5 : 6 
 Profit on 1st item = 25% 
 Loss on 2nd item = 15% 
 Profit on 3rd item = 20% 
 Formula Used: 
 SP ×100 
 CP = 
 100±Profit/Loss% 
 SP −CP 
 Overall % = ×100 
 CP 
 Solution: 
 Let selling prices be 4x,5x,6x 
 4x×100 
 CP = = 3.2x 
 1 
 125 
 5x×100 
 CP = = 5.88x 
 2 
 85 
 6x×100 
 CP = = 5x 
 3 
 120 
 SP = 15x 
 CP = 3.2x+5.88x+5x = 14.08x 
 Profit = 15x−14.08x = 0.92x 
 0.92x 
 Profit % = ×100 ≈ 6.5% 
 14.08x 
 Final Answer: 
 6.5%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the compound interest on ₹12,000 at 8% per annum for 2 years 6 months, compounded annually.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Find the compound interest on ₹12,000 at 8% per annum for 2 years 6 months, compounded annually.', '["\u20b92,000", "\u20b92,140.8", "\u20b92,556.67", "\u20b92,500"]'::jsonb, 2, 'Given: 
 P = 12000 
 r = 8% per annum 
 Time = 2 years 6 months 
 Compounded annually 
 Formula Used: 
 r n 
 A = P 1+ 
 ( 100 ) 
 r×t 
 A = A 1+ 
 n 
 ( 100 ) 
 CI = A−P 
 Solution: 
 A = 12000(1.08)2 
 2 
 = 12000×1.1664 
 = 13996.8 
 8× 1 
 A = 13996.8 1+ 2 
 ( 100 ) 
 = 13996.8×1.04 
 = 14556.67 
 CI = 14556.67−12000 = 2556.67 
 Final Answer: 
 2556.67', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A certain amount invested at 15% compound interest per annum, compounded annually, becomes ₹4,235 in 2 years. What is 120% of the
 principal?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A certain amount invested at 15% compound interest per annum, compounded annually, becomes ₹4,235 in 2 years. What is 120% of the
 principal?', '["\u20b93,080", "\u20b93,200", "\u20b93,500", "\u20b93,840"]'::jsonb, 3, 'Given: 
 A = 4235 
 r = 15% 
 n = 2 years 
 Formula Used: 
 r n 
 A = P 1+ 
 ( 100 ) 
 120 
 120% of P = ×P 
 100 
 Solution: 
 4235 = P(1.15)2 
 4235 = 1.3225P 
 4235 
 P = = 3200 
 1.3225 
 120% of P = 1.2×3200 
 = 3840 
 Final Answer: 
 3840 
 1 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the product: 1.5×3 × 
 3 5') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Find the product: 1.5×3 × 
 3 5', '["2.0", "2.5", "3.0", "3.5"]'::jsonb, 0, 'Given: 
 1 2 
 1.5×3 × 
 3 5 
 Solution: 
 1 2 
 1.5×3 × 
 3 5 
 3 10 2 
 = × × 
 2 3 5 
 2 
 = 5× 
 5 
 = 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Table - Sales of 3 Items over 3 Months 
 ItemJanFeb Mar 
 X 150180 170 
 Y 120110 130 
 Z 200210 190 
 Which item had the highest average sales?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Table - Sales of 3 Items over 3 Months 
 ItemJanFeb Mar 
 X 150180 170 
 Y 120110 130 
 Z 200210 190 
 Which item had the highest average sales?', '["X", "Y", "Z", "X and Z equal"]'::jsonb, 2, 'Formula Used: 
 Sum of observations 
 Average = 
 Number of observations 
 Solution: 
 Item X total = 150+180+170 = 500 
 500 
 Average of X = = 166.67 
 3 
 Item Y total = 120+110+130 = 360 
 360 
 Average of Y = = 120 
 3 
 Item Z total = 200+210+190 = 600 
 600 
 Average of Z = = 200 
 3 
 Final Answer: 
 Item Z', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A company organized training for 120 employees and 15 supervisors. Each employee got a kit with items equal to 12% of total employees. Each
 supervisor got a kit with items equal to 20% of total employees. How many total kit items were distributed?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A company organized training for 120 employees and 15 supervisors. Each employee got a kit with items equal to 12% of total employees. Each
 supervisor got a kit with items equal to 20% of total employees. How many total kit items were distributed?', '["1800", "2088", "2100", "2408"]'::jsonb, 1, 'Given: 
 Employees = 120 
 Supervisors = 15 
 Employee kit = 12% of total employees 
 Supervisor kit = 20% of total employees 
 Formula Used: 
 Percentage 
 Percentage value = ×Total 
 100 
 Solution: 
 12% of 120 = 14.4 
 Total employee items = 120×14.4 = 1728 
 20% of 120 = 24 
 Total supervisor items = 15×24 = 360 
 Total items = 1728+360 = 2088 
 Final Answer: 
 2088', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A 50-litre mixture of oil and water has 16% water. How many litres of oil must be added to make water content 10%?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A 50-litre mixture of oil and water has 16% water. How many litres of oil must be added to make water content 10%?', '["10 litres", "15 litres", "20 litres", "30 litres"]'::jsonb, 3, 'Given: 
 Total mixture = 50 
 Water percentage = 16% 
 Required water percentage = 10% 
 Formula Used: 
 Part 
 Percentage = ×100 
 Whole 
 Solution: 
 16 
 Initial water = ×50 = 8 
 100 
 Let oil added = x 
 New mixture = 50+x 
 8 
 ×100 = 10 
 50+x 
 8 1 
 = 
 50+x 10 
 50+x = 80 
 x = 30 
 Final Answer: 
 30L 
 Exam Hall Method:', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'X and Y complete a task in 14 days, Y and Z in 18 days. X works 6 days, Y works 8 days, Z works 12 days to complete it. How many days for Z
 alone(approximate)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'X and Y complete a task in 14 days, Y and Z in 18 days. X works 6 days, Y works 8 days, Z works 12 days to complete it. How many days for Z
 alone(approximate)?', '["20 days", "22 days", "28 days", "30 days"]'::jsonb, 1, 'Given: 
 X +Y can do the work in 14 days 
 Y +Z can do the work in 18 days 
 X works 6 days, Y works 8 days, Z works 12 days 
 Formula Used: 
 Work = Efficiency×Time 
 Solution: 
 LCM(14,18) = 126 
 Total work = 126 
 126 
 X +Y = = 9 
 14 
 126 
 Y +Z = = 7 
 18 
 x+y = 9, y +z = 7 
 6x+8y +12z = 126 
 6(9−y)+8y +12(7−y) = 126 
 138−10y = 126 
 y = 1.2 
 z = 7−1.2 = 5.8 
 126 
 Days for Z alone = ≈ 22 
 5.8 
 Final Answer: 
 22', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A circular park with 8 m diameter is surrounded by 0.5 m wide path. What is the percentage increase in area?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A circular park with 8 m diameter is surrounded by 0.5 m wide path. What is the percentage increase in area?', '["40%", "26.66%", "26.56%", "65%"]'::jsonb, 2, 'Given: 
 Diameter of park = 8 
 r = 4 
 Width of path = 0.5 
 R = 4.5 
 Formula Used: 
 Area of circle = πr2 
 Increase 
 Percentage increase = ×100 
 Original 
 Solution: 
 Original area = π ×42 = 16π 
 New area = π ×4.52 = 20.25π 
 Increase = 20.25π −16π = 4.25π 
 4.25π 
 Percentage increase = ×100 
 16π 
 4.25 
 = ×100 
 16 
 = 26.56% 
 Final Answer: 
 26.56%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find y-intercept of 5x + 3y = 15.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Find y-intercept of 5x + 3y = 15.', '["3", "4", "5", "6"]'::jsonb, 2, 'Given: 
 5x+3y = 15 
 Concept Used: 
 At y-intercept, x = 0 
 Formula Used: 
 x = 0 
 Solution: 
 5(0)+3y = 15 
 3y = 15 
 y = 5 
 Final Answer: 
 5', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sector with radius 12 cm has area 132 cm². Find the central angle.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A sector with radius 12 cm has area 132 cm². Find the central angle.', '["105\u00b0", "110\u00b0", "115\u00b0", "120\u00b0"]'::jsonb, 0, 'Given: 
 r = 12 
 Area = 132 
 Concept Used: 
 Area of a sector of a circle 
 Formula Used: 
 θ 
 Area = ×πr2 
 360 
 Solution: 
 θ 
 132 = ×π ×122 
 360 
 θ 
 132 = ×144π 
 360 
 132×360 
 θ = 
 144π 
 330 
 θ = 
 π 
 330×7 
 θ = 
 22 
 θ = 105∘ 
 Final Answer: 
 105∘', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A circular board radius 3 m. Painting costs ₹50/m². If 15% is unpainted, what is total cost?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A circular board radius 3 m. Painting costs ₹50/m². If 15% is unpainted, what is total cost?', '["\u20b91185", "\u20b91202", "\u20b91275", "\u20b91350"]'::jsonb, 1, 'Given: 
 r = 3 
 Cost per m2 = 50 
 Unpainted area = 15% 
 Formula Used: 
 Area of circle = πr2 
 Painted area = 85%×Total area 
 Cost = Painted area×Rate 
 Solution: 
 Total area = π ×32 = 9π 
 Painted area = 0.85×9π = 7.65π 
 22 
 7.65× = 24.04 
 7 
 Total cost = 24.04×50 = 1202 
 Final Answer: 
 ₹1202 
 1 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Given x + = 5, find x³ + 
 x x3') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Given x + = 5, find x³ + 
 x x3', '["100", "110", "120", "125"]'::jsonb, 1, 'Given: 
 1 
 x+ = 5 
 x 
 Formula Used: 
 3 
 1 1 1 
 x+ = x3 + +3 x+ 
 ( x ) x3 ( x ) 
 Solution: 
 3 
 1 
 x+ = 53 = 125 
 ( x ) 
 1 1 
 x3 + +3 x+ = 125 
 x3 ( x ) 
 1 
 x3 + +15 = 125 
 x3 
 1 
 x3 + = 110 
 x3 
 Final Answer: 
 110', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '0.2 + 0.02 + 0.002 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', '0.2 + 0.02 + 0.002 = ?', '["0.220", "0.222", "0.224", "0.226"]'::jsonb, 1, 'Given: 
 0.2+0.02+0.002 
 Solution: 
 0.2+0.02+0.002 
 = 0.22+0.002 
 = 0.222', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This is why it is widely used for tasks such as spam detection, speech recognition, and disease prediction.
 2. Data science involves extracting useful insights from data using statistical methods and computational tools.
 3. By examining large datasets, it uncovers hidden trends and supports better decision-making. 
 4. Rather than relying on guesses, analysts work with evidence drawn from real-world data.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. This is why it is widely used for tasks such as spam detection, speech recognition, and disease prediction.
 2. Data science involves extracting useful insights from data using statistical methods and computational tools.
 3. By examining large datasets, it uncovers hidden trends and supports better decision-making. 
 4. Rather than relying on guesses, analysts work with evidence drawn from real-world data.', '["2, 4, 3, 1", "4, 3, 2, 1", "3, 4, 2, 1", "2, 3, 4, 1"]'::jsonb, 0, 'The correct option is (a). 
 Step-by-step explanation: 
 To make a coherent paragraph, we start with a definition, then explain the approach, then describe the benefit, and finally conclude with applications
 introduced by ''This is why''. 
 Sentence 2 is the correct opening because it defines what data science is. 
 Sentence 4 follows naturally because it contrasts data science with guessing and explains the evidence-based approach.
 Sentence 3 then adds the main benefit: examining large datasets reveals trends and improves decision-making.
 Sentence 1 is the conclusion because ''This is why'' refers back to the benefits and then lists practical uses.
 Thus, the correct sequence is 2, 4, 3, 1. 
 Information booster: A concluding sentence often beginsC woipthyr liignhkti n©g 2p0h2ra6s Aesd ldikae2 4''T7his is why'', ''Therefore'', or ''Hence'', which signals that examples or
 outcomes will follow. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 It is high time you must follow a proper routine.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 It is high time you must follow a proper routine.', '["followed a proper routine", "must have followed a proper routine", "follow a proper routine", "will follow a proper routine"]'::jsonb, 0, 'The correct option is (a). 
 Step-by-step explanation: 
 The expression It is high time is used to show that something should have been done earlier and now it is urgent or overdue. In English grammar,
 after It is high time, we generally use the simple past tense to express present necessity or advice.
 Therefore, the correct replacement of the highlighted part is followed a proper routine. 
 Correct sentence: It is high time you followed a proper routine. 
 Grammatical rule used: After ''It is high time'', use past simple (V2) to express that an action is overdue.
 Example: It is high time you started preparing for the exam. 
 Why other options are incorrect: 
 Option (B): ''must have followed'' indicates past deduction/assumption, not advice or overdue action.
 Option (C): present tense is not the standard structure after ''high time'' in exam grammar. 
 Option (D): future tense does not fit the meaning of overdue necessity. 
 Information booster: ''High time'' is followed by past tense, but the meaning is present: it suggests the action should be done now because it is late.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: OBLITERATE') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: OBLITERATE', '["Erase", "Foster", "Annihilate", "Extinguish"]'::jsonb, 1, 'The correct option is (b). 
 Step-by-step explanation: 
 The word OBLITERATE means to destroy something completely so that nothing remains, or to wipe out all traces of it. (Hindi meaning: पूरी तरह नष्ट
 करना / िमटा देना) 
 We need the antonym, i.e., a word that gives the opposite meaning: to build up, support, promote, or help something grow.
 Why option (b) is correct: 
 Foster means to encourage, promote, develop, or nurture something. It is the direct opposite of destroying completely. (Hindi meaning: बढ़ावा देना /
 पोिषत करना) 
 Example (given word): The fire threatened to obliterate the entire village. 
 Example (correct antonym): Good teachers foster confidence in their students. 
 Synonyms of OBLITERATE: destroy, erase, wipe out, annihilate 
 Antonyms of OBLITERATE: foster, preserve, protect, build 
 Meanings of all the other given options: 
 Option (A) Erase: to remove writing/marks; wipe out (Hindi meaning: िमटा देना) (This is similar to obliterate, not opposite.)
 Option (C) Annihilate: to destroy completely (Hindi meaning: पूरी तरह नष्ट करना) (This is a strong synonym.)
 Option (D) Extinguish: to put out (a fire/light); end completely (Hindi meaning: बुझा देना / समाप्त कर देना) (This also relates to ending or
 destroying.) 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Had I been aware of the delay, I will start earlier.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Had I been aware of the delay, I will start earlier.', '["would have started earlier", "would start earlier", "had started earlier", "would started earlier"]'::jsonb, 0, 'The correct option is (a). 
 Step-by-step explanation: 
 The sentence begins with Had I been aware..., which is an inverted form of If I had been aware.... This is a classic third conditional structure used for
 unreal situations in the past. 
 Third Conditional Rule: 
 If-clause (past unreal): If + past perfect (had + V3) 
 Main clause (result): would have + V3 
 Therefore, the correct replacement is would have started earlier, because the awareness did not happen in the past, and the earlier start is an unreal
 past result. 
 Correct sentence: Had I been aware of the delay, I would have started earlier. 
 Grammatical rule used: Third conditional (unreal past condition and unreal past result). 
 Example: If she had studied harder, she would have passed the exam. 
 Why other options are incorrect: 
 Option (B): ''would start'' is used for second conditional (present unreal), not for a past condition.
 Option (C): ''had started'' cannot stand as the result clause; it does not match the required conditional structure.
 Option (D): grammatically incorrect; after ''would'' we use base form or ''have + V3'' (would have started).
 Information booster: The inverted form ''Had + subject + V3'' is a formal alternative to ''If + subject + had + V3''. It always signals a third conditional
 meaning. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech: 
 She said, “Finish it right now.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech: 
 She said, “Finish it right now.”', '["She said to finish it instantly.", "She told to finish it then.", "She told me to finish it immediately.", "She told me finish it right now."]'::jsonb, 2, 'The correct option is (c). 
 Step-by-step explanation: 
 The direct speech sentence “Finish it right now.” is an imperative (command). When converting an imperative sentence into indirect speech, we
 generally use: 
 told/ordered/asked + object + to + base verb 
 Also, time expressions change according to the reporting context. The phrase right now is commonly changed to immediately/at once/then. Here,
 immediately conveys the meaning clearly and formally. 
 Why option (c) is correct: It correctly uses told + object (me) + to + verb and changes the time expression suitably: She told me to finish it
 immediately. 
 Why other options are incorrect: 
 Option (A): missing object after ''said''; imperative reporting generally requires ''told + object''.
 Option (B): ''told'' cannot be used without an object; also the structure is incomplete. 
 Option (D): missing ''to'' before the verb; also ''right now'' is not appropriately shifted for indirect speech in formal transformation.
 Example: Direct: He said, “Close the door.” Indirect: He told me to close the door. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 The committee issued several directives, none of _______ were implemented.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 The committee issued several directives, none of _______ were implemented.', '["that", "them", "which", "whom"]'::jsonb, 2, 'The correct option is (c). 
 Step-by-step explanation: 
 This sentence requires a relative pronoun after the phrase none of. We refer back to directives (things), so we use which for non-living objects.
 The correct structure is: none of which (meaning: not one of those directives). Therefore, the complete sentence is: The committee issued several
 directives, none of which were implemented. 
 Why other options are incorrect: 
 Option (A) that: ''none of that'' is not used as a relative construction in this context. 
 Option (B) them: ''none of them'' can be used, but the sentence already has a clause structure expecting a relative pronoun connecting to ''were
 implemented'' in a formal test pattern; ''none of them were implemented'' would require a different punctuation/structure.
 Option (D) whom: used for people, not for ''directives''. 
 Example: She bought many books, none of which were useful for the exam. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech: 
 The manager remarked that employees needed to submit their reports by Monday.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech: 
 The manager remarked that employees needed to submit their reports by Monday.', '["\u201cEmployees need to submit their reports by Monday,\u201d the manager remarked.", "\u201cEmployees needed to submit their reports by Monday,\u201d the manager said.", "\u201cSubmit your reports by Monday,\u201d the manager ordered.", "\u201cYou were to submit your reports by Monday,\u201d the manager said."]'::jsonb, 0, 'The correct option is (a). 
 Step-by-step explanation: 
 The given sentence is in indirect speech (reported speech): The manager remarked that employees needed to submit their reports by Monday.
 To convert to direct speech, we place the reported statement inside quotation marks and keep the reporting clause with the same reporting verb
 (remarked). 
 Important rule: Although reported speech often shows backshift (need to needed), direct speech can use the present form (need) when the
 requirement is still valid or the speaker is stating a continuing obligation. In exam-style transformation, option (a) best preserves the meaning and
 tone of a remark about a deadline. 
 Why option (a) is correct: It correctly uses quotation marks, keeps the reporting verb remarked, and expresses the deadline as a current requirement:
 Employees need to submit their reports by Monday. 
 Why other options are incorrect: 
 Option (B): changes the reporting verb (remarked to said) and keeps ''needed'', which may sound less natural as direct speech for an
 instruction that is still active. 
 Option (C): changes the sentence into an order/imperative (''Submit...'') which is stronger than ''remarked'' and changes the tone.
 Option (D): uses a different structure (''You were to...'') which alters the original statement and focus.
 Example of the rule: Indirect: He said that the train leaves at 6. Direct: He said, “The train leaves at 6.” (No backshift when the fact is still true.)
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 Her interpretation was diametrically ________ to the accepted doctrine.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 Her interpretation was diametrically ________ to the accepted doctrine.', '["adverse", "averse", "inverse", "opposed"]'::jsonb, 3, 'The correct option is (d). 
 Step-by-step explanation: 
 The phrase diametrically opposed is a fixed and commonly tested collocation in competitive exams. It means completely opposite or directly
 contrary to something. 
 So, the correct sentence is: Her interpretation was diametrically opposed to the accepted doctrine. 
 Meaning of the correct word: Opposed means being against something; contrary in opinion or position. (Hindi meaning: िवरोधी / िवपरीत)
 Example: His views were diametrically opposed to the policy of the organization. 
 Why other options are incorrect: 
 Option (A) adverse: harmful or unfavorable (Hindi meaning: प्रितकू ल / नुकसानदायक). It does not form the standard collocation with
 diametrically in this context. 
 Option (B) averse: strongly disliking or unwilling (Hindi meaning: िवरक्त / अिनुक). It usually takes ''to'' (averse to), but it does not mean
 ''completely opposite'' here. 
 Option (C) inverse: reversed in position, order, or relation (Hindi meaning: उा / प्रितलोम). It is more mathematical/logical and not idiomatic
 with diametrically in this sentence. 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. The key aim of this process is to make items safer to consume by reducing germs and impurities. 
 2. Food preservation refers to techniques used to keep perishable items from spoiling quickly. 
 3. These techniques may include drying, freezing, canning, and methods like salting or pickling. 
 4. Moreover, it helps retain quality, improves storage duration, and reduces overall food waste.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. The key aim of this process is to make items safer to consume by reducing germs and impurities. 
 2. Food preservation refers to techniques used to keep perishable items from spoiling quickly. 
 3. These techniques may include drying, freezing, canning, and methods like salting or pickling. 
 4. Moreover, it helps retain quality, improves storage duration, and reduces overall food waste.', '["2, 3, 1, 4", "1, 2, 3, 4", "1, 4, 3, 2", "4, 2, 1, 3"]'::jsonb, 0, 'The correct option is (a). 
 Step-by-step explanation: 
 To form a coherent paragraph, we arrange the sentences in a logical flow: definition first, then details/examples, then purpose, and finally an
 additional benefit introduced by ''Moreover''. 
 Sentence 2 is the best opening because it introduces and defines the topic: what food preservation means.
 Sentence 3 logically follows because it explains the techniques mentioned in the definition (drying, freezing, canning, etc.).
 Sentence 1 then states the key aim of the process, which is a natural continuation after listing methods.
 Sentence 4 starts with ''Moreover'', adding extra advantages (quality, storage duration, reduced waste), so it fits best at the end.
 Thus, the correct order is 2, 3, 1, 4. 
 Information booster: Words like ''Moreover'', ''Therefore'', ''However'', and ''Thus'' usually signal continuation or conclusion and often help identify the
 ending part of a paragraph. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 It was not only the scattering of administrative authority across multiple agencies (1)/ that weakened coordinated policy-making, but the rigidity
 built into intersecting compliance frameworks (2)/ which, though intended to preserve procedural independence, (3)/ end up stalling inter-
 departmental coordination completely. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 It was not only the scattering of administrative authority across multiple agencies (1)/ that weakened coordinated policy-making, but the rigidity
 built into intersecting compliance frameworks (2)/ which, though intended to preserve procedural independence, (3)/ end up stalling inter-
 departmental coordination completely. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 3, 'The correct option is (d). 
 Step-by-step explanation: 
 The sentence uses the correlative structure not only ... but also (here implied as not only ... but ...). In such structures, the verb must agree with the
 subject and the sentence must maintain grammatical consistency. 
 In this sentence, the second subject is the rigidity, which is singular. The relative clause refers to this singular noun and ends with the verb phrase in
 part (4): end up stalling. 
 Error in part (4): The verb should agree with the singular subject rigidity. Therefore, it should be ends up stalling, not end up stalling.
 Correct sentence (key correction): ... the rigidity ... ends up stalling inter-departmental coordination completely.
 Grammatical rule used: Subject-verb agreement: a singular subject takes a singular verb (ends), and a plural subject takes a plural verb (end).
 Example: The policy ends up causing confusion. (Singular subject: policy) 
 Information booster: In long sentences with intervening phrases and clauses, always locate the true subject (here, ''rigidity'') before choosing the verb
 form. 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Change the following from active to passive: 
 The panel had been reviewing sensitive proposals when the alarm sounded.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Change the following from active to passive: 
 The panel had been reviewing sensitive proposals when the alarm sounded.', '["Sensitive proposals had had been reviewed by the panel when the alarm sounded.", "Sensitive proposals had been being reviewed by the panel when the alarm sounded.", "Sensitive proposals had be being reviewed by the panel when the alarm sounded.", "Sensitive proposals had reviewed by the panel when the alarm sounded."]'::jsonb, 1, 'The correct option is (b). 
 Step-by-step explanation: 
 The active sentence is in Past Perfect Continuous form: had been reviewing. It indicates an action that was continuing in the past up to another past
 event (the alarm sounded). 
 To convert Past Perfect Continuous (Active) into Passive, we follow this structure: 
 Active voice: Subject + had been + V1-ing + Object 
 Passive voice: Object + had been being + V3 + by + Subject 
 Here, the object is sensitive proposals, and the subject is the panel. So, the passive form becomes: Sensitive proposals had been being reviewed by
 the panel when the alarm sounded. 
 Why other options are incorrect: 
 Option (A): uses incorrect double auxiliary (had had been) and wrong structure. 
 Option (C): grammatically incorrect phrase (had be being). 
 Option (D): missing required auxiliaries; incorrect passive construction. 
 Example of the same rule: Active: They had been preparing the file. Passive: The file had been being prepared by them.
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 No sooner _________ the report released than the media erupted with criticism.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 No sooner _________ the report released than the media erupted with criticism.', '["was", "had", "were", "have"]'::jsonb, 0, 'The correct option is (a). 
 Step-by-step explanation: 
 The structure No sooner ... than is used to show that one action happened immediately after another. It requires inversion (auxiliary verb comes
 before the subject), similar to a question structure. 
 Here, the sentence is in the past, and the report is singular. The correct pattern is: 
 No sooner + was/were + subject + V3 + than + past verb 
 So the correct sentence becomes: No sooner was the report released than the media erupted with criticism.
 Why other options are incorrect: 
 Option (B) had: With ''had'', the correct form would typically be had the report been released (past perfect passive), but the given sentence
 has only ''the report released'' without ''been'', so ''had'' does not fit the provided structure. 
 Option (C) were: ''Were'' is plural; ''report'' is singular. 
 Option (D) have: present perfect auxiliary does not match the past narrative (''erupted''). 
 Example: No sooner was the bell rung than the students rushed out. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 The guideline seeks to neither prosecute minor violations (1)/ nor to overlook repeated breaches (2)/ arising from procedural confusion (3)/ rather
 than deliberate misconduct. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 The guideline seeks to neither prosecute minor violations (1)/ nor to overlook repeated breaches (2)/ arising from procedural confusion (3)/ rather
 than deliberate misconduct. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 0, 'The correct option is (a). 
 Step-by-step explanation: 
 The sentence uses the correlative conjunction pair neither ... nor, which requires parallel structure. This means the grammatical form after ''neither''
 must match the form after ''nor''. 
 In the sentence, part (1) is: seeks to neither prosecute. Here, the placement of to is incorrect for parallelism with the later phrase nor to overlook. In
 standard formal usage, we write either: 
 The guideline seeks neither to prosecute ... nor to overlook ... 
 Or: The guideline seeks to prosecute neither ... nor to overlook ... (less common) 
 Thus, the error lies in part (1) because it breaks the correct parallel structure of ''neither ... nor''.
 Correct sentence (preferred): The guideline seeks neither to prosecute minor violations nor to overlook repeated breaches arising from procedural
 confusion rather than deliberate misconduct. 
 Grammatical rule used: Parallelism with correlative conjunctions: ''neither'' and ''nor'' must join similar grammatical elements (both infinitives, both
 nouns, etc.). 
 Example: She decided neither to call him nor to text him. 
 Information booster: In exams, errors with ''neither...nor'' often appear due to misplaced ''to'' or mismatched verb forms. Always check that both sides
 have the same structure. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: INFANTILE') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: INFANTILE', '["Sophisticated", "Seasoned", "Puerile", "Mature"]'::jsonb, 2, 'The correct option is (c). 
 Step-by-step explanation: 
 The word INFANTILE means childish, immature, or resembling the behavior of a very young child. It is often used negatively to indicate a lack of
 maturity and seriousness. (Hindi meaning: बचकाना / अपरपक्व) 
 Example (given word): His infantile jokes made the meeting uncomfortable. 
 The most appropriate synonym is PUERILE, which also means childish and silly in an immature way. (Hindi meaning: बचकाना / मूखतापूण रूप से
 अपरपक्व) 
 Example (correct synonym): She was annoyed by his puerile arguments. 
 Synonyms of INFANTILE: childish, immature, puerile, babyish 
 Antonyms of INFANTILE: mature, adult, sophisticated, sensible 
 Meanings of all the other given options: 
 Option (A) Sophisticated: refined, cultured, advanced in taste or style (Hindi meaning: परृ त / सुसंृ त)
 Option (B) Seasoned: experienced and skilled (Hindi meaning: अनुभवी) 
 Option (D) Mature: fully developed; showing adult judgment (Hindi meaning: परपक्व) 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 A report is submitted to the supervisor by the intern every Monday.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 A report is submitted to the supervisor by the intern every Monday.', '["The supervisor submits a report to the intern every Monday.", "The intern submits a report to the supervisor every Monday.", "The supervisor submitted a report every Monday.", "The intern has been submitting reports to the supervisor every Monday."]'::jsonb, 1, 'The correct option is (b). 
 Step-by-step explanation: 
 The given sentence is in passive voice: A report is submitted to the supervisor by the intern every Monday.
 To convert passive to active, we identify: 
 Agent (doer): by the intern 
 Object (receiver): a report 
 Tense: present simple passive (is submitted) 
 Rule and structure: 
 Passive (Present Simple): Object + is/am/are + V3 + by + Subject 
 Active (Present Simple): Subject + V1(s/es) + Object 
 So, the active form becomes: The intern submits a report to the supervisor every Monday. 
 Why other options are incorrect: 
 Option (A): changes the doer incorrectly; the supervisor is not the agent in the passive sentence.
 Option (C): changes the tense to past (submitted), which is not given. 
 Option (D): changes the tense to present perfect continuous, which is not required. 
 Example of the same rule: Passive: The letter is written by her. Active: She writes the letter. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Spot the correct spelling of an early film material.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Spot the correct spelling of an early film material.', '["Celluloid", "Celluloidn", "Celluliod", "Celuloid"]'::jsonb, 0, 'The correct option is (a). 
 Step-by-step explanation: 
 The question asks the correct spelling of an early film material. The historically used plastic material for early photographic films is spelled Celluloid.
 Correct spelling and meaning: Celluloid is a type of early plastic material used to make photographic film, combs, and other items; it is known for
 being easily flammable. (Hindi meaning: प्रारक ाक पदाथ / िफल्म बनाने की सामी) 
 Example: Early movie reels were often made from celluloid, which could catch fire easily. 
 Meanings of all the given options: 
 Option (A) Celluloid: early plastic used for film (Hindi meaning: िफल्म की प्रारक ाक सामी)
 Option (B) Celluloidn: incorrect spelling; not a standard word (Hindi meaning: गलत वतनी) 
 Option (C) Celluliod: incorrect spelling; letters are misplaced (Hindi meaning: गलत वतनी) 
 Option (D) Celuloid: incorrect spelling; missing one ''l'' (Hindi meaning: गलत वतनी) 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: Mend fences') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: Mend fences', '["To restore friendly relations after a dispute", "To intensify rivalry", "To escape from responsibility", "To forget an important detail"]'::jsonb, 0, 'The correct option is (a). 
 Step-by-step explanation: 
 The idiom Mend fences means to repair a relationship after an argument or disagreement. It suggests making peace, removing bitterness, and
 restoring friendly relations. (Hindi idiom meaning: संबंध सुधारना / झगड़े के बाद मेल-िमलाप करना) 
 Example: After their quarrel, he met her to mend fences and apologize. 
 Why other options are incorrect: 
 Option (B): intensifying rivalry is the opposite of making peace. 
 Option (C): escaping responsibility is unrelated to repairing relationships. 
 Option (D): forgetting a detail has no connection to reconciliation. 
 Other related idioms and their meanings: 
 Bury the hatchet: to end a conflict and become friendly again 
 Patch things up: to repair a relationship after a quarrel 
 Clear the air: to resolve misunderstandings through discussion 
 Make amends: to compensate for a wrong and restore goodwill 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitute for: 
 “A person who is excessively fond of eating and drinking.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Choose the correct one-word substitute for: 
 “A person who is excessively fond of eating and drinking.”', '["Ascetic", "Gourmand", "Stoic", "Miser"]'::jsonb, 1, 'The correct option is (b). 
 Step-by-step explanation: 
 A person who is excessively fond of eating and drinking is someone who takes great pleasure in food (often in large quantities). The most suitable
 one-word substitute for such a person is Gourmand. (Hindi meaning: खाने-पीने का शौकीन / पेटू) 
 The word specifically refers to a person who enjoys eating and drinking, especially to excess, which matches the given description accurately.
 Example: Being a gourmand, he loved trying rich dishes from different cuisines. 
 Meanings of the given other options: 
 Option (A) Ascetic: a person who avoids pleasure and lives with strict self-discipline (Hindi meaning: तपी / संयमी)
 Option (C) Stoic: a person who endures pain or hardship without showing feelings (Hindi meaning: भावनाएँ न िदखाने वाला / धैयवान)
 Option (D) Miser: a person who is extremely unwilling to spend money (Hindi meaning: कं जूस) 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The knight adjusted his pauldron before the joust.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the sentence containing the homonym of the highlighted word: 
 The knight adjusted his pauldron before the joust.', '["The armourer repaired the dented pauldron and refastened its straps.", "In the gallery, the curator tagged the pauldron as part of a full suit of armour.", "Professor Pauldron delivered a lecture on medieval warfare to the history students.", "The antique dealer priced the bronze pauldron higher than the matching gauntlets."]'::jsonb, 2, 'The correct option is (c). 
 Step-by-step explanation: 
 A homonym is a word that has the same pronunciation (and often the same spelling) as another word but has a different meaning. In many exam
 contexts, a proper noun used as a name can act as a homonym of a common noun if it is pronounced the same but refers to a different entity (a
 person’s name rather than an object). 
 Here, pauldron (common noun) means a piece of plate armour that protects the shoulder. (Hindi meaning: कं धे की कवच ेट)
 Why option (c) is correct: 
 In option (c), Pauldron is used as a proper noun (a person’s name: Professor Pauldron). Although it is spelled and pronounced the same, its meaning
 is different (a person, not armour). Hence, it represents the homonym usage required by the question.
 Why other options are incorrect: 
 Option (A): uses pauldron in the same meaning (armour), not a different meaning. 
 Option (B): again refers to the armour part, same meaning. 
 Option (D): also refers to the armour item, same meaning. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct letter-cluster to replace (?). 
 AEEI, BFJN, CGOS, DHTX, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Select the correct letter-cluster to replace (?). 
 AEEI, BFJN, CGOS, DHTX, ?', '["EIQC", "EIQZ", "EIYC", "EJQZ"]'::jsonb, 2, 'Given: AEEI, BFJN, CGOS, DHTX, ? 
 Logic: 1st letter and 2nd letter + 1, 3rd letter + 5 and 4th letter + 5 place. 
 For, 1st and 2nd letter 
 A + 1 = B, B + 1 = C, C + 1 = D, D + 1 = E 
 E + 1 = F, F + 1 = G, G + 1 = H, H + 1 = I 
 For, 3rd and 4th letter 
 E + 5 = J, J + 5 = O, O + 5 = T, T + 5 = Y 
 I + 5 = N, N + 5 = S, S + 5 = X, X + 5 = C 
 So, the missing term is EIYC. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Complete the analogy: 
 BDGK : YWTP :: CEHL : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Complete the analogy: 
 BDGK : YWTP :: CEHL : ?', '["XVSK", "XVSO", "XWSL", "XWTL"]'::jsonb, 1, 'Given: BDGK : YWTP :: CEHL : ? 
 Logic: Letters are coded as opposite letters. 
 For, BDGK : YWTP 
 B = Y, D = W, G = T, K = P 
 Similarly, 
 CEHL : ? 
 C = X, E = V, H = S, L = O 
 So, CEHL : XVSO 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the address that is exactly the same as the one given below. 
 B-45, Green Park Extension, New Delhi, Delhi - 110016') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the address that is exactly the same as the one given below. 
 B-45, Green Park Extension, New Delhi, Delhi - 110016', '["B-45, Green Park Extention, New Delhi, Delhi - 110016", "B-45, Green Park Extension, New Delli, Delhi - 110016", "B-45, Green Park Extension, New Delhi, Delhi - 110061", "B-45, Green Park Extension, New Delhi, Delhi - 110016"]'::jsonb, 3, 'Given: B-45, Green Park Extension, New Delhi, Delhi - 110016 
 Now, we check each options. 
 Option (a): B-45, Green Park Extention, New Delhi, Delhi - 110016 
 Green Park Extention → spelling mistake (should be Extension) 
 Option (b): B-45, Green Park Extension, New Delli, Delhi - 110016 
 New Delli → spelling mistake (should be Delhi) 
 Option (c): B-45, Green Park Extension, New Delhi, Delhi - 110061 
 PIN code 110061 → incorrect PIN (given is 110016) 
 Option (d): B-45, Green Park Extension, New Delhi, Delhi - 110016 
 B-45, Green Park Extension, New Delhi, Delhi - 110016 → exactly the same 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If A = +, B = -, C = ×, D = ÷ Find the value of: 
 20 B 5 C 2 A 10 D 5?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If A = +, B = -, C = ×, D = ÷ Find the value of: 
 20 B 5 C 2 A 10 D 5?', '["12", "14", "16", "18"]'::jsonb, 0, 'Given: 20 B 5 C 2 A 10 D 5? 
 Given LetterABCD 
 New Sign +-×÷ 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 New equation: 20 - 5 × 2 + 10 ÷ 5 = ? 
 20 - 5 × 2 + 2 = ? 
 20 - 10 + 2 = ? 
 22 - 10 = ? 
 ? = 12 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Compute: √169 + ³√64 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Compute: √169 + ³√64 = ?', '["17", "18", "19", "20"]'::jsonb, 0, 'Given: Compute: √169 + ³√64 = ? 
 Let’s compute it. 
 √169 = 13 
 ³√64 = 4 
 Now add them: 
 13 + 4 = 17 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Delhi is a busy city and Paris is a famous capital. What is the total number of words that begin with a consonant?
 Delhi is a busy city and Paris is a famous capital.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Delhi is a busy city and Paris is a famous capital. What is the total number of words that begin with a consonant?
 Delhi is a busy city and Paris is a famous capital.', '["6", "7", "8", "9"]'::jsonb, 0, 'Given: Delhi is a busy city and Paris is a famous capital. 
 List the words and check the starting letter: 
 Delhi → D (consonant) 
 is → I (vowel) 
 a → A (vowel) 
 busy → B (consonant) 
 city → C (consonant) 
 and → A (vowel) 
 Paris → P (consonant) 
 is → I (vowel) 
 a → A (vowel) 
 famous → F (consonant) 
 capital → C (consonant) 
 Consonant-beginning words: 
 Delhi, busy, city, Paris, famous, capital → 6 words 
 So, 6 words that begin with a consonant. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: 
 A ≥ B < C = D > E ; C ≥ F 
 Conclusions: 
 I. B < D 
 II. F ≤ D') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statement: 
 A ≥ B < C = D > E ; C ≥ F 
 Conclusions: 
 I. B < D 
 II. F ≤ D', '["Only I", "Only II", "Both I and II", "Neither I nor II"]'::jsonb, 2, 'Statement: 
 A ≥ B < C = D > E ; C ≥ F 
 Conclusions: 
 I. B < D 
 II. F ≤ D 
 From statement (1): 
 B < C 
 C = D => so B < D 
 From statement (2): 
 C ≥ F 
 Since C = D, we get D ≥ F 
 Which means F ≤ D 
 Check Conclusions 
 I. B < D 
 True (derived directly) 
 II. F ≤ D 
 True (from C ≥ F and C = D) 
 So, Both I and II follows. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Complete the pattern: 
 5, 15, 45, 135, 405, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Complete the pattern: 
 5, 15, 45, 135, 405, ?', '["1225", "1220", "1240", "1215"]'::jsonb, 3, 'Given: 5, 15, 45, 135, 405, ? 
 Logic: Numbers are multiply by 3. 
 5 × 3 = 15 
 15 × 3 = 45 
 45 × 3 = 135 
 135 × 3 = 405 
 405 × 3 = 1215 
 So, the missing term is 1215. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the sum of 18 and 32 is multiplied by 4, what is the result?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If the sum of 18 and 32 is multiplied by 4, what is the result?', '["180", "200", "220", "240"]'::jsonb, 1, 'Given: If the sum of 18 and 32 is multiplied by 4. 
 Solution: 
 Sum of 18 and 32 = 18 + 32 = 50 
 Multiply by 4 → 50 × 4 = 200 
 So, 200 is the result. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A pen costs ₹12 and a notebook costs ₹35. If a customer buys 4 pens and 2 notebooks, what is the total cost?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'A pen costs ₹12 and a notebook costs ₹35. If a customer buys 4 pens and 2 notebooks, what is the total cost?', '["\u20b9118", "\u20b9124", "\u20b9134", "\u20b9140"]'::jsonb, 0, 'Given: A pen costs ₹12 and a notebook costs ₹35. If a customer buys 4 pens and 2 notebooks. 
 Solution: 
 Cost of 1 pen = ₹12 
 Cost of 4 pens = 4 × 12 = ₹48 
 Cost of 1 notebook = ₹35 
 Cost of 2 notebooks = 2 × 35 = ₹70 
 Total cost = ₹48 + ₹70 = ₹118 
 So, ₹118 is the total cost. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster that will replace the question mark (?). 
 CHI, FKL, INO, LQR, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Select the letter-cluster that will replace the question mark (?). 
 CHI, FKL, INO, LQR, ?', '["OSU", "OTU", "PRU", "PSV"]'::jsonb, 1, 'Given: CHI, FKL, INO, LQR, ? 
 Logic: Letters are increasing + 3 place. 
 C + 3 = F, F + 3 = I, I + 3 = L, L + 3 = O 
 H + 3 = K, K + 3 = N, N + 3 = Q, Q + 3 = T 
 I + 3 = L, L + 3 = O, O + 3 = R, R + 3 = U 
 So, the missing term is OTU. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: 
 The company introduced a flexible work-from-home policy. 
 Conclusions: 
 I. The company wants to improve employee satisfaction. 
 II. All employees will work from home daily.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Statement: 
 The company introduced a flexible work-from-home policy. 
 Conclusions: 
 I. The company wants to improve employee satisfaction. 
 II. All employees will work from home daily.', '["Only I follows", "Only II follows", "Both I and II follow", "Neither I nor II follows"]'::jsonb, 0, 'Statement: 
 The company introduced a flexible work-from-home policy. 
 Conclusions: 
 I. The company wants to improve employee satisfaction. 
 This is a reasonable inference. Flexible work-from-home policies are generally introduced to benefit employees and improve satisfaction.
 II. All employees will work from home daily. 
 This does not follow. The word “flexible” means optional or partial, not compulsory or every day. 
 So, Only I follows. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

END $$;

COMMIT;
