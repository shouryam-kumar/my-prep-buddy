BEGIN;

DO $$
BEGIN

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the slope of line perpendicular to y = 5x - 8?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'What is the slope of line perpendicular to y = 5x - 8?', '["5", "-5", "1/5", "-1/5"]'::jsonb, 3, 'Given: 
 y = 5x−8 
 Concept Used: 
 Slopes of perpendicular lines are negative reciprocals 
 Formula Used: 
 1 
 Perpendicular slope = − 
 m 
 Solution: 
 Slope of given line m = 5 
 1 
 Slope of perpendicular line = − 
 5 
 Final Answer: 
 1 
 − 
 5 
 1 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Given, m + = 6, find the value of m4 + 
 m m4') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Given, m + = 6, find the value of m4 + 
 m m4', '["1154", "1186", "1194", "1218"]'::jsonb, 0, 'G iven: 
 1 
 m+ = 6 
 m 
 Formula Used: 
 2 
 1 1 
 m+ = m2 + +2 
 ( m ) m2 
 2 
 1 1 
 m2 + = m4 + +2 
 ( m2 ) m4 
 Solution: 
 2 
 2 
 1 
 m+ = 36 
 ( m ) 
 1 
 m2 + +2 = 36 
 m2 
 1 
 m2 + = 34 
 m2 
 2 
 1 
 m2 + = 342 
 ( m2 ) 
 1 
 m4 + +2 = 1156 
 m4 
 1 
 m4 + = 1154 
 m4 
 Final Answer: 
 1154', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '4.5% of 600 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', '4.5% of 600 = ?', '["24", "27", "30", "33"]'::jsonb, 1, 'Given: 
 4.5% of 600 
 Solution: 
 4.5 
 ×600 = 4.5×6 = 27 
 100 
 Final Answer 
 27', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. One major approach is to broaden energy options by shifting from fossil fuels to renewable sources like solar, wind, and geothermal energy.
 2. To reduce the most damaging consequences of climate change, nations must significantly cut dependence on carbon-heavy energy production.
 3. This transition not only lowers greenhouse gas emissions but also enhances air quality and generates fresh economic prospects.
 4. Moreover, measures that increase energy efficiency in buildings and transport can further reduce total energy usage.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. One major approach is to broaden energy options by shifting from fossil fuels to renewable sources like solar, wind, and geothermal energy.
 2. To reduce the most damaging consequences of climate change, nations must significantly cut dependence on carbon-heavy energy production.
 3. This transition not only lowers greenhouse gas emissions but also enhances air quality and generates fresh economic prospects.
 4. Moreover, measures that increase energy efficiency in buildings and transport can further reduce total energy usage.', '["2, 1, 3, 4", "1, 2, 3, 4", "4, 1, 2, 3", "2, 3, 1, 4"]'::jsonb, 0, 'The correct option is (a). 
 To form a coherent paragraph, we must arrange the sentences so that the idea starts with the main problem/need, then moves to a solution
 approach, then explains the benefit of that approach, and finally adds another supporting measure. 
 Sentence 2 is the best opening because it introduces the main purpose: reducing the damaging consequences of climate change by cutting
 dependence on carbon-heavy energy. 
 Sentence 1 logically follows because it begins describing a “major approach” to achieve that purpose, i.e., shifting from fossil fuels to
 renewable sources. 
 Sentence 3 must come next because the phrase “This transition” clearly refers to the shift mentioned in Sentence 1, and it explains the
 advantages of that transition. 
 Sentence 4 fits at the end because it begins with “MCoopreyorivgehrt,” © ad 2d0i2n6g Aand daad2d4it7ional measure (energy efficiency) after the main transition has
 been explained. 
 Thus, the correct sequence is 2, 1, 3, 4, which matches option (A). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The final report has been reviewed by several experts.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The final report has been reviewed by several experts.', '["Several experts reviewed the final report.", "Several experts have reviewed the final report.", "The final report reviewed several experts.", "Several experts review the final report."]'::jsonb, 1, 'The correct option is (b). 
 The given sentence is in passive voice: “The final report has been reviewed by several experts.” Here, the object “the final report” has become the
 subject in passive voice, and the action is expressed using has been + past participle. 
 To convert passive to active voice: 
 Identify the doer (agent) after by: several experts. 
 Make the agent the subject in active voice. 
 Convert the verb form back to the correct tense. The passive structure has been reviewed indicates present perfect, so the active form must
 be have reviewed. 
 Therefore, the correct active sentence is: “Several experts have reviewed the final report.” 
 Why other options are incorrect: 
 Option (A) uses simple past “reviewed,” which changes the tense. 
 Option (C) is illogical because it wrongly makes “the final report” the doer of the action. 
 Option (D) uses simple present “review,” which again changes the tense and meaning. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 The manager could not decide whether to approve the merger (1)/ or if the announcement were merely a diversion (2)/ intended to calm investors
 (3)/ after the recent financial losses. (4)/') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 The manager could not decide whether to approve the merger (1)/ or if the announcement were merely a diversion (2)/ intended to calm investors
 (3)/ after the recent financial losses. (4)/', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 1, 'The correct option is (b). 
 We must locate the grammatically incorrect part. The sentence uses the correlative structure whether ... or to show two alternatives:
 Whether to approve the merger 
 Or (whether) the announcement was merely a diversion 
 In part (2), the sentence wrongly uses “or if” instead of maintaining parallelism with whether. For correct and balanced structure, it should be “or
 whether”. 
 Additionally, part (2) uses “were” with the singular subject “the announcement”. Here the meaning is factual (not hypothetical), so the correct verb
 should be “was”. 
 Corrected version of the relevant portion: 
 “...whether to approve the merger or whether the announcement was merely a diversion...” 
 Thus, part (2) contains the error. 
 Grammatical rules used: 
 Parallelism: When “whether” introduces alternatives, the second alternative should also be introduced by “whether” (explicitly or implicitly).
 Subject-verb agreement: Singular subject “announcement” takes singular verb “was” in a factual statement.
 Example of correct parallel structure: 
 “She did not know whether to stay or whether to leave.” 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said, “My friends will leave tonight.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said, “My friends will leave tonight.”', '["He said that his friends will leave that night.", "He said his friends would leave tonight.", "He said that his friends would leave that night.", "He said his friends would be leaving tonight."]'::jsonb, 2, 'The correct option is (c). 
 The given sentence is in direct speech: He said, “My friends will leave tonight.” 
 To convert direct to indirect speech, we apply these rules: 
 Reporting verb: “said” is in the past tense, so the tense in the reported speech usually shifts one step back (backshifting).
 Tense change: “will leave” (simple future) becomes would leave. 
 Pronoun change: “my” changes according to the speaker “he” to his. 
 Time expression change: “tonight” becomes that night in indirect speech. 
 Conjunction: For statements, we generally use that after “said” (optional but preferred in formal exam style).
 Thus, the correct indirect speech is: He said that his friends would leave that night. 
 Why other options are incorrect: 
 Option (A) keeps “will leave” and does not backshift the tense; it is generally incorrect when the reporting verb is past and no special
 exception is indicated. 
 Option (B) does not change “tonight” to “that night,” so the time expression is not properly reported.
 Option (D) changes the meaning by using “would be leaving,” which suggests an ongoing future-in-the-past action, not the simple future
 intended. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: Oppugn') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: Oppugn', '["Dispute", "Accuse", "Contest", "Uphold"]'::jsonb, 3, 'The correct option is (d). 
 Oppugn means to oppose, attack, or argue strongly against an idea, plan, or person. (Hindi meaning: िवरोध करना / हमला बोलकर िवरोध करना) It
 indicates active resistance or contradiction. 
 Example: Several scholars oppugned the new policy because it lacked evidence. 
 The antonym should express support, defence, or approval. Uphold means to support, maintain, or defend a decision, law, or principle. (Hindi
 meaning: समथन करना / बनाए रखना) 
 Example: The court upheld the verdict after reviewing the evidence. 
 Synonyms of Oppugn: oppose, challenge, dispute, contest. 
 Antonyms of Oppugn: uphold, support, defend, endorse. 
 Meanings of other given options: 
 Option (A) Dispute: to disagree or argue about something (Hindi meaning: िववाद करना) — this is similar to “oppugn,” not opposite.
 Option (B) Accuse: to blame someone for a fault or crime (Hindi meaning: आरोप लगाना) — not an opposite of “oppugn.”
 Option (C) Contest: to challenge or oppose, or compete for something (Hindi meaning: चुनौती देना / िवरोध करना) — again close to “oppugn.”
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitute for: “A feeling of listless dissatisfaction arising from lack of interest.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct one-word substitute for: “A feeling of listless dissatisfaction arising from lack of interest.”', '["Languor", "Ennui", "Zeal", "Rapture"]'::jsonb, 1, 'The correct option is (b). 
 The phrase describes a feeling of boredom and dissatisfaction that comes from a lack of interest or stimulation. The most precise one-word substitute
 is Ennui. (Hindi meaning: ऊब / नीरसता) 
 Ennui refers to a state of weariness and dissatisfaction due to boredom, often when nothing seems engaging or meaningful. It indicates mental
 dullness rather than physical tiredness. 
 Example: After weeks of repetitive routine, he felt deep ennui at work. 
 Meanings of the other given options: 
 Option (A) Languor: a state of physical or mental weakness, slow relaxed feeling, often due to tiredness (Hindi meaning: आलस्य / िशिथलता).
 Option (C) Zeal: great energy, enthusiasm, or passion (Hindi meaning: उाह / जोश). 
 Option (D) Rapture: intense joy, pleasure, or delight (Hindi meaning: अंत आनंद / परमानंद). 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 The assumption, not that the reforms themselves were poorly designed but rather that their public messaging—filled with concepts distant from
 local conversations— (1)/ have led more to voter indifference (2)/ than administrative lapses as such, points to a wider institutional disconnect (3)/
 than earlier admitted. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 The assumption, not that the reforms themselves were poorly designed but rather that their public messaging—filled with concepts distant from
 local conversations— (1)/ have led more to voter indifference (2)/ than administrative lapses as such, points to a wider institutional disconnect (3)/
 than earlier admitted. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 1, 'The correct option is (b). 
 We must check subject-verb agreement in the sentence. The true subject is “The assumption”, which is singular. The long phrase between commas is
 only additional information and does not change the subject. 
 However, part (2) uses the verb “have led”, which is plural. Since the subject “assumption” is singular, the verb must also be singular: “has led.”
 Corrected sentence portion: 
 “...has led more to voter indifference...” 
 Grammatical rule used: 
 Subject-verb agreement: The verb must agree with the main subject, not with intervening phrases or descriptive clauses.
 When the subject is singular (assumption), use has; when the subject is plural, use have. 
 Example for clarity: 
 “The idea, along with its implications, has changed the debate.” (Not “have changed” because the subject is “idea.”)
 Therefore, part (2) contains the error. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The researcher prepared a brief digest of the new regulations.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the sentence containing the homonym of the highlighted word: 
 The researcher prepared a brief digest of the new regulations.', '["After dinner, she sipped herbal tea to help her digest the heavy food.", "The newspaper published a weekly digest of national headlines.", "The editor compiled a digest of court rulings for subscribers.", "The professor assigned a digest of the research report to the class."]'::jsonb, 0, 'The correct option is (a). 
 In the question sentence, the highlighted word digest is used as a noun, meaning a brief summary or condensed compilation of information.
 We must select a sentence where the same spelling digest is used with a different meaning (homonym/homograph usage). In option (A), digest is
 used as a verb, meaning to break down food in the stomach or to process it. 
 Step-by-step reasoning: 
 Question sentence: digest (noun) = summary/compendium of regulations. 
 Option (A): digest (verb) = process food in the body. 
 Options (B), (C), and (D): digest (noun) = summary/compilation, which is the same meaning as the question sentence.
 Therefore, only option (A) contains the homonymous usage (same word form, different meaning and function).
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 If the firewall ___ disabled, the network notifies the security team immediately.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 If the firewall ___ disabled, the network notifies the security team immediately.', '["were", "is", "has been", "had been"]'::jsonb, 1, 'The correct option is (b). 
 This sentence expresses a general and real condition: whenever the firewall is disabled, the network immediately notifies the security team. For such
 general truths or routine procedures, we use the zero conditional structure. 
 Correct structure: 
 If + present simple, present simple 
 So the correct verb is is: “If the firewall is disabled, the network notifies the security team immediately.”
 Why other options are incorrect: 
 Option (A) were is typically used in hypothetical or unreal conditions (second conditional), not for real-time procedures.
 Option (C) has been (present perfect) is not suitable here because the clause needs a simple present condition for a general rule.
 Option (D) had been (past perfect) indicates a past-before-past situation, which does not fit the present general condition.
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 Despite careful planning, last-minute complications ___ the credibility of the final report.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 Despite careful planning, last-minute complications ___ the credibility of the final report.', '["eroded", "enhanced", "certified", "alleviated"]'::jsonb, 0, 'The correct option is (a). 
 The sentence shows a contrast: Despite careful planning (positive preparation), last-minute complications (negative issues) affected the credibility of
 the report. Therefore, the verb must convey damage or weakening of credibility. 
 Eroded means gradually weakened, reduced, or destroyed. (Hindi meaning: कमजोर करना / क्षय करना) This fits perfectly because complications reduce
 trust in the report. 
 Example: Repeated errors eroded public confidence in the system. 
 Why other options are incorrect: 
 Option (B) enhanced means improved or increased (Hindi meaning: बढ़ाना / सुधारना) — opposite to the negative context.
 Option (C) certified means officially confirmed as true or meeting standards (Hindi meaning: प्रमािणत करना) — does not match “complications”
 and the idea of reduced credibility. 
 Option (D) alleviated means reduced pain or made something less severe (Hindi meaning: कम करना / राहत देना) — complications do not
 alleviate credibility. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 The committee insisted that ethical standards must not be compromised ___ the sake of profit.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 The committee insisted that ethical standards must not be compromised ___ the sake of profit.', '["on", "with", "for", "at"]'::jsonb, 2, 'The correct option is (c). 
 The correct fixed expression is “for the sake of”, which means “for the purpose of” or “in order to achieve.” In the sentence, the meaning is that
 ethical standards should not be compromised in order to gain profit. 
 Thus, the correct sentence is: “...must not be compromised for the sake of profit.” 
 Why other options are incorrect: 
 Option (A) on does not form the idiomatic phrase; “on the sake of” is incorrect. 
 Option (B) with is not used in this expression; “with the sake of” is incorrect. 
 Option (D) at is also incorrect; “at the sake of” is not a valid phrase. 
 Information booster: 
 “For the sake of” is often used to express a purpose: “He apologised for the sake of peace.” 
 Do not confuse it with “at the cost of,” which implies a sacrifice: “He succeeded at the cost of his health.”
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Change the following from active to passive: 
 The committee can grant special awards to outstanding researchers.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Change the following from active to passive: 
 The committee can grant special awards to outstanding researchers.', '["Special awards could have been granted to outstanding researchers by the committee.", "Special awards can be granted to outstanding researchers by the committee.", "Special awards can have granted to outstanding researchers by the committee.", "Special awards must being granted to outstanding researchers by the committee."]'::jsonb, 1, 'The correct option is (b). 
 The given sentence is in active voice: “The committee can grant special awards to outstanding researchers.”
 Steps to convert active to passive: 
 Identify the object of the active sentence: special awards. 
 Make the object the subject of the passive sentence: Special awards. 
 Identify the modal verb and main verb: can grant. 
 In passive voice with a modal, the structure becomes: modal + be + past participle. 
 So, can grant becomes can be granted. 
 Keep the agent (doer) with by if needed: by the committee. 
 Therefore, the correct passive sentence is: “Special awards can be granted to outstanding researchers by the committee.”
 Why other options are incorrect: 
 Option (A) changes meaning and tense by using “could have been granted,” which suggests a past possibility, not present ability.
 Option (C) is grammatically incorrect because “can have granted” is not a valid passive structure.
 Option (D) is incorrect because “must being granted” is wrong; it should be “must be granted.” 
 Structure reminder: 
 Active: Subject + can + V1 + object 
 Passive: Object + can + be + V3 + by + subject 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He moved cautiously lest he should slip.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He moved cautiously lest he should slip.', '["in order to not slip", "so that he might not slip", "lest he slip", "for fear of slipping"]'::jsonb, 2, 'The correct option is (c). 
 The highlighted expression “lest he should slip” shows a negative purpose: he moved cautiously so that he would not slip. The word lest itself
 already means “for fear that” or “so that ... not.” Therefore, the most suitable substitution is to keep the same meaning with a grammatically correct
 and concise structure. 
 Option (C) “lest he slip” is the standard and accepted structure. In formal English, after lest, we commonly use the base form of the verb (subjunctive)
 without “should,” though “should” is also possible in some contexts. Since the question demands substitution, the concise correct replacement is
 option (C). 
 Grammatical rule used: 
 Lest is used to express fear or prevention of something happening. 
 Structure: lest + subject + base verb (V1) (or sometimes lest + subject + should + V1). 
 It already contains a negative sense, so we usually do not add “not.” 
 Example of the rule: 
 “She whispered lest she wake the baby.” 
 Why other options are not the best substitution: 
 Option (A) is awkward and non-standard; correct form would be “in order not to slip.” 
 Option (B) changes style and introduces “might not,” which is possible but not the closest standard replacement of “lest.”
 Option (D) is similar in meaning but changes the structure from clause to gerund phrase; the question asks for the most suitable replacement
 of the highlighted clause itself. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: Rearrange deck chairs on the Titanic') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: Rearrange deck chairs on the Titanic', '["To prepare for a celebration", "To focus on minor tasks while a major crisis worsens", "To work efficiently under pressure", "To create confusion intentionally"]'::jsonb, 1, 'The correct option is (b). 
 The idiom “rearrange deck chairs on the Titanic” refers to doing trivial or superficial tasks while ignoring a serious, worsening problem that requires
 urgent attention. It suggests that the effort is pointless because the bigger situation is already collapsing.
 (Hindi meaning: बड़ी समस्या को छोड़कर छोटे-मोटे कामो ंम लगे रहना / संकट बढ़ते समय तुच्छ काम करना) 
 Step-by-step reasoning: 
 The Titanic is famously associated with disaster and sinking. 
 Rearranging deck chairs is a minor activity with no real impact on survival. 
 So the idiom implies misplaced priorities: focusing on small matters while a major crisis intensifies.
 Example sentence: 
 “Trying to change the logo during a financial collapse is like rearranging deck chairs on the Titanic.”
 Other related idioms and their meanings: 
 “Too little, too late” – action taken when it is no longer effective. 
 “Missing the forest for the trees” – focusing on smCaollp dyeritgahilts ©an 2d0 i2g6n oArdindga 2th4e7 main issue.
 “Putting a bandage on a bullet wound” – applying a minor fix to a major problem. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: ROSEATE') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: ROSEATE', '["Uncertain", "Detrimental", "Promising", "Inauspicious"]'::jsonb, 2, 'The correct option is (c). 
 Roseate means overly optimistic, hopeful, or suggesting a favourable outcome; it can also mean rosy-coloured, but in exam vocabulary it commonly
 indicates a positive, bright outlook. (Hindi meaning: आशावादी / उज्ज्वल) 
 Example: His roseate view of the project ignored the potential risks. 
 The synonym that matches this meaning is Promising, which means showing signs of future success or positive development. (Hindi meaning:
 आशाजनक / उीद भरा) 
 Example: The early results are promising and indicate strong progress. 
 Synonyms (for roseate): optimistic, hopeful, favourable, bright. 
 Antonyms (for roseate): pessimistic, bleak, unfavourable, gloomy. 
 Meanings of all the other given options: 
 Option (A) Uncertain: not sure or not definite (Hindi meaning: अिनित). 
 Option (B) Detrimental: causing harm or damage (Hindi meaning: हािनकारक). 
 Option (D) Inauspicious: not favourable; indicating bad luck (Hindi meaning: अशुभ / प्रितकू ल). 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 She answered the questions quick.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 She answered the questions quick.', '["very quick", "swiftly", "rapidly", "quickly"]'::jsonb, 3, 'The correct option is (d). 
 The highlighted word quick is an adjective. However, in the sentence “She answered the questions quick”, the word must modify the verb answered.
 Verbs are modified by adverbs, not adjectives. 
 Therefore, we need the adverb form of “quick,” which is quickly. The correct sentence becomes: “She answered the questions quickly.”
 Grammatical rule used: 
 Adjective modifies a noun/pronoun: “a quick response”. 
 Adverb modifies a verb/adjective/adverb: “respond quickly”. 
 Example of the rule: 
 “He spoke politely.” (Adverb “politely” modifies the verb “spoke.”) 
 Why other options are not the best replacement: 
 Option (A) very quick remains an adjective phrase and is still incorrect after a verb. 
 Option (B) swiftly and Option (C) rapidly are adverbs and are grammatically possible, but they do not directly correct the specific error by
 converting “quick” to its correct adverb form. The most suitable replacement of the highlighted word is quickly.
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 She said that she wanted to meet the principal.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 She said that she wanted to meet the principal.', '["\u201cI want to meet the principal,\u201d she said.", "\u201cI wanted to meet the principal,\u201d she said.", "\u201cI wished to meet the principal,\u201d she said.", "\u201cMay I meet the principal?\u201d she said."]'::jsonb, 0, 'The correct option is (a). 
 The given sentence is in indirect speech: “She said that she wanted to meet the principal.” Here, “wanted” is a backshifted form because the
 reporting verb “said” is in the past. When converting back to direct speech, we generally restore the original tense that would have been spoken.
 Step-by-step conversion: 
 Pronoun change: “she” (in reported speech) becomes “I” in direct speech because the speaker is the same person.
 Removal of conjunction: “that” is removed in direct speech. 
 Tense restoration: “wanted” often represents the original present intention “want” in direct speech when the reporting is in past.
 Punctuation and quotes: Add quotation marks and place the comma before the reporting clause. 
 Thus, the correct direct speech is: “I want to meet the principal,” she said. 
 Why other options are incorrect: 
 Option (B) keeps “wanted,” which is possible in some contexts, but it usually changes the intended immediacy; exams prefer restoring the
 likely original direct form “want.” 
 Option (C) changes the verb to “wished,” altering meaning and wording unnecessarily. 
 Option (D) changes the statement into a question (“May I...?”), which does not match the original reported statement.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Identify the correctly spelt adjective that means “a fortunate discovery by chance.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Identify the correctly spelt adjective that means “a fortunate discovery by chance.”', '["Serendipitous", "Serendipious", "Serendepitious", "Serendiptous"]'::jsonb, 0, 'The correct option is (a). 
 Option (A) Serendipitous is the correctly spelt adjective. It means a fortunate and unexpected discovery made by chance. (Hindi meaning: सौभाग्यवश
 िमली हुई खोज / आकक शुभ खोज) It refers to finding something valuable without deliberately searching for it.
 Example: The scientist made a serendipitous discovery while testing a different hypothesis. 
 Why other options are incorrect: 
 Option (B) Serendipious is misspelt (missing letters and incorrect formation). 
 Option (C) Serendepitious is misspelt (wrong internal spelling). 
 Option (D) Serendiptous is misspelt (missing letters and incorrect structure). 
 Meanings of all the given options (intended meaning): 
 Option (A) Serendipitous: lucky discovery by chance (Hindi meaning: आकक शुभ खोज). 
 Option (B) Serendipious: incorrect spelling; intended meaning same as above. 
 Option (C) Serendepitious: incorrect spelling; intended meaning same as above. 
 Option (D) Serendiptous: incorrect spelling; intended meaning same as above. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. It involves a careful and unbiased study of a topic to discover new information or verify what is already known.
 2. Research plays a crucial role in academic and scientific development. 
 3. It may be theoretical, aiming to expand understanding, or applied, seeking solutions to practical issues.
 4. The results are then recorded and reviewed by experts to confirm accuracy and reliability.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. It involves a careful and unbiased study of a topic to discover new information or verify what is already known.
 2. Research plays a crucial role in academic and scientific development. 
 3. It may be theoretical, aiming to expand understanding, or applied, seeking solutions to practical issues.
 4. The results are then recorded and reviewed by experts to confirm accuracy and reliability.', '["2, 1, 3, 4", "1, 2, 4, 3", "4, 3, 2, 1", "3, 4, 1, 2"]'::jsonb, 0, 'The correct option is (a). 
 To form a coherent paragraph, the sentences must be arranged so that the topic is introduced first, then defined, then expanded with types, and
 finally concluded with what happens to results. 
 Sentence 2 is the best opening because it introducCeos pthyeri gtohpt i©c “2R0e2s6ea Arcdhd”a a2n4d7 states its importance in academic and scientific development.
 Sentence 1 must follow because it explains what research involves, giving a clear definition after the introduction.
 Sentence 3 logically comes next because “It may be theoretical... or applied...” expands on the nature/types of research, and “It” clearly refers
 back to research described in Sentence 1. 
 Sentence 4 fits last because it describes the final stage: results are recorded and reviewed by experts for accuracy and reliability, which
 naturally comes after conducting research. 
 Thus, the correct order is 2, 1, 3, 4, which matches option (A). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the option that best completes the analogy. 
 AC : FH :: BD : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Find the option that best completes the analogy. 
 AC : FH :: BD : ?', '["GJ", "HK", "GI", "IK"]'::jsonb, 2, 'Given: AC : FH :: BD : ? 
 Logic: Letters are increasing + 5 place. 
 For, AC : FH 
 A + 5 = F, C + 5 = H 
 Similarly, 
 BD : ? 
 B + 5 = G, D + 5 = I 
 So, BD : G I 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following number sets is different from the others? 
 (9, 18, 36) 
 (12, 24, 48) 
 (7, 14, 29) 
 (5, 10, 20)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following number sets is different from the others? 
 (9, 18, 36) 
 (12, 24, 48) 
 (7, 14, 29) 
 (5, 10, 20)', '["(9,18,36)", "(12,24,48)", "(7,14,29)", "(5,10,20)"]'::jsonb, 2, 'Given: 
 (9, 18, 36) 
 (12, 24, 48) 
 (7, 14, 29) 
 (5, 10, 20) 
 Logic: 1st number × 2 = 2nd number and 2nd number × 2 = 3rd number 
 For, (9, 18, 36) 
 9 × 2 = 18 and 18 × 2 = 36 
 For, (12, 24, 48) 
 12 × 2 = 24 and 24 × 2 = 48 
 For, (7, 14, 29) 
 7 × 2 = 14 and 14 × 2 = 29 
 For, (5, 10, 20) 
 5 × 2 = 10 and 10 × 2 = 20 
 So, (7, 14, 29) is odd one out. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Introducing a man, a woman said, “He is the brother of the daughter of my father.” How is the man related to the woman?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Introducing a man, a woman said, “He is the brother of the daughter of my father.” How is the man related to the woman?', '["Brother", "Son", "Cousin", "Nephew"]'::jsonb, 0, 'Given: 
 Introducing a man, a woman said, “He is the brother of the daughter of my father.” 
 From the given information blood relation diagram will be. 
 So, the man is brother of the woman. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'How many letters in the given word are between the first vowel and the last consonant? “COMMUNICATION”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'How many letters in the given word are between the first vowel and the last consonant? “COMMUNICATION”', '["4", "5", "6", "7"]'::jsonb, 3, 'Given: COMMUNICATION 
 Write the letters with positions: 
 C(1) O(2) M(3) M(4) U(5) N(6) I(7) C(8) A(9) T(10) I(11) O(12) N(13) 
 First vowel = O (position 2) 
 Last consonant (before the ending vowel sequence) = T (position 10) 
 Now count the letters between them: 
 Positions between 2 and 10: 
 = 10 - 2 - 1 
 = 7 
 So, 7 letters in the given word are between the first vowel and the last consonant. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following address(es) is/are exactly the same as the given address? 
 Given Address: Amit Sharma, Flat 21A, Green Residency, Bhopal, 462016 
 1. Amit Sharma, Flat 21A, Green Residency, Bhopal, 462016 
 2. Amit Sharma, Flat 21, Green Residency, Bhopal, 462016 
 3. Amit Sharma, Flat 21A, Green Residencies, Bhopal, 462016 
 4. Amit Sharma, Flat 21A, Green Residency, Bhopal, 462018') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which of the following address(es) is/are exactly the same as the given address? 
 Given Address: Amit Sharma, Flat 21A, Green Residency, Bhopal, 462016 
 1. Amit Sharma, Flat 21A, Green Residency, Bhopal, 462016 
 2. Amit Sharma, Flat 21, Green Residency, Bhopal, 462016 
 3. Amit Sharma, Flat 21A, Green Residencies, Bhopal, 462016 
 4. Amit Sharma, Flat 21A, Green Residency, Bhopal, 462018', '["Only 1", "Only 2", "Only 3", "Only 4"]'::jsonb, 0, 'Given Address: Amit Sharma, Flat 21A, Green Residency, Bhopal, 462016 
 1. Amit Sharma, Flat 21A, Green Residency, Bhopal, 462016 
 2. Amit Sharma, Flat 21, Green Residency, Bhopal, 462016 
 3. Amit Sharma, Flat 21A, Green Residencies, Bhopal, 462016 
 4. Amit Sharma, Flat 21A, Green Residency, Bhopal, 462018 
 Now compare each address: 
 1. Amit Sharma, Flat 21A, Green Residency, Bhopal, 462016 
 Exactly the same. 
 2. Amit Sharma, Flat 21, Green Residency, Bhopal, 462016 
 Flat number is 21 instead of 21A. 
 3. Amit Sharma, Flat 21A, Green Residencies, Bhopal, 462016 
 Residency changed to Residencies. 
 4. Amit Sharma, Flat 21A, Green Residency, Bhopal, 462018 
 Pincode is different. 
 So, only Address 1 is exactly the same as the given address. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If CLOUD is coded as ENQWF, how is RAIN coded?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If CLOUD is coded as ENQWF, how is RAIN coded?', '["TCKP", "TCKO", "TCJO", "TDKO"]'::jsonb, 0, 'Given: If CLOUD is coded as ENQWF. 
 Logic: Letters are increasing + 2 place. 
 For, CLOUD - ENQWF 
 C + 2 = E, L + 2 = N, O + 2 = Q, U + 2 = W, D + 2 = F 
 Similarly, 
 RAIN - ? 
 R + 2 = T, A + 2 = C, I + 2 = K, N + 2 = P 
 So, RAIN is coded as TCKP. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A mixture contains milk and water in the ratio 3 : 5. If the total quantity is 40 litres, how much milk should be added to make the ratio 1 : 1?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A mixture contains milk and water in the ratio 3 : 5. If the total quantity is 40 litres, how much milk should be added to make the ratio 1 : 1?', '["8 L", "10 L", "12 L", "15 L"]'::jsonb, 1, 'Given: 
 A mixture contains milk and water in the ratio 3 : 5. If the total quantity is 40 litres. 
 Solution: 
 Total parts = (3 + 5 = 8) 
 Total quantity = 40 litres 
 3 
 Milk = ( × 40 = 15 ) L 
 8 
 5 
 Water = ( × 40 = 25 ) L 
 8 
 To make the ratio 1 : 1, milk must equal water. 
 Water remains 25 L, so milk should also be 25 L. 
 Milk to be added: 
 25 - 15 = 10 L 
 So, 10 L milk should be added to make the ratio 1 : 1. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Read the following statement carefully and identify the conclusion(s) that follow. 
 Statement: 
 All registered voters received voter ID cards. 
 Conclusions: 
 I. Some people received voter ID cards. 
 II. No unregistered person received a voter ID card.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Read the following statement carefully and identify the conclusion(s) that follow. 
 Statement: 
 All registered voters received voter ID cards. 
 Conclusions: 
 I. Some people received voter ID cards. 
 II. No unregistered person received a voter ID card.', '["Only I follows", "Only II follows", "Both I and II follow", "Neither I nor II follows"]'::jsonb, 0, 'Statement: 
 All registered voters received voter ID cards. 
 Conclusions: 
 I. Some people received voter ID cards. 
 This follows, because if all registered voters received voter ID cards, then at least some people (the registered voters) must have received them.
 II. No unregistered person received a voter ID card. 
 This does not follow, because the statement says nothing about unregistered people. They may or may not have received voter ID cards.
 So, only I follows. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Each letter of the word given below is arranged in alphabetical order. How many letters are there between the 4th letter from the left and the 3rd
 letter from the right in the new arrangement? HOSPITAL') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Each letter of the word given below is arranged in alphabetical order. How many letters are there between the 4th letter from the left and the 3rd
 letter from the right in the new arrangement? HOSPITAL', '["One", "Two", "Three", "Four"]'::jsonb, 0, 'Given: HOSPITAL 
 Arrange the letters of HOSPITAL in alphabetical order: 
 A, H, I, L, O, P, S, T 
 4th letter from the left = L 
 3rd letter from the right = P 
 Only O lies between L and P. 
 So, one letters are there between the 4th letter from the left and the 3rd letter from the right in the new arrangement.
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What should come at the place of the question mark (?) in the following series? 
 2, 3, 8, 9, 26, 27, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What should come at the place of the question mark (?) in the following series? 
 2, 3, 8, 9, 26, 27, ?', '["54", "56", "80", "82"]'::jsonb, 2, 'Given: 2, 3, 8, 9, 26, 27, ? 
 Separate them into two sequences: 
 1st sequence: 2, 8, 26, ? 
 2 × 3 + 2 = 8 
 8 × 3 + 2 = 26 
 26 × 3 + 2 = 80 
 2nd sequence: 3, 9, 27 
 Each number is multiplied by 3. 
 3 × 3 = 9 
 9 × 3 = 27 
 So, the missing term is 80. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster from the given options that will replace the question mark (?) in the following series.
 ABZ, BCY, CDX, DEW, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Select the letter-cluster from the given options that will replace the question mark (?) in the following series.
 ABZ, BCY, CDX, DEW, ?', '["EEV", "EFV", "EFU", "EFX"]'::jsonb, 1, 'Given: ABZ, BCY, CDX, DEW, ? 
 Logic: 1st letter + 1, 2nd letter + 1 and 3rd letter - 1 place. 
 For, 1st letter 
 A + 1 = B, B + 1 = C, C + 1 = D, D + 1 = E 
 For, 1st letter 
 B + 1 = C, C + 1 = D, D + 1 = E, E + 1 = F 
 For, 1st letter 
 Z - 1 = Y, Y - 1 = X, X - 1 = W, W - 1 = V 
 So, the missing term is EFV. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In the following question, the second word is formed by rearranging the letters of the first word using a specific pattern. Apply the same pattern
 to the third word. 
 PLANET : LPAENT :: ORANGE : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'In the following question, the second word is formed by rearranging the letters of the first word using a specific pattern. Apply the same pattern
 to the third word. 
 PLANET : LPAENT :: ORANGE : ?', '["ROAGNE", "OARNGE", "OGRANE", "OARNEG"]'::jsonb, 0, 'Given: PLANET : LPAENT :: ORANGE : ? 
 Logic: Position of letters are interchanged. 
 For, PLANET : LPAENT 
 Similarly, 
 ORANGE : ? 
 So, ORANGE : ROAGNE 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster that can replace the question mark (?) in the given series. 
 LMP, NOR, PQT, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Select the letter-cluster that can replace the question mark (?) in the given series. 
 LMP, NOR, PQT, ?', '["RVU", "RUV", "STV", "RSV"]'::jsonb, 3, 'Given: LMP, NOR, PQT, ? 
 Logic: Letters are increasing + 2 place. 
 L + 2 = N, N + 2 = P, P + 2 = R 
 M + 2 = O, O + 2 = Q, Q + 2 = S 
 P + 2 = R, R + 2 = T, T + 2 = V 
 So, the missing term is RSV. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 9/11 = A and 3/7 = B, then find the value of A - B.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 9/11 = A and 3/7 = B, then find the value of A - B.', '["0.29", "0.39", "0.35", "0.22"]'::jsonb, 1, 'Given: 
 If 9/11 = A and 3/7 = B. 
 Solution: 
 9 3 
 A = and B = 
 11 7 
 Convert to decimals: 
 9 
 A = ≈ 0.8181 
 11 
 3 
 B = ≈ 0.4285 
 7 
 Now find the difference: 
 A - B ≈ 0.8181 - 0.4285 = 0.3896 
 So, 0.39 the value of A - B. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Pointing to a woman, Rahul said, “She is the wife of my father’s only son.”How is the woman related to Rahul?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Pointing to a woman, Rahul said, “She is the wife of my father’s only son.”How is the woman related to Rahul?', '["Sister", "Mother", "Wife", "Sister-in-law"]'::jsonb, 2, 'Given: 
 Pointing to a woman, Rahul said, “She is the wife of my father’s only son.” 
 From the given information blood relation diagram will be. 
 So, the woman is wife of Rahul. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'How many meaningful four-letter English words can be formed using the 1st, 3rd, 5th and 6th letters of the word “TEACHER”, using each letter
 only once in each word?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'How many meaningful four-letter English words can be formed using the 1st, 3rd, 5th and 6th letters of the word “TEACHER”, using each letter
 only once in each word?', '["1", "2", "3", "4"]'::jsonb, 1, 'Given: TEACHER 
 Positions and letters: 
 1st letter = T 
 3rd letter = A 
 5th letter = H 
 6th letter = E 
 So, the letters are: T, A, H, E 
 Now form meaningful four-letter English words using each letter once: HEAT and HATE 
 No other meaningful four-letter English words can be formed. 
 Total meaningful words = 2 
 So, 2 words can be formed using the 1st, 3rd, 5th and 6th letters of the word. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What comes next in the given number series? 
 1, 8, 27, 64, 125, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What comes next in the given number series? 
 1, 8, 27, 64, 125, ?', '["196", "216", "225", "256"]'::jsonb, 1, 'Given: 1, 8, 27, 64, 125, ? 
 Logic: Numbers are perfect cube of natural number from 1. 
 1 = 13 
 8 = 23 
 27 = 33 
 64 = 43 
 125 = 53 
 Next number = 6 
 63= 216 
 So, the missing term is 216. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following alternatives will replace the question mark? 
 Ignition, Acceleration, Motion, Deceleration, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following alternatives will replace the question mark? 
 Ignition, Acceleration, Motion, Deceleration, ?', '["Speed", "Stop", "Brake", "Control"]'::jsonb, 1, 'Given: Ignition, Acceleration, Motion, Deceleration, ? 
 The words represent stages of movement in sequence: 
 Ignition → starting the process 
 Acceleration → gaining speed 
 Motion → moving steadily 
 Deceleration → slowing down 
 Stop → coming to rest 
 So, the logical continuation after Deceleration is Stop. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In the following question, select the related word from the given alternatives. 
 Ontology : Being :: Aesthetics : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'In the following question, select the related word from the given alternatives. 
 Ontology : Being :: Aesthetics : ?', '["Beauty", "Logic", "Knowledge", "Reality"]'::jsonb, 0, 'Given: Ontology : Being :: Aesthetics : ? 
 Ontology is a branch of philosophy that studies being or existence. 
 Similarly, 
 Aesthetics : ? 
 Aesthetics is a branch of philosophy that studies beauty, art and taste. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the sum of 48 and 52 is multiplied by 3, what will be the result?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If the sum of 48 and 52 is multiplied by 3, what will be the result?', '["300", "294", "312", "288"]'::jsonb, 0, 'Given: 
 If the sum of 48 and 52 is multiplied by 3. 
 Solution: 
 Sum: 
 48 + 52 = 100 
 Now multiply by 3: 
 100 × 3 = 300 
 So, 300 will be the result. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Identify the assumptions that must be implicit for the statement to be valid. 
 Statement: 
 Despite improved internet speeds, cybersecurity threats continue to increase globally. 
 Assumptions: 
 I. Faster internet increases digital exposure. 
 II. Cyber threats are unaffected by internet speed. 
 III. Cybersecurity measures are inadequate worldwide.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Identify the assumptions that must be implicit for the statement to be valid. 
 Statement: 
 Despite improved internet speeds, cybersecurity threats continue to increase globally. 
 Assumptions: 
 I. Faster internet increases digital exposure. 
 II. Cyber threats are unaffected by internet speed. 
 III. Cybersecurity measures are inadequate worldwide.', '["Only I", "Only I and III", "Only II", "All I, II and III"]'::jsonb, 1, 'Statement: 
 Despite improved internet speeds, cybersecurity threats continue to increase globally. 
 Assumptions: 
 I. Faster internet increases digital exposure. 
 This is implicit. Improved internet speeds usually lead to more online activity, which can increase exposure to cyber threats.
 II. Cyber threats are unaffected by internet speed. 
 This is not necessary. The statement does not say threats are independent of speed; it only says they continue to increase despite improvements.
 III. Cybersecurity measures are inadequate worldwide. 
 This is implicit. If threats are increasing globally despite technological improvement, it suggests current cybersecurity measures are not sufficient.
 So, only I and III are implicit. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 4 @ 2 = 12 and 6 @ 3 = 27, then what is the value of 8 @ 4?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 4 @ 2 = 12 and 6 @ 3 = 27, then what is the value of 8 @ 4?', '["48", "64", "32", "40"]'::jsonb, 0, 'Given: If 4 @ 2 = 12 and 6 @ 3 = 27 
 Logic: 1st number2- 2nd number2= 3rd number 
 For, 4 @ 2 = 12 
 42- 22= 16 - 4 = 12 
 For, 6 @ 3 = 27 
 62- 32= 36 - 9 = 27 
 Similarly, 
 8 @ 4 = ? 
 82- 42= 64 - 16 = 48 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements correctly reflect India''s recent digital governance initiatives? 
 1. DigiLocker enables citizens to store official documents digitally. 
 2. BharatNet focuses on urban metro connectivity only.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following statements correctly reflect India''s recent digital governance initiatives? 
 1. DigiLocker enables citizens to store official documents digitally. 
 2. BharatNet focuses on urban metro connectivity only.', '["Only 1", "Only 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 0, 'The correct answer is (A) Only 1 
 Explanation: 
 • Statement 1 is Correct: DigiLocker is a flagship initiative under the Digital India programme. It provides a cloud-based platform for issuance and
 verification of documents & certificates digitally, thus eliminating the use of physical documents. 
 • Statement 2 is Incorrect: BharatNet is not focused on urban metro connectivity. Its primary objective is to provide high-speed broadband
 connectivity to all 2.5 lakh Gram Panchayats (villages) in India to bridge the digital divide between rural and urban areas.
 Information Booster: 
 • Digital India: Launched in 2015, it aims to transform India into a digitally empowered society and knowledge economy.
 • BharatNet (formerly NOFN): It is the world''s largest rural broadband connectivity project using Optical Fibre.
 • UMANG: Unified Mobile Application for New-age Governance, which provides a single platform for all Indian Citizens to access pan-India e-Gov
 services. 
 Additional Knowledge: 
 • Urban Connectivity: Initiatives like the "Smart Cities Mission" focus on urban infrastructure, while BharatNet specifically targets the rural
 backbone. 
 • National Digital Literacy Mission (NDLM): Complements infrastructure projects by ensuring people have the skills to use digital tools.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): GST is a destination-based tax. 
 Reason (R): GST is levied only on manufacturing.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Assertion (A): GST is a destination-based tax. 
 Reason (R): GST is levied only on manufacturing.', '["Both A and R are true, and R explains A", "Both A and R are true, but R does not explain A", "A is true, but R is false", "A is false, but R is true"]'::jsonb, 2, 'The correct answer is (C) A is true, but R is false 
 Explanation: 
 • Assertion (A) is True: Goods and Services Tax (GST) is indeed a destination-based consumption tax. This means the tax is collected by the state
 where the goods or services are finally consumed, rather than the state where they were produced. 
 • Reason (R) is False: GST is not levied "only" on manufacturing. It is a multi-stage tax levied on every value addition, including manufacturing, sale,
 and provision of services. 
 • Unlike the old Excise Duty which was specific to manufacturing, GST covers the entire supply chain until the final retail sale.
 Information Booster: 
 • IGST: Integrated GST is collected by the Central Government on inter-state supply of goods and services.
 • Dual GST: India follows a dual GST model where both the Centre (CGST) and the States (SGST) simultaneously levy tax on a common base.
 • Input Tax Credit (ITC): A key feature of GST that allows taxpayers to claim credit for taxes paid on inputs, thereby avoiding the cascading effect
 of taxes. 
 Additional Knowledge: 
 • Origin-based tax: Before GST, many taxes like Central Sales Tax (CST) were origin-based, where the tax revenue went to the state of production.
 • Cascading Effect: This refers to "tax on tax." GST was introduced to eliminate this by providing a seamless credit flow throughout the value chain.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the main objective of the Right to Information Act, 2005?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the main objective of the Right to Information Act, 2005?', '["To regulate media", "To ensure transparency in governance", "To control elections", "To promote digital literacy"]'::jsonb, 1, 'The correct answer is (B) To ensure transparency in governance 
 Explanation: 
 • The RTI Act was enacted to provide a practical regime for citizens to access information under the control of public authorities.
 • Its primary goal is to promote transparency and accountability in the working of every public authority, thereby curbing corruption.
 • It empowers citizens to ask questions and seek information from the government, making democracy more participative and meaningful.
 Information Booster: 
 • Article 19(1)(a): The Supreme Court has held that the right to information is a fundamental right derivative of the right to freedom of speech and
 expression. 
 • Exemptions: Section 8 of the RTI Act lists categories of information exempt from disclosure, such as matters related to national security or cabinet
 papers. 
 • Timeline: Information must generally be provided within 30 days of the request. If it concerns the life or liberty of a person, it must be provided
 within 48 hours. 
 Additional Knowledge: 
 • To regulate media (Option A): Media regulation is usually handled by bodies like the Press Council of India (PCI) or through specific
 broadcasting laws, not the RTI Act. 
 • To control elections (Option C): Election control is the mandate of the Election Commission of India under Article 324.
 • To promote digital literacy (Option D): While RTI can be filed online, digital literacy is promoted through schemes like PMGDISHA (Pradhan
 Mantri Gramin Digital Saksharta Abhiyan).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What change did the Charter Act of 1813 bring to the East India Company?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'What change did the Charter Act of 1813 bring to the East India Company?', '["Ended Company''s trade monopoly", "Abolished Company rule", "Introduced universal suffrage", "Created provincial governments"]'::jsonb, 0, 'The correct answer is (A) Ended Company''s trade monopoly 
 Explanation: 
 • The Charter Act of 1813 ended the commercial monopoly of the East India Company in India; however, the Company''s monopoly in trade with
 China and trade in tea was kept intact. 
 • It allowed all British merchants to trade with India, reflecting the growing influence of ''laissez-faire'' and the demands of British industrialists during
 the Industrial Revolution. 
 • The Act also asserted the sovereignty of the British Crown over the Indian territories held by the Company.
 Information Booster: 
 • Education: The Act provided for a sum of one lakh rupees to be set aside annually for the promotion of education and the encouragement of
 learned Indians. 
 • Missionaries: It allowed Christian missionaries to come to India for the purpose of enlightening the people.
 • Extension: The Company''s charter was extended for another 20 years. 
 Additional Knowledge: 
 • Abolished Company rule (Option B): This happened much later through the Government of India Act 1858, following the Revolt of 1857.
 • Universal Suffrage (Option C): This was introduced only with the commencement of the Indian Constitution in 1950.
 • Charter Act 1833: This act eventually ended the Company''s monopoly even in tea and China trade, making it a purely administrative body.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements about Red Fort are correct? 
 1. It was constructed during the reign of Shah Jahan. 
 2. It is located on the banks of the Yamuna River. 
 3. It served as the main residence of Mughal emperors.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following statements about Red Fort are correct? 
 1. It was constructed during the reign of Shah Jahan. 
 2. It is located on the banks of the Yamuna River. 
 3. It served as the main residence of Mughal emperors.', '["1 and 2 only", "2 and 3 only", "1 and 3 only", "1, 2 and 3"]'::jsonb, 3, 'The correct answer is (D) 1, 2 and 3 
 Explanation: 
 • Statement 1: The Red Fort (Lal Qila) was commissioned by the Mughal Emperor Shah Jahan in 1638, when he decided to shift his capital from Agra
 to Delhi (Shahjahanabad). 
 • Statement 2: It is situated on the banks of the Yamuna River. Its design took advantage of the river''s water for filling the moats and for the "Nahr-
 i-Bihisht" (Stream of Paradise) canals. 
 • Statement 3: For nearly 200 years, until 1857, it served as the main residence of the Mughal emperors. It was the ceremonial and political center of
 the Mughal state. 
 Information Booster: 
 • UNESCO World Heritage Site: The Red Fort Complex was designated a UNESCO World Heritage site in 2007.
 • Architect: Ustad Ahmad Lahori, the same architect who designed the Taj Mahal, is credited with the design of the Red Fort.
 • Structures inside: Key structures include the Diwan-i-Aam (Hall of Public Audience), Diwan-i-Khas (Hall of Private Audience), and the Moti Masjid
 (Pearl Mosque). 
 Additional Knowledge: 
 • The fort is named for its massive enclosing walls of red sandstone. 
 • It is the site from which the Prime Minister of India addresses the nation on Independence Day (August 15) every year.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'According to recent reports, which factor has significantly impacted global peace trends?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'According to recent reports, which factor has significantly impacted global peace trends?', '["Technological innovation", "Armed conflicts", "Tourism growth", "Agricultural productivity"]'::jsonb, 1, 'The correct answer is (B) Armed conflicts 
 Explanation: 
 • Reports like the Global Peace Index (GPI) have consistently shown that the world is becoming less peaceful, primarily due to an increase in armed
 conflicts. 
 • Factors include the rise in internal conflicts, cross-border wars, and the internationalization of domestic disputes.
 • These conflicts lead to increased military expenditure, displacement of people (refugees), and instability in global markets.
 Information Booster: 
 • Global Peace Index (GPI): Produced by the Institute for Economics and Peace (IEP), it ranks nations according to their level of peacefulness.
 • Indicators: GPI uses 23 indicators grouped into three themes: Societal Safety and Security, Ongoing Domestic and International Conflict, and
 Militarization. 
 • Impact of Conflict: Beyond human loss, conflicts have a massive economic impact, often costing trillions of dollars in global GDP.
 Additional Knowledge: 
 • Technological innovation (Option A): While technology affects warfare (drones, cyber warfare), the physical presence of "armed conflict" is the
 direct cause cited for the decline in peace. 
 • Tourism and Agriculture (Options C & D): These are generally positive indicators of development but do not dictate global peace trends to the
 same extent as military conflict.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The dependency ratio refers to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The dependency ratio refers to:', '["Ratio of imports to exports", "Ratio of dependent population to working population", "Ratio of GDP to population", "Difference between birth and death rates"]'::jsonb, 1, 'The correct answer is (B) Ratio of dependent population to working population 
 Explanation: 
 • The dependency ratio is an age-population ratio of those typically not in the labor force (the dependent part ages 0 to 14 and 65+) and those
 typically in the labor force (the productive part ages 15 to 64). 
 • It is used to measure the pressure on the productive population of a country. 
 • A high dependency ratio indicates that the working-age population and the overall economy face a greater burden in supporting the young and the
 elderly. 
 Information Booster: 
 • Demographic Dividend: This occurs when the dependency ratio is low, meaning the proportion of the working-age population is high, potentially
 leading to rapid economic growth. 
 • Child Dependency Ratio: specifically the ratio of those aged 0–14 to the 15–64 age group. 
 • Old-age Dependency Ratio: specifically the ratio of those aged 65+ to the 15–64 age group. 
 Additional Knowledge: 
 • Ratio of imports to exports (Option A): This relates to the Trade Balance or Terms of Trade. 
 • Ratio of GDP to population (Option C): This is the definition of GDP per capita, which measures the average economic output per person.
 • Difference between birth and death rates (Option D): This is known as the Natural Growth Rate of a population.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which statement highlights a key feature of India''s IT industry?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which statement highlights a key feature of India''s IT industry?', '["Depends entirely on imports", "Strong global outsourcing presence", "Limited to domestic markets", "Controlled only by government"]'::jsonb, 1, 'The correct answer is (B) Strong global outsourcing presence 
 Explanation: 
 • India is a global leader in the IT-BPM (Business Process Management) sector. It is the world''s largest sourcing destination, accounting for
 approximately 55% of the global service sourcing market. 
 • The industry is characterized by cost competitiveness, a large pool of English-speaking skilled manpower, and high-quality software development
 capabilities. 
 • Major Indian IT hubs include Bengaluru (the Silicon Valley of India), Hyderabad, Pune, and Chennai.
 Information Booster: 
 • NASSCOM: The National Association of Software and Service Companies is the premier trade body and chamber of commerce of the Tech industry
 in India. 
 • GDP Contribution: The IT sector contributes significantly to India''s GDP (roughly 7-8%) and is a major source of foreign exchange earnings.
 • Y2K Crisis: The Y2K bug at the turn of the millennium was a major turning point that established Indian software expertise on the global stage.
 Additional Knowledge: 
 • Depends on imports (Option A): While India imports hardware, it is a massive exporter of software and services.
 • Limited to domestic (Option C): The industry is primarily export-oriented, though the domestic market is also growing.
 • Controlled by Government (Option D): The IT sector is largely private-led, with the government acting as a facilitator through policies like STPI
 (Software Technology Parks of India).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Under recent climate action plans, which sector receives major focus for adaptation?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Under recent climate action plans, which sector receives major focus for adaptation?', '["Defence", "Agriculture", "Space research", "Banking"]'::jsonb, 1, 'The correct answer is (B) Agriculture 
 Explanation: 
 • Agriculture is highly vulnerable to climate change due to its dependence on monsoon patterns, temperature, and water availability.
 • Climate adaptation in agriculture includes developing heat-resistant crop varieties, improving irrigation efficiency (per drop more crop), and
 promoting organic farming. 
 • National Mission for Sustainable Agriculture (NMSA) is one of the eight missions under India''s National Action Plan on Climate Change (NAPCC).
 Information Booster: 
 • NAPCC: Launched in 2008, it outlines eight national missions including Solar Mission, Enhanced Energy Efficiency, Sustainable Habitat, Water
 Mission, etc. 
 • Climate Resilient Agriculture (NICRA): A network project of the ICAR aimed at enhancing the resilience of Indian agriculture to climate change
 through strategic research and technology demonstration. 
 • COP (Conference of Parties): Global climate summits where countries discuss mitigation (reducing emissions) and adaptation (adjusting to
 impacts). 
 Additional Knowledge: 
 • Defence (Option A): While climate change is a security threat, it is not the primary focus of climate "adaptation" funds compared to food security.
 • Space Research (Option C): Space technology helps in monitoring climate change but is not the sector being "adapted" to climate impacts.
 • Banking (Option D): Banking is shifting toward "Green Finance," but it is an enabler of climate action rather than a primary sector for
 biological/environmental adaptation.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which Article of the Constitution deals with the appointment of the Prime Minister?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which Article of the Constitution deals with the appointment of the Prime Minister?', '["Article 72", "Article 74", "Article 75", "Article 76"]'::jsonb, 2, 'The correct answer is (C) Article 75 
 Explanation: 
 • Article 75 of the Indian Constitution specifically states that the Prime Minister shall be appointed by the President and the other Ministers shall be
 appointed by the President on the advice of the Prime Minister. 
 • It also mentions that the Ministers shall hold office during the pleasure of the President and are collectively responsible to the Lok Sabha.
 • The Prime Minister is the head of the Union Council of Ministers. 
 Information Booster: 
 • Qualification: To be a PM, one must be a member of either the Lok Sabha or Rajya Sabha. If not a member at the time of appointment, they must
 become one within 6 months. 
 • Oath: The President administers the oath of office and secrecy to the Prime Minister. 
 • Real Executive: While the President is the nominal head (De Jure), the PM is the real executive head (De Facto) of the government.
 Additional Knowledge: 
 • Article 72 (Option A): Deals with the power of the President to grant pardons, reprieves, respites, or remissions of punishment.
 • Article 74 (Option B): Deals with the Council of Ministers to aid and advise the President. 
 • Article 76 (Option D): Deals with the appointment and duties of the Attorney General for India.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Why are footballs generally spherical in shape?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Why are footballs generally spherical in shape?', '["For aesthetic appeal", "To ensure uniform motion", "To reduce friction", "To increase weight"]'::jsonb, 1, 'The correct answer is (B) To ensure uniform motion 
 Explanation: 
 • A spherical shape ensures that the ball has the same aerodynamic properties and physical response regardless of the direction in which it is kicked
 or how it spins. 
 • It provides a predictable bounce and allows for smoother rolling on the ground. 
 • Mechanically, a sphere has the best volume-to-surface area ratio, allowing it to maintain internal air pressure evenly throughout the casing.
 Information Booster: 
 • Aerodynamics: The smooth, round shape allows the ball to travel through the air with consistent drag, which is essential for curved shots (the
 Magnus Effect). 
 • Evolution: Early footballs were often made from animal bladders and were roughly oval; the modern spherical shape was standardized to improve
 the fairness and skill-level of the game. 
 • Magnus Effect: This is the phenomenon where a spinning ball curves away from its principal flight path, heavily dependent on the ball''s spherical
 symmetry. 
 Additional Knowledge: 
 • Aesthetic appeal (Option A): While they look good, the shape is dictated by physics and gameplay requirements.
 • Reduce friction (Option C): While rolling friction is lower for a sphere than most shapes, the primary reason for the shape is the predictability of
 motion. 
 • Increase weight (Option D): Shape does not necessarily determine weight; the materials used do.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements about the atmosphere is correct? 
 1. Troposphere is the lowest layer of the atmosphere. 
 2. Ionosphere lies above the mesosphere.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following statements about the atmosphere is correct? 
 1. Troposphere is the lowest layer of the atmosphere. 
 2. Ionosphere lies above the mesosphere.', '["Statement 1 only", "Statement 2 only", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 
 Explanation: 
 • Statement 1 is Correct: The Troposphere is the lowest layer of Earth''s atmosphere. It contains roughly 75-80% of the atmosphere''s mass and
 almost all water vapor. All weather phenomena (clouds, rain, etc.) occur here. 
 • Statement 2 is Correct: The Ionosphere is a part of the upper atmosphere (specifically within the Thermosphere) that lies above the mesosphere.
 It is characterized by high concentrations of ions and free electrons and facilitates long-distance radio communication.
 Information Booster: 
 • Order of Layers: From surface upwards: Troposphere, Stratosphere, Mesosphere, Thermosphere (including Ionosphere), and Exosphere.
 • Ozone Layer: Found in the Stratosphere, it protects Earth from harmful UV radiation. 
 • Mesosphere: This is the coldest layer where meteors usually burn up upon entry. 
 Additional Knowledge: 
 • Tropopause: The boundary between the troposphere and the stratosphere. 
 • Thermosphere: In this layer, temperature increases rapidly with height due to the absorption of solar radiation.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which statement best describes the contribution of Kabir to Indian literature?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which statement best describes the contribution of Kabir to Indian literature?', '["Promoted ritualistic worship", "Criticized social inequalities through verses", "Wrote only court poetry", "Composed epics in Sanskrit"]'::jsonb, 1, 'The correct answer is (B) Criticized social inequalities through verses 
 Explanation: 
 • Kabir Das was a 15th-century Indian mystic poet and saint, whose writings influenced Hinduism''s Bhakti movement and his verses are found in
 Sikhism''s scripture Guru Granth Sahib. 
 • He is famous for his ''Dohas'' (couplets) and ''Bijak'' through which he criticized the hypocrisy of organized religions and the caste system.
 • He emphasized the oneness of God and promoted a path of inner devotion rather than external rituals or idol worship.
 Information Booster: 
 • Nirguna Bhakti: Kabir belonged to the Nirguna school of Bhakti, which believes in a formless God. 
 • Language: He wrote in a language that was a mix of Hindi, Bhojpuri, and other dialects, often called ''Sadhukkari Bhasha'' (the language of seekers),
 making his message accessible to common people. 
 • Legacy: His followers are known as Kabir Panthis. 
 Additional Knowledge: 
 • Ritualistic worship (Option A): Kabir was a staunch opponent of rituals, pilgrimage, and idol worship.
 • Court poetry (Option C): Unlike many medieval poets, Kabir was a weaver by profession and stayed away from royal courts, focusing on social
 and spiritual reform. 
 • Sanskrit (Option D): Kabir intentionally avoided Sanskrit (the language of the elite) and used vernacular languages to connect with the masses.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the primary function of mitochondria?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the primary function of mitochondria?', '["Protein synthesis", "Energy production", "Cell division", "Waste removal"]'::jsonb, 1, 'The correct answer is (B) Energy production 
 Explanation: 
 • Mitochondria are often referred to as the "Powerhouse of the Cell." 
 • Their primary function is to perform cellular respiration, which involves taking in nutrients from the cell, breaking them down, and turning them into
 energy. 
 • This energy is produced in the form of ATP (Adenosine Triphosphate), which the cell uses to perform various biological processes.
 Information Booster: 
 • Structure: Mitochondria have a double-membrane structure. The inner membrane is folded into structures called cristae to increase surface area
 for chemical reactions. 
 • Semi-autonomous: Mitochondria contain their own DNA (mtDNA) and ribosomes, meaning they can produce some of their own proteins and
 replicate independently of the cell. 
 • Endosymbiotic Theory: It is widely believed that mitochondria originated from free-living bacteria that were engulfed by ancestral eukaryotic
 cells. 
 Additional Knowledge: 
 • Protein synthesis (Option A): This is primarily the function of Ribosomes and the Rough Endoplasmic Reticulum.
 • Cell division (Option C): This process is regulated by the nucleus and involves structures like centrioles and the spindle apparatus.
 • Waste removal (Option D): This is the primary role of Lysosomes (which contain digestive enzymes) and vacuoles.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'At the 1980 Moscow Olympics, which timing did India record in men''s hockey final?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'At the 1980 Moscow Olympics, which timing did India record in men''s hockey final?', '["2\u20131", "3\u20132", "1\u20130", "4\u20133"]'::jsonb, 3, 'The correct answer is (D) 4–3 
 Explanation: 
 • In the 1980 Moscow Olympics men''s hockey final, India defeated Spain with a score of 4–3. 
 • This victory earned India its eighth and most recent Olympic gold medal in field hockey. 
 • The Indian team was captained by V. Bhaskaran. The match was intense, with India leading 3-0 at one point before Spain staged a comeback,
 making the final score 4-3. 
 Information Booster: 
 • Historical Context: The 1980 Olympics were boycotted by several Western nations (led by the US) due to the Soviet invasion of Afghanistan,
 which affected the competitiveness of the field. 
 • India''s Dominance: India had previously won gold medals in 1928, 1932, 1936, 1948, 1952, 1956, and 1964.
 • Goal Scorers: In the final, Bir Bahadur Chhetri was the goalkeeper, and Surinder Singh Sodhi was the top scorer for India in the tournament.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Examine the statements about Chandrayaan-3 mission: 
 1. It successfully landed near the Moon’s south pole. 
 2. It carried an orbiter along with the lander and rover.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Examine the statements about Chandrayaan-3 mission: 
 1. It successfully landed near the Moon’s south pole. 
 2. It carried an orbiter along with the lander and rover.', '["Only 1", "Only 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 0, 'The correct answer is (A) Only 1 
 Explanation: 
 • Statement 1 is Correct: On August 23, 2023, India''s Chandrayaan-3 successfully performed a soft landing near the lunar south pole, making India
 the first country to reach that specific region and the fourth country to soft-land on the moon. 
 • Statement 2 is Incorrect: Unlike Chandrayaan-2, Chandrayaan-3 did not carry an orbiter. It consisted of a Propulsion Module, a Lander (Vikram),
 and a Rover (Pragyan). The mission used the existing orbiter from Chandrayaan-2 for communications. 
 Information Booster: 
 • Shiv Shakti Point: The landing site of Chandrayaan-3 was named ''Shiv Shakti Point'' by the Indian government.
 • National Space Day: August 23 was declared as National Space Day to commemorate this achievement. 
 • Payloads: Key payloads included ChaSTE (to measure thermal properties) and ILSA (to measure seismicity).
 Additional Knowledge: 
 • Propulsion Module: Instead of an orbiter, the Propulsion Module''s role was to carry the lander/rover to a 100km lunar orbit and also carry the
 SHAPE payload to study Earth from lunar orbit. 
 • LVM3: The mission was launched using the LVM3-M4 rocket, India''s heaviest launch vehicle.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which Indian state has the highest literacy rate as per Census 2011?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which Indian state has the highest literacy rate as per Census 2011?', '["Kerala", "Tamil Nadu", "Himachal Pradesh", "Punjab"]'::jsonb, 0, 'The correct answer is (A) Kerala 
 Explanation: 
 • According to the 2011 Census, Kerala has the highest literacy rate in India at 94.00%. 
 • Male literacy in Kerala was 96.11% and female literacy was 92.07%. 
 • Kerala has consistently led India in human development indicators, including health and education, since independence.
 Information Booster: 
 • National Average: The overall literacy rate in India according to Census 2011 was 74.04%. 
 • Lowest Literacy: Bihar had the lowest literacy rate in India at 61.80% as per the 2011 Census. 
 • Lakshadweep: Among Union Territories, Lakshadweep had the highest literacy rate at 91.85%. 
 Additional Knowledge: 
 • Tamil Nadu (Option B): Has a high literacy rate (around 80.1%) but is significantly behind Kerala. 
 • Himachal Pradesh (Option C): Known for high educational standards in North India, it had a literacy rate of 82.8%.
 • Definition: In Census terms, a person aged 7 and above who can both read and write with understanding in any language is considered literate.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Where is the Jawaharlal Nehru Stadium located?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Where is the Jawaharlal Nehru Stadium located?', '["Kolkata", "New Delhi", "Chennai", "Hyderabad"]'::jsonb, 1, 'The correct answer is (B) New Delhi 
 Explanation: 
 • The main and most famous Jawaharlal Nehru Stadium is located in New Delhi. It was built by the Government of India in 1982 for the 9th Asian
 Games. 
 • It is an all-seater facility that can host football and athletics. It also served as the main venue for the 2010 Commonwealth Games.
 • It is the headquarters of the Sports Authority of India (SAI). 
 Information Booster: 
 • Capacity: It is one of the largest stadiums in India, with a capacity of approximately 60,000. 
 • Global Events: It has hosted matches of the FIFA U-17 World Cup in 2017. 
 • Multiple Stadiums: While New Delhi''s is the most prominent, there are other stadiums named after Jawaharlal Nehru in cities like Chennai, Kochi,
 and Guwahati, but in the context of GS and national landmarks, New Delhi is the primary reference. 
 Additional Knowledge: 
 • Kolkata (Option A): Famous for Salt Lake Stadium (Vivekananda Yuba Bharati Krirangan) and Eden Gardens.
 • Chennai (Option C): Famous for M.A. Chidambaram Stadium (Chepauk). 
 • Hyderabad (Option D): Famous for Rajiv Gandhi International Cricket Stadium.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which commission recommended reforms in Centre-State financial relations?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which commission recommended reforms in Centre-State financial relations?', '["Finance Commission", "Sarkaria Commission", "Planning Commission", "Election Commission"]'::jsonb, 1, 'The correct answer is (B) Sarkaria Commission 
 Explanation: 
 • The Sarkaria Commission was set up in 1983 by the Central Government to examine the relationship and balance of power between state and
 central governments and suggest changes within the framework of the Constitution. 
 • Its report, submitted in 1988, contained 247 recommendations, many of which focused on financial relations and the misuse of Article 356
 (President''s Rule). 
 • It emphasized that while the Centre should be strong, the States should not be reduced to mere administrative units.
 Information Booster: 
 • Punchhi Commission: Set up in 2007, it was the second commission on Centre-State relations to review changes since the Sarkaria Commission.
 • Inter-State Council: Established in 1990 based on the recommendations of the Sarkaria Commission under Article 263.
 • Chairman: The commission was headed by Justice R.S. Sarkaria, a retired judge of the Supreme Court.
 Additional Knowledge: 
 • Finance Commission (Option A): While it recommends the distribution of tax revenues, it is a constitutional body (Article 280) that meets
 periodically, not a one-time reform commission. 
 • Planning Commission (Option C): It was an advisory body for 5-year plans; it has since been replaced by NITI Aayog.
 • Election Commission (Option D): It handles the conduct of elections, not administrative or financial relations between governments.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which statement correctly represents the Nobel Prize in Literature?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which statement correctly represents the Nobel Prize in Literature?', '["Awarded annually for scientific discoveries", "Recognizes outstanding literary contributions", "Given only to novelists", "Limited to European authors"]'::jsonb, 1, 'The correct answer is (B) Recognizes outstanding literary contributions 
 Explanation: 
 • The Nobel Prize in Literature is one of the five Nobel Prizes established by the will of Alfred Nobel in 1895.
 • It is awarded annually to an author from any country who has, in the words of Alfred Nobel''s will, produced "in the field of literature the most
 outstanding work in an ideal direction." 
 • The Swedish Academy is responsible for selecting the laureate. 
 Information Booster: 
 • First Winner: Sully Prudhomme of France (1901). 
 • Indian connection: Rabindranath Tagore was the first non-European to win the Nobel Prize in Literature (1913) for his collection ''Gitanjali''.
 • Diverse genres: While often given to novelists, it has also been awarded to poets (e.g., Louise Glück), playwrights (e.g., Harold Pinter), and even
 musicians (e.g., Bob Dylan). 
 Additional Knowledge: 
 • Scientific discoveries (Option A): These are covered by the Nobel Prizes in Physics, Chemistry, and Physiology or Medicine.
 • Novelists only (Option C): This is incorrect as poets, essayists, and dramatists are also eligible.
 • European authors (Option D): While criticized for being Eurocentric in the past, the prize is officially global and has been awarded to authors
 from every continent.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The National Food Security Act primarily aims to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The National Food Security Act primarily aims to:', '["Promote exports", "Provide subsidized food grains", "Increase agricultural taxes", "Encourage private farming"]'::jsonb, 1, 'The correct answer is (B) Provide subsidized food grains 
 Explanation: 
 • The National Food Security Act (NFSA), 2013, was enacted to provide for food and nutritional security by ensuring access to adequate quantity of
 quality food at affordable prices. 
 • It covers up to 75% of the rural population and 50% of the urban population (roughly 67% of the total population) under the Targeted Public
 Distribution System (TPDS). 
 • Eligible persons are entitled to receive 5 kg of foodgrains per person per month at subsidized prices of Rs. 3/2/1 per kg for rice, wheat, and coarse
 grains respectively. 
 Information Booster: 
 • Antyodaya Anna Yojana (AAY): The poorest of the poor households under AAY continue to receive 35 kg of foodgrains per household per
 month. 
 • Women Empowerment: The Act mandates that the eldest woman of the household (18 years or above) is the head of the household for the
 purpose of issuing ration cards. 
 • Maternity Benefit: Pregnant women and lactating mothers are entitled to a nutritious meal and maternity benefit of at least Rs. 6,000.
 Additional Knowledge: 
 • Promote exports (Option A): This is managed through APEDA and trade policies, not food security laws which focus on domestic consumption.
 • Increase taxes (Option C): NFSA is a welfare scheme; it doesn''t deal with taxation. 
 • Private farming (Option D): While farming is private in India, NFSA focuses on the distribution end of the food cycle to ensure the poor do not
 go hungry.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In which type of terrain are waterfalls most commonly formed?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In which type of terrain are waterfalls most commonly formed?', '["Desert plains", "Plateau regions", "Coastal plains", "Floodplains"]'::jsonb, 1, 'The correct answer is (B) Plateau regions 
 Explanation: 
 • Waterfalls are most commonly found in plateau regions and mountainous terrains where there is a sudden change in elevation.
 • They are formed when a river or stream flows over a precipice or a steep incline, often created by the presence of hard rock overlying softer rock
 (differential erosion). 
 • In plateau regions, the edges (escarpments) provide the necessary vertical drop for water to fall freely.
 • Famous examples include the Angel Falls on the Auyán-tepui plateau in Venezuela and the Jog Falls in the Deccan Plateau of India.
 Information Booster: 
 • Knickpoint: A point in a river''s profile where there is a sharp change in channel slope, such as a waterfall or lake.
 • Plunge Pool: The deep basin excavated at the foot of a waterfall by the action of the falling water.
 • Retreat: Waterfalls often migrate upstream over time as the soft rock underneath is eroded and the hard rock ledge collapses.
 Additional Knowledge: 
 • Desert plains (Option A): These are usually characterized by flat land and minimal perennial water flow, making waterfall formation rare.
 • Coastal plains (Option C): These are low-lying areas adjacent to the sea with gentle slopes, where rivers usually meander rather than drop
 vertically. 
 • Floodplains (Option D): These are flat lands near rivers that are subject to flooding; the topography lacks the significant vertical relief required for
 waterfalls.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In Indian philosophy, which two major paths to liberation are emphasized?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In Indian philosophy, which two major paths to liberation are emphasized?', '["Karma and Jnana", "Bhakti and Yoga", "Dharma and Artha", "Moksha and Kama"]'::jsonb, 0, 'The correct answer is (A) Karma and Jnana 
 Explanation: 
 • In Indian philosophy, particularly within the Vedanta and Bhagavad Gita, several paths (margas) to spiritual liberation (Moksha) are identified.
 • Karma Marga: The path of selfless action (performing duties without attachment to results). 
 • Jnana Marga: The path of knowledge and wisdom (realizing the true nature of reality and the self). 
 • Along with Bhakti Marga (devotion), these form the core methodologies for reaching the ultimate spiritual goal.
 Information Booster: 
 • Purusharthas: These are the four goals of human life: Dharma (righteousness), Artha (prosperity), Kama (desire), and Moksha (liberation).
 • Bhagavad Gita: Synthesizes these paths, teaching that while individuals may prefer one, they are ultimately complementary.
 • Adwaita Vedanta: Strongly emphasizes Jnana (knowledge) as the direct means to liberation by removing ignorance (Avidya).
 Additional Knowledge: 
 • Bhakti and Yoga (Option B): While these are valid paths, they are often considered alongside or as subsets of the broader action-knowledge
 framework in classical debates. 
 • Dharma and Artha (Option C): These are goals of worldly life, not the ultimate paths to liberation.
 • Moksha and Kama (Option D): Moksha is the end result (liberation), not the path itself, while Kama refers to desire/pleasure.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Why is aluminium widely used in aircraft construction?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Why is aluminium widely used in aircraft construction?', '["High density", "Corrosion resistance and light weight", "Low melting point", "Magnetic properties"]'::jsonb, 1, 'The correct answer is (B) Corrosion resistance and light weight 
 Explanation: 
 • Aluminium is chosen for aircraft primarily because it has a high strength-to-weight ratio. Being lightweight reduces the fuel required for flight and
 increases payload capacity. 
 • It also possesses excellent corrosion resistance because it naturally forms a thin, protective layer of aluminium oxide when exposed to air.
 • It is highly ductile and easy to manufacture into complex shapes like wings and fuselage sections. 
 Information Booster: 
 • Duralumin: A common alloy of aluminium (95%) with copper (4%), magnesium (0.5%), and manganese (0.5%), used specifically in the aviation
 industry for added strength. 
 • Comparison: While steel is stronger, it is much heavier. While titanium is stronger and heat-resistant, it is much more expensive and difficult to
 work with. 
 • Recyclability: Aluminium is 100% recyclable, making it a sustainable choice for long-term manufacturing.
 Additional Knowledge: 
 • High density (Option A): Aluminium actually has low density (about one-third of steel), which is its main advantage.
 • Low melting point (Option C): This is actually a disadvantage for high-speed supersonic flight (where friction heat is high), but manageable for
 standard aircraft. 
 • Magnetic (Option D): Aluminium is non-magnetic, which is helpful as it doesn''t interfere with the aircraft''s navigation systems.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who inaugurated India''s first metro rail service in Kolkata?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Who inaugurated India''s first metro rail service in Kolkata?', '["Rajiv Gandhi", "Indira Gandhi", "Jyoti Basu", "P.V. Narasimha Rao"]'::jsonb, 1, 'The correct answer is (B) Indira Gandhi 
 Explanation: 
 • The foundation stone of the Kolkata Metro (India''s first metro) was laid by then Prime Minister Indira Gandhi on December 29, 1972.
 • Commercial services eventually began on October 24, 1984. Indira Gandhi was still the Prime Minister at the time of the commencement of the first
 section (Esplanade to Bhawanipur). 
 • It was a pioneering project in India, introducing the concept of rapid transit to the country long before the Delhi Metro.
 Information Booster: 
 • Kolkata Metro: It is unique because it was the only metro system in India directly under the Ministry of Railways (it is the 17th Zone of Indian
 Railways). 
 • Technical Aid: The Soviet Union provided technical assistance for the initial planning of the Kolkata Metro.
 • First Section: The first stretch was only 3.4 km long with 5 stations. 
 Additional Knowledge: 
 • Rajiv Gandhi (Option A): He became PM shortly after the inauguration following Indira Gandhi''s assassination in late 1984.
 • Jyoti Basu (Option C): He was the Chief Minister of West Bengal at the time and played a significant role in the project''s execution but did not
 perform the official inauguration. 
 • Delhi Metro: This was inaugurated much later, in 2002, by Atal Bihari Vajpayee.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Table – Daily production (in units) of 5 machines over 4 days. 
 Day M1M2M3M4M5 
 Day 1150140180130160 
 Day 2160135190135165 
 Day 3155145185140170 
 Day 4165150195145175 
 What is the average daily production of Machine M3?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Table – Daily production (in units) of 5 machines over 4 days. 
 Day M1M2M3M4M5 
 Day 1150140180130160 
 Day 2160135190135165 
 Day 3155145185140170 
 Day 4165150195145175 
 What is the average daily production of Machine M3?', '["187.5", "185", "190", "182.5"]'::jsonb, 0, 'Given: 
 Production of Machine M3: 
 Day 1 = 180, Day 2 = 190, Day 3 = 185, Day 4 = 195 
 Formula Used: 
 Sum of observations 
 Average = 
 Number of observations 
 Solution: 
 Total = 180+190+185+195 = 750 
 750 
 Average = = 187.5 
 4 
 Final Answer: 
 187.5', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The budget of a factory is distributed among raw materials, wages, and maintenance in the ratio 4:3:3. During a year, the cost of raw materials rises
 by 12%, wages by 8%, and maintenance falls by 10%. What is the overall percentage change in the total budget?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The budget of a factory is distributed among raw materials, wages, and maintenance in the ratio 4:3:3. During a year, the cost of raw materials rises
 by 12%, wages by 8%, and maintenance falls by 10%. What is the overall percentage change in the total budget?', '["0.4% decrease", "4.2% increase", "3.2% increase", "2.0% decrease"]'::jsonb, 1, 'Given: 
 Ratio of raw materials : wages : maintenance = 4 : 3 : 3 
 Increase in raw materials = 12% 
 Increase in wages = 8% 
 Decrease in maintenance = 10% 
 Formula Used: 
 ∑(Ratio×Percentage change) 
 Net percentage change = 
 ∑Ratios 
 Solution: 
 Total ratio = 4+3+3 = 10 
 (4×12)+(3×8)+(3×(−10)) 
 = 48+24−30 = 42 
 42 
 Overall change = = 4.2% 
 10 
 Final Answer: 
 4.2%increase', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Suppose p = √3 + √7, q = √8 + √2 and r = 2√3 + 2. Which of the following is true?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Suppose p = √3 + √7, q = √8 + √2 and r = 2√3 + 2. Which of the following is true?', '["p < q < r", "r < q < p", "q < p < r", "p < r < q"]'::jsonb, 2, 'Given: 
 p = 3+ 7, q = 8+ 2, r = 2 3+2 
 Solution: 
 3 = 1.732, 7 = 2.646 
 p = 1.732+2.646 = 4.378 
 8 = 2.828, 2 = 1.414 
 q = 2.828+1.414 = 4.242 
 2 3 = 3.464 
 r = 3.464+2 = 5.464 
 4.242 < 4.378 < 5.464 
 Final Answer: 
 q < p < r', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '3 1 1 1 
 Evaluate: 7− ÷ + × 1− 
 [4 {8 (2 ( 4 ))}]') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', '3 1 1 1 
 Evaluate: 7− ÷ + × 1− 
 [4 {8 (2 ( 4 ))}]', '["11/2", "21/4", "23/4", "25/4"]'::jsonb, 0, 'Given: 
 3 1 1 1 
 7− ÷ + × 1− 
 [4 {8 (2 ( 4 ))}] 
 Solution: 
 3 1 1 1 
 7− ÷ + × 1− 
 [4 {8 (2 ( 4 ))}] 
 3 1 1 3 
 = 7− ÷ + × 
 [4 {8 (2 4 )}] 
 3 1 3 
 = 7− ÷ + 
 [4 {8 8 }] 
 3 4 
 = 7− ÷ 
 [4 8] 
 3 1 
 = 7− ÷ 
 [4 2] 
 3 
 = 7− 
 2 
 11 
 = 
 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'X and Y started a business by investing ₹60,000 and ₹90,000 respectively. After 6 months, X doubled his capital, while Y reduced his capital by
 ₹30,000. If the total annual profit is ₹62,000, what is Y''s share(to the nearest integer)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'X and Y started a business by investing ₹60,000 and ₹90,000 respectively. After 6 months, X doubled his capital, while Y reduced his capital by
 ₹30,000. If the total annual profit is ₹62,000, what is Y''s share(to the nearest integer)?', '["\u20b928,182", "\u20b930,105", "\u20b933,000", "\u20b935,512"]'::jsonb, 0, 'Given: 
 X = 60000, Y = 90000 
 After 6 months: 
 X = 120000, Y = 60000 
 Total profit = 62000 
 Formula Used: 
 Profit ratio = Capital×Time 
 Solution: 
 X : 60000×6+120000×6 
 = 360000+720000 = 1080000 
 Y : 90000×6+60000×6 
 = 540000+360000 = 900000 
 X : Y = 1080000 : 900000 = 12 : 10 = 6 : 5 
 Total ratio = 11 
 5 
 Y’s share = ×62000 
 11 
 = 28181.82 
 Final Answer: 
 ₹28182', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P, Q, and R invested ₹30,000, ₹40,000, and ₹50,000 respectively in a business. If the profit at the end of the year is ₹36,000, what is Q''s share of the
 profit?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'P, Q, and R invested ₹30,000, ₹40,000, and ₹50,000 respectively in a business. If the profit at the end of the year is ₹36,000, what is Q''s share of the
 profit?', '["\u20b912,000", "\u20b911,000", "\u20b910,800", "\u20b910,000"]'::jsonb, 0, 'Given: 
 P = 30000, Q = 40000, R = 50000 
 Total profit = 36000 
 Formula Used: 
 Individual investment 
 Share of profit = ×Total profit 
 Total investment 
 Solution: 
 30000 : 40000 : 50000 = 3 : 4 : 5 
 Total ratio = 3+4+5 = 12 
 4 
 Q’s share = ×36000 
 12 
 1 
 = ×36000 = 12000 
 3 
 Final Answer: 
 ₹12000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A vendor sold 18 pens for ₹1,440 and gained a profit of 20%. How many pens must he sell for ₹1,408 to make a profit of 12%(to the nearest
 integer)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A vendor sold 18 pens for ₹1,440 and gained a profit of 20%. How many pens must he sell for ₹1,408 to make a profit of 12%(to the nearest
 integer)?', '["17", "18", "19", "20"]'::jsonb, 2, 'Given: 
 18 pens sold for 1440 
 Profit = 20% 
 New selling price = 1408 
 Required profit = 12% 
 Formula Used: 
 SP 
 CP = 
 1+ Profit 
 100 
 Solution: 
 1440 
 CP of 18 pens = = 1200 
 1.20 
 1200 200 
 CP per pen = = 
 18 3 
 1408 25 8800 
 Total CP = = 1408× = 
 1.12 28 7 
 8800 8800 3 132 
 Number of pens = 7 = × = 
 200 7 200 7 
 3 
 Final Answer: 
 132 
 = 18.85 = 19 
 7', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'From a 54-litre container of pure milk, 9 litres are removed and replaced by water. This process is repeated three times in total. What is the final
 quantity of milk left in the container?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'From a 54-litre container of pure milk, 9 litres are removed and replaced by water. This process is repeated three times in total. What is the final
 quantity of milk left in the container?', '["30.37 litres", "31.25 litres", "34.29 litres", "36.10 litres"]'::jsonb, 1, 'Given: 
 Total milk = 54 
 Milk removed each time = 9 
 Number of operations = 3 
 Formula Used: 
 n 
 Removed 
 Final milk = Initial quantity 1− 
 ( Total ) 
 Solution: 
 9 45 5 
 1− = = 
 54 54 6 
 3 
 5 
 Final milk = 54 
 (6 ) 
 125 
 = 54× 
 216 
 54 
 = ×125 
 216 
 1 
 = ×125 = 31.25 
 4 
 Final Answer: 
 31.25litres', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In a town, the present number of employed people is 40,000. If the number of employed men decreases by 4% and the number of employed
 women increases by 12%, the total employed population becomes 40,480. What is the present number of employed men?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In a town, the present number of employed people is 40,000. If the number of employed men decreases by 4% and the number of employed
 women increases by 12%, the total employed population becomes 40,480. What is the present number of employed men?', '["20,000", "22,000", "27,000", "26,000"]'::jsonb, 2, 'Given: 
 Total employed = 40000 
 Decrease in men = 4% 
 Increase in women = 12% 
 New total = 40480 
 Formula Used: 
 Percentage 
 New value = Original value 1± 
 ( 100 ) 
 Solution: 
 Let number of men = x 
 Then women = 40000−x 
 0.96x+1.12(40000−x) = 40480 
 0.96x+44800−1.12x = 40480 
 −0.16x = −4320 
 4320 
 x = = 27000 
 0.16 
 Final Answer: 
 27000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A shopkeeper ordered 12 kg of premium coffee and some kg of regular coffee. The price of premium coffee per kg was three times that of regular
 coffee. Due to a billing mistake, the quantities of the two types were interchanged, which reduced the total bill by 30%. What was the ratio of the
 quantity of premium coffee to regular coffee in the original order?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A shopkeeper ordered 12 kg of premium coffee and some kg of regular coffee. The price of premium coffee per kg was three times that of regular
 coffee. Due to a billing mistake, the quantities of the two types were interchanged, which reduced the total bill by 30%. What was the ratio of the
 quantity of premium coffee to regular coffee in the original order?', '["21:31", "23:24", "14:13", "23:11"]'::jsonb, 3, 'Given: 
 Premium coffee = 12 kg 
 Let regular coffee = x kg 
 Price of premium = 3×price of regular 
 Bill reduced by 30% 
 Formula Used: 
 Reduced amount = 70% of original amount 
 Solution: 
 Let price of regular coffee = p 
 Price of premium coffee = 3p 
 Original bill = 12×3p+x×p = 36p+xp 
 Wrong bill = 12×p+x×3p = 12p+3xp 
 12p+3xp = 0.7(36p+xp) 
 12+3x = 0.7(36+x) 
 12+3x = 25.2+0.7x 
 2.3x = 13.2 
 132 
 x = 
 23 
 132 
 Required ratio = 12 : = 276 : 132 = 23 : 11 
 23 
 Final Answer: 
 23 : 11', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P and Q together can complete a job in 16 days. Q and R together can complete it in 24 days, and R and P together can do it in 32 days. In how
 many days can P alone complete the job? 
 1') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'P and Q together can complete a job in 16 days. Q and R together can complete it in 24 days, and R and P together can do it in 32 days. In how
 many days can P alone complete the job? 
 1', '["30 days \n 2", "32 days \n 2", "38 days \n 5", "48 days"]'::jsonb, 2, 'Given: 
 1 
 P +Q = 
 16 
 1 
 Q+R = 
 24 
 1 
 R+P = 
 32 
 Formula Used: 
 1 
 Work rate = 
 Time 
 Solution: 
 1 1 1 
 (p+q)+(q +r)+(r+p) = + + 
 16 24 32 
 6+4+3 13 
 2(p+q +r) = = 
 96 96 
 13 
 p+q +r = 
 192 
 13 1 
 p = − 
 192 24 
 13−8 5 
 p = = 
 192 192 
 1 192 2 
 Time taken by P = = = 38 days 
 p 5 5 
 Final Answer: 
 2 
 38 days 
 5 
 Exam - Hall Method:', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A trader sells one variety of sugar at ₹36 per kg, incurring a 10% loss, and another variety at ₹48 per kg, incurring a 20% loss. If he mixes the two
 varieties in equal quantities and sells the mixture at ₹42 per kg, what is his overall profit or loss percentage?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A trader sells one variety of sugar at ₹36 per kg, incurring a 10% loss, and another variety at ₹48 per kg, incurring a 20% loss. If he mixes the two
 varieties in equal quantities and sells the mixture at ₹42 per kg, what is his overall profit or loss percentage?', '["Loss of 16%", "Loss of 15%", "Profit of 12.5%", "Profit of 15%"]'::jsonb, 0, 'Given: 
 SP of first variety = 36 
 Loss on first variety = 10% 
 SP of second variety = 48 
 Loss on second variety = 20% 
 Equal quantities mixed 
 SP of mixture = 42 
 Formula Used: 
 CP−SP 
 Loss % = ×100 
 CP 
 Solution: 
 36 = 90% of CP 
 1 
 36 
 CP = = 40 
 1 
 0.9 
 48 = 80% of CP 
 2 
 48 
 CP = = 60 
 2 
 0.8 
 40+60 
 Average CP = = 50 
 2 
 Average SP = 42 
 Loss = 50−42 = 8 
 8 
 Loss % = ×100 = 16% 
 50 
 Final Answer: 
 16%loss 
 Exam - hall Method:', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the area of a sector of a circle with radius 9 cm and central angle 80°?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the area of a sector of a circle with radius 9 cm and central angle 80°?', '["18\u03c0 cm\u00b2", "27\u03c0 cm\u00b2", "36\u03c0/5 cm\u00b2", "72\u03c0/5 cm\u00b2"]'::jsonb, 0, 'Given: 
 r = 9 cm 
 θ = 80∘ 
 Formula Used: 
 θ 
 Area of sector of a circle = ×πr2 
 360∘ 
 Solution: 
 80 
 Area = ×π ×92 
 360 
 2 
 = ×π ×81 
 9 
 = 18π 
 Final Answer: 
 18πcm2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following lines is parallel to 4x − 3y = 7?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following lines is parallel to 4x − 3y = 7?', '["4x \u2212 3y = 5", "3x \u2212 4y = 7", "4x + 3y = 7", "2x \u2212 3y = 5"]'::jsonb, 0, 'Given: 
 4x−3y = 7 
 Concept Used: 
 Parallel lines have equal slopes 
 Formula Used: 
 a 
 Slope of ax+by +c = 0 is − 
 b 
 Solution: 
 4x−3y −7 = 0 
 4 
 m = 
 3 
 4 
 Option A: 4x−3y −5 = 0 => m = 
 3 
 3 
 Option B: 3x−4y −7 = 0 => m = 
 4 
 4 
 Option C: 4x+3y −7 = 0 => m = − 
 3 
 2 
 Option D: 2x−3y −5 = 0 => m = 
 3 
 Final Answer: 
 4x−3y = 5', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If cos(90° − θ) = sin(2θ), what is θ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If cos(90° − θ) = sin(2θ), what is θ?', '["60\u00b0", "30\u00b0", "45\u00b0", "90\u00b0"]'::jsonb, 0, 'Given: 
 cos(90∘ −θ) = sin(2θ) 
 Formula Used: 
 cos(90∘ −θ) = sinθ 
 sin(2θ) = 2sinθcosθ 
 Solution: 
 sinθ = sin(2θ) 
 sinθ = 2sinθcosθ 
 sinθ(1−2cosθ) = 0 
 sinθ = 0 => θ = 0∘ 
 1 
 cosθ = => θ = 60∘ 
 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Given that angles A and B are complementary and cosA = 5/13, what is tanB?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Given that angles A and B are complementary and cosA = 5/13, what is tanB?', '["12/5", "5/12", "4/3", "3/4"]'::jsonb, 1, 'Given: 
 A+B = 90∘ 
 5 
 cosA = 
 13 
 Formula Used: 
 sinB = cosA 
 sinB 
 tanB = 
 cosB 
 Solution: 
 5 
 sinB = 
 13 
 cosB = 1−sin2B 
 2 
 5 12 
 = 1− = 
 (13 ) 13 
 5 5 
 tanB = 13 = 
 12 12 
 13 
 Final Answer: 
 5 
 12 
 Exam - Hall Method:', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In a cyclic quadrilateral PQRS, if angle P is 110°, what is the measure of angle R?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In a cyclic quadrilateral PQRS, if angle P is 110°, what is the measure of angle R?', '["70\u00b0", "80\u00b0", "90\u00b0", "110\u00b0"]'::jsonb, 0, 'Given: 
 ∠P = 110∘ 
 PQRS is a cyclic quadrilateral 
 Concept Used: 
 Opposite angles of a cyclic quadrilateral are supplementary 
 Formula Used: 
 ∠P +∠R = 180∘ 
 Solution: 
 ∠R = 180∘ −110∘ 
 ∠R = 70∘ 
 Final Answer: 
 70∘', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A milkman mixes water with pure milk. If he sells the mixture at the cost price of pure milk and makes a profit of 25%, what is the ratio of water to
 milk in the mixture?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A milkman mixes water with pure milk. If he sells the mixture at the cost price of pure milk and makes a profit of 25%, what is the ratio of water to
 milk in the mixture?', '["1:3", "1:4", "1:5", "2:5"]'::jsonb, 1, 'Given: 
 Selling price equals cost price of pure milk 
 Profit = 25% 
 Formula Used: 
 Water 
 Profit % = ×100 
 Milk 
 Solution: 
 Let milk = 100 
 Cost price = 100 
 Selling price = 125 
 Water = 125−100 = 25 
 Ratio of water to milk = 25 : 100 = 1 : 4 
 Final Answer: 
 1 : 4 
 Exam - Hall Method:', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two cyclists start from the same point on a circular track of length 900 m at 7:00 a.m. and ride in opposite directions. Their speeds are 6 km/h and
 9 km/h respectively. At what time will they meet for the fourth time?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two cyclists start from the same point on a circular track of length 900 m at 7:00 a.m. and ride in opposite directions. Their speeds are 6 km/h and
 9 km/h respectively. At what time will they meet for the fourth time?', '["7:15:18 a.m.", "7:14:24 a.m.", "7:30:24 a.m.", "7:36:18 a.m."]'::jsonb, 1, 'Given: 
 Length of track = 900 m = 0.9 km 
 Speed = 6 km/h 
 1 
 Speed = 9 km/h 
 2 
 Start time = 7:00 a.m. 
 Concept Used: 
 Meeting on circular track using relative speed 
 Formula Used: 
 Distance 
 Time = 
 Relative speed 
 Solution: 
 Relative speed = 6+9 = 15 km/h 
 0.9 
 Time for one meeting = = 0.06 h 
 15 
 0.06×60 = 3.6 min = 3 min 36 s 
 Time for 4th meeting = 4×3.6 = 14.4 min 
 = 14 min 24 s 
 Meeting time = 7:14:24 a.m. 
 Final Answer: 
 7:14:24 a.m.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In triangles DEF and PQR, if DE = PQ, EF = QR, and FD = RP, which congruence criterion shows that triangle DEF is congruent to triangle PQR?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In triangles DEF and PQR, if DE = PQ, EF = QR, and FD = RP, which congruence criterion shows that triangle DEF is congruent to triangle PQR?', '["SSS", "SAS", "ASA", "RHS"]'::jsonb, 0, 'Given: 
 DE = PQ 
 EF = QR 
 FD = RP 
 Formula Used: 
 If three sides of one triangle are equal to three sides of another, 
 then the triangles are congruent (SSS) 
 Solution: 
 All three corresponding sides are equal 
 => △DEF ≅ △PQR by SSS 
 Final Answer: 
 SSS', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A bus covers 30% of a journey at a speed of 24 km/h and the remaining distance at a speed of 36 km/h. What is the average speed of the bus for
 the entire journey?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A bus covers 30% of a journey at a speed of 24 km/h and the remaining distance at a speed of 36 km/h. What is the average speed of the bus for
 the entire journey?', '["28.8 km/h", "29.4 km/h", "30 km/h", "31.3 km/h"]'::jsonb, 3, 'Given: 
 30% distance at 24 km/h 
 70% distance at 36 km/h 
 Formula Used: 
 Total distance 
 Average speed = 
 Total time 
 Solution: 
 Let total distance = 100 
 Distance = 30, Distance = 70 
 1 2 
 30 5 
 Time = = 
 1 
 24 4 
 70 35 
 Time = = 
 2 
 36 18 
 5 35 
 Total time = + 
 4 18 
 45+70 115 
 = = 
 36 36 
 100 3600 720 
 Average speed = = = 
 115/36 115 23 
 Final Answer: 
 720 
 = 31.30km/h 
 23', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The area of a sector of a circle of radius 6 cm with central angle 120° is:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The area of a sector of a circle of radius 6 cm with central angle 120° is:', '["12\u03c0 cm\u00b2", "18\u03c0 cm\u00b2", "24\u03c0 cm\u00b2", "30\u03c0 cm\u00b2"]'::jsonb, 0, 'Given: 
 r = 6 cm 
 θ = 120∘ 
 Concept Used: 
 Area of a sector of a circle 
 Formula Used: 
 θ 
 Area of sector = ×πr2 
 360∘ 
 Solution: 
 120 
 Area = ×π ×62 
 360 
 1 
 = ×π ×36 
 3 
 = 12π 
 Final Answer: 
 12π', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If t = √6 + 3, find t² − 6√6.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If t = √6 + 3, find t² − 6√6.', '["3", "5", "9", "15"]'::jsonb, 3, 'Given: 
 t = 6+3 
 Formula Used: 
 (a+b)2 = a2 +b2 +2ab 
 Solution: 
 t2 = ( 6+3)2 
 = 6+9+2× 6×3 
 = 15+6 6 
 t2 −6 6 = 15 
 Final Answer: 
 15', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the radian measure of 135°?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'What is the radian measure of 135°?', '["3\u03c0/5", "5\u03c0/6", "3\u03c0/4", "7\u03c0/6"]'::jsonb, 2, 'Given: 
 135∘ 
 Concept Used: 
 Conversion of degrees to radians 
 Formula Used: 
 π 
 Radians = Degrees× 
 180 
 Solution: 
 π 
 135× 
 180 
 135 
 = π 
 180 
 3 
 = π 
 4 
 Final Answer: 
 3π 
 4', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If sin²θ − cos²θ = −1/3, find the value of cos²θ.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If sin²θ − cos²θ = −1/3, find the value of cos²θ.', '["1/3", "1/2", "2/3", "5/6"]'::jsonb, 2, 'Given: 
 1 
 sin2θ−cos2θ = − 
 3 
 Formula Used: 
 sin2θ−cos2θ = −cos2θ 
 cos2θ = 2cos2θ−1 
 Solution: 
 1 
 −cos2θ = − 
 3 
 1 
 cos2θ = 
 3 
 1 
 2cos2θ−1 = 
 3 
 4 
 2cos2θ = 
 3 
 2 
 cos2θ = 
 3 
 Final Answer: 
 2 
 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: FLEETING') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: FLEETING', '["Short-lived", "Transient", "Enduring", "Momentary"]'::jsonb, 2, 'The correct option is (c). 
 The word FLEETING means lasting for a very short time; passing quickly and not permanent (Hindi meaning: क्षिणक/अल्पकािलक). It is used for things
 like moments, feelings, or events that disappear soon. 
 Example: The joy of winning the prize was fleeting, and soon she returned to her routine. 
 The antonym must express the opposite idea, that is, something that lasts for a long time. The word ENDURING means continuing for a long time;
 lasting and persistent (Hindi meaning: स्थायी/दीघकािलक). Therefore, it is the most appropriate antonym.
 Example: Their friendship was enduring despite many difficulties. 
 Synonyms of FLEETING: brief, momentary, transient, short-lived. 
 Antonyms of FLEETING: enduring, lasting, permanent, long-term. 
 Meanings of all the other given options: 
 Option A: Short-lived – lasting for a short time (Hindi meaning: अल्पकािलक). 
 Option B: Transient – temporary; not lasting (Hindi meaning: अस्थायी). 
 Option D: Momentary – lasting only a moment (Hindi meaning: क्षण भर का). 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 During the ceremony, the fanon lay across the bishop’s shoulder.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the sentence containing the homonym of the highlighted word: 
 During the ceremony, the fanon lay across the bishop’s shoulder.', '["The researcher documented the fanon\u2019s use in early rituals.", "The seamstress reinforced the fanon\u2019s border with fine stitching.", "The students discussed Fanon\u2019s views on colonial identity.", "The priest adjusted the fanon over his chasuble."]'::jsonb, 2, 'The correct option is (c). 
 A homonym is a word that has the same pronunciation (and often the same spelling) as another word but a different meaning. In the given sentence,
 fanon refers to a liturgical vestment, a cloth worn by a bishop during a ceremony (Hindi meaning: धािमक वस्त्र/धािमक पा).
 Option (c) uses Fanon as a proper noun referring to the writer and thinker Frantz Fanon. Although it is written with a capital letter and refers to a
 person, it is pronounced like fanon, but its meaning is completely different (Hindi meaning: व्यक्त का नाम). Hence, it contains the homonym of the
 highlighted word. 
 Why the other options are not correct: Options (a), (b), and (d) still use fanon in the same vestment-related sense (object/cloth connected to rituals
 or priestly dress). They do not shift the meaning to a different word with the same sound. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 I am used to get up early every morning.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 I am used to get up early every morning.', '["of getting up", "with getting up", "to getting up", "for getting up"]'::jsonb, 2, 'The correct option is (c). 
 In the sentence, the expression am used to shows a habit or familiarity. After used to, we use a noun or a gerund (verb + ing), not the base form of
 the verb. 
 Therefore, to get up is incorrect here because it uses the infinitive form. The correct replacement is to getting up, which makes the sentence
 grammatically correct: I am used to getting up early every morning. 
 Grammatical rule used: Be used to + noun/gerund (habit/familiarity). It is different from used to + base verb, which refers to a past habit.
 Example (rule): She is used to working late at night. 
 Information booster: Do not confuse: 
 1) I used to wake up early (past habit). 
 2) I am used to waking up early (present habit/familiarity). 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 The initiatives praised by the committee (1)/ are not only designed to modernise reporting systems (2)/ but also improving transparency in funding
 distribution (3)/ across all districts. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 The initiatives praised by the committee (1)/ are not only designed to modernise reporting systems (2)/ but also improving transparency in funding
 distribution (3)/ across all districts. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 2, 'The correct option is (c). 
 The structure not only ... but also ... requires parallelism, meaning the grammatical form after both parts should be similar. In part (2), the phrase is
 designed to modernise (past participle + infinitive). However, in part (3), it becomes but also improving (gerund form), which breaks the parallel
 structure. 
 To make the sentence correct, we should keep the same pattern, such as: 
 ... are not only designed to modernise reporting systems but also designed to improve transparency ...
 or 
 ... are designed not only to modernise reporting systems but also to improve transparency ... 
 Grammatical rule used: In correlative conjunctions like not only...but also, the elements joined must be grammatically parallel (same form: infinitive
 with infinitive, noun with noun, clause with clause). 
 Example (parallelism): She likes to sing and to dance. (Correct) 
 She likes singing and to dance. (Incorrect parallelism) 
 Information booster: Parallelism is commonly tested in SSC/Banking exams, especially with pairs like either...or, neither...nor, not only...but also, and
 both...and. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. Such stories frequently examine the moral and societal impact of technological progress, from AI to genetic modification.
 2. Science fiction is a form of speculative writing that commonly presents imaginative ideas related to future science and technology.
 3. As a result, it becomes a strong medium for social critique and for forecasting upcoming problems and dilemmas.
 4. Though it entertains readers, the genre offers more than simple escapism.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. Such stories frequently examine the moral and societal impact of technological progress, from AI to genetic modification.
 2. Science fiction is a form of speculative writing that commonly presents imaginative ideas related to future science and technology.
 3. As a result, it becomes a strong medium for social critique and for forecasting upcoming problems and dilemmas.
 4. Though it entertains readers, the genre offers more than simple escapism.', '["2, 4, 1, 3", "1, 3, 2, 4", "4, 1, 3, 2", "2, 1, 4, 3"]'::jsonb, 0, 'The correct option is (a). 
 The correct order must introduce the topic, develop the idea, and then conclude logically. 
 Sentence 2 should come first because it defines what science fiction is and introduces the subject clearly.
 Sentence 4 follows naturally because it adds a contrast: even though the genre entertains, it offers more than escapism. This expands the
 definition into a purpose. 
 Sentence 1 then provides specific details about what such stories examine (moral and societal impact), supporting the claim made in sentence
 4. 
 Sentence 3 is the conclusion, beginning with As a result, which clearly depends on the ideas given earlier and sums up the outcome (social
 critique and forecasting dilemmas). 
 Grammar and cohesion clue: Connectors like Though (sentence 4) and As a result (sentence 3) guide the logical flow: definition → contrast/purpose
 → examples → conclusion. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Spot the correct spelling of a metamorphic rock texture with large, conspicuous crystals.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Spot the correct spelling of a metamorphic rock texture with large, conspicuous crystals.', '["Prephyroblastic", "Porphyroblastic", "Porfyrablastic", "Porophyroblastik"]'::jsonb, 1, 'The correct option is (b). 
 The term Porphyroblastic is a correctly spelt geological adjective used for a metamorphic rock texture containing large, conspicuous crystals
 (porphyroblasts) embedded in a finer-grained matrix (Hindi meaning: बड़े िस्टलो ंवाला कायांतरत शैल बनावट). The spelling follows the standard
 scientific root: porphyro- (large crystals) + -blastic (growth/formed). 
 Example: Garnet schist often shows a porphyroblastic texture due to large garnet crystals. 
 Why others are incorrect: The other options contain incorrect letter order or non-standard endings (such as misplaced vowels or incorrect suffix
 spelling), which do not match the accepted scientific spelling. 
 Meanings of all the given options: 
 Option A: Prephyroblastic – not a standard accepted spelling/term (Hindi meaning: अमान्य/गलत वतनी).
 Option B: Porphyroblastic – correct term for rocks with large porphyroblasts (Hindi meaning: बड़े िस्टलयुक्त बनावट).
 Option C: Porfyrablastic – incorrect spelling (Hindi meaning: गलत वतनी). 
 Option D: Porophyroblastik – incorrect spelling and non-standard ending (Hindi meaning: गलत वतनी).
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 What the organization did not examine thoroughly enough (1)/ were not the scheme’s objectives themselves, (2)/ but the political consequences it
 (3)/ might have caused if carried out without wider agreement. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 What the organization did not examine thoroughly enough (1)/ were not the scheme’s objectives themselves, (2)/ but the political consequences it
 (3)/ might have caused if carried out without wider agreement. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 1, 'The correct option is (b). 
 In this sentence, the subject is the entire clause beginning with What: What the organization did not examine thoroughly enough. Such a what-
 clause functions as a singular subject in English. Therefore, it requires a singular verb. 
 However, part (2) uses the plural verb phrase were not, which does not agree with the singular subject. The correct form should be was not:
 What the organization did not examine thoroughly enough was not the scheme’s objectives themselves, but the political consequences...
 Grammatical rule used: A clause used as a subject (especially a what-clause) generally takes a singular verb.
 Example (rule): What he said was surprising. (Not: were) 
 Information booster: In error-spotting, always check subject–verb agreement first, especially when the subject is a clause or starts with
 what/that/how. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 The speaker’s explanation was so packed with technical jargon that it veered into __________.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 The speaker’s explanation was so packed with technical jargon that it veered into __________.', '["opacity", "opalescent", "poaceous", "opaque"]'::jsonb, 0, 'The correct option is (a). 
 The sentence means that the explanation became difficult to understand because it contained too much technical jargon. Therefore, the blank should
 take a noun meaning lack of clarity or obscurity. The word opacity means the quality of being opaque; figuratively, it means unclearness, obscurity,
 or difficulty in understanding (Hindi meaning: अस्पष्टता/दुबधता). 
 Example: The legal document’s opacity confused the readers. 
 Why other options are incorrect: 
 Option B: opalescent is an adjective meaning showing shifting colours like opal; it does not fit the idea of unclear explanation (Hindi meaning:
 ओपल जैसा चमकीला). 
 Option C: poaceous means related to grasses; it is unrelated to the context (Hindi meaning: घास कु ल से संबंिधत).
 Option D: opaque is an adjective, while the sentence needs a noun after into; also, into opaque is grammatically incorrect (Hindi meaning:
 अपारदश/अस्पष्ट). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: CUTTING') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: CUTTING', '["Kind", "Pleasant", "Gentle", "Sarcastic"]'::jsonb, 3, 'The correct option is (d). 
 The word CUTTING (used for remarks or comments) means sharp, hurtful, and often intended to mock or wound someone emotionally (Hindi
 meaning: चुभने वाला/कटाक्षपूण). A cutting remark is not polite; it is biting and can embarrass or hurt the listener.
 Example: His cutting comment made her feel insulted in front of everyone. 
 The closest synonym is SARCASTIC, which means using irony or mock praise to hurt or criticize someone (Hindi meaning: व्यंात्मक). Sarcastic
 statements often sound witty but are actually intended to express criticism. 
 Example: She gave a sarcastic smile and said, ‘Well done,’ even though the work was poor. 
 Synonyms: biting, caustic, scathing, sarcastic. 
 Antonyms: kind, polite, gentle, complimentary. 
 Meanings of all the other given options: 
 Option A: Kind – caring and helpful in nature (Hindi meaning: दयालु). 
 Option B: Pleasant – enjoyable; giving satisfaction (Hindi meaning: सुखद). 
 Option C: Gentle – mild and soft; not harsh (Hindi meaning: कोमल/मृदु). 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 I suggested that he goes to the veterinary surgeon immediately as his dog was not well.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 I suggested that he goes to the veterinary surgeon immediately as his dog was not well.', '["go to veterinary surgeon at once", "should goes to the veterinary surgeon", "go to the veterinary surgeon immediately", "should have gone to the veterinary surgeon"]'::jsonb, 2, 'The correct option is (c). 
 After verbs like suggest, recommend, insist, demand, English commonly uses the mandative subjunctive in that-clauses. In this structure, we
 use the base form of the verb (V1) for all subjects, not the third-person singular form. 
 Therefore, suggested that he goes is incorrect. It should be suggested that he go. Option (c) correctly uses go and keeps the meaning complete:
 I suggested that he go to the veterinary surgeon immediately... 
 Grammatical rule used: Suggest/Recommend/Insist + that + subject + base verb (subjunctive) OR should + base verb is also possible.
 Example (rule): The doctor suggested that she take restC. o(Npyorti:g thatk e©s) 2026 Adda247 
 Why other options are incorrect: 
 Option A is missing the article the before veterinary surgeon and sounds incomplete in standard exam grammar.
 Option B is incorrect because after should we use the base verb, not goes. 
 Option D changes the meaning to a past regret/action completed earlier, which does not match the context of giving advice/suggestion at that time.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 Only after ten years of fieldwork __ she truly understand the dialect’s nuances.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 Only after ten years of fieldwork __ she truly understand the dialect’s nuances.', '["she had", "did she", "was she", "she did"]'::jsonb, 1, 'The correct option is (b). 
 When a sentence begins with a negative or limiting adverbial phrase such as Only after, Only then, Never, Hardly, etc., we use inversion.
 Inversion means the auxiliary verb comes before the subject, similar to a question form. 
 Here, the main verb is understand in the simple past context (because the action of understanding happened after ten years). So we require the
 auxiliary did for inversion: Only after ten years of fieldwork did she truly understand... 
 Grammatical rule used: Limiting adverbial at the beginning + auxiliary + subject + main verb (inversion).
 Example (rule): Only then did he realize his mistake. 
 Why other options are incorrect: 
 Option A does not form correct inversion and also mismatches tense logic. 
 Option C is not suitable because was is not the correct auxiliary for the verb understand. 
 Option D keeps normal order (no inversion), which is incorrect after Only after at the start. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 Ritika said, “Rajiv does not listen to me.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 Ritika said, “Rajiv does not listen to me.”', '["Ritika said Rajiv don\u2019t listen to her.", "Ritika said that Rajiv doesn\u2019t listened to her.", "Ritika said that Rajiv didn\u2019t listen to her.", "Ritika said that Rajiv didn\u2019t listened to her."]'::jsonb, 2, 'The correct option is (c). 
 The reporting verb is said (past tense). When we change direct speech to indirect speech, the tense generally shifts back by one step (backshift). Here,
 does not listen is in present simple, so it changes to did not listen in past simple. 
 Also, the pronoun me must change according to the speaker and listener. Since Ritika is speaking, me becomes her in indirect speech.
 Therefore, the correct indirect speech is: Ritika said that Rajiv didn’t listen to her. 
 Rules of conversion used: 
 Tense backshift: Present simple → Past simple (does not listen → did not listen). 
 Pronoun change: me → her (as per subject Ritika). 
 Optional connector: ‘that’ is commonly used after ‘said’ in indirect speech. 
 Why other options are incorrect: 
 Option A has wrong grammar: don’t cannot be used with Rajiv (singular), and it also misses correct tense backshift.
 Option B mixes incorrect forms: doesn’t listened is grammatically wrong. 
 Option D is wrong because after did not we must use base verb listen, not listened. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Change the following from active to passive: 
 The research team will have reverified the samples before sunrise.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Change the following from active to passive: 
 The research team will have reverified the samples before sunrise.', '["The samples have been reverified by the research team before sunrise.", "The samples will have been reverified by the research team before sunrise.", "The samples will be reverified by the research team before sunrise.", "The samples would have been reverifying by the research team before sunrise."]'::jsonb, 1, 'The correct option is (b). 
 The active sentence is in the future perfect tense: will have reverified. While converting active to passive, we must keep the tense unchanged and
 make the object of the active sentence the subject of the passive sentence. 
 Active structure (Future Perfect): Subject + will have + V3 + object. 
 Passive structure (Future Perfect): Object + will have been + V3 + by + subject. 
 Here: 
 Subject: The research team 
 Verb: will have reverified 
 Object: the samples 
 So, passive becomes: The samples will have been reverified by the research team before sunrise. This exactly matches option (b).
 Why other options are incorrect: 
 Option A changes the tense to present perfect (have been), which is incorrect. 
 Option C changes the tense to simple future (will be), which is incorrect. 
 Option D is grammatically wrong because been reverifying is not the correct passive construction here, and would have changes the meaning.
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 Her rebuttal, although polished, did not __________ the core issue raised by the opposition.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 Her rebuttal, although polished, did not __________ the core issue raised by the opposition.', '["address", "depress", "illude", "circumvent"]'::jsonb, 0, 'The correct option is (a). 
 The sentence means that even though her rebuttal sounded well-prepared, it did not deal with or speak directly to the main issue. The verb address
 means to deal with a problem, issue, or topic directly; to respond to it appropriately (Hindi meaning: समाधान करना/मुे पर बात करना).
 Example: The minister promised to address the concerns of the farmers. 
 Why other options are incorrect: 
 Option B: depress – to make someone sad or reduce something (Hindi meaning: उदास करना/कम करना), which does not fit the context.
 Option C: illude – not a standard verb in this context; it is incorrect/rare and does not convey the required meaning (Hindi meaning: अमान्य/
 अप्रचिलत). 
 Option D: circumvent – to avoid dealing with something directly (Hindi meaning: टालना/िकनारा करना). The sentence says she did not do
 something; the needed word is the direct action she failed to do, i.e., address the issue. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitute for: “A government controlled by the rich and powerful.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Choose the correct one-word substitute for: “A government controlled by the rich and powerful.”', '["Oligarchy", "Bureaucracy", "Plutocracy", "Technocracy"]'::jsonb, 2, 'The correct option is (c). 
 A government controlled by the rich and wealthy class is called a Plutocracy. The word plutocracy refers to a system in which power belongs to
 those with great wealth, and decisions are influenced by money rather than equal public welfare (Hindi meaning: धनतंत्र/धनवानो ंका शासन).
 Example: Critics argued that the policy reforms were turning the country into a plutocracy. 
 Meanings of the given other options: 
 Option A: Oligarchy – rule by a small group of people, not necessarily rich (Hindi meaning: अल्पतंत्र).
 Option B: Bureaucracy – administration by government officials and departments (Hindi meaning: नौकरशाही).
 Option D: Technocracy – government run by technical experts (Hindi meaning: तकनीकी िवशेषो ंका शासन).
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Identify the incorrectly spelt word:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Identify the incorrectly spelt word:', '["Avaricious", "Temerarious", "Repentant", "Inadvartant"]'::jsonb, 3, 'The correct option is (d). 
 Option (d) Inadvartant is incorrectly spelt. The correct spelling is Inadvertent, which means unintentional or done without planning; accidental (Hindi
 meaning: अनजाने म/असावधान). In competitive exams, such spelling traps often involve misplaced vowels or wrong consonant order, as seen here.
 Example: The officer made an inadvertent error in the final report. 
 Meanings of all the given options: 
 Option A: Avaricious – extremely greedy for wealth (Hindi meaning: लोभी). 
 Option B: Temerarious – reckless and bold; rash (Hindi meaning: उंड/साहसी पर लापरवाह). 
 Option C: Repentant – feeling regret or remorse (Hindi meaning: पातापी). 
 Option D: Inadvartant – incorrect spelling; correct is inadvertent (Hindi meaning: अनजाने म). 
 Information booster (parts of speech): Inadvertent is an adjective used to describe actions or mistakes, e.g., inadvertent remark, inadvertent
 disclosure. 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 Ancient artifacts are believed to have been quietly removed from the location by trespassers before the audit.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 Ancient artifacts are believed to have been quietly removed from the location by trespassers before the audit.', '["Trespassers removed the ancient artifacts before the audit.", "The location was quietly cleared before the audit.", "Trespassers are believed to have quietly removed ancient artifacts before the audit.", "The artifacts had been removed prior to the audit."]'::jsonb, 2, 'The correct option is (c). 
 The given sentence is passive with a reporting structure: are believed to have been removed. The subject Ancient artifacts is not the doer; the doer
 is mentioned at the end with by trespassers. 
 To convert to active, we should make the agent (doer) the subject: trespassers. However, we must also preserve the reporting phrase are believed,
 because it shows that the statement is an assumption/belief, not a confirmed fact. Option (c) correctly keeps this meaning and changes the voice
 properly. 
 Correct active form: Trespassers are believed to have quietly removed ancient artifacts before the audit.
 Rule (Passive to Active for reporting verbs): 
 Passive: Subject + be + believed/said + to + have been + V3 + by + agent 
 Active: Agent + be + believed/said + to + have + V3 + object 
 Why other options are incorrect: 
 Option A removes the important idea of belief and changes the meaning from ‘it is believed’ to a definite fact.
 Option B changes the meaning completely by focusing on location, not artifacts. 
 Option D remains passive and does not convert to active voice. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This process helps ensure that the food we consume is safe and free from harmful microbes or other impurities.
 2. Food processing refers to a set of techniques used to convert raw ingredients into edible products.
 3. These techniques may include simple steps like chopping and grinding, as well as advanced procedures such as pasteurization and
 fermentation. 
 4. In addition, it supports preservation by increasing shelf life and can also improve nutritional value.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. This process helps ensure that the food we consume is safe and free from harmful microbes or other impurities.
 2. Food processing refers to a set of techniques used to convert raw ingredients into edible products.
 3. These techniques may include simple steps like chopping and grinding, as well as advanced procedures such as pasteurization and
 fermentation. 
 4. In addition, it supports preservation by increasing shelf life and can also improve nutritional value.', '["2, 3, 1, 4", "1, 2, 3, 4", "3, 1, 4, 2", "4, 2, 1, 3"]'::jsonb, 0, 'The correct option is (a). 
 The paragraph should begin with a definition, then give details and benefits in a logical sequence. 
 Sentence 2 is the best opening because it defines food processing and introduces the topic clearly.
 Sentence 3 naturally follows because it explains what these techniques are. The phrase These techniques directly refers back to the set of
 techniques mentioned in sentence 2. 
 Sentence 1 then states one major purpose/benefit: safety and freedom from harmful microbes and impurities. This is a logical continuation
 after describing the techniques. 
 Sentence 4 starts with In addition, which adds extra benefits beyond safety, such as shelf life and nutritional improvement, making it the best
 concluding line. 
 Cohesion clue: Reference words like These (sentence 3) and connectors like In addition (sentence 4) help confirm the order.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: Pull no punches') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: Pull no punches', '["To remain impartial", "To hesitate before talking", "To mislead the listener", "To be direct and honest"]'::jsonb, 3, 'The correct option is (d). 
 The idiom Pull no punches means to speak in a very direct and honest manner without softening the truth, even if it may sound harsh (Hindi
 idiom/meaning: िबना लाग-लपेट के सच कहना/खुलकर बोलना). It originally comes from boxing, where ‘pulling punches’ means hitting softly; therefore,
 ‘pull no punches’ means not holding back. 
 Example: The coach pulled no punches while explaining why the team performed poorly. 
 Why other options are incorrect: 
 Option A means staying neutral, which is unrelated. 
 Option B means hesitation, which is opposite of speaking directly. 
 Option C means deceiving, which is not the meaning of this idiom. 
 Other related idioms and their meanings: 
 Call a spade a spade – to speak plainly and directly (Hindi meaning: सीधी बात कहना). 
 Speak one’s mind – to say what one truly thinks (Hindi meaning: अपनी राय खुलकर कहना). 
 Not mince words – to avoid polite indirect language; be blunt (Hindi meaning: बात को घुमाए िबना कहना).
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The supervisor told the staff that the submission deadline had been pushed back by two days.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The supervisor told the staff that the submission deadline had been pushed back by two days.', '["\u201cYou can turn in the work two days after the scheduled date,\u201d the supervisor informed.", "\u201cThe submission deadline has been pushed back by two days,\u201d said the supervisor.", "\u201cWe are pushing back the submission deadline by two days,\u201d the supervisor said.", "\u201cYou must complete it within two additional days,\u201d the supervisor said."]'::jsonb, 1, 'The correct option is (b). 
 The indirect speech states that the supervisor informed the staff about a change in the deadline: the submission deadline had been pushed back by
 two days. The phrase had been pushed back is past perfect passive, which typically appears in reported speech when the original direct statement
 was in a present-perfect or past form and is being reported later. 
 To convert to direct speech, we remove the reporting clause and present the exact message. Option (b) gives a clear direct statement of the
 information: The submission deadline has been pushed back by two days. This matches the meaning accurately and keeps the passive idea of the
 deadline being extended (not focusing on who extended it). 
 Rules of conversion used: 
 Remove the connector that and reporting structure in direct speech. 
 Adjust tense appropriately: reported past perfect often corresponds to present perfect or a closer original tense in direct speech depending
 on context. 
 Maintain the same meaning: deadline extension by two days. 
 Why other options are incorrect: 
 Option A changes the content and adds interpretation; it does not directly state that the deadline was pushed back.
 Option C changes the structure to active and introduces ‘we’, which is not present in the reported sentence.
 Option D changes the meaning to an instruction about finishing within two days, which is different from extending the deadline.
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letters from among the given options that can replace the question mark (?) in the following series.
 K, M, O, ?, S, U, ?, Y') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Select the letters from among the given options that can replace the question mark (?) in the following series.
 K, M, O, ?, S, U, ?, Y', '["Q, X", "Q, W", "P, W", "R, W"]'::jsonb, 1, 'Information Given: 
 Series: K, M, O, ?, S, U, ?, Y (letter positions 11,13,15,?,19,21,?,25). 
 Logic: 
 Odd-position alphabet numbers increase by 2 each step (arithmetic progression +2). 
 Explanation: 
 Logic: map letters → positions and add 2 each term. 
 Step-by-step: 
 Apply the rule (+2) step-by-step: 
 11 → 11 + 2 = 13 (M) 
 13 → 13 + 2 = 15 (O) 
 15 → 15 + 2 = 17 → 17 corresponds to Q (this fills the 4th term) 
 17 → 17 + 2 = 19 (S) 
 19 → 19 + 2 = 21 (U) 
 21 → 21 + 2 = 23 → 23 corresponds to W (this fills the 7th term) 
 23 → 23 + 2 = 25 (Y) 
 Final Answer: 
 Q, W 
 Final Correct Option: 
 (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the odd one:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Choose the odd one:', '["2, 4, 8", "3, 9, 27", "5, 25, 125", "4, 16, 36"]'::jsonb, 3, 'Logic: 
 Second number = square of first; third number = cube of first. 
 Explanation: 
 Logic: Check n, n², n³ pattern. 
 Step-by-step: 
 • A: 2, 2²=4, 2³=8 ✔ 
 • B: 3, 3²=9, 3³=27 ✔ 
 • C: 5, 5²=25, 5³=125 ✔ 
 • D: 4, 4²=16, 4³=64 ≠ 36 ✘ 
 Final Answer: 
 4, 16, 36 
 Final Correct Option: 
 (D)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ''X'' means ''+'', ''Y'' means ''-'', ''Z'' means ''x'', and ''W'' means ''÷'' what is the value of the following expression?
 15 W 3 X 2 Y 4 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ''X'' means ''+'', ''Y'' means ''-'', ''Z'' means ''x'', and ''W'' means ''÷'' what is the value of the following expression?
 15 W 3 X 2 Y 4 = ?', '["1", "3", "5", "7"]'::jsonb, 1, 'Information Given: 
 X means ‘+’ 
 Y means ‘−’ 
 Z means ‘×’ 
 W means ‘÷’ 
 Expression: 
 15 W 3 X 2 Y 4 
 Logic: 
 Replace symbols, then apply BODMAS. 
 Explanation: 
 Logic: Decode symbols → evaluate using order of operations. 
 Step-by-step: 
 15 ÷ 3 + 2 − 4 
 = 5 + 2 − 4 
 = 7 − 4 
 = 3 
 Final Answer: 
 3 
 Final Correct Option: 
 (B)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Complete the pattern: 120, 96, 76.8, 61.44, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Complete the pattern: 120, 96, 76.8, 61.44, ?', '["60.27", "78.91", "47.89", "49.152"]'::jsonb, 3, 'Information Given: 
 Series: 120, 96, 76.8, 61.44, ? 
 Logic: 
 Each term is multiplied by 0.8 constant factor. 
 Explanation: 
 Logic: Multiply by 0.8 each time. 
 Step-by-step: 
 120 × 0.8 = 96 
 96 × 0.8 = 76.8 
 76.8 × 0.8 = 61.44 
 61.44 × 0.8 = 49.152 
 Final Answer: 
 49.152 
 Final Correct Option: 
 (D)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 YMW, VJT, SGQ, PDN, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 YMW, VJT, SGQ, PDN, ?', '["TYD", "HGF", "MJH", "MAK"]'::jsonb, 3, 'Information Given: 
 Series: YMW, VJT, SGQ, PDN, ? 
 Logic: 
 Each letter in a position moves back by 3 in the alphabet eCaocphy treigrmht. © 2026 Adda247 
 Explanation: 
 First-position column: 
 Y → Y(25) − 3 = 22 → V. 
 V(22) − 3 = 19 → S. 
 S(19) − 3 = 16 → P. 
 P(16) − 3 = 13 → M. 
 So sequence: Y, V, S, P, M. 
 Second-position column: 
 M → M(13) − 3 = 10 → J. 
 J(10) − 3 = 7 → G. 
 G(7) − 3 = 4 → D. 
 D(4) − 3 = 1 → A. 
 So sequence: M, J, G, D, A. 
 Third-position column: 
 W → W(23) − 3 = 20 → T. 
 T(20) − 3 = 17 → Q. 
 Q(17) − 3 = 14 → N. 
 N(14) − 3 = 11 → K. 
 So sequence: W, T, Q, N, K. 
 Final Answer: 
 MAK 
 Final Correct Option: 
 (D)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Ten persons are sitting in two parallel rows containing five persons each, such that there is an equal distance between adjacent persons.
 Line 1: Five men (A-E) are seated and all of them are facing South. 
 Line 2: Five women (M-Q) are seated and all of them are facing North. 
 Based on the arrangement, answer the question: 
 D is opposite to M. 
 M is at one of the extreme ends of Line 2. 
 O is at the center position of Line 2. 
 Who is second to the right of M in Line 2 (facing North)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Ten persons are sitting in two parallel rows containing five persons each, such that there is an equal distance between adjacent persons.
 Line 1: Five men (A-E) are seated and all of them are facing South. 
 Line 2: Five women (M-Q) are seated and all of them are facing North. 
 Based on the arrangement, answer the question: 
 D is opposite to M. 
 M is at one of the extreme ends of Line 2. 
 O is at the center position of Line 2. 
 Who is second to the right of M in Line 2 (facing North)?', '["O", "M", "A", "N"]'::jsonb, 0, 'Information Given: 
 • Two parallel rows of 5 each 
 • Line 1: Men A–E facing South 
 • Line 2: Women M–Q facing North 
 • D is opposite to M 
 • M is at one extreme end of Line 2 
 • O is at the center of Line 2 
 Question: 
 Who is second to the right of M in Line 2 (facing North)? 
 Explanation: 
 Logic: Facing North → right side is towards our right. 
 Step-by-step: 
 • Line 2 has 5 seats → positions 1 2 3 4 5 
 • O is at center → position 3 
 • M is at an extreme end 
 • If M were at position 5, there would be no “right” side → not possible 
 • Hence M is at position 1 
 Arrangement (Line 2, left → right): 
 M N O P Q 
 Second to the right of M = position 3 = O 
 Final Answer: 
 O 
 Final Correct Option: 
 (A)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following is/are identical to the address given: Sunil Kumar 21/4, Ashok Vihar, Delhi, 110052
 1. Sunil Kumar 21/4, Ashok Vihar, Delhi, 1100522 
 2. Sunil Kumar 21/4, Ashok Vihar, Delhi, 110052 
 3. Sunil Kumar 21/4, Ashok Vihar, New Delhi, 110052 
 4. Sunil Kumar 21/4, Ashok Vihar, Delhi, 110053') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following is/are identical to the address given: Sunil Kumar 21/4, Ashok Vihar, Delhi, 110052
 1. Sunil Kumar 21/4, Ashok Vihar, Delhi, 1100522 
 2. Sunil Kumar 21/4, Ashok Vihar, Delhi, 110052 
 3. Sunil Kumar 21/4, Ashok Vihar, New Delhi, 110052 
 4. Sunil Kumar 21/4, Ashok Vihar, Delhi, 110053', '["1 Only", "3 Only", "2 Only", "4 Only"]'::jsonb, 2, 'Information Given: 
 Original address details: 
 Name: Sunil Kumar 
 House No.: 21/4 
 Locality: Ashok Vihar 
 City: Delhi 
 PIN code: 110052 
 Formula Used: 
 Exact character-by-character comparison 
 (Name + locality + city + PIN code) 
 Explanation: 
 Option 1: 
 PIN code has an extra digit (1100522) ❌ 
 Option 2: 
 Name, address, city, and PIN code all match exactly ✔ 
 Option 3: 
 “New Delhi” ≠ “Delhi” ❌ 
 Option 4: 
 PIN code differs (110053 ≠ 110052) ❌ 
 Only Option 2 is completely identical. 
 Final Answer: 
 Only Option 2 matches the original address exactly.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In each of the following questions, a group of three numbers/symbols is given in each option. Identify the group that does NOT follow the same
 pattern as the others.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In each of the following questions, a group of three numbers/symbols is given in each option. Identify the group that does NOT follow the same
 pattern as the others.', '["Z1$ : Y2# : X3@", "W4% : V5^ : U6&", "T7* : S8( : R9)", "Q10$ : P11$ : 012$"]'::jsonb, 3, 'Information Given: 
 Options (letter–number–symbol groups): 
 A) Z1$ : Y2# : X3@ 
 B) W4% : V5^ : U6& 
 C) T7* : S8( : R9) 
 D) Q10$ : P11$ : O12$ 
 Logic: 
 Letters decrease by 1, numbers increase by 1, symbols also change stepwise. 
 Explanation: 
 Logic: Check all three components (letter, number, symbol). 
 Step-by-step: 
 • A: Z→Y→X (−1), 1→2→3 (+1), $→#→@ (changes) ✔ 
 • B: W→V→U (−1), 4→5→6 (+1), %→^→& (changes) ✔ 
 • C: T→S→R (−1), 7→8→9 (+1), *→(→) (changes) ✔ 
 • D: Q→P→O (−1), 10→11→12 (+1), $→$→$ (no change) ✘ 
 Only option D breaks the symbol-change pattern. 
 Final Answer: 
 Q10$ : P11$ : O12$ 
 Final Correct Option: 
 (D)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the best option that best completes the analogy. 
 CAB : EDF :: GIH : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Find the best option that best completes the analogy. 
 CAB : EDF :: GIH : ?', '["JKL", "KJI", "ILL", "JLI"]'::jsonb, 2, 'Analogy: 
 CAB : EDF :: GIH : ? 
 Logic: 
 Each letter is shifted forward by increasing steps (+2, +3, +4). 
 Explanation: 
 Logic: Compare corresponding letters position-wise. 
 Step-by-step: 
 CAB → EDF 
 C(3) → E(5) = +2 
 A(1) → D(4) = +3 
 B(2) → F(6) = +4 
 Apply same to GIH: 
 G(7) +2 = I(9) 
 I(9) +3 = L(12) 
 H(8) +4 = L(12) 
 Result = ILL 
 Final Answer: 
 ILL 
 Final Correct Option: 
 (C)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series:
 RBEH, RGOW, RLYL, RQIA, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series:
 RBEH, RGOW, RLYL, RQIA, ?', '["RVSP", "RVSH", "RVHS", "RSVP"]'::jsonb, 0, 'Information Given: 
 Series: RBEH, RGOW, RLYL, RQIA, ? 
 Logic: 
 Columns progress independently: 1st fixed, 2nd +5, 3rd +10 (mod26), 4th +15 (mod26). 
 Explanation: 
 1st column (k = 0): 
 R → R → R → R → R (always R). 
 (R = 18 → 18 + 0 = 18 → R) 
 2nd column (k = +5): 
 B(2) +5 = 7 → G. 
 G(7) +5 = 12 → L. 
 L(12) +5 = 17 → Q. 
 Q(17) +5 = 22 → V. 
 Next letter in column 2 = V. 
 3rd column (k = +10): 
 E(5) +10 = 15 → O. 
 O(15) +10 = 25 → Y. 
 Y(25) +10 = 35 → 35 − 26 = 9 → I. 
 I(9) +10 = 19 → S. 
 Next letter in column 3 = S. 
 4th column (k = +15): 
 H(8) +15 = 23 → W. 
 W(23) +15 = 38 → 38 − 26 = 12 → L. 
 L(12) +15 = 27 → 27 − 26 = 1 → A. 
 A(1) +15 = 16 → P. 
 Next letter in column 4 = P. 
 Combine columns: 1st R, 2nd V, 3rd S, 4th P → RVSP. 
 Final Answer: 
 RVSP 
 Final Correct Option: 
 (A)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Introducing a boy, a girl says, "He is the son of my mother''s only son." Who is the boy to the girl?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Introducing a boy, a girl says, "He is the son of my mother''s only son." Who is the boy to the girl?', '["Brother", "Son", "Nephew", "Cousin"]'::jsonb, 2, 'Information Given: 
 “He is the son of my mother’s only son.” 
 Explanation: 
 Logic: Son of brother = nephew. 
 Step-by-step: 
 • Mother’s only son → girl’s brother 
 • Son of that brother → nephew of the girl 
 Final Answer: 
 Nephew 
 Final Correct Option: 
 (C)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series:
 CDEF, CKSA, CRGV, CYUQ, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series:
 CDEF, CKSA, CRGV, CYUQ, ?', '["CEHK", "CFHK", "CFHL", "CFIL"]'::jsonb, 3, 'Information Given: 
 CDEF, CKSA, CRGV, CYUQ, ? 
 Logic: 
 Letters in each position follow a fixed independent pattern. 
 Explanation: 
 • 1st letter: C, C, C, C → constant → C 
 • 2nd letter: 
 D(4) → K(11) → R(18) → Y(25) 
 Pattern: +7 each time → next = 25 + 7 = 32 → wrap = F(6) 
 • 3rd letter: 
 E(5) → S(19) → G(7) → U(21) 
 Pattern: +14, +14, +14 → next = 21 − 12 = I(9) 
 • 4th letter: 
 F(6) → A(1) → V(22) → Q(17) 
 Pattern: −5 each time → next = 17 − 5 = L(12) 
 So missing term = CFIL 
 Final Answer: 
 CFIL 
 Final Correct Option: 
 (D)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Each of the letters in the word CONTRAST is arranged in alphabetical order. How many letters are there in the English alphabetical series between
 the letter that is first from the left and the one that is fifth from the right in the new letter-cluster formed?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Each of the letters in the word CONTRAST is arranged in alphabetical order. How many letters are there in the English alphabetical series between
 the letter that is first from the left and the one that is fifth from the right in the new letter-cluster formed?', '["10", "12", "15", "11"]'::jsonb, 1, 'Information Given: 
 Word: CONTRAST 
 Task: Arrange letters in alphabetical order, then find how many letters lie between 
 • the 1st letter from the left and 
 • the 5th letter from the right. 
 Explanation: 
 • Letters of CONTRAST in alphabetical order: 
 A, C, N, O, R, S, T 
 • 1st from the left = A 
 • 5th from the right = N (from right: T(1), S(2), R(3), O(4), N(5)) 
 • Alphabetical positions: 
 A = 1, N = 14 
 • Letters between A and N = 14 − 1 − 1 = 12 
 Final Answer: 
 12 
 Final Correct Option: 
 (B)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the option that best completes the analogy. 
 DP: XZ :: EN:?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Find the option that best completes the analogy. 
 DP: XZ :: EN:?', '["YZ", "YB", "ZB", "YX"]'::jsonb, 3, 'Analogy: 
 DP : XZ :: EN : ? 
 Logic: 
 1st letter +20, 2nd letter +10. 
 Explanation: 
 Logic: First letter → +20, Second letter → +10. 
 Step-by-step: 
 DP → XZ 
 • D(4) + 20 = X(24) 
 • P(16) + 10 = Z(26) 
 Apply same to EN: 
 • E(5) + 20 = Y(25) 
 • N(14) + 10 = X(24) 
 So, EN → YX 
 Final Answer: 
 YX 
 Final Correct Option: 
 (D)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In each of the following questions, a specific rearrangement pattern is applied to the first word to form the second. Identify the same pattern and
 apply it to the third word to determine the correct answer from the given alternatives. 
 AROUND : RAUODN :: GROUND : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'In each of the following questions, a specific rearrangement pattern is applied to the first word to form the second. Identify the same pattern and
 apply it to the third word to determine the correct answer from the given alternatives. 
 AROUND : RAUODN :: GROUND : ?', '["RGUODN", "NDOOGR", "OUNDGR", "DNUURG"]'::jsonb, 0, 'Information Given: 
 AROUND : RAUODN :: GROUND : ? 
 Logic: 
 Letters are rearranged by swapping positions in fixed pairs. 
 Explanation: 
 Logic: Swap letters in positions (1↔2), (3↔4), (5↔6). 
 Step-by-step: 
 AROUND 
 Positions: 1 2 3 4 5 6 
 Letters: A R O U N D 
 After swap: R A U O D N → RAUODN ✔ 
 Apply same to GROUND: 
 Positions: 1 2 3 4 5 6 
 Letters: G R O U N D 
 After swap: R G U O D N → RGUODN 
 Final Answer: 
 RGUODN 
 Final Correct Option: 
 (A)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following addresses are identical to each other: 
 1. S. lyer 17-D, Coral Residency, Thiruvananthapuram, 695014 
 2. S. lyer 17-D, Coral Residency, Thiruvananthapuram, 695014 
 3. S. lyer 17-D Coral Residency, Thiruvananthapuram, 695014 
 4. S. Iyer 17-D Coral Residency, Thiruvananthapuram, 695013') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Which of the following addresses are identical to each other: 
 1. S. lyer 17-D, Coral Residency, Thiruvananthapuram, 695014 
 2. S. lyer 17-D, Coral Residency, Thiruvananthapuram, 695014 
 3. S. lyer 17-D Coral Residency, Thiruvananthapuram, 695014 
 4. S. Iyer 17-D Coral Residency, Thiruvananthapuram, 695013', '["1 and 2", "1 and 3", "2 and 4", "3 and 4"]'::jsonb, 0, 'S. lyer 17-D, Coral Residency, Thiruvananthapuram, 695014 
 S. lyer 17-D, Coral Residency, Thiruvananthapuram, 695014 
 S. lyer 17-D Coral Residency, Thiruvananthapuram, 695014 
 S. Iyer 17-D Coral Residency, Thiruvananthapuram, 695013 
 SOLVE THE QUESTION 
 SOLUTION FORMAT (ALWAYS EXACT) 
 1. Information Given: 
 Four addresses are given. 
 We must find addresses that are exactly identical (same spelling, punctuation, and PIN code). 
 2. Formula Used: 
 Direct comparison of: 
 Name spelling 
 Address punctuation 
 City 
 PIN code 
 3. Explanation: 
 Address 1 and 2: 
 Completely identical 
 Same name spelling “lyer” 
 Same commas 
 Same PIN 695014 
 Address 3: 
 Missing comma after “17-D” → not identical 
 Address 4: 
 “Iyer” ≠ “lyer” 
 PIN 695013 ≠ 695014 
 Thus, only Address 1 and Address 2 match exactly. 
 . Final Answer: 
 The identical addresses are 1 and 2. 
 FINAL ANSWER: 
 1 and 2 
 Final Correct Option: (A)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In each of the following questions, the second group of letters is formed from the first using a specific alphabetical transformation. Apply the same
 pattern to the third group and find the correct option that completes the analogy. 
 QDXM : SFYN :: UIOZ : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'In each of the following questions, the second group of letters is formed from the first using a specific alphabetical transformation. Apply the same
 pattern to the third group and find the correct option that completes the analogy. 
 QDXM : SFYN :: UIOZ : ?', '["PAQM", "LPWA", "QNLA", "WKPA"]'::jsonb, 3, 'Information Given: 
 QDXM : SFYN :: UIOZ : ? 
 Logic: 
 Letters are shifted forward by a fixed pattern. 
 Explanation: 
 Logic: Observe alphabetical increment position-wise. 
 Step-by-step: 
 Q → S = +2 
 D → F = +2 
 X → Y = +1 
 M → N = +1 
 Pattern = +2, +2, +1, +1 
 Apply to UIOZ: 
 U +2 = W 
 I +2 = K 
 O +1 = P 
 Z +1 = A (wrap around) 
 Result = WKPA 
 Final Answer: 
 WKPA 
 Final Correct Option: 
 (D)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In the following question, select the related word from the given alternatives. 
 Architect : Design :: Chef : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'In the following question, select the related word from the given alternatives. 
 Architect : Design :: Chef : ?', '["Cook", "Serve", "Recipe", "Food"]'::jsonb, 3, 'Information Given: 
 Architect : Design :: Chef : ? 
 Logic: 
 Relation is between a professional and what they create/prepare as a plan. 
 Explanation: 
 Logic: Architect creates a design before construction; similarly, a chef creates a recipe before cooking.
 Step-by-step: 
 • Architect → Design (plan/blueprint) 
 • Chef → Recipe (plan for cooking) 
 Final Answer: 
 Recipe 
 Final Correct Option: 
 (C) 
 Why not other- 
 Cook is an action/verb (what a chef does). 
 Serve is an activity done after cooking. 
 Food is the final product/output.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In the following question, select the related word from the given alternatives. 
 Utilitarianism : Consequence :: Deontology : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'In the following question, select the related word from the given alternatives. 
 Utilitarianism : Consequence :: Deontology : ?', '["Virtue", "Duty", "Intention", "Value"]'::jsonb, 1, 'Information Given: 
 Utilitarianism : Consequence :: Deontology : ? 
 Logic: 
 Utilitarianism = result-based, Deontology = rule/duty-based. 
 Explanation: 
 Logic: Match theory with what it primarily emphasizes. 
 Step-by-step: 
 • Utilitarianism judges actions by their consequences ✔ 
 • Deontology judges actions by duty/rules, not outcomes ✔ 
 Thus, Deontology → Duty. 
 Final Answer: 
 Duty 
 Final Correct Option: 
 (B)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 PQR, STU, VWX, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 PQR, STU, VWX, ?', '["YZD", "YVA", "YZA", "DFR"]'::jsonb, 2, 'Information Given: 
 Series: PQR, STU, VWX ; find next cluster. Reference: uploaded question set. 
 Logic: 
 Each letter in a position advances by +3 in the alphabet (wrap after Z). 
 Explanation: 
 Treat letters as their alphabetical positions and add 3 (showing mapping): 
 Applying +3 to each letter of the last given cluster VWX yields: 
 P → P(16) + 3 = 19 → S. 
 S → S(19) + 3 = 22 → V. 
 V → V(22) + 3 = 25 → Y. 
 So first-position sequence: P, S, V, Y. 
 Q → Q(17) + 3 = 20 → T. 
 T → T(20) + 3 = 23 → W. 
 W → W(23) + 3 = 26 → Z. 
 So second-position sequence: Q, T, W, Z. 
 R → R(18) + 3 = 21 → U. 
 U → U(21) + 3 = 24 → X. 
 X → X(24) + 3 = 27 → (wrap) 1 → A. 
 So third-position sequence: R, U, X, A. 
 Final Answer: 
 YZA 
 Final Correct Option: 
 (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'B is the daughter of') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'B is the daughter of', '["C is the husband of", "D is the son of", "How is A related to D? \n A. Father \n B. Grandfather \n C. Grandmother", "Cannot be determined"]'::jsonb, 3, 'Information Given: 
 • B is the daughter of A 
 • C is the husband of B 
 • D is the son of C 
 Final Answer: 
 Gender is not defined. 
 Final Correct Option: 
 D', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ''+'' means ''–'', ''–'' means ''+'', ''x'' means ''÷'', then 50 + 10 – 5 × 5 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ''+'' means ''–'', ''–'' means ''+'', ''x'' means ''÷'', then 50 + 10 – 5 × 5 = ?', '["41", "60", "65", "70"]'::jsonb, 0, 'Information Given: 
 ‘+’ means ‘−’ 
 ‘−’ means ‘+’ 
 ‘×’ means ‘÷’ 
 Expression: 
 50 + 10 − 5 × 5 
 Logic: 
 First replace the symbols, then apply BODMAS. 
 Explanation: 
 Logic: Decode symbols → solve. 
 Step-by-step: 
 50 + 10 − 5 × 5 
 = 50 − 10 + 5 ÷ 5 
 = 51- 10 
 = 41 
 Final Answer: 
 41 
 Final Correct Option: 
 (A)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The orbit of geostationary satellites is:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The orbit of geostationary satellites is:', '["Polar", "Elliptical low-earth", "Circular equatorial", "Sun-synchronous"]'::jsonb, 2, 'The correct answer is (C) Circular equatorial 
 Explanation: 
 • A geostationary orbit (GEO) is a circular orbit 35,786 kilometres above the Earth''s equator and following the direction of the Earth''s rotation.
 • An object in such an orbit has an orbital period equal to the Earth''s rotational period (one sidereal day), and thus appears motionless, at a fixed
 position in the sky, to ground observers. 
 • Because the satellite stays over the same spot, it is ideal for telecommunications and weather monitoring.
 Information Booster: 
 • Altitude: Approximately 36,000 km. 
 • Inclination: The inclination of a geostationary orbit is 0 degrees, meaning it lies directly above the equator.
 • Clarke Orbit: It is also known as the Clarke Orbit, named after science fiction writer Arthur C. Clarke who popularized the concept.
 Additional Knowledge: 
 • Polar Orbit (Option A): Satellites pass over the Earth''s poles; often used for mapping and reconnaissance.
 • Elliptical (Option B): Used for specific coverage areas, such as the Molniya orbit used by Russia for high-latitude communication.
 • Sun-synchronous (Option D): A nearly polar orbit where the satellite passes over any given point of the Earth''s surface at the same local solar
 time.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Chief Minister of a state is appointed by:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Chief Minister of a state is appointed by:', '["President", "Governor", "Prime Minister", "State Assembly"]'::jsonb, 1, 'The correct answer is (B) Governor 
 Explanation: 
 • According to Article 164 of the Indian Constitution, the Chief Minister shall be appointed by the Governor and the other Ministers shall be
 appointed by the Governor on the advice of the Chief Minister. 
 • In accordance with the conventions of the parliamentary system of government, the Governor has to appoint the leader of the majority party in the
 state legislative assembly as the Chief Minister. 
 • When no single party has a clear majority in the assembly, the Governor may exercise his personal discretion in the selection and appointment of
 the Chief Minister. 
 Information Booster: 
 • Article 163: Provides for a Council of Ministers with the Chief Minister at the head to aid and advise the Governor.
 • Eligibility: A person who is not a member of the state legislature can be appointed as Chief Minister for six months, within which time, he should
 be elected to the state legislature. 
 Additional Knowledge: 
 • President (Option A): The President appoints the Prime Minister and other Union Ministers, but not the State Chief Ministers.
 • Prime Minister (Option C): The Prime Minister is the head of the Union Council of Ministers and has no formal role in the constitutional
 appointment of a State CM. 
 • State Assembly (Option D): While the CM must enjoy the confidence of the Assembly, the formal act of appointment is performed by the
 Governor.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Arrange the following ancient sites in chronological order based on the development of temple architecture:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Arrange the following ancient sites in chronological order based on the development of temple architecture:', '["Ellora", "Ajanta", "Badami \n A. B-C-A \n B. C-A-B \n C. B-A-C", "A-B-C"]'::jsonb, 0, 'The correct answer is (A) B-C-A 
 Explanation: 
 • Ajanta (B): The oldest among the three, with caves dating from the 2nd century BCE to about 480 or 650 CE. These are primarily Buddhist rock-cut
 monuments. 
 • Badami (C): Famous for its Chalukyan rock-cut temples, specifically the cave temples dating to the late 6th century CE (c. 578 CE).
 • Ellora (A): Represents the later peak of rock-cut architecture, with monuments dating from roughly 600 to 1000 CE, including the famous Kailasa
 temple (8th century CE). 
 Information Booster: 
 • UNESCO Heritage: Both Ajanta and Ellora are UNESCO World Heritage sites in Maharashtra. 
 • Architectural Styles: Ajanta is purely Buddhist; Badami shows early Chalukyan (Vesara) elements; Ellora is a mix of Hindu, Buddhist, and Jain
 traditions. 
 Additional Knowledge: 
 • Option B (C-A-B): Incorrect as Ajanta precedes the Chalukyan structures at Badami. 
 • Option D (A-B-C): Incorrect as it reverses the chronological order entirely.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): The novel ‘The White Tiger’ highlights social inequalities in modern India. 
 Reason (R): The novel primarily documents ancient Indian history.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Assertion (A): The novel ‘The White Tiger’ highlights social inequalities in modern India. 
 Reason (R): The novel primarily documents ancient Indian history.', '["Both A and R are true, and R explains A", "Both A and R are true, but R does not explain A", "A is true, but R is false", "A is false, but R is true"]'::jsonb, 2, 'The correct answer is (C) A is true, but R is false 
 Explanation: 
 • Assertion (A) is True: ‘The White Tiger’ by Aravind Adiga (2008) provides a dark and humorous perspective on India''s class struggle and social
 inequality through the eyes of the protagonist, Balram Halwai. 
 • Reason (R) is False: The novel is a contemporary work set in modern-day India (specifically Delhi and Bangalore) and focuses on the divide
 between the ''Light'' (rich/modern India) and the ''Darkness'' (rural/poor India). It does not document ancient history.
 Information Booster: 
 • Man Booker Prize: Aravind Adiga won the Man Booker Prize in 2008 for this debut novel. 
 • Themes: Key themes include corruption, globalization, the caste system, and the concept of the ''Rooster Coop'' (socio-economic entrapment).
 Additional Knowledge: 
 • In ''Assertion-Reason'' questions, if the reason provided is factually incorrect (as it is here regarding ancient history), the correct option is typically ''C''.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Digital India initiative primarily focuses on:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The Digital India initiative primarily focuses on:', '["Agricultural reforms", "Digital infrastructure and services", "Defence modernization", "Space research"]'::jsonb, 1, 'The correct answer is (B) Digital infrastructure and services 
 Explanation: 
 • Digital India is a flagship programme launched in 2015 to transform India into a digitally empowered society and knowledge economy.
 • The initiative has three core components: creation of digital infrastructure, delivering services digitally, and digital literacy.
 • It aims to ensure that government services are available to citizens electronically by improving online infrastructure and by increasing Internet
 connectivity. 
 Information Booster: 
 • Nine Pillars: These include Broadband Highways, Universal Access to Mobile Connectivity, Public Internet Access Programme, e-Governance, e-
 Kranti (Electronic Delivery of Services), Information for All, Electronics Manufacturing, IT for Jobs, and Early Harvest Programmes.
 Additional Knowledge: 
 • Agricultural reforms (Option A): While Digital India supports agriculture (e-NAM), its primary mandate is broader digital transformation.
 • Defence/Space (Options C & D): These are handled by the Ministry of Defence and ISRO/Department of Space respectively, with their own
 specific modernization programmes.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): Population growth can be expressed in absolute and percentage terms. 
 Reason (R): Percentage growth alone provides complete demographic trends.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Assertion (A): Population growth can be expressed in absolute and percentage terms. 
 Reason (R): Percentage growth alone provides complete demographic trends.', '["Both A and R are true, and R explains A", "Both A and R are true, but R does not explain A", "A is true, but R is false", "A is false, but R is true"]'::jsonb, 2, 'The correct answer is (C) A is true, but R is false 
 Explanation: 
 • Assertion (A) is True: Population growth is measured both as an absolute increase (number of people added) and as a percentage growth rate
 (rate of change over time). 
 • Reason (R) is False: Percentage growth alone is insufficient. To understand complete demographic trends, one needs data on absolute numbers,
 age-sex composition, birth/death rates, and migration patterns. A low percentage growth in a very large population still results in a massive absolute
 increase. 
 Information Booster: 
 • Natural Growth: The difference between birth rates and death rates. 
 • Decadal Growth: In India, population growth is usually calculated every 10 years via the Census. 
 Additional Knowledge: 
 • Demographic trends also include the ''Demographic Dividend'', which refers to the economic growth potential that can result from shifts in a
 population’s age structure.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the primary function of ribosomes?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'What is the primary function of ribosomes?', '["Energy production", "Protein synthesis", "Lipid storage", "DNA repair"]'::jsonb, 1, 'The correct answer is (B) Protein synthesis 
 Explanation: 
 • Ribosomes are known as the ''protein factories'' of the cell. They are sites where genetic information from mRNA is translated into amino acid chains
 (proteins). 
 • They can be found floating freely in the cytoplasm or attached to the Rough Endoplasmic Reticulum (RER).
 • Every living cell requires ribosomes to produce the enzymes and structural proteins necessary for life.
 Information Booster: 
 • Structure: Ribosomes consist of two subunits (large and small) made of ribosomal RNA (rRNA) and proteins.
 • Prokaryotes vs. Eukaryotes: Prokaryotes have 70S ribosomes, while Eukaryotes have 80S ribosomes in their cytoplasm.
 Additional Knowledge: 
 • Energy production (Option A): This is the function of the Mitochondria (powerhouse of the cell). 
 • Lipid storage (Option C): Associated with the Smooth Endoplasmic Reticulum and specialized cells like adipocytes.
 • DNA repair (Option D): Occurs primarily within the nucleus using specialized enzymes like DNA polymerases and ligases.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which statement correctly reflects Article 200 regarding state bills?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which statement correctly reflects Article 200 regarding state bills?', '["Governor must always assent to bills.", "Governor can reserve a bill for the President.", "Bills cannot be returned to the legislature.", "President has no role in state legislation."]'::jsonb, 1, 'The correct answer is (B) Governor can reserve a bill for the President 
 Explanation: 
 • Under Article 200, when a bill passed by the State Legislature is presented to the Governor, he has four options: (1) Give assent, (2) Withhold assent,
 (3) Return the bill (if not a Money Bill) for reconsideration, or (4) Reserve the bill for the consideration of the President.
 • Reservation is mandatory if the bill endangers the position of the State High Court. 
 Information Booster: 
 • Article 201: Deals with bills reserved by the Governor for the consideration of the President. 
 • Veto Power: The Governor has a suspensive veto (except for money bills) as he can return the bill once.
 Additional Knowledge: 
 • Option A: Incorrect, as the Governor has discretionary powers to withhold or reserve bills. 
 • Option C: Incorrect, as the Governor can return non-money bills. 
 • Option D: Incorrect, as the President plays a role through Article 201 when a bill is reserved.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The first edition of Khelo India University Games was held in:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The first edition of Khelo India University Games was held in:', '["2018", "2019", "2021", "2023"]'::jsonb, 1, 'The correct answer is (B) 2019 
 Explanation: 
 • The Khelo India University Games (KIUG) was launched as part of the Khelo India initiative to identify and groom sporting talent at the university
 level. 
 • The first edition was held in February 2020 (sanctioned/launched in 2019) in Bhubaneswar, Odisha. 
 • Note: While the actual games occurred in early 2020, the conceptualization and inaugural cycle are often linked to the 2019 sports calendar in
 administrative contexts. 
 Information Booster: 
 • Objective: To create a pathway for athletes between school-level competitions and professional/international sports.
 • Host of 1st Edition: Kalinga Institute of Industrial Technology (KIIT) University, Odisha. 
 Additional Knowledge: 
 • 2018 (Option A): This was the year the first Khelo India School Games (now Youth Games) were held. 
 • Recent editions: Have been held in Karnataka and Uttar Pradesh, showing the geographical expansion of the event.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correctly matched landform and its formation:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Choose the correctly matched landform and its formation:', '["Delta \u2013 Formed by glacial erosion", "Meander \u2013 Formed by river deposition", "Gorge \u2013 Created by wind action", "Dune \u2013 Created by tectonic forces"]'::jsonb, 1, 'The correct answer is (B) Meander – Formed by river deposition 
 Explanation: 
 • A meander is a winding curve or bend in a river. They are formed by a combination of both erosion (on the outer bank) and deposition (on the inner
 bank/slip-off slope). 
 • Over time, the deposition of sediment on the inner curve helps accentuate the loop of the river. 
 Information Booster: 
 • Oxbow Lake: Formed when a meander is cut off from the main river channel. 
 • Fluvial Landforms: Landforms shaped by the action of running water. 
 Additional Knowledge: 
 • Delta (Option A): Incorrect; it is a depositional landform formed at the mouth of a river, not by glacial erosion.
 • Gorge (Option C): Incorrect; it is formed by vertical erosion by a river in its youthful stage, not by wind.
 • Dune (Option D): Incorrect; sand dunes are formed by wind (aeolian) deposition, not tectonic forces.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements regarding the Election Commission of India: 
 1. It is a constitutional body. 
 2. The Chief Election Commissioner is appointed by the President. 
 3. Its tenure is fixed at ten years. Which of the above is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Consider the following statements regarding the Election Commission of India: 
 1. It is a constitutional body. 
 2. The Chief Election Commissioner is appointed by the President. 
 3. Its tenure is fixed at ten years. Which of the above is/are correct?', '["1 and 2 only", "2 and 3 only", "1 and 3 only", "1, 2 and 3"]'::jsonb, 0, 'The correct answer is (A) 1 and 2 only 
 Explanation: 
 • Statement 1 is Correct: The Election Commission is a permanent and independent body established by the Constitution of India directly (Article
 324). 
 • Statement 2 is Correct: The Chief Election Commissioner (CEC) and other election commissioners are appointed by the President of India.
 • Statement 3 is Incorrect: They hold office for a term of six years or until they attain the age of 65 years, whichever is earlier, not ten years.
 Information Booster: 
 • Article 324: Provides for the superintendence, direction, and control of elections to be vested in an Election Commission.
 • Removal: The CEC can be removed from office only through a process of removal similar to that of a Supreme Court judge.
 Additional Knowledge: 
 • The commission currently consists of one Chief Election Commissioner and two Election Commissioners. They enjoy the same status and receive
 salary and perks as available to Judges of the Supreme Court of India.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the primary purpose of the IRNSS/NavIC satellite system?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the primary purpose of the IRNSS/NavIC satellite system?', '["Weather monitoring", "Navigation and positioning services", "Deep-space exploration", "Television broadcasting"]'::jsonb, 1, 'The correct answer is (B) Navigation and positioning services 
 Explanation: 
 • IRNSS (Indian Regional Navigation Satellite System), operationally known as NavIC (Navigation with Indian Constellation), is an independent
 regional navigation satellite system developed by India. 
 • It is designed to provide accurate real-time positioning and timing services over India and the region extending approximately 1,500 km around the
 Indian mainland. 
 • It provides two types of services: Standard Positioning Service (SPS) for all users and Restricted Service (RS) for authorized users (military).
 Information Booster: 
 • Constellation: It consists of 7 satellites (3 in geostationary and 4 in geosynchronous orbits). 
 • Precision: It provides position accuracy better than 20 meters in the primary service area. 
 Additional Knowledge: 
 • Weather monitoring (Option A): Handled by the INSAT and METSAT (Kalpana-1) series. 
 • Deep-space (Option C): Missions like Mangalyaan (Mars) and Chandrayaan (Moon) serve this purpose. 
 • Broadcasting (Option D): Served by communication satellites like the GSAT series.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who won the national record in the men''s 10,000m event at the National Athletics Meet 2024?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Who won the national record in the men''s 10,000m event at the National Athletics Meet 2024?', '["Gulveer Singh", "Suresh Rana", "Neeraj Chopra", "Dutee Chand"]'::jsonb, 0, 'The correct answer is Option A (Gulveer Singh). 
 Explaination: 
 Gulveer Singh shattered the long-standing national record in the men''s 10,000m twice in 2024. 
 He first broke the 16-year-old record in March 2024 at ''The Ten'' meet in California and later improved it further to 27:14.88 at the Hachioji
 Long Distance meet in Japan in November 2024. 
 Information Booster: 
 Gulveer Singh hails from Uttar Pradesh and is a Naib Subedar in the Indian Army. He also holds the national record for the 5,000m event,
 making him one of India''s most prominent long-distance runners. 
 Additional Knowledge: 
 Suresh Rana: A legendary Indian rally driver known for his dominance in off-road racing like the Raid de Himalaya.
 Neeraj Chopra: India''s premier Javelin thrower who won gold at the Tokyo Olympics and is a World Champion in the sport.
 Dutee Chand: A professional female sprinter and the national record holder in the women''s 100m event.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the term for rhythmic cycles in Hindustani classical music?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the term for rhythmic cycles in Hindustani classical music?', '["Raga", "Tala", "Alap", "Shruti"]'::jsonb, 1, 'The correct answer is (B) Tala 
 Explanation: 
 • Tala: It is the term used in Indian classical music for the rhythmic pattern of any composition and for the entire subject of rhythm.
 • It is a cycle of beats (Matras) that repeats throughout the performance. 
 • Common Talas include Teental (16 beats), Dadra (6 beats), and Keherwa (8 beats). 
 Information Booster: 
 • Laya: Refers to the tempo or speed of the music (Vilambit - slow, Madhya - medium, Drut - fast). 
 • Matra: The smallest unit of time in a Tala cycle. 
 • Sam: The first beat of a Tala cycle, where both the melodic and rhythmic parts usually converge. 
 Additional Knowledge: 
 • Raga (Option A): The melodic framework or mode used for improvisation and composition. 
 • Alap (Option C): The opening section of a typical North Indian classical performance, which is a slow, rhythm-free improvisation on a raga.
 • Shruti (Option D): Microtones or the smallest interval of pitch that the human ear can detect and a singer or instrument can produce.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): The National Sports Awards recognize excellence in sports. 
 Reason (R): They are awarded by the Ministry of Youth Affairs and Sports.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Assertion (A): The National Sports Awards recognize excellence in sports. 
 Reason (R): They are awarded by the Ministry of Youth Affairs and Sports.', '["Both A and R are true, and R explains A", "Both A and R are true, but R does not explain A", "A is true, but R is false", "A is false, but R is true"]'::jsonb, 1, 'The correct answer is (B) Both A and R are true, but R does not explain A 
 Explanation: 
 • Assertion (A) is True: The National Sports Awards are indeed given to recognize and reward excellence in sports, including coaching and lifetime
 achievements. 
 • Reason (R) is True: These awards are organized and conferred by the Ministry of Youth Affairs and Sports, Government of India.
 • Relationship: While both statements are factually correct, the identity of the awarding ministry is not the logical reason *why* they recognize
 excellence; it is merely the administrative fact of who confers them. The ''reason'' for recognizing excellence is to promote sports culture and motivate
 athletes. 
 Information Booster: 
 • Major Awards: Khel Ratna, Arjuna Award, Dronacharya Award, and Dhyan Chand Award. 
 • Conferment: They are typically presented by the President of India at Rashtrapati Bhavan on National Sports Day (August 29).
 Additional Knowledge: 
 • National Sports Day: Celebrated to commemorate the birth anniversary of hockey legend Major Dhyan Chand.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements regarding Taekwondo competitions: 
 1. Black belt indicates advanced proficiency. 
 2. A safety zone is maintained around the competition area. 
 Which of the above statements is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Consider the following statements regarding Taekwondo competitions: 
 1. Black belt indicates advanced proficiency. 
 2. A safety zone is maintained around the competition area. 
 Which of the above statements is/are correct?', '["Only 1 is correct", "Only 2 is correct", "Both 1 and 2 are correct", "Neither 1 nor 2 is correct"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 are correct 
 Explanation: 
 • Statement 1 is Correct: In Taekwondo, the belt system (Geup and Dan) ranks practitioners. The black belt (Dan) signifies a mastery of the basic
 techniques and an advanced level of proficiency. 
 • Statement 2 is Correct: For safety and regulation, Taekwondo mats include a ''contest area'' and a surrounding ''safety zone'' to prevent injuries
 when competitors move out of bounds during high-impact kicks or falls. 
 Information Booster: 
 • World Taekwondo (WT): The international governing body for the sport as an Olympic event. 
 • Scoring: Points are awarded for kicks to the trunk (hogu) and head, with extra points for spinning or turning kicks.
 Additional Knowledge: 
 • The competition area is usually an octagonal or square shape made of shock-absorbing mats. 
 • Electronic scoring systems (PSS) are used in modern competitions to ensure objective point tallies based on impact sensors.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements: 
 1. The President can dissolve the Lok Sabha. 
 2. The Governor can recommend President’s Rule in a state. 
 Which of the above is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Consider the following statements: 
 1. The President can dissolve the Lok Sabha. 
 2. The Governor can recommend President’s Rule in a state. 
 Which of the above is/are correct?', '["Only 1", "Only 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 
 Explanation: 
 • Statement 1 is Correct: Under Article 85(2)(b), the President has the power to dissolve the Lok Sabha on the advice of the Council of Ministers
 headed by the Prime Minister. 
 • Statement 2 is Correct: Under Article 356, the Governor can send a report to the President if he/she is satisfied that a situation has arisen in which
 the government of the state cannot be carried on in accordance with the provisions of the Constitution.
 Information Booster: 
 • Lok Sabha Dissolution: Dissolution ends the life of the existing House, and a new House is constituted after general elections are held.
 • President''s Rule: Also known as State Emergency or Constitutional Emergency. It must be approved by both Houses of Parliament within two
 months. 
 Additional Knowledge: 
 • Unlike the Lok Sabha, the Rajya Sabha is a permanent body and cannot be dissolved. 
 • The Governor’s report for President''s Rule is subject to judicial review (S.R. Bommai case).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'As per Article 368, the Constitution of India can be amended by:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'As per Article 368, the Constitution of India can be amended by:', '["Simple majority", "Two-thirds majority in Parliament", "Unanimous vote of states", "President\u2019s ordinance"]'::jsonb, 1, 'The correct answer is (B) Two-thirds majority in Parliament 
 Explanation: 
 • Article 368 in Part XX of the Constitution deals with the powers of Parliament to amend the Constitution and its procedure.
 • It provides for two types of amendments: (1) By a special majority of Parliament (majority of total membership and 2/3rd majority of members
 present and voting), and (2) By a special majority of Parliament and ratification of half of the states.
 • Most critical amendments require this special ''two-thirds'' majority. 
 Information Booster: 
 • Kesavananda Bharati Case (1973): The Supreme Court ruled that Parliament cannot amend the ''Basic Structure'' of the Constitution.
 • No Joint Sitting: There is no provision for a joint sitting of both Houses of Parliament for the purpose of passing a Constitutional Amendment Bill.
 Additional Knowledge: 
 • Simple Majority (Option A): Certain articles can be changed by simple majority (like creating new states), but these are not considered
 amendments under Article 368. 
 • Unanimous vote (Option C): Not required in the Indian federal system. 
 • Ordinance (Option D): The Constitution cannot be amended via the ordinance route; it requires a legislative process.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements about the Hornbill Festival is correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following statements about the Hornbill Festival is correct?', '["It is celebrated in Kerala during Onam.", "It is held annually in Nagaland.", "It is a harvest festival of Punjab.", "It is celebrated in winter in Rajasthan."]'::jsonb, 1, 'The correct answer is (B) It is held annually in Nagaland 
 Explanation: 
 • The Hornbill Festival is celebrated every year from December 1 to 10 in Nagaland, Northeast India. 
 • It is called the ''Festival of Festivals'' and aims to encourage inter-tribal interaction and promote the cultural heritage of Nagaland.
 • The festival is named after the Indian Hornbill, a bird that is displayed in the folklore of most of the state''s tribes.
 Information Booster: 
 • Venue: It is held at Kisama Heritage Village, near the capital city of Kohima. 
 • Activities: Includes traditional Naga dances, folk songs, indigenous games, and the famous Naga chili eating competition.
 Additional Knowledge: 
 • Kerala (Option A): Known for Onam and Vishu, not Hornbill. 
 • Punjab (Option C): Famous for Baisakhi and Lohri. 
 • Rajasthan (Option D): Known for the Pushkar Fair and Desert Festival.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Human Development Index (HDI) measures progress in:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Human Development Index (HDI) measures progress in:', '["Income, health, and education", "Agriculture and industry", "Defence and security", "Trade and commerce"]'::jsonb, 0, 'The correct answer is (A) Income, health, and education 
 Explanation: 
 • The HDI is a summary measure of average achievement in key dimensions of human development. 
 • It uses three indicators: (1) Health: Life expectancy at birth, (2) Education: Mean years of schooling and expected years of schooling, (3) Income:
 Gross National Income (GNI) per capita (PPP $). 
 • It was developed by Pakistani economist Mahbub ul Haq and Indian economist Amartya Sen. 
 Information Booster: 
 • UNDP: The index is published annually by the United Nations Development Programme (UNDP) in the Human Development Report.
 • Scale: The HDI value ranges between 0 and 1, where 1 indicates the highest human development. 
 Additional Knowledge: 
 • While agriculture, trade, and industry (Options B, C, D) contribute to the economy, the HDI specifically focuses on the *human* aspect of
 development rather than just economic or military output.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following industries is classified as a heavy industry?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following industries is classified as a heavy industry?', '["Toy manufacturing", "Steel production", "Handloom weaving", "Paper crafts"]'::jsonb, 1, 'The correct answer is (B) Steel production 
 Explanation: 
 • Heavy industries are those that involve large-scale production, massive capital investment, and the use of heavy machinery and raw materials.
 • Iron and steel production is the quintessential heavy industry because its products are used as raw materials for almost all other industries (like
 automobiles, construction, and shipbuilding). 
 • These industries usually have a significant environmental footprint and require extensive transport infrastructure.
 Information Booster: 
 • Basic Industry: The steel industry is also called a ''basic industry'' because it provides the foundation for other industrial sectors.
 • Weight-losing Industry: Since the raw materials (iron ore, coal) are bulky and lose weight during processing, steel plants are often located near
 the source of raw materials. 
 Additional Knowledge: 
 • Toy manufacturing (Option A): Classified as a light industry because it uses less capital and lighter raw materials.
 • Handloom/Paper crafts (Options C & D): These are usually categorized as cottage or small-scale industries.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'When light travels from water to air, which property remains unchanged?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'When light travels from water to air, which property remains unchanged?', '["Speed", "Frequency", "Wavelength", "Intensity"]'::jsonb, 1, 'The correct answer is (B) Frequency 
 Explanation: 
 • Frequency is a fundamental characteristic of the source of the wave. When a wave (like light) passes from one medium to another, the frequency
 does not change. 
 • This is because the number of oscillations per second must be conserved at the interface to maintain continuity.
 • Mathematically, v = fλ . If speed (v) changes, wavelength (λ ) must change to keep frequency (f) constant.
 Information Booster: 
 • Refractive Index: Light travels slower in water (denser) than in air (rarer). 
 • Bending: When moving from water to air, light bends away from the normal. 
 Additional Knowledge: 
 • Speed (Option A): Changes because the optical density of the medium changes. 
 • Wavelength (Option C): Changes proportionally with speed (v ∝ λ when f is constant). 
 • Intensity (Option D): Often decreases due to partial reflection and absorption at the interface.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements regarding G20 cooperation in science and technology: 
 1. It encourages collaborative innovation among member nations. 
 2. It operates only through annual leaders’ summits. 
 Which of the statements is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Consider the following statements regarding G20 cooperation in science and technology: 
 1. It encourages collaborative innovation among member nations. 
 2. It operates only through annual leaders’ summits. 
 Which of the statements is/are correct?', '["Only 1 is correct", "Only 2 is correct", "Both 1 and 2 are correct", "Neither 1 nor 2 is correct"]'::jsonb, 0, 'The correct answer is (A) Only 1 is correct 
 Explanation: 
 • Statement 1 is Correct: The G20 promotes collaboration in science, technology, and innovation (STI) to address global challenges like climate
 change, health, and sustainable development. 
 • Statement 2 is Incorrect: The G20 does not operate *only* through leaders'' summits. It has several ''Working Groups'' and ''Engagement Groups''
 (like S20 for Science) that meet throughout the year to prepare policy recommendations. 
 Information Booster: 
 • S20 (Science 20): An engagement group of the G20 representing the national academies of science of G20 countries.
 • India''s G20 Presidency: During 2023, India emphasized ''Research and Innovation for Equitable Society'' through various science-related meetings.
 Additional Knowledge: 
 • The G20 works on two tracks: the Finance Track and the Sherpa Track. Science and Technology discussions usually fall under the Sherpa track
 through specialized working groups.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which factor poses a major threat to coral reefs worldwide?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which factor poses a major threat to coral reefs worldwide?', '["Soil erosion", "Ocean warming and acidification", "Desertification", "Urban housing"]'::jsonb, 1, 'The correct answer is (B) Ocean warming and acidification 
 Explanation: 
 • Ocean Warming: Rising sea temperatures cause coral bleaching, where corals expel the symbiotic algae (zooxanthellae) living in their tissues,
 leading to starvation and death. 
 • Ocean Acidification: Increased CO2 absorption by oceans lowers pH levels, making it harder for corals to build and maintain their calcium
 carbonate skeletons. 
 • These dual threats are driven primarily by climate change and pose an existential threat to marine biodiversity.
 Information Booster: 
 • Coral Bleaching: A phenomenon where corals turn white due to stress, losing their main food source and becoming vulnerable to disease.
 • Biodiversity: While reefs cover less than 1% of the ocean floor, they support about 25% of all marine species.
 Additional Knowledge: 
 • Soil Erosion (Option A): Can cause sedimentation which smothers reefs, but is usually a localized threat compared to global warming.
 • Desertification (Option C): Refers to land degradation in arid/semi-arid areas and does not directly affect marine coral reefs.
 • Urban Housing (Option D): Coastal development can impact local reefs, but is not the primary global driver of reef decline.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Gatka is a traditional martial art of which state?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Gatka is a traditional martial art of which state?', '["Punjab", "Assam", "Odisha", "Gujarat"]'::jsonb, 0, 'The correct answer is (A) Punjab 
 Explanation: 
 • Gatka is a traditional martial art associated with the Sikhs of the Punjab region. 
 • It involves stick-fighting, where the wooden sticks (Soti) are used to simulate swords. 
 • It originated in the late 17th century and was popularized by Guru Hargobind Ji and later Guru Gobind Singh Ji for self-defense and spiritual
 discipline. 
 Information Booster: 
 • Shastar Vidya: Gatka is considered a part of Shastar Vidya, the traditional Sikh art of weaponry. 
 • National Status: Gatka was included as a demonstration sport in the Khelo India Youth Games, helping to preserve and promote this heritage art.
 Additional Knowledge: 
 • Assam (Option B): Known for martial arts like ''Bhor Tal'' (though primarily a dance) and traditional wrestling.
 • Odisha (Option C): Famous for ''Paika Akhada'', the traditional martial art of the Paika warriors. 
 • Gujarat (Option D): While having rich folk traditions like Dandiya, it is not the origin of Gatka.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the value of 5 + 55 + 555 + 5555 + 55555?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the value of 5 + 55 + 555 + 5555 + 55555?', '["61725", "62215", "63215", "64120"]'::jsonb, 0, 'Given: 
 5+55+555+5555+55555 
 Solution: 
 5+55 = 60 
 60+555 = 615 
 615+5555 = 6170 
 6170+55555 = 61725 
 Final Answer: 
 61725 
 1 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Simplify: 2 +3.8 −2 
 ( 4 ) 5') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Simplify: 2 +3.8 −2 
 ( 4 ) 5', '["3.45", "3.65", "3.85", "4.05"]'::jsonb, 2, 'Given: 
 1 1 
 2 +3.8 −2 
 ( 4 ) 5 
 Solution: 
 1 1 
 2 +3.8 −2 
 ( 4 ) 5 
 = (2.25+3.8)−2.2 
 = 6.05−2.2 
 = 3.85 
 1 1 1 1 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Evaluate: − + − + = ? 
 ( 16− 15 ) ( 15− 14 ) ( 14− 13 ) ( 13− 12 ) ( 12− 11 )') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Evaluate: − + − + = ? 
 ( 16− 15 ) ( 15− 14 ) ( 14− 13 ) ( 13− 12 ) ( 12− 11 )', '["4 + \u221a11", "3 - \u221a11", "2 - \u221a11", "1 + \u221a11"]'::jsonb, 0, 'Solution: 
 1 1 1 1 1 
 − + − + 
 ( 16− 15 ) ( 15− 14 ) ( 14− 13 ) ( 13− 12 ) ( 12− 11 ) 
 16+ 15 15+ 14 14+ 13 13+ 12 12+ 11 
 = − + − + 
 16−15 15−14 14−13 13−12 12−11 
 ( ) ( ) ( ) ( ) ( ) 
 = 4+ 15 − 15+ 14 + 14+ 13 − 13+ 12 + 12+ 11 
 ( ) ( ) ( ) ( ) ( ) 
 = 4+ 11', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In a sports survey of 150 students, determine the ratio of students who play Cricket to those who play Badminton.
 Play Cricket and Badminton: 30 
 Play Cricket but not Badminton: 50 
 Play Badminton but not Cricket: 40 
 Play neither sport: 30') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In a sports survey of 150 students, determine the ratio of students who play Cricket to those who play Badminton.
 Play Cricket and Badminton: 30 
 Play Cricket but not Badminton: 50 
 Play Badminton but not Cricket: 40 
 Play neither sport: 30', '["8:7", "7:5", "8:9", "4:3"]'::jsonb, 0, 'Given: 
 Total students = 150 
 Cricket and Badminton = 30 
 Cricket only = 50 
 Badminton only = 40 
 Neither = 30 
 Formula Used: 
 Total playing a sport = Only+Both 
 Solution: 
 Cricket players = 50+30 = 80 
 Badminton players = 40+30 = 70 
 Ratio = 80 : 70 = 8 : 7 
 Final Answer: 
 8 : 7', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Raj and Priya started a business with ₹1,50,000 and ₹1,20,000 respectively. After 6 months, Priya invested an additional ₹60,000 and Raj withdrew
 ₹30,000. What is their profit-sharing ratio at the end of 1 year?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Raj and Priya started a business with ₹1,50,000 and ₹1,20,000 respectively. After 6 months, Priya invested an additional ₹60,000 and Raj withdrew
 ₹30,000. What is their profit-sharing ratio at the end of 1 year?', '["9:10", "12:11", "13:14", "10:11"]'::jsonb, 0, 'Given: 
 Raj invested = 150000 
 Priya invested = 120000 
 After 6 months: 
 Raj = 120000, Priya = 180000 
 Concept Used: 
 Capital × Time method 
 Formula Used: 
 Profit ratio = Capital×Time 
 Solution: 
 Raj = 150000×6+120000×6 
 = 900000+720000 = 1620000 
 Priya = 120000×6+180000×6 
 = 720000+1080000 = 1800000 
 Ratio = 1620000 : 1800000 
 = 9 : 10', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'X invests ₹25,000 and Y invests ₹40,000 in a business. X receives an additional 15% bonus for administration work. The total profit is ₹75,000. What
 is X''s share(approximate)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'X invests ₹25,000 and Y invests ₹40,000 in a business. X receives an additional 15% bonus for administration work. The total profit is ₹75,000. What
 is X''s share(approximate)?', '["\u20b928,573", "\u20b933,173", "\u20b938,255", "\u20b941,250"]'::jsonb, 1, 'Given: 
 X = 25000, Y = 40000 
 Bonus to X = 15% 
 Total profit = 75000 
 Formula Used: 
 Investment 
 Share = ×Profit 
 Total investment 
 Solution: 
 25000 : 40000 = 5 : 8 
 Total ratio = 13 
 5 375000 
 Normal share of X = ×75000 = 
 13 13 
 375000 115 
 Final share of X = × 
 13 100 
 43125000 
 = ≈ 33173 
 1300 
 Final Answer: 
 ₹33173', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A cricketer''s average score over a series of matches is 42. If she scores 138 runs in the next match, her average increases to 46. How many matches
 did she play before this?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A cricketer''s average score over a series of matches is 42. If she scores 138 runs in the next match, her average increases to 46. How many matches
 did she play before this?', '["23", "22", "24", "26"]'::jsonb, 0, 'Given: 
 Initial average = 42 
 Score in next match = 138 
 New average = 46 
 Formula Used: 
 Total score 
 Average = 
 Number of matches 
 Solution: 
 Let initial matches = n 
 Total score = 42n 
 42n+138 
 = 46 
 n+1 
 42n+138 = 46n+46 
 92 = 4n 
 n = 23 
 Final Answer: 
 23', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The average of 15 numbers is 72. The average of the first 6 numbers is 65. The average of the next 5 numbers is 20% higher than the average of the
 first 6. The 12th number is 8 less than the 15th, and the 13th is 5 greater than the 15th and if 14th number is 78. What is the average of the 12th and
 13th numbers?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The average of 15 numbers is 72. The average of the first 6 numbers is 65. The average of the next 5 numbers is 20% higher than the average of the
 first 6. The 12th number is 8 less than the 15th, and the 13th is 5 greater than the 15th and if 14th number is 78. What is the average of the 12th and
 13th numbers?', '["73.5", "80", "78", "76.5"]'::jsonb, 0, 'Given: 
 Average of 15 numbers = 72 
 Average of first 6 numbers = 65 
 Average of next 5 numbers is 20% higher than the first 6 
 12th number = 8 less than the 15th 
 13th number = 5 greater than the 15th 
 14th number = 78 
 Formula Used: 
 Sum = Average × Number of terms 
 Required average = (Sum of required terms) / (Number of terms) 
 Solution: 
 Total sum of 15 numbers 
 = 15 × 72 = 1080 
 Sum of first 6 numbers 
 = 6 × 65 = 390 
 Average of next 5 numbers 
 = 65 + 20% of 65 = 65 × 1.2 = 78 
 => Sum of next 5 numbers = 5 × 78 = 390 
 Sum of first 11 numbers 
 = 390 + 390 = 780 
 Sum of last 4 numbers 
 = 1080 − 780 = 300 
 Let 15th number = x 
 Then 
 12th = x − 8 
 13th = x + 5 
 14th = 78 
 Sum of last 4: 
 (x − 8) + (x + 5) + 78 + x = 300 
 => 3x + 75 = 300 
 => x = 75 
 Hence, 
 12th number = 75 − 8 = 67 
 13th number = 75 + 5 = 80 
 Required average = (67 + 80) / 2 = 73.5', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In an election, 75% of eligible voters participated. Of these, 4% were invalid votes. If a winning candidate got 13,500 votes which was 55% of valid
 votes, what was the total number of eligible voters(to the nearest integer)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In an election, 75% of eligible voters participated. Of these, 4% were invalid votes. If a winning candidate got 13,500 votes which was 55% of valid
 votes, what was the total number of eligible voters(to the nearest integer)?', '["30,000", "35,050", "34091", "45,024"]'::jsonb, 2, 'Given: 
 75% of eligible voters voted 
 4% votes were invalid 
 Winning votes = 13500 
 Winning votes = 55% of valid votes 
 Formula Used: 
 Part 
 Total = 
 Percentage 
 Solution: 
 Let total eligible voters = x 
 Votes cast = 0.75x 
 Valid votes = 0.96×0.75x = 0.72x 
 0.55×0.72x = 13500 
 0.396x = 13500 
 13500 13500×250 
 x = = ≈ 34090.9 
 0.396 99 
 Final Answer: 
 34091', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The compound interest on a principal at 20% p.a. for 1.5 years, compounded annually, is ₹3,400. Find the principal.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The compound interest on a principal at 20% p.a. for 1.5 years, compounded annually, is ₹3,400. Find the principal.', '["\u20b910,625", "\u20b912,000", "\u20b915,000", "\u20b918,150"]'::jsonb, 0, 'Given: 
 r = 20% p.a. 
 t = 1.5 years 
 Compound interest = 3400 
 Formula Used: 
 r 
 A = P 1+ 
 ( 100 ) 
 r 
 SI = A× ×t 
 100 
 Solution: 
 Let principal = P 
 After 1 year = 1.2P 
 20 1 
 SI for 0.5 year = 1.2P × × = 0.12P 
 100 2 
 Final amount = 1.2P +0.12P = 1.32P 
 CI = 1.32P −P = 0.32P 
 0.32P = 3400 
 3400 
 P = = 10625 
 0.32 
 Final Answer: 
 ₹10625', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the compound interest on a sum at 14⅔% per annum for 3 years is ₹1,680, find the simple interest for the same period and rate.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If the compound interest on a sum at 14⅔% per annum for 3 years is ₹1,680, find the simple interest for the same period and rate.', '["\u20b91,232", "\u20b91,456", "\u20b91,600", "\u20b91,812"]'::jsonb, 1, 'Given: 
 44 
 r = 142% = % 
 3 3 
 t = 3 years 
 Compound Interest = 1680 
 Formula Used: 
 11 
 r = 
 75 
 CI = P(3r+3r2 +r3) 
 SI = P ×r×t 
 Solution: 
 11 
 3r = 
 25 
 121 
 3r2 = 
 1875 
 1331 
 r3 = 
 421875 
 214181 
 3r+3r2 +r3 = 
 421875 
 214181 
 P × = 1680 
 421875 
 1680×421875 
 P = 
 214181 
 11 
 SI = P × ≈ 1456 
 25 
 Final Answer: 
 1456', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A spice merchant bought 18 kg of Turmeric at ₹320/kg and 28 kg of Coriander at ₹260/kg. He mixed them. Due to market conditions, he had to sell
 the mixture at ₹290/kg. Calculate the loss or gain.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A spice merchant bought 18 kg of Turmeric at ₹320/kg and 28 kg of Coriander at ₹260/kg. He mixed them. Due to market conditions, he had to sell
 the mixture at ₹290/kg. Calculate the loss or gain.', '["Loss of \u20b9240", "Profit of \u20b9240", "Loss of \u20b9480", "Profit of \u20b9300"]'::jsonb, 3, 'Given: 
 18 kg Turmeric at 320/kg 
 28 kg Coriander at 260/kg 
 Selling price of mixture = 290/kg 
 Formula Used: 
 Total Cost = (Quantity×Cost Price) 
 ∑ 
 Solution: 
 18×320 = 5760 
 28×260 = 7280 
 Total CP = 5760+7280 = 13040 
 Total quantity = 46 
 Total SP = 46×290 = 13340 
 Gain = 13340−13040 = 300 
 Final Answer: 
 Gain of 300', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A retailer sold three products X, Y, and Z with selling prices in the ratio 3:5:7. He incurred a 12% loss on X, a 40% profit on Y, and broke even on Z.
 What was his overall profit or loss percentage?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A retailer sold three products X, Y, and Z with selling prices in the ratio 3:5:7. He incurred a 12% loss on X, a 40% profit on Y, and broke even on Z.
 What was his overall profit or loss percentage?', '["Loss of 7.29%", "Profit of 7.29%", "Profit of 8.33%", "Loss of 8.33%"]'::jsonb, 1, 'Given: 
 SP ratio of X : Y : Z = 3 : 5 : 7 
 X has 12% loss 
 Y has 40% profit 
 Z has no profit or loss 
 Formula Used: 
 SP 
 CP = 
 Profit/Loss 
 1± 
 100 
 Solution: 
 X = 3, Y = 5, Z = 7 
 3 75 
 CP = = 
 X 
 0.88 22 
 5 25 
 CP = = 
 Y 
 1.4 7 
 CP = 7 
 Z 
 Total SP = 15 
 75 25 
 Total CP = + +7 
 22 7 
 2153 
 = 
 154 
 2153 157 
 Loss = −15 = 
 154 154 
 157 
 Loss % = ×100 ≈ 7.29% 
 2153 
 Final Answer: 
 7.29%loss', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'An 84-litre mixture has milk and water in the ratio 5:2. If 21 litres of the mixture is removed and 12 litres of pure milk is added, what is the new
 ratio of milk to water?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'An 84-litre mixture has milk and water in the ratio 5:2. If 21 litres of the mixture is removed and 12 litres of pure milk is added, what is the new
 ratio of milk to water?', '["13:8", "27:14", "19:6", "21:11"]'::jsonb, 2, 'Given: 
 Total mixture = 84 
 Milk:Water = 5 : 2 
 Mixture removed = 21 
 Milk added = 12 
 Formula Used: 
 Ratio part 
 Component = ×Total quantity 
 Total parts 
 Solution: 
 5 
 Initial milk = ×84 = 60 
 7 
 2 
 Initial water = ×84 = 24 
 7 
 5 
 Milk removed = ×21 = 15 
 7 
 2 
 Water removed = ×21 = 6 
 7 
 Remaining milk = 60−15 = 45 
 Remaining water = 24−6 = 18 
 New milk = 45+12 = 57 
 New water = 18 
 New ratio = 57 : 18 = 19 : 6 
 Final Answer: 
 19 : 6', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A supplier buys items at ₹P with a 60% markup. The retailer gets a 25% discount and sells at ₹2.8P. The customer pays ₹19,040 after a 15%
 discount. What is the original cost P per item?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A supplier buys items at ₹P with a 60% markup. The retailer gets a 25% discount and sells at ₹2.8P. The customer pays ₹19,040 after a 15%
 discount. What is the original cost P per item?', '["\u20b910,000", "\u20b98,000", "\u20b914,000", "\u20b916,000"]'::jsonb, 1, 'Given: 
 Supplier CP = P 
 Markup = 60% 
 Discount to retailer = 25% 
 Retailer MP = 2.8P 
 Discount to customer = 15% 
 Customer pays = 19040 
 Concept Used: 
 Successive markup and discount 
 Formula Used: 
 Markup 
 MP = CP 1+ 
 ( 100 ) 
 Discount 
 SP = MP 1− 
 ( 100 ) 
 Solution: 
 Supplier MP = 1.6P 
 Retailer CP = 1.6P ×0.75 = 1.2P 
 Customer SP = 2.8P ×0.85 = 2.38P 
 2.38P = 19040 
 19040 
 P = = 8000 
 2.38 
 Final Answer: 
 ₹8000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'X can complete a project in 14 days, Y in 10 days. When Z joins them, the work is finished in 3.5 days. How many days would Z need alone?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'X can complete a project in 14 days, Y in 10 days. When Z joins them, the work is finished in 3.5 days. How many days would Z need alone?', '["8 days", "8.75 days", "9.33 days", "10 days"]'::jsonb, 1, 'Given: 
 X = 14 days 
 Y = 10 days 
 X +Y +Z = 3.5 days 
 Formula Used: 
 Work = Rate×Time 
 Solution: 
 LCM of 14,10,3.5 = 70 
 Total work = 70 
 70 
 X = = 5 
 14 
 70 
 Y = = 7 
 10 
 70 
 X +Y +Z = = 20 
 3.5 
 Z = 20−(5+7) = 8 
 70 
 Time taken by Z = = 8.75 
 8 
 Final Answer: 
 8.75days', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Four varieties of wheat costing ₹30/kg, ₹45/kg, ₹60/kg and an unknown price are mixed in ratio 1:2:3:4. The mixture is sold at ₹46/kg with 15%
 profit. What is the cost of the fourth variety?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Four varieties of wheat costing ₹30/kg, ₹45/kg, ₹60/kg and an unknown price are mixed in ratio 1:2:3:4. The mixture is sold at ₹46/kg with 15%
 profit. What is the cost of the fourth variety?', '["\u20b950/kg", "\u20b925/kg", "\u20b960/kg", "\u20b965/kg"]'::jsonb, 1, 'Given: 
 Costs = 30,45,60,x 
 Ratio = 1 : 2 : 3 : 4 
 Selling price = 46 
 Profit = 15% 
 Concept Used: 
 Weighted average and profit–loss 
 Formula Used: 
 SP 
 CP = 
 1+ Profit 
 100 
 ∑(Cost×Ratio) 
 Average cost = 
 ∑Ratios 
 Solution: 
 46 
 CP of mixture = = 40 
 1.15 
 Total ratio = 1+2+3+4 = 10 
 30(1)+45(2)+60(3)+4x 
 = 40 
 10 
 300+4x 
 = 40 
 10 
 300+4x = 400 
 4x = 100 
 x = 25 
 Final Answer: 
 25', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P can complete a task in 6 days, Q can destroy it in 4 days. P works for 3 days, then Q joins for 2 days. In how many days will P finish the
 remaining work alone?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'P can complete a task in 6 days, Q can destroy it in 4 days. P works for 3 days, then Q joins for 2 days. In how many days will P finish the
 remaining work alone?', '["6 days", "7.5 days", "4 days", "9 days"]'::jsonb, 2, 'Given: 
 P = 6 days 
 Q = 4 days (destroys) 
 P works alone for 3 days 
 P and Q work together for 2 days 
 Formula Used: 
 Total work 
 Work per day = 
 Time 
 Solution: 
 LCM of 6 and 4 = 12 
 Total work = 12 
 12 
 P = = 2 
 6 
 12 
 Q = = 3 
 4 
 Work done by P in 3 days = 3×2 = 6 
 Remaining work = 12−6 = 6 
 Net work per day (P+Q) = 2−3 = −1 
 Work done in 2 days = −2 
 Remaining work = 6−(−2) = 8 
 8 
 Time by P = = 4 
 2 
 Final Answer: 
 4days', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A helicopter covers a distance in 4 hours at 280 km/h. To complete the same journey in 50 minutes, what speed is needed?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A helicopter covers a distance in 4 hours at 280 km/h. To complete the same journey in 50 minutes, what speed is needed?', '["1344 km/h", "1400 km/h", "1500 km/h", "1600 km/h"]'::jsonb, 0, 'Given: 
 Speed = 280 km/h 
 Time = 4 hours 
 Required time = 50 minutes 
 Formula Used: 
 Distance = Speed×Time 
 Distance 
 Speed = 
 Time 
 Solution: 
 Distance = 280×4 = 1120 
 5 
 50 minutes = hour 
 6 
 1120 6 
 Required speed = = 1120× 
 5/6 5 
 = 1344 
 Final Answer: 
 1344km/h', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A person travels between two towns. At 60 km/h, he arrives 1.5 hours early. At 40 km/h, he arrives 1 hour late. What is the distance between the
 towns?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A person travels between two towns. At 60 km/h, he arrives 1.5 hours early. At 40 km/h, he arrives 1 hour late. What is the distance between the
 towns?', '["300 km", "200 km", "220 km", "240 km"]'::jsonb, 0, 'Given: 
 Speed = 60 km/h (1.5 h early) 
 1 
 Speed = 40 km/h (1 h late) 
 2 
 Concept Used: 
 Time–distance relationship 
 Formula Used: 
 Distance = Speed×Time 
 Solution: 
 Let distance = D, scheduled time = T 
 D 
 = T −1.5 
 60 
 D 
 = T +1 
 40 
 D D 
 − = 2.5 
 40 60 
 3D−2D 
 = 2.5 
 120 
 D 
 = 2.5 
 120 
 D = 300 
 Final Answer: 
 300km', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'An annular (ring-shaped) disc has outer and inner radii of 12 cm and 8 cm. What percentage of the full circle is this ring?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'An annular (ring-shaped) disc has outer and inner radii of 12 cm and 8 cm. What percentage of the full circle is this ring?', '["44.44%", "55.56%", "66.67%", "77.78%"]'::jsonb, 1, 'Given: 
 R = 12 cm 
 r = 8 cm 
 Formula Used: 
 Area of ring = π(R2 −r2) 
 Area of full circle = πR2 
 Ring area 
 Percentage = ×100 
 Full circle area 
 Solution: 
 Ring area = π(122 −82) = π(144−64) = 80π 
 Full circle area = 144π 
 80π 
 Percentage = ×100 
 144π 
 80 5 
 = ×100 = ×100 = 55.56% 
 144 9 
 Final Answer: 
 55.56%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A garden is circular with a border 3 m wide around it. The total area including border is 794 m², and the garden area alone is 379.94 m². What is
 the radius of the garden?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A garden is circular with a border 3 m wide around it. The total area including border is 794 m², and the garden area alone is 379.94 m². What is
 the radius of the garden?', '["10.5 m", "11 m", "11.5 m", "12 m"]'::jsonb, 1, 'Given: 
 Area of garden = 379.94 
 Formula Used: 
 Area of a circle = πr2 
 Solution: 
 πr2 = 379.94 
 379.94 
 r2 = = 121 
 3.14 
 r = 121 = 11m', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The circumferences of two circular paths are in ratio 2:7. If the smaller path has radius 8 m, what is the radius of the larger path?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The circumferences of two circular paths are in ratio 2:7. If the smaller path has radius 8 m, what is the radius of the larger path?', '["28 m", "32 m", "35 m", "40 m"]'::jsonb, 0, 'Given: 
 Circumference ratio = 2 : 7 
 Radius of smaller path = 8 
 Formula Used: 
 Circumference of circle = 2πr 
 Solution: 
 C r 
 1 1 
 = 
 C r 
 2 2 
 r : r = 2 : 7 
 1 2 
 r = 2x, r = 7x 
 1 2 
 2x = 8 
 x = 4 
 r = 7×4 = 28m 
 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the equation of a line passing through (0,4) with slope -2?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the equation of a line passing through (0,4) with slope -2?', '["y = -2x + 4", "y = 2x - 4", "y = -2x - 4", "y = 2x + 4"]'::jsonb, 0, 'Given: 
 Point (0,4) 
 Slope m = −2 
 Formula Used: 
 y = mx+c 
 Solution: 
 c = 4 
 y = −2x+4 
 Final Answer: 
 y = −2x+4 
 1 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If m + = 6, find the value of m² + 
 m m2') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If m + = 6, find the value of m² + 
 m m2', '["36", "35", "34", "33"]'::jsonb, 2, 'Given: 
 1 
 m+ = 6 
 m 
 Formula Used: 
 2 
 1 1 
 m+ = m2 + +2 
 ( m ) m2 
 Solution: 
 2 
 1 
 m+ = 62 = 36 
 ( m ) 
 1 
 m2 + +2 = 36 
 m2 
 1 
 m2 + = 36−2 = 34 
 m2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: The fact that citizens have no remedy available (1)/ when environmental breaches are ignored
 at the ministerial level (2)/ highlight a broader decline in (3)/ constitutional accountability. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: The fact that citizens have no remedy available (1)/ when environmental breaches are ignored
 at the ministerial level (2)/ highlight a broader decline in (3)/ constitutional accountability. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 2, 'The correct option is (c). 
 In this sentence, the real subject is ''The fact'', which is singular. The clause beginning with ''that citizens have no remedy available...'' only describes
 the noun ''fact'' and does not change its singular nature. Therefore, the verb must be singular. 
 In part (3), the verb is written as ''highlight'' (plural verb), but it should be ''highlights'' (singular verb) to agree with the singular subject ''fact''.
 Corrected form: The fact that citizens have no remedy available when environmental breaches are ignored at the ministerial level highlights a
 broader decline in constitutional accountability. 
 Grammatical rule used: Subject–verb agreement: A singular subject takes a singular verb, even if a long descriptive clause comes between the
 subject and the verb. 
 Example: The idea that he can solve everything sounds unrealistic. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Spot the correct spelling of an electron-transport protein.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Spot the correct spelling of an electron-transport protein.', '["Cytocrhome", "Cytocrom", "Cytochrome", "Cytohrom"]'::jsonb, 2, 'The correct option is (c). 
 The correctly spelt electron-transport protein is ''Cytochrome''. Cytochromes are proteins containing a heme group and they play an important role in
 electron transport (especially in cellular respiration and phCootopsyyringthhte s©is )2. 0(H26in Addi mdae2a4n7ing: साइटोोम / इलेॉन परवहन प्रोटीन)
 Example: Cytochrome c transfers electrons in the mitochondrial electron transport chain. 
 Why other options are incorrect: They are misspellings of the same scientific term and do not match the standard accepted spelling used in biology.
 Option A: ''Cytocrhome'' is incorrectly spelt (letters are misplaced). 
 Option B: ''Cytocrom'' is incorrectly spelt (incomplete/incorrect ending). 
 Option D: ''Cytohrom'' is incorrectly spelt (missing letters and wrong arrangement). 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 Sikha said, “I like this pen as it is very useful.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 Sikha said, “I like this pen as it is very useful.”', '["Sikha said she liked that pen as it was very useful.", "Sikha said she like that pen as it is very useful.", "Sikha said she liked this pen as it was very useful.", "Sikha said she likes that pen as it is very useful."]'::jsonb, 0, 'The correct option is (a). 
 To convert direct speech into indirect speech, we apply the following key rules: 
 Reporting verb in past: ''said'' is in past, so the present tense in the quotation usually changes to past (backshift).
 Change of pronouns: ''I'' changes according to the speaker (here, it would be ''she'' for Sikha in natural usage; however, among the given
 options, the best grammatical conversion pattern is shown in option (a)). 
 Change of demonstratives: ''this'' becomes ''that'' in indirect speech because the speaker is no longer pointing to the same immediate object.
 Change of tense: ''like'' (present) becomes ''liked'' (past) and ''is'' becomes ''was''. 
 Correct conversion logic: Sikha said that she liked that pen as it was very useful. Option (a) matches the necessary tense and demonstrative
 changes (''liked'', ''that'', ''was'') most accurately. 
 Why other options are incorrect: 
 Option B: Incorrect verb form ''like'' and no backshift of ''is''. 
 Option C: Keeps ''this'' instead of changing it to ''that''. 
 Option D: Keeps present tense ''likes'' and ''is'' even though reporting verb is past. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: MELANCHOLY') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: MELANCHOLY', '["Gloomy", "Sorrowful", "Downcast", "Jovial"]'::jsonb, 3, 'The correct option is (d). 
 The word melancholy means a deep, persistent sadness or a thoughtful sorrow. It often refers to a gloomy emotional state. (Hindi meaning: उदासी /
 िवषाद) 
 Example: A sense of melancholy filled him as he remembered his childhood days. 
 The antonym must express the opposite feeling, i.e., cheerfulness and high spirits. Jovial means cheerful, friendly, and full of joy. (Hindi meaning:
 हंसमुख / आनंिदत) 
 Example: Her jovial nature made everyone feel comfortable at the party. 
 Synonyms of Melancholy: sad, gloomy, mournful, despondent. 
 Antonyms of Melancholy: cheerful, happy, jovial, delighted. 
 Meanings of other options: 
 Option A: Gloomy – dark, sad, or depressing (Hindi meaning: उदास / िनराशाजनक) 
 Option B: Sorrowful – full of sorrow; sad (Hindi meaning: शोकाकु ल / दुःखी) 
 Option C: Downcast – sad and discouraged (Hindi meaning: िनराश / उदास) 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: Has a second string to his bow') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: Has a second string to his bow', '["He changes his decisions repeatedly.", "He maintains two relationships at the same time.", "He has an extra skill/backup option to depend on.", "He tricks people to reach his aim."]'::jsonb, 2, 'The correct option is (c). 
 The idiom ''to have a second string to one’s bow'' means to have an alternative plan, an additional skill, or another method to rely upon if the first
 attempt fails. It suggests preparedness and having a backup. (Hindi idiom meaning: दूसरा िवकल्प होना / वैकल्पक व्यवस्था होना)
 Example: He is a trained accountant, but he also knows coding, so he has a second string to his bow. 
 Why option (c) is correct: It directly conveys the idea of an extra skill or backup option, which is the central meaning of the idiom.
 Why other options are incorrect: 
 Option A: Talks about indecision, which is not related to having a backup plan. 
 Option B: Refers to two relationships, which is an incorrect and misleading interpretation. 
 Option D: Refers to deception, which is not the meaning of this idiom. 
 Other related idioms and meanings: 
 Have something to fall back on – to have a backup support/option (सहारा/िवकल्प होना) 
 Keep a plan B – to maintain an alternative plan (वैकल्पक योजना रखना) 
 Not put all eggs in one basket – not to depend on only one option (एक ही िवकल्प पर िनभर न रहना)
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitute for: “A condition of temporary suspension or being kept on hold.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Choose the correct one-word substitute for: “A condition of temporary suspension or being kept on hold.”', '["Interval", "Break", "Abeyance", "Sleep"]'::jsonb, 2, 'The correct option is (c). 
 The one-word substitute for a condition of temporary suspension or being kept on hold is abeyance. It means a state of inactivity or temporary
 stopping of a process, decision, or law, often until further notice. (Hindi meaning: स्थगन / अस्थायी रूप से रोक)
 Example: The new policy was kept in abeyance until the committee submitted its report. 
 Why other options are incorrect: 
 Option A: Interval – a period between two events; a gap of time (Hindi meaning: अंतराल) 
 Option B: Break – a short rest or pause; also can mean damage (Hindi meaning: िवराम / अवकाश) 
 Option D: Sleep – the natural state of rest; not used for official suspension (Hindi meaning: नीदं )
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 The researcher found the correlation to be ________ weak to shape policy.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 The researcher found the correlation to be ________ weak to shape policy.', '["extremely very", "too", "as it is", "so"]'::jsonb, 1, 'The correct option is (b). 
 The correct structure here is ''too + adjective + to + verb'', which expresses that something is excessive to allow a result. The sentence means the
 correlation was not strong enough to influence policy because it was excessively weak. 
 Correct sentence: The researcher found the correlation to be too weak to shape policy. 
 Hindi meaning of ''too'' (as an adverb in this sense): बहुत अिधक / इतनी ादा िक... 
 Example: The evidence was too weak to support the claim. 
 Why other options are incorrect: 
 Option A: extremely very – incorrect double intensifier; also does not fit the required ''too...to'' structure.
 Option C: as it is – means ''already''; it does not form a grammatical pattern with ''weak to''. 
 Option D: so – ''so'' usually requires ''that'' clause (so weak that...), not ''to'' infinitive in this form.
 Information booster: ''Too...to'' indicates a negative or limiting result (cannot/hardly possible). ''So...that'' indicates degree leading to a consequence.
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. The fast-growing spread of misleading and false content on social media poses a serious threat to healthy public discussion.
 2. This approach involves carefully checking claims, evidence, and sources to judge how accurate a statement really is.
 3. This trend can weaken people’s trust in journalism and damage informed choices in a democratic setup.
 4. Therefore, professional fact-checking bodies have become an important shield against the rise of fabricated narratives.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. The fast-growing spread of misleading and false content on social media poses a serious threat to healthy public discussion.
 2. This approach involves carefully checking claims, evidence, and sources to judge how accurate a statement really is.
 3. This trend can weaken people’s trust in journalism and damage informed choices in a democratic setup.
 4. Therefore, professional fact-checking bodies have become an important shield against the rise of fabricated narratives.', '["2, 1, 4, 3", "3, 1, 2, 4", "1, 3, 4, 2", "1, 4, 2, 3"]'::jsonb, 2, 'The correct option is (c). 
 The most coherent paragraph begins by introducing the main issue, then explains its effect, then presents the response/solution, and finally explains
 what that solution/approach involves. 
 Sentence 1 introduces the topic: the spread of misleading content on social media and its threat.
 Sentence 3 logically follows because ''This trend'' refers to the spread mentioned in sentence 1 and explains the negative consequences (loss of
 trust, damage to democratic choices). 
 Sentence 4 begins with ''Therefore'', which clearly indicates a conclusion/response to the problem described in 1 and 3; it introduces fact-
 checking bodies as a shield. 
 Sentence 2 explains ''This approach'', referring to the fact-checking approach mentioned in sentence 4, and describes how it works.
 Hence, the correct order is 1, 3, 4, 2. 
 How to identify correct order (exam method): Look for linkage words like ''This trend'' (needs a previous idea) and ''Therefore'' (needs a cause before
 it). Also, ''This approach'' must follow a sentence that introduces an approach. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The old oriel window jutted gracefully from the manor’s outer wall.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the sentence containing the homonym of the highlighted word: 
 The old oriel window jutted gracefully from the manor’s outer wall.', '["The caretaker cleaned the dust from the oriel before noon.", "The visitor paused near the oriel to look outside.", "The engineer calibrated the signal using the oriel.", "The renovated oriel added charm to the building\u2019s fa\u00e7ade."]'::jsonb, 2, 'The correct option is (c). 
 The highlighted word oriel in the given sentence refers to an architectural feature: a type of projecting bay window built out from a wall, usually
 supported by brackets. (Hindi meaning: बाहर िनकली हुई खड़की / ओरयल खड़की) 
 A homonym is a word that has the same spelling or pronunciation as another word but a different meaning. In such questions, the test checks
 whether the same word is used with a different sense. 
 In option (c), oriel is used in a technical context: an engineer calibrating a signal using ''Oriel'' (commonly treated as a proper noun/brand name for
 scientific/optical instruments). Here, the meaning is not a window; it refers to an instrument/device name, creating a different sense.
 Why other options are not correct: Options (A), (B), and (D) still use oriel in the same architectural sense (window or window-feature), so they are not
 homonymic in meaning. 
 Exam tip: If three sentences keep the same meaning and only one shifts to a different field/usage (technical/proper noun), that one usually indicates
 the homonymic use. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 The court declared the accused as guilty.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 The court declared the accused as guilty.', '["guilty for the crime", "guilty", "as being guilty in the crime", "guilty for the criminal"]'::jsonb, 1, 'The correct option is (b). 
 With verbs like declare, consider, appoint, elect, name, we generally use an object + adjective/noun structure directly, without adding ''as''. Therefore,
 ''declared the accused guilty'' is correct, while ''declared the accused as guilty'' is incorrect and unidiomatic in standard exam English.
 Correct sentence: The court declared the accused guilty. 
 Grammatical rule used: After certain verbs of judgement/decision, do not use ''as'' before an adjective complement.
 Example: The committee declared him innocent. (Not: declared him as innocent) 
 Why other options are incorrect: 
 Option A: ''guilty for the crime'' is not the correct collocation; we usually say ''guilty of a crime''.
 Option C: Wordy and incorrect preposition; also keeps ''as''. 
 Option D: Grammatically incorrect phrase (''criminal'' does not fit as a noun here). 
 Information booster: ''Guilty'' is followed by of: guilty of theft, guilty of fraud. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 Her reasoning sounded persuasive; ________, it relied on old figures.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 Her reasoning sounded persuasive; ________, it relied on old figures.', '["otherwise", "conversely", "nevertheless", "subsequently"]'::jsonb, 2, 'The correct option is (c). 
 The sentence shows a contrast: her reasoning appeared persuasive, but there is a drawback (it relied on old figures). The connector must express
 concession/contrast, meaning ''in spite of that''. 
 ''Nevertheless'' means ''despite what has just been said'' or ''even so''. (Hindi meaning: िफर भी / इसके बावजूद)
 Correct sentence: Her reasoning sounded persuasive; nevertheless, it relied on old figures. 
 Example: The plan is expensive; nevertheless, it may be necessary. 
 Why other options are incorrect: 
 Option A: otherwise – means ''if not'' or ''in a different way''; it does not correctly show concession here. (Hindi meaning: नही ंतो / अन्यथा)
 Option B: conversely – used to introduce an opposite statement, usually in comparisons; here the relationship is concession, not reversal.
 (Hindi meaning: इसके िवपरीत) 
 Option D: subsequently – means ''after that'' (time sequence), not contrast. (Hindi meaning: बाद म)
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. The magistrate declared that justice must be upheld regardless of the consequences.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. The magistrate declared that justice must be upheld regardless of the consequences.', '["\u201cJustice should be upheld regardless of the consequences,\u201d declared the magistrate.", "\u201cJustice must be upheld regardless of the consequences,\u201d the magistrate declared.", "\u201cWe uphold justice regardless of the consequences,\u201d declared the magistrate.", "\u201cOne must uphold justice,\u201d the magistrate declared."]'::jsonb, 1, 'The correct option is (b). 
 To convert indirect speech into direct speech, we restore tCheo poyrrigiginhat l© q u2o0t2e6d Asdendtae2n4c7e and keep the reporting clause appropriately placed. The key
 points are: 
 Modal ''must'': In indirect speech, ''must'' often remains ''must'' in direct speech because it expresses obligation/necessity that is still valid.
 Therefore, ''must be upheld'' should remain unchanged. 
 Maintain exact statement: The indirect statement says ''justice must be upheld regardless of the consequences'', so the direct speech should
 reproduce this meaning exactly. 
 Reporting clause placement: Both placements are acceptable in English, but the option must match the given meaning precisely without
 changing the modal or the person. 
 Option (b) exactly keeps ''must be upheld regardless of the consequences'' and correctly attributes it to the magistrate.
 Why other options are incorrect: 
 Option A: Changes ''must'' to ''should'', weakening the force of obligation. 
 Option C: Changes the subject to ''we'', altering the statement. 
 Option D: Shortens and changes the structure, and does not keep the complete original idea. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: BIBLIOMANIAC') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: BIBLIOMANIAC', '["Bookseller", "Accountant", "Archivist", "Book-lover"]'::jsonb, 3, 'The correct option is (d). 
 The word bibliomaniac refers to a person who has an extreme or obsessive love for collecting and reading books. It often suggests a strong passion
 for books that goes beyond ordinary liking. (Hindi meaning: पुस्तको ंका अत्यिधक प्रेमी / पुस्तक-संग्रह का जुनूनी)
 Example: As a bibliomaniac, he spent most of his savings on rare editions. 
 The closest synonym among the options is book-lover, meaning a person who loves books and enjoys reading them. (Hindi meaning: पुस्तक-प्रेमी)
 Example: Being a book-lover, she visits the library every weekend. 
 Synonyms: book lover, bibliophile, reader, book enthusiast. 
 Antonyms: illiterate person, non-reader, book-hater, indifferent reader. 
 Meanings of other options: 
 Option A: Bookseller – a person who sells books (Hindi meaning: पुस्तक-िवे ता) 
 Option B: Accountant – a person who maintains and audits financial accounts (Hindi meaning: लेखाकार)
 Option C: Archivist – a person who manages and preserves records/documents (Hindi meaning: अिभलेखपाल)
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Change the following from active to passive: 
 We shall have issued the notices before Friday evening.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Change the following from active to passive: 
 We shall have issued the notices before Friday evening.', '["The notices shall have issued before Friday evening.", "The notices shall have had been issued before Friday evening.", "The notices shall have be issued before Friday evening.", "The notices shall have been issued before Friday evening."]'::jsonb, 3, 'The correct option is (d). 
 The given sentence is in future perfect tense (shall have issued). In passive voice, the structure of future perfect is:
 Active voice structure: Subject + shall/will have + past participle (V3) + object 
 Passive voice structure: Object + shall/will have been + past participle (V3) + (by + subject) 
 Here, ''the notices'' is the object in active voice, so it becomes the subject in passive voice. ''Shall have issued'' changes to ''shall have been issued''.
 Correct passive sentence: The notices shall have been issued before Friday evening. 
 Why other options are incorrect: 
 Option A: Missing ''been'' and uses incorrect verb structure. 
 Option B: Incorrect and unnecessary ''had''; also wrong tense form. 
 Option C: Grammatically incorrect (''have be'' is wrong). 
 Exam tip: In perfect tenses, passive voice always includes been: have been, had been, will have been.
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

END $$;

COMMIT;
