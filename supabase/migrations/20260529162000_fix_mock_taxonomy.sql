BEGIN;

DO $$
BEGIN

    -- 1. Reclassify Questions
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'A''s father''s wife''s only daughter is B. How is A related to B? (Assuming A is a male member)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct option to complete the series. 
 Growth : Stagnation :: Success : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 PRT, OQS, NPR, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Read the following statement carefully and identify the conclusion that follows. 
 Statement: Smoking is prohibited in public places as per the new law. 
 Conclusions: 
 I. People can smoke in private spaces. 
 II. Smoking harms public health.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If a $ b = 2, where a $ b = a² – b, what is the value of a and b?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'P + Q means P is the husband of Q, P – Q means P is the sister of Q, P × Q means P is the mother of Q. Then what does A × B + C mean?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Identify the odd number: 1, 8, 27, 64, 121, 216' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Each of the letters in the word HARMONIOUS is arranged in alphabetical order. How many letters are there in the English alphabetical series
 between the letter that is first from the left and the one that is fourth from the right in the new letter-cluster formed?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Complete the series: 24, 120, 720, 5040, 40320, __________ ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 XJL, YMK, ZPJ, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'In each of the following questions, a word is transformed by rearranging its letters according to a specific pattern. Apply the same pattern to the
 third word and choose the correct answer from the given alternatives. 
 EXCUSE : CXEESU :: ERODES : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'X and Y are brothers. Z is the wife of Y. A is the father of X. B is the daughter of Z. How is B related to A?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Instruction: Identify the assumptions that must hold for the statement to be valid, then choose the correct option.
 Statement: The Himalayas act as a natural barrier that prevents the monsoon winds from reaching the northern plains, thereby creating a dry
 region in the rain shadow area. 
 Assumptions: 
 I. The Himalayas prevent monsoon winds from reaching certain areas. 
 II. The rain shadow effect leads to dry conditions in specific regions. 
 III. Monsoon winds are the sole cause of rainfall in the northern plains.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A sum becomes 2.5 times in 10 years under simple interest. Find the rate.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which letter in the word “TREATMENT” is equidistant from both ends?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which one is different from the rest?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the word that does not fit in the series: 
 Silent, Muted, Tranquil, Clamorous, Calm' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following is/are identical to the address given: Priya Yadav B-22, Rosewood Heights, Sector 15, Gurgaon, 122002
 1. Priya Yadav B-22, Rosewood Heights, Sector 15, Gurgaon, 122002 
 2. Priya Yadav B-22, Rosewood Heights, Sector 15, Gurugram, 122002 
 3. Priya Yadav B-22, Rosewood Heights, Sector 15, Gurgaon, 122003 
 4. Priya Yadav B-22, Rosewood Heights, Sector 15, Gurgaon, 122001' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Each of the letters in the word LAPTOP is arranged in alphabetical order. How many letters are there in the English alphabetical series between the
 letter that is fourth from the left and the one that is first from the right in the new letter-cluster formed?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If the sum of 42 and 42 is multiplied by 4, what is the result?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 2 @ 3 = 25 and 3 @ 4 = 49, what is 4 @ 5?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If ''READ'' is coded as ''SFBE'', how is ''BOOK'' coded?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What will come at the place of question mark? 
 1, 9, 31, 73, 141, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Mineral-rich regions generally experience population growth because:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which factor primarily causes orographic rainfall?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The bending of sound waves around obstacles is known as:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'The NISAR mission is particularly useful for studying:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Who inaugurated the PM GatiShakti National Master Plan?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Ishwar Chandra Vidyasagar is best remembered for his role in:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Ranji Trophy is named after:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Aravalli Green Wall Project mainly focuses on:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Read the below statements marked as Assertion (A) and Reason (R): 
 Assertion (A): Midnight’s Children explores India’s post-independence history through magical realism.
 Reason (R): The novel received the Booker Prize for its innovative narrative style.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following statements about backstroke swimming technique is correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'The authority to certify a Bill as a Money Bill rests with the:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Under the Bharatiya Nyaya Sanhita (BNS), which offence would qualify as organized crime?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Who was the first Indian woman to win a medal at the Asian Games in athletics?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Read the below statements marked as Assertion (A) and Reason (R): 
 Assertion (A): The National Single Window System simplifies business approvals. 
 Reason (R): It integrates clearances from multiple ministries on one platform.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The joint military exercise “Maitree” is conducted between India and which country?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Light pollution most severely affects observation of:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'According to recent tourism indices, strong infrastructure contributes to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In Indian classical music, Sushira Vadya refers to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Replacement-level fertility refers to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Joint sector enterprises involve:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Article 263 of the Indian Constitution relates to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which macromolecule primarily stores genetic information?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Given below are two statements: 
 Statement I: The torana of a stupa serves as an ornamental gateway marking the sacred precinct. 
 Statement II: The torana functioned as the chamber where Buddhist relics were preserved. 
 Which of the following statements is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which Veda is mainly concerned with chants and melodies used during sacrificial rituals?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which scheme focuses on improving soil fertility through balanced nutrient use?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If x = √6 - √2, and y = √5 - √3, then which of the following is true?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Evaluate: ÷ ÷ +1− 
 (5 3 ) (10 10 )' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Red, blue, green balls are in ratio 2:3:5. If 15 red, 10 blue, unknown green are added, ratio becomes 3:4:6. Green balls added?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'P invests ₹30,000 for 12 months, Q invests ₹40,000 for 9 months. What is P''s share of ₹28,000 profit?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'M and N start business with capital ratio 4:3. After 5 months, M withdraws ₹8,000, N doubles his. If M invested ₹40,000 and total profit of one year
 is ₹60,000, what is M''s share?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the average of all three-digit numbers divisible by 19?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two containers of same volume are 35% and 60% full of water respectively. Then completely filled with milk. After mixing in larger vessel, what %
 is milk?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A shop ordered 8 dozen type-A pens and some dozen type-B pens. Type-A costs 2.5 times type-B per dozen. When delivered, quantities swapped,
 bill increased 50%. Ratio type-A:type-B original?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A merchant bought 150 flowers for ₹600. 18 flowers withered. To earn 25% profit on total cost, selling price per flower?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A store sells item for ₹W at 20% profit. During sale, marked price becomes ₹1.5W, discount 15%. Profit % during sale?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Solution has acid:water = 6:4. If 5L water added, new ratio is 6:5. Original acid quantity?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'P completes job in 15 days, Q in 20 days. P and Q agree for ₹6,000. With R they finish in 4 days. R''s payment?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A tank contains liquids A, B, and C in the ratio 8:6:4. 30 liters of the mixture are drained out, after which 12 liters of A and 8 liters of C are added. In
 the final mixture, the quantity of A is 20 liters less than the quantity of B. Find the initial total volume of the mixture in the tank.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Time ratio for X:Y to complete task is 5:3. Y alone takes 15 hours. X and Y together?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Three runners on 2.5km circular track start at same point, speeds 8, 10, 12 km/h. From 9am to 3pm, how many times meet at start?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Circular path 2m wide around park (radius 10m). Area of path?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Find slope of line perpendicular to y = x + 5 
 3' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Convert 3.2 radians to degrees.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Find the area of a sector of a circle with radius 12 cm and central angle π/5 radians.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If tan B = cot(4B - 45°), what is B?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If two triangles are similar and the ratio of their corresponding altitudes is 3:7, find the ratio of their areas.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Given b = √7, what is (b+2)² + (b-2)²?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Simplify: √72 + √20 - √18' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the maximum possible length of a chord in a circle with a diameter of 28 cm?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If cosA - sinA = √3cos A, what is tanA?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Choose the correct one-word substitute for: 
 ‘A formal speech or writing that offers elaborate praise for someone’' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 The circular stated that all staff must comply ______ the updated safety guidelines.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He is confident to clear the interview.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 The committee’s recommendations, striking in both breadth and detail, (1)/ triggered reactions not only from the departments involved (2)/ but
 also from the reviewers who state they (3)/ had not been permitted to examine key files. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 That several civic bodies have revived obsolete regulations (1)/ to curb public criticism does not only indicate administrative expediency (2)/ but
 also weakens the democratic spirit (3)/ that those provisions were intended to safeguard. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 You must adapt with these changing circumstances.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This helps a developer define both the structure and actions of an object-focused program. 
 2. Object-Oriented Programming (OOP) is an approach that organizes code around “objects” that bundle data and methods.
 3. A core idea in OOP is the “class,” which serves as a template to create objects. 
 4. The major benefit is that it mirrors real-world entities, making large systems easier to maintain and debug.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word. 
 DECEITFUL' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Spot the correct spelling of a microchip patterning technique.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This mechanism, central to evolution, ensures that individuals best suited to their surroundings survive to reproduce.
 2. Over vast periods, the variety of life emerges through slow and continuous change. 
 3. As a result, beneficial traits gradually become more common within the population. 
 4. The process begins with inherited differences, where certain individuals possess advantages over others.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 She bought a ream of printer paper for the office.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Change the following from active to passive: 
 The committee has endorsed the revised guidelines.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The bridge is reported to have been shut down due to safety concerns.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: 
 Rain on someone’s parade' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 Rita said, "I had submitted the assignment."' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: 
 ZENITH' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Identify the misspelt word' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 Her conclusion was bold and diametrically _____ the earlier findings of the committee.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The professor remarked that the sun rises in the east.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 The reporter declined to ______ her informants even after intense questioning.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which of the following will fill the blanks? 
 mn, op, __, st, uv' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Arrange the following words in dictionary order and choose the second word. 
 apple, ape, april, ant' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Apply the same pattern: 
 DOG → FQI 
 CAT → ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Complete the analogy: 
 Write : Pen :: Draw : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'P is Q’s mother. R is P’s brother. How is R related to Q?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'If the letters of the word IMPORTANT are arranged alphabetically, how many letters are between P and T (1st from left) ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Using the same logic: If A = 1, Z = 26, then CAT = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘+’ means ‘-’, ‘-’ means ‘×’, ‘×’ means ‘÷’ and ‘÷’ means ‘+’, then find the value of: 8 + 4 - 12 × 6 ÷ 3' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statement: 
 The office remains open from 10 AM to 6 PM. 
 Conclusions: 
 I. Employees cannot enter before 10 AM. 
 II. Office is closed after 6 PM.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statement: 
 Online education is growing rapidly because of easy internet access. 
 Assumptions: 
 I. Internet access is available to many people. 
 II. People prefer online education over traditional methods.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Find the odd one out.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Find the person who does not belong to the group:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘×’ means ‘+’ and ‘+’ means ‘-’, which equation is incorrect?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In a zoo, there are only deer and birds. Total heads = 36 and total legs = 100. How many birds are there?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Complete the pattern: 
 5, 11, 23, 47, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which of the following will replace the question mark? 
 Alpha, Beta, Gamma, Delta, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'A says, “My father’s only daughter is B.” How is A related to B?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What comes next? 
 2, 8, 64, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Which is the 3rd last word in the sentence: "Learning new skills improves confidence steadily"?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the value of middle if Left = 10, Right = 26, and Middle is the average of both?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘@’ means ‘+’, ‘#’ means ‘×’, then find the value of: 6 @ 4 # 3?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which feature is most associated with Baul folk music of Bengal?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Kaladan Multi-Modal Project connects India with which neighboring country?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which Indian leader received the Nobel Peace Prize in 2014?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The Teesta River is a tributary of which river system?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following statements is/are correct? 
 1.Money Bills can be introduced only in Lok Sabha. 
 2. Rajya Sabha can amend a Money Bill.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In basketball, which of the following is considered a violation?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Regulating Act of 1773 mainly aimed to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which harvest festival of Assam is celebrated with community feasts and bonfires in January?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Increased ionization in the ionosphere mainly affects:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following statements is/are correct? 
 1. Kuchipudi originated in Andhra Pradesh. 
 2. It is performed only by men.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Mars Orbiter Mission of India is popularly known as:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The book ''Wings of Fire'' is primarily about:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Match the following Yoga terms: 1. Asana 2. Pranayama 3. Dhyana 4. Samadhi |' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Where does oxygenated blood from the lungs enter the heart?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Assertion (A): Cotton textile industries are widespread in India. 
 Reason (R): India has diverse climatic conditions suitable for cotton cultivation.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'India’s first female Olympic medallist won her medal in which sport and at which Olympic Games?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'When light travels from air to glass, what happens to its speed?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Assertion (A): The Western Ghats receive heavy rainfall. 
 Reason (R): They intercept the southwest monsoon winds.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Consider the statements: 
 1.Ordinances are issued by the President. 
 2. They require parliamentary approval later.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which region in India is famous for mangrove forests?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Santosh Trophy is associated with which sport?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'The rock-cut temples at Mahabalipuram were primarily patronized by which dynasty?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which Article deals with the Election Commission of India?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Fundamental Duties were added to the Indian Constitution by:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = '''Beti Bachao, Beti Padhao'' scheme focuses on:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following equals 20?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A runner has to cover a distance of 100 km. After running for 5 hours and 20 minutes, he finds that he has completed 2/3rd of the total distance.
 What is his speed in km/h?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'C is four times more efficient as a worker than D, which allows C to complete a work in 45 days less than D. If they work together, they can finish
 the work in:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the average of all numbers between 2000 and 2400 that are divisible by 50?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = '5 
 What is the value of ×3.6 ÷0.9 ? 
 (6 )' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A merchant has two types of tea: one costing ₹70/kg and the other costing ₹100/kg. He mixes them and sells the mixture at ₹91/kg, earning a 25%
 profit. In what ratio did he mix the two types of tea?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A retailer marked a product 40% above its cost price. She then offered two successive discounts of 12% and 15% to a buyer. If she made a profit of
 ₹50, at what price did she sell the product?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'There are 6 consecutive even numbers M₁, M₂, M₃, M₄, M₅, M₆ and 5 consecutive odd numbers N₁, N₂, N₃, N₄, N₅. The average of the even numbers
 is 4 more than the average of the odd numbers. If the sum of the even numbers is 24 more than the sum of the odd numbers, find the average of
 the odd numbers.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If p : q = 4 : 5, then find (8p + 3q) : (8p - 3q).' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Kavya invested amounts in three schemes P, Q, and R at simple interest rates of 11% p.a., 13% p.a., and 16% p.a. respectively. If the total interest in
 one year was ₹2,850 and the amount in Scheme R was 200% of Scheme P and 300% of Scheme Q, what was the amount invested in Scheme Q?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'X and Y invest ₹60,000 and ₹80,000 respectively in a business. After 1 year, the total profit is distributed including simple interest at 8% per annum
 on the capital of each partner. If the total profit including interest is ₹22,400, what is X''s share of the profit?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Evaluate: 75% of 400 - 32.5% of 200 + 18% of 300' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Priya borrowed ₹40,000 from two lenders under simple-interest terms: 
 Lender M charges 8% p.a. (simple interest), 
 Lender N charges 5% p.a. (simple interest) 
 Priya kept both loans for exactly 5 years and then paid the accumulated interest, which was ₹14,000. If she had interchanged the principal amounts,
 her five-year interest outgo would have been ₹2,000 less. How much did she borrow from Lender M at 8% p.a.?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A shop sells a watch for ₹ B, incurring a loss of 8%. During a clearance sale, they mark it up to ₹1.3B. At the sale, they offer a discount of 15% on
 this marked price. What will be the percentage profit or loss during the sale?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A sector of a circle with radius 8 cm has a central angle of 45°. What is the area of the corresponding segment?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If the lateral surface area of a cylinder is 320 cm² and height is 10 cm, what is the radius?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Solve system: y = 3x - 2 and y = x + 4' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If the perimeter of a regular hexagon is 72 cm, what is the side length?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two chords, PQ and RS, are equal in length and are at a distance of 12 cm from the center of a circle. If the radius is 20 cm, what is the length of
 PQ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A right circular cone has radius 8 cm and height 20 cm. A sphere is inscribed in the cone such that it touches the base and the lateral surface. Find
 the radius of the inscribed sphere.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A vertical tower of height H stands on the ground. From point A on the ground, the angle of elevation to the top is 45°. From point B, located 15
 meters away from A (directly along the line extending from the base), the angle of elevation is 30°. What is the height of the tower?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A circular disc is divided into 6 equal sectors. If the area of one sector is 66 cm², what is the radius of the disc?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If two circles are touching externally how many common tangents do they have?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Express 0.363636... as a fraction.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Simplify: √72 - √18 + √50' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 Neither did the committee acknowledge the financial irregularities, (1)/ nor did they consider the repeated warnings (2)/ issued by auditors, which,
 according to reports, (3)/ has been ignored for a long time. (4)/' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the right collocation: 
 The report delivers a _____ evaluation of the new policy framework.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The monk carried a carved crosier into the sanctuary.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 They are planning to go to abroad for training.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 She said, “I purchased a new smartphone.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: INEXORABLE' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: Get the jump on' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Spot the correct spelling of a term for involuntary repetition of others’ words.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: Sycophantic' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct one-word substitute for: 
 “An exaggerated sense of one’s own importance.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option for the Direct Speech conversion of the sentence below. 
 The ecologist cautioned that the region’s carrying capacity might be surpassed if invasive organisms multiplied without control.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: Hammer and tongs' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 The proposal, ___ was approved unanimously, will be implemented next month.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Which is the correct spelling for a word meaning “countless”?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He dislikes to speak in public.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct one-word substitution for: 
 “Someone who challenges or resists the established system or authority.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The applicants were being interviewed by the panel members.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. One effective approach is to broaden energy options by moving from fossil fuels to renewables such as solar, wind, and geothermal power.
 2. To limit the harshest impacts of climate change, the world must sharply cut dependence on carbon-heavy energy systems.
 3. This transition not only reduces greenhouse gases but also improves air quality and opens fresh economic pathways.
 4. In addition, policies that increase efficiency in buildings and transport can further reduce overall energy demand.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Change the following from active to passive: 
 Did the manager approve the revised budget plan?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: Somniferous' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Complete the series: 
 A, D, I, P, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If CAT → 24 and DOG → 26, then how is BIRD coded?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statements: 
 1. All pens are books. 
 2. Some books are papers. 
 Conclusions: 
 I. Some pens are papers. 
 II. Some books are pens.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the average of 6 consecutive odd numbers starting from 15?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'A is the daughter of B. B is the brother of C. C is the daughter of D. How is C related to A?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘#’ means ‘+’, ‘@’ means ‘-’, ‘$’ means ‘×’, find the value of: 8 $ 3 @ 4 # 2 ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Evaluate: (6 + 4) × (8 - 3)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statement: 
 The city received the highest rainfall in 20 years. 
 Conclusions: 
 I. The city experienced flooding. 
 II. Rainfall in previous years was lower.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statement: 
 Digital payments reduce dependency on cash transactions. 
 Assumptions: 
 I. People have access to digital devices. 
 II. Internet connectivity is reliable.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Select the letter-cluster that can replace (?) 
 CDGH, FGJK, IJMN, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘$’ denotes addition, ‘×’ denotes multiplication, ‘÷’ denotes division, and ‘-’ denotes subtraction, find the value of: 36 ÷ 6 × 2 - 4 $ 3?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What will come at the place of question mark (?) 
 2, 5, 11, 23, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Find the missing term in series. 
 11, 22, 33, 44, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘+’ means ‘×’, ‘-’ means ‘÷’, ‘×’ means ‘+’, and ‘÷’ means ‘-’, find the value of: 10 + 4 - 2 × 3 ÷ 1?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘+’ = ‘÷’, ‘-’ = ‘×’, ‘×’ = ‘+’, ‘÷’ = ‘-’, which equation is incorrect?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The ratio of two numbers is 7 : 9 and their sum is 160. Find the numbers.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 7 × 3 = 24 and 9 × 4 = 40, then 11 × 5 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If “COLD” is coded as 3@15@12@4, how is “WARM” coded?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Sentence: “Knowledge grows with experience.” If each letter is mirrored using alphabetical symmetry (A↔Z, B↔Y, …), what is the 2nd letter of the
 3rd word after coding?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In the following question, a pair of letters is given with its product of alphabetical positions. Identify the correct product.
 AB → 2 
 CD → ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Fill in the blank: During India’s G20 Presidency in 2023, key initiatives included the Digital Public Infrastructure (DPI) framework and the ______ for
 sustainable development.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Read the following Assertion (A) and Reason (R) carefully and choose the correct option. 
 Assertion (A): The New Industrial Policy, 1991 reduced the role of industrial licensing in India. Reason (R): The policy aimed to promote
 liberalization, privatization, and greater participation of the private sector in the economy.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Consider the statements about Garba: 
 1. It is a traditional folk dance of Gujarat performed mainly during the Navratri festival. 
 2. Dancers perform in circular formations around a lamp or image of the goddess, using rhythmic clapping and footwork.
 Which is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following pairs is correctly matched regarding electromagnetic devices?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Read the below statements marked as Assertion (A) and Reason (R). Mark the correct option: 
 Assertion (A): Mission LiFE encourages sustainable lifestyles to address climate change. 
 Reason (R): It promotes mindful consumption and environmentally responsible daily practices among citizens.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which city was selected under the PM MITRA (Mega Integrated Textile Region and Apparel) Scheme for setting up a textile park in 2024?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Regarding climate and seasons of the Earth: 
 1. Equatorial regions experience high temperatures throughout the year due to near-vertical sun rays.
 2. Polar regions receive low solar insolation and remain extremely cold for most of the year. 
 Which of the above is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Arrange the following in chronological order: 
 1. Inter-State Council constituted 
 2. Sarkaria Commission constituted 
 3. First meeting of the Inter-State Council held 
 Choose the correct chronological sequence:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which river was linked under the Ken–Betwa River Linking Project, India’s first interlinking of rivers project?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What does the designation PSLV stand for in the context of Indian space missions?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Fill in the blank: At the 2008 Beijing Olympics, Abhinav Bindra won India’s first individual Olympic gold medal in ______.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What initiative was launched by the Government of India in 2025 to promote citizen-centric digital governance and faster public service delivery?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Consider the statements about the Global Hunger Index (GHI): 
 1. It is released annually to measure hunger at the global, regional, and national levels. 
 2. It is prepared jointly by Concern Worldwide and Welthungerhilfe. 
 Which is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which of the following minerals is abundantly found in India and is a major raw material for the aluminium industry?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Maharashtra accounted for approximately what percent of India’s total population in 2011?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Consider the following statements: 
 1. Both the Union Council of Ministers and the State Council of Ministers are collectively responsible to their respective legislatures.
 2. The President of India acts on the aid and advice of the Union Council of Ministers in the exercise of most of his functions.
 Which of the statements given above is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which of the following pairs of type of nutrient – nutrient is correctly matched?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Who authored the book The Discovery of India?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Match each ruler listed in Column A with their respective period of reign given in Column B: 
 Column A: RulerColumn B: Reign Period' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following about the weightlifting events at the 38th National Games 2025 is/are correct?
 1.) Weightlifting was included as a medal sport at the 38th National Games 2025. 
 2.) Medals won in weightlifting contributed to the overall medal tally of the states. 
 3.) Only men’s weightlifting events were conducted at the Games.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following statements about the Indian Space Programme are correct? 
 1.) ISRO’s Chandrayaan-3 mission achieved a successful soft landing near the Moon’s south pole. 
 2.) Aditya-L1 mission was launched to study the Sun from the Sun–Earth L1 point. 
 3.) Gaganyaan mission successfully completed India’s first human spaceflight in 2023.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Determine the correctly matched Chola administrative term with its meaning.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Mary Kom became the first Indian woman to win an Olympic medal in which sporting discipline?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which traditional musical instrument from Assam is made from buffalo horn and is closely associated with Bihu festivals and indigenous cultural
 rituals?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'What defensive feature was used in Rajput forts to protect gates from battering by enemy war elephants?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A sum becomes ₹15,876 in 2 years at 12% compound interest annually. Find the principal.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A trader marked a jacket 35% above its cost price. He allowed a discount to a customer, resulting in a profit of 20%. What was the rate of discount
 given by the trader?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two tanks, X and Y, contain mixtures of milk and water. Tank X has them in the ratio 3:1, while Tank Y has them in the ratio 7:3. If 12 litres are taken
 from X and 18 litres from Y and mixed in a third tank, what is the ratio of milk to water in the new mixture?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A washing machine has a marked price of ₹30,000. It is sold after two successive discounts. If the first discount is 18% and the final selling price is
 ₹21,528, what is the percentage of the second discount?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A shopkeeper purchased 40 kg of sugar at ₹36 per kg and 30 kg of another variety at ₹48 per kg. He mixed them and sold the mixture at ₹42 per
 kg. Find his total profit or loss in this transaction.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Table - Weekly Electricity Usage (kWh) 
 ApartmentMonTueWedThuFri 
 Flat 1 12 14 13 15 16 
 Flat 2 18 17 19 16 18 
 Q: What is the overall average daily electricity usage for both flats?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A solid sphere of radius 6 cm is melted and recast into three identical cones of equal height. If each cone''s radius is 3 cm, what is the height of
 each cone?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If the radius of a cylinder is increased to 1.5 times and the height is doubled, what is the ratio of the new volume to the original volume?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The average of 11 numbers is 48. When one number is removed, the average becomes 45. What number was removed?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A cylinder and a cone have the same base radius R and the same volume. Determine the ratio of the height of the cylinder to the height of the
 cone.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A container holds 6 litres of juice. If 1.75 litres are removed three times, how much juice remains?
 2' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Simplify: 3 +4.8 ÷0.85+ 1.6× 
 ( 4 ) ( 4 )' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'C and D invested in a business in the ratio 7:9. Their profit ratio was 14:15. If D invested his money for 10 months, for how many months did C
 invest?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Simplify: + ÷ ÷ − × 
 [(4 ) (8 6 )] [(3 ) (9 5 )]' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A wallet contains ₹20, ₹10, and ₹5 notes in the ratio 2 : 3 : 5. If the total amount is ₹760, find the number of notes of each kind.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A right triangle XYZ is inscribed in a circle with a diameter of 13 cm. An altitude from Y is drawn to the hypotenuse XZ. If the length of leg XY is 5
 cm, what is the length of segment XH on the hypotenuse?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two circles intersect at two points. Which of the following statements is true?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the area of the segment formed by a chord in a circle of radius 10 cm, if the angle subtended at the center is 90°?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two circles with radii r₁ and r₂ touch each other internally. If the length of their common tangent is T, which of the following is the correct
 relationship between T, r₁, and r₂?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two right-angled triangular panels, LMN and PQR, have ∠M = ∠Q = 90°. If the hypotenuse LN equals PR and side LM equals PQ, are the triangles
 congruent? If so, by what rule?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A chord of a circle has a length of 16 cm. The angle subtended by the chord at a point on the circumference is 45°. What is the distance from the
 center of the circle to the chord?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If A : B = 7 : 9, B : C = 3 : 5 and C : D = 8 : 11, find A : B : C : D.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two circular plates have radii in the ratio 3:5. If the smaller plate has an area of 108 cm², what is the area of the larger plate?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If base perimeter = 48 cm and slant height = 12 cm, what is the lateral surface area of a square pyramid?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In triangle PQR, medians PM and QN intersect at G. If the length of median PM is 15 cm, what is the length of the segment PG?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Neither the teacher nor the students was present in the hall.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Change the following from active to passive: 
 The analysts will be updating the database during the session.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 The artefact was admired not just for its antiquity but also for the ___ with which it was maintained.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said, “I may finish the task today.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This is particularly helpful in collaborative writing, where several authors can revise the same document without confusion.
 2. Version tracking is a method that stores changes made to a document over time, allowing earlier drafts to be restored when required.
 3. The process relies on certain tools and steps that help record, compare, and manage updates. 
 4. With version tracking, a team can preserve a full history of edits, making cooperation and rollback far easier.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: LOONY' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Spot the correctly spelt term related to weather science.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: Bite the dust' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct phrasal verb: 
 Since the topic was extremely sensitive, she decided to _____ it entirely.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 He said that he used to visit his grandparents during holidays.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: SUCCUMB' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 They enjoyed a lot during the picnic.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct one-word substitution for: “A hidden / coded method of writing.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: CLARIFY' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 Not only the chairman but also the members (1)/ has been charged with violating (2)/ the rules mentioned in the official notice (3)/ during the
 proceedings. (4)/' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The historian described the vault above the ancient hall.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The employees were made to attend the briefing by the supervisor.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct one-word substitution for: “An official, general forgiveness declared by the State.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 The organisation requires a detailed feedback (1)/ from each department (2)/ before finalising its restructuring plan (3)/ for the next financial year.
 (4)/' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. A practical step is to expand energy options by shifting from fossil fuels to renewables like solar, wind, and geothermal power.
 2. To lessen the most severe impacts of climate change, the world must sharply cut dependence on high-carbon energy production.
 3. This transition not only lowers greenhouse gas output but also improves air quality and generates fresh job opportunities.
 4. Moreover, policies supporting efficiency in housing and transport can further reduce total energy use.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What number will replace the question mark? 2, 6, 14, 30, ?, 126' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statement: Excessive use of plastic bags harms the environment. 
 Assumptions: I. Plastic bags are non-biodegradable. 
 II. People are aware of environmental damage caused by plastic. Choose the correct option.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Complete the series: 3, 9, 27, ?, 243' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Statement: The company reported its highest profit in a decade. Conclusions: I. The company performed poorly in previous years. II. The company’s
 recent strategies were effective.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If in a certain code, CAT is written as 3-1-20 and DOG as 4-15-7, then how will PIG be written?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'How many meaningful four-letter words can be formed using the letters of the word “CLOUD”, using each letter only once?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘+’ means ‘×’, ‘−’ means ‘+’, ‘×’ means ‘÷’, and ‘÷’ means ‘−’, then find the value of: 
 18 − 6 + 12 × 3 ÷ 2' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the address that is exactly identical to the one given below. Flat 402, Emerald Residency, Lake View Road, Pune, Maharashtra – 411016' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the average of the first 7 odd numbers?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The ratio of two numbers is 7 : 9 and their sum is 256. Find the numbers.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'A is the brother of (B)C is the mother of (B)D is the father of (C)How is D related to A?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 8 + 7 = 56 and 7 + 5 = 35, then 9 + 5 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If “LION” is coded as 12@9@15@14 and “TIGER” as 20@9@7@5@18, how will “BEAR” be coded?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘%’ means ‘+’, ‘+’ means ‘÷’, ‘÷’ means ‘×’, and ‘×’ means ‘−’, then find the value of: 
 20 ÷ (5 % 3) + 4' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'If ‘@’ = ‘×’, ‘#’ = ‘−’, ‘$’ = ‘+’, and ‘&’ = ‘÷’, which equation is correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Find the missing term in the series: HDF, JFH, LHJ, ?, PLN' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘+’ means ‘−’, ‘−’ means ‘×’, ‘×’ means ‘÷’, and ‘÷’ means ‘+’, then find the value of: 
 16 + 8 − 4 × 2' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Pointing to a photograph, a woman says, “He is the only son of my mother.” How is the person in the photograph related to the woman?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Read the given statements carefully and assume them to be true, even if they seem to be at variance with commonly known facts. Based only on
 the given statements, decide which of the conclusions logically follow. 
 Statements: All images are papers. Some papers are files. 
 Conclusions: I. Some images are files. 
 II. Some files are papers.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In a certain code, PEN is written as 16-5-14, and BOOK is written as 2-15-15-11. 
 How is NOTE written in the same code?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'In the sentence “Still waters run deep”, if each letter is coded using reverse alphabetical order (A→Z, B→Y, …), what will be the code for the 3rd
 letter of the 1st word?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Who was the first Indian woman badminton player to win an individual Olympic medal?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Match the classical dance form with its state of origin: 
 1. Sattriya 
 2. Kuchipudi 
 3. Mohiniyattam' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following is a fundamental duty under Article 51A of the Indian Constitution?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which chemical element produces green colour in firework displays?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which river originates from the Amarkantak Plateau?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the standard distance of a Marathon race?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following materials was primarily used for the construction of the ''Buland Darwaza'' at Fatehpur Sikri?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Hornbill Festival is a major cultural event celebrated primarily in the state of ______.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In Hindustani Classical Music, the specific melodic framework is known as:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Who founded the Prarthana Samaj?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In the Union Budget 2024–25, which sector received the highest percentage increase in allocation to promote “Viksit Bharat”?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Under the Pitt’s India Act of 1784, the Board of Control supervised:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In Table Tennis service rules, the minimum height the ball must be thrown is:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The SI unit “Ohm” measures:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Ghoomar dance is traditionally performed by women of which community in Rajasthan?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Match the festival with its significance: 
 1. Baisakhi 
 2. Pongal 
 3. Onam' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Read the below statements marked as Assertion (A) and Reason (R). Mark the correct options: 
 Assertion (A): President is the formal head of executive. 
 Reason (R): Executive actions are taken in his/her name.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Who was the Governor-General of India during the Revolt of 1857?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which Indian city is known as the Silicon Valley of India?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In which year was the National Food Security Act passed?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which global agreement was specifically designed to protect the ozone layer by phasing out the production of numerous substances responsible
 for ozone depletion?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which Constitutional Amendment is known as the “Mini-Constitution”?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Rauf folk dance is associated with which State/UT?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Ascorbic Acid is a water-soluble vitamin deficiency of which leads to scurvy. Identify the correct option.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following crops is correctly matched with its cropping season and sowing condition in India?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Simplify: + ÷ − 
 (9 6 ) (12 5 )' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the value of: (√27 + √3)² - (√12 + √3)²' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two distinct qualities of wheat, one priced at ₹90 per kilogram and the other at ₹135 per kilogram, are mixed in an undisclosed proportion. The
 resultant blend is sold at ₹150 per kilogram, securing a profit margin of 25% on the overall cost price. Determine the ratio in which the two wheat
 varieties were mixed.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'P, Q, and R invested ₹30,000, ₹45,000, and ₹50,000 respectively. P''s investment was for 14 months, Q''s for 10 months, and R''s for 8 months. The
 total profit is ₹70,000. What is Q''s share of the profit?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'There are 7 consecutive integers and 6 consecutive integers. The average of the 7 integers is 3 less than the average of the 6 integers. The sum of
 the 6 integers is 6 more than the sum of the 7 integers. Find the average of the 7 integers.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A camera is sold at an 18% discount on its marked price. This sale leads to a profit of 25% on its cost price. If the profit earned is ₹600, what would
 have been the selling price if the camera was sold at a 30% discount on its marked price?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The average weight of a team of 10 players increases by 2.5 kg when two players weighing 58 kg and 62 kg are replaced by two new players. What
 is the average weight of these two new players?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A laptop is available for ₹25,800 in cash or for ₹4,200 as a down payment and three equal annual instalments. If the seller charges interest at 12%
 per annum compounded annually, calculate the amount of each instalment.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A clothing retailer sells a shirt for ₹Q and earns a profit of 25%. For a clearance sale, he marks the same shirt at ₹1.6Q. At the sale, he provides a
 discount of 15%. What will be the percentage profit during the clearance sale?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A cylinder is melted and recast into 10 identical cones, each with radius 4 cm and height 6 cm. What was the radius of the original cylinder if its
 height was 8 cm?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Eighty percent of a number is 20 more than three-fifths of that number. Find the number.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A person invested certain amounts in three different schemes A, B, and C at simple interest rates of 8% p.a., 10% p.a., and 13% p.a. respectively. If
 the total interest in one year was ₹3,360 and the amount invested in Scheme C was 300% of the amount in Scheme A and 400% of the amount in
 Scheme B, what was the amount invested in Scheme A?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which line has slope -2 and passes through (3,5)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A monument stands 60 meters tall. From its peak, the angles of depression to the top and bottom of a nearby statue are measured at 30° and 60°,
 respectively. Determine the approximate height of the statue and the horizontal distance separating the monument from the statue.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The area of a regular octagon is made of how many congruent triangles?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A tent designed as a rectangular prism features a rectangular base with an area of 28 m² and a height of 5 m. What is the volume of this tent?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Simplify: √80 + √45 - √5.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A circular pond with a radius of 9 m is surrounded by a walking path that is 4.5 m wide. Determine the ratio of the area of the walking path to the
 area of the pond.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'P, Q, and R can complete a certain work in 24, 36, and 72 days, respectively. How many days will it take for P to finish the work if he receives help
 from Q and R every fourth day?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The ratio of the speeds of a train and a truck is 5 : 6. If the truck covers a distance of 450 km in 5 hours, what is the speed of the train in km/h?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Four non-overlapping, non-touching circles are drawn in a plane. What is the maximum number of distinct common tangents that can be drawn
 to them in total?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Evaluate: (0.06³ + 0.02³) + (0.3³ + 0.1³)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If m : n = 8 : 3, find (7m + 4n) : (7m - 4n).' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A chord in a circle with radius 12 cm subtends an angle of 120° at the center. What is the area of the minor segment?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In a circle, chord PQ and chord RS intersect at T such that PT : TQ = 3 : 4 and RT : TS = 6 : 5. If PQ = p and RS = q, which of the following is true?
 p2 147' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct phrasal verb: 
 The investigator was unable to _____ the truth from the conflicting reports.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Change the following from active to passive: 
 Someone must have altered the access codes.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 A detailed plan has been prepared by the committee to address the issue.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Choose the correct one-word substitute for: “Something that cannot be read or understood because the writing is unclear.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: LOQUACIOUS' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 The discrepancy between predicted and observed results (1)/ raised questions not only about the methodology (2)/ but also about the premises
 that (3)/ underlied the entire proposal. (4)/' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: Pungent' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 He explained the concept so ___ that even complex arguments appeared easy to grasp.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: 
 Sell ice to an Eskimo' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The restorer traced a cartouche framing the monarch’s inscription.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option for the Direct Speech conversion of the sentence below. 
 He remarked that, if market liquidity had disappeared completely, the exchange would have halted trading.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct one-word substitute for: “A vast, profound depth that appears endless.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Which is the correct spelling of a word meaning “independence in decision-making”?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: 
 Follow the rules to the letter' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 She said, “I am watching a movie.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a meaningful passage: 
 1. Wind energy is considered a highly useful renewable resource. 
 2. It produces electricity without releasing large amounts of pollution. 
 3. Turbines convert wind force into electrical power. 
 4. However, inconsistent wind patterns remain a major limitation.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correctly spelled term for the body’s 24-hour biological rhythm.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He explained for me the procedure.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: Unremitting' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Each of the employees have submitted the form.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'A shopkeeper buys 5 pens at ₹12 each and 3 pencils at ₹8 each. What is the total cost?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Rani said, “The man in the photo is my mother’s brother.” How is the man related to Rani?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If # = +, @ = ×, % = -, then find the value of: (6 @ 3) % 4 # 5?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What will come at the place of question mark (?) 
 1, 2, 6, 21, 88, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Identify the assumptions that must hold true. 
 Statement: 
 Online education has expanded access to learning worldwide. 
 Assumptions: 
 I. Internet access is widely available. 
 II. Learners are willing to adapt to digital platforms.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Select the letter-cluster that can replace (?) 
 HLPT, HOUA, HRZH, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which term is wrong in the series? 
 3, 6, 13, 18, 27, 38' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 6 # 3 = 18 and 8 # 4 = 32, then 10 # 5 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'How many meaningful four-letter English words can be formed using the first, second, third and fourth letters of the word “PLANT”, using each
 letter once?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘×’ means ‘-’, ‘-’ means ‘+’, ‘+’ means ‘÷’ and ‘÷’ means ‘×’, which of the following is correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In the following question, a pair of letters is given with its product of alphabetical positions. Identify the correct product. CD : 12 :: EF : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If “APPLE” is coded as “CRRNG”, how is “GRAPE” written?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘+’ means ‘×’, ‘-’ means ‘÷’, ‘×’ means ‘+’ and ‘÷’ means ‘-’, find the value of: 16 + 4 - 2 × 3' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘+’ means ‘÷’, ‘-’ means ‘×’, ‘×’ means ‘+’ and ‘÷’ means ‘-’, then find the value of: 8 + 4 - 2 × 3 ÷ 1?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If FLOWER is written as GMPXFS, how is GARDEN written in the same code?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Select the letter-cluster that can replace (?) 
 GEA, LIH, QMO, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Read the statement and identify the conclusion. 
 Statement: 
 The company doubled its profits this year. 
 Conclusions: 
 I. The company performed better than last year. 
 II. Profits were lower in previous years.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'A is the brother of B. C is the father of' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘#’ means addition, ‘@’ means subtraction, ‘$’ means multiplication and ‘%’ means division, then find the value of: 5 # 3 $ 2 @ 4 % 2?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If a geometric progression starts at 4 and the common ratio is 2, what is the 4th term?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statements: 
 1. No cats are dogs. 
 2. Some dogs are animals. 
 Conclusions: 
 I. Some animals are not cats. 
 II. No dog is a cat.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Arrange the following Mughal rulers chronologically from earliest to latest: 1. Jahangir 2. Babur 3. Shah Jahan 4. Humayun' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which Constitutional Amendment introduced the Goods and Services Tax (GST)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In cricket, what does the term ‘maiden over’ mean?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'How is urban India aiming to reduce vehicular pollution?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Assertion (A): GDP does not fully reflect income distribution. Reason (R): GDP measures total output, not equality.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following best represents the key feature of the Hornbill Festival of Nagaland?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Assertion (A): The Green Revolution increased wheat production. 
 Reason (R): High-yield variety seeds and irrigation were introduced.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Navigation satellites under India’s NavIC system are primarily placed in:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Why does food cook faster in a pressure cooker?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Why are modern tennis rackets commonly made with graphite composites?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In ancient Indian administration, the term ‘Nagaraka’ referred to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'India’s population is approximately what percentage of the world’s population?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Statement 1: CoWIN portal was used for vaccination management. 
 Statement 2: Aarogya Setu provided health risk alerts.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Assertion (A): A relay team was disqualified despite finishing first. 
 Reason (R): One runner crossed into another lane during baton exchange.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Statements about Bihu dance: 
 1. It is associated with Assam. 
 2. It celebrates the harvest season.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Who received the Padma Shri for promoting traditional Puppetry art in Rajasthan?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The President of India promulgates ordinances under:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Match the feature with boundary: 1. Rift valley 2. Island arc 3. Strike-slip fault' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Consider the statements: 1. Finance Commission is constituted every five years. 2. It is mentioned under Article 280.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following is a classical percussion instrument strongly associated with Andhra Pradesh?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'How many storeys are there in the main vimana (tower) of the Brihadeeswara Temple at Thanjavur?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Who is the author of the novel ‘The Guide’?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'What is the main objective of the International Solar Alliance?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which biomolecule forms the basic structure of enzymes?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which district–state pair is correctly matched for bauxite reserves?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The average height of 15 students is 160 cm. If two students leave, the new average becomes 159 cm. What is the average height of the two
 students who left?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If P : Q = 5 : 3, Q : R = 4 : 7, and R : S = 2 : 3, find the ratio P : S.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = '5 7 
 Simplify: 2.5+ − ×2.4 
 ( 8 ) (4 )' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Table: Quarterly Revenue. 
 Item Q1Q2Q3Q4 
 Product A45555060 
 Product B70726875 
 What is the average quarterly revenue of Product B?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Simplify: ÷ × ÷ 
 (4 7 ) (3 9 )' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A circular disc of radius 6 cm is inscribed in a square. What is the approximate area of the remaining portion of the square?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A manufacturer offers a product to a retailer at a 25% discount on the marked price. An additional shipping charge of 8% is applied. The retailer
 sells for Rs. 2400 more, earning a 35% profit. What was the original marked price?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'How many smaller hemispheres with radius 4 cm can be formed by melting a hemisphere with radius 16 cm?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A cone and a hemisphere have the same radius. Their combined height is 24 cm. If both have equal volumes, find the radius.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A trader buys 8 items for the price of 5 items. If he sells each item at a 5% discount on its marked price, what is his profit percentage?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A tank contains 120 liters of pure juice. 15 liters are drawn and replaced by water twice. What is the ratio of juice to water in the final mixture?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In how many years will Rs. 80,000 become Rs. 1,06,480 at 10% compound interest per annum?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The ratio of profit to the cost price of an item is 3 : 8. What is the ratio of selling price to profit?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two circles have radii 14 cm and 6 cm. If the length of a direct common tangent is 24 cm, what is the distance between their centers?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A cone has a base area of 78.5 cm² and height 12 cm. What is its volume? (Use π ≈ 3.14)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In triangle PQR, medians PX, QY, and RZ intersect at the centroid O. What is the ratio of the area of triangle PQO to the area of triangle PQR?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A solid metal sphere of radius 15 cm is melted and recast into 27 identical smaller spheres. What is the ratio of the surface area of the original
 sphere to the total surface area of all 27 smaller spheres?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In ∆MNO, line segment LK is parallel to NO. If the ratio of area of ∆MLK to trapezoid LKNO is 9 : 40, what is the ratio of ML to LN?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A right triangle has sides 5, 12, and 13. A smaller similar triangle is inscribed with a perimeter of 10. What is its area?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = '3 1 
 Simplify: 2.5+ ÷ 3.5− +0.75 
 (( 5) ( 4 ))' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A container holds three liquids X, Y, and Z in the ratio 3 : 4 : 5. If 8 liters of X, 10 liters of Y, and a certain amount of Z are added, the new ratio
 becomes 7 : 9 : 12 . Find the quantity (in liters) of Z added.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Priya started a business with Rs. 75,000. Ravi joined 6 months later with Rs. 50,000. At what ratio will they share the profit after two years?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The distance between two circle centers is d. The lengths of direct and transverse common tangents are L and M respectively. If L² + M² = 320 and
 sum of squares of radii is 160, what is d?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two parallel chords measuring 20 cm and 14 cm exist on the same side of center. The distance between them is 3 cm. What is the radius?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the area of a segment formed by a chord in a circle of radius 10 cm, when the angle subtended at center is 120°?
 100π' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 She do not understand this concept properly.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct one-word substitution for: ‘The practice of spying to obtain secret information.’' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: CALLOUS' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: Hold at arm’s length' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Choose the correct one-word substitute for: ‘Fear of closed spaces.’' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Spot the correct spelling of adjective ‘relating to the nervous system’.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 He slipped a compact umbrella into his backpack.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This helps teams track changes and collaborate without overwriting each other’s work. 
 2. Version control systems are tools that manage code modifications over time. 
 3. A widely used example is Git, which stores snapshots of a project in repositories. 
 4. As a result, software development becomes more organized and reliable.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The coach said that they had played well and would win the match.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 Hardly had the meeting begun ____ the power went out.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 Meera said, "I can finish the task today."' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 The manager insisted (1)/ that every employee must submits the form (2)/ before the deadline (3)/ without any exceptions. (4)/' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 Were she to have submitted the files on time, (1)/ the delay could have been (2)/ avoided much sooner than it actually was, (3)/ preventing
 unnecessary confusion. (4)/' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. These solutions reduce waste by keeping materials in use for as long as possible. 
 2. As resources become scarce, industries are increasingly shifting toward a circular economy model.
 3. This approach emphasizes reuse, repair, and recycling instead of disposal. 
 4. Therefore, circular strategies are viewed as essential for sustainable growth.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: Utopian' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Change the following from active to passive: 
 Did the committee sanction the revised environmental policy?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 The consultant delivered a report, __ conclusions were supported by multiple audits, to the committee.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The suspect was thought to have been staying in a remote lodge before being arrested.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Ravi is junior than his brother in the office.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A says: “She is the daughter of my father’s only son.” How is the girl related to A?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If LIGHT is coded as KJFIS, then HEAVY is coded as?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 7x + 5 = 61, then x = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statement: 
 “The government should regulate plastic usage strictly.” 
 Assumptions: 
 I. Plastic causes environmental damage. 
 II. Regulations can reduce plastic usage.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Choose the option similar to the following numbers: 
 21, 34, 55, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'How many letters will remain unchanged if the word MOBILE is arranged alphabetically?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If + is ×, × is -, - is ÷ and ÷ is +, then 6 + 4 × 24 - 8 ÷ 4 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In a row of students, R is 10th from left and S is 12th from right. If they interchange positions, R becomes 14th from left. Total students?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Select the incorrect term from the given options.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'P is brother of Q. Q is mother of R. How is P related to R?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Complete the series: 
 2, 5, 10, 17, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If PEARL is coded as RGCUN, how is STONE coded?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘$’ means +, ‘@’ means ×, then 8 @ 3 $ 4 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Complete the series: 
 3, 6, 13, 28, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If the sum of 48 and 32 is multiplied by 6, the result is:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Apply the same pattern used in the following group and find the correct option. 
 WRITE → UQGSC 
 BREAK → ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'How many meaningful English words can be formed using letters of PLANT, each letter used once?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Select the option that will replace the question mark. 
 ABDF, CEGH, EHJJ, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If CAT = DBU, then DOG = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 6 @ 4 = 40, 5 @ 3 = 24, then 8 @ 5 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Choose the option exactly similar to: 
 Flat No. 45, Block C, Sector 18, Noida, UP – 201301' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'How many diagonals does a pentagon have?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 14 + 6 = 84 and 10 + 8 = 80, then 12 + 8 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Arrange the steps in the passage of an Ordinary Bill in Parliament:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The ‘Mission Karmayogi’ programme is implemented by which department?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Under the Bharatiya Nyaya Sanhita, digital evidence is treated as:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'According to recent energy transition strategies, which measure improves grid stability?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Assertion (A): India is developing small satellite launch vehicles (SSLVs). 
 Reason (R): SSLVs are designed to provide cost-effective and rapid launch capabilities.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which of the following are features of glacial landforms?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In the Wangala festival, the term ‘Rongchugala’ symbolizes:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Consider the following statements about the book ‘Playing It My Way’:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Consider the following statements: 
 1. The Finance Commission is a constitutional body. 
 2. Its recommendations are legally binding on the government.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Who among the following was awarded Padma Shri for contribution to traditional Pattachitra art?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The folk dance ‘Chhau’ is associated with which region?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'A raga that uses five notes is classified under which jaati?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following pairs is correctly matched with Mauryan pillar locations?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Ox-bow lakes are most commonly formed in:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which river basin is associated with major iron ore deposits in India?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following statements about the 2022 SAFF Championship final is correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following statements about India’s cement industry is correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The main objective of the ‘National Green Hydrogen Mission’ is to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Who scored the highest number of goals for India in the 1952 Helsinki Olympic hockey final?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following statements about football rules is correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'When did India successfully conduct the first Gaganyaan TV-D1 test flight?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which initiative was launched by India under G20 to promote startup ecosystems among member nations?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Consider the following statements regarding renewable energy certificates (RECs): 
 1. They are issued for electricity generated from renewable sources. 
 2. They help utilities meet renewable purchase obligations.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A new All-India Service can be created by Parliament through a resolution passed in the:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In tribal traditions of Odisha, the ‘Chaitra Parva’ festival primarily symbolizes:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A retailer sells an item for ₹Z with a loss of 12%. He then marks it at 0.9Z and gives a 10% discount. What is the overall loss percentage?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A vendor mixes two types of tea - one costing ₹150 per kg and another costing ₹200 per kg, in the ratio 2 : 3. If he sells the mixture at ₹180 per kg,
 find his gain or loss percent.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A merchant incurred a loss of ₹200 on an item. If the loss percentage was 8%, what was the cost price?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two concentric circles have circumferences in ratio 4:7. If smaller circle has area 80 m², what is the approximate area of the larger circle?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The average monthly salary of 30 workers is ₹35,000. The average salary of 10 junior staff is ₹25,000. What is the average salary for the remaining
 workers?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A sum of ₹1,25,000 is invested at 12% compound interest per annum. After how many years will it grow to ₹1,75,616?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A student''s average score in 12 exams is 72. If his highest score is excluded, the average becomes 70. What is his highest score?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'P and Q start a business. P invests 3 times the capital of Q. After 7 months, P withdraws one-third of his capital, and Q doubles his capital. If the
 total duration of the business is 12 months and the total profit is ₹60,000, find Q''s share.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'M and N share a rented property. M uses 16 machines for 6 months, while N uses 24 equipment for 5 months and 36 tools for 4 months. If 3
 machines are equivalent to 6 equipment, and 2 equipment equal 3 tools. What portion of rent does M pay?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'X, Y, and Z invested ₹50,000, ₹75,000, and ₹1,25,000 respectively in a business. If the total profit is ₹50,000, what is Y''s share?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A bookstore ordered 10 boxes of hardcover books and some boxes of paperback books. Hardcovers cost twice as much per box as paperbacks. Due
 to an order error, the quantities were swapped, increasing the bill by 20%. What is the ratio of hardcover to paperback boxes originally?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Table: Test Scores (out of 100) 
 Student Test 1Test 2Test 3 
 Student X 82 78 85 
 Student Y 88 86 90 
 Which student had a higher average score?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A pipe is divided in the ratio 3/7 : 2/5 : 3/4. Total length = 8 m. Find the largest piece.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If P is 30% more than Q, and R is 25% more than P, then what is Q : R?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'An item is marked at ₹850. A dealer allows 20% discount and still makes 12% profit. What is the cost price(Approximate)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A pump fills 0.625 liters of water every second. How much does it fill in 6 seconds?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A container holds 4,000 milliliters of liquid. If its full capacity is 0.008 kiloliters, what percentage is empty?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A manufacturer sells goods to a wholesaler at a 20% discount on marked price plus a 5% surcharge. The wholesaler then sells the goods at ₹3,150
 more than his cost price, making a profit of 25%. What was the marked price?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Three types of grain costing ₹50/kg, ₹70/kg, and unknown price are mixed in ratio 2:3:2. If sold at ₹64/kg with 20% profit, what is the price of the
 third variety?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Three concentric circles have diameters in arithmetic progression. Smallest circumference is 8π cm, largest is 18π cm. What is the middle
 circumference?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A sphere and a cone have the same volume and base radius. Find the ratio of height of cone to its radius.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A person invests ₹24,000 in two schemes - Scheme A at 18% and Scheme B at 12%, both simple interest. After 1 year, total interest is ₹3,840. How
 much in Scheme A?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A hexagonal prism has a regular hexagon base with side 8 cm and height 12 cm. What is its volume?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A solid cylinder (radius 6 cm) has five cylindrical holes (radius 1.5 cm each) drilled throughout its length. Approximately what percent of volume is
 removed?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A sector has central angle 144° and radius 7 cm. Another sector with the same radius has a central angle 4π/5 radians. What is the ratio of their
 areas?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 They reverted back to their original plan after the discussion.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: DISCORD' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: RUSE' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: DETRIMENTAL' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 The man was charged for fraud.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The report will have been submitted by the analyst before the deadline.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 Each of the reports ____________ been verified before submission.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 She said, “ Where have you been living for the past few months?”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The manager said that the employees were adapting to the new system quickly.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 That none of the applicants considered the policy fair (1)/ is hardly shocking given (2)/ that neither the supervisor nor the HR officer (3)/ were
 informed in advance. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Choose the correct one-word substitute for: “A professional who makes detailed maps showing terrain/features”.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: Get cold feet' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Change the following from active to passive: 
 Will the committee review the amended policy immediately?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Spot the correct spelling of microorganism-based pollution cleanup.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. It begins with identifying a clear question and collecting relevant information through observation or study.
 2. Scientific inquiry plays a crucial role in developing reliable knowledge and improving human life.
 3. The results are then analysed and presented so others can examine, replicate, and evaluate them. 
 4. This approach may be exploratory to understand ideas, or experimental to test a specific hypothesis.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. The most common model is a peer-to-peer setup, where control is shared rather than held by one authority.
 2. A decentralized ledger system records transactions across multiple nodes instead of storing them in a single place.
 3. This shared structure increases trust because updates are accepted only after agreement across the network.
 4. It works by distributing identical copies of the record to many computers connected through the internet.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 The panel opted ___________ extending the deadline due to strict compliance rules.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 Neither the captain nor the players _______________ ready to begin without the referee.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the sentence with the correct homonym of the highlighted word: 
 The guards stood in pike formation along the causeway.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 Neither the analysis of revenue nor the forecast of expenditure patterns (1)/ seem to reflect the supply bottlenecks (2)/ that medium-sized
 manufacturers experience (3)/ during sudden market contractions. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If + = ×, - = ÷, × = +, ÷ = -, then find: 
 24 + 6 - 2 × 4 ÷ 2 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 CFG, EHI, GJK, ILM, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which of the following is/are identical to the address given? 
 1. Rohit Kumar, Flat 12A, Sunrise Apartments, Andheri East, Mumbai - 400069 
 2. Rohit Kumar, Flat 12A, Sunrise Apartments, Andheri East, Mumbai - 400069 
 3. Rohit Kumar, Flat 12-A, Sunrise Apartments, Andheri East, Mumbai - 400069 
 4. Rohit Kumar, Flat 12A, Sunrise Apartment, Andheri East, Mumbai - 400069' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘+’ means ‘×’, ‘-’ means ‘÷’, ‘×’ means ‘+’ and ‘÷’ means ‘-’. Find the value of: 10 ÷ 4 + 6 × 32 - 8 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The following equation is correct. Which two signs should be interchanged to correct it? 
 24 - 6 ÷ 3 × 2 + 4 = 24' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'ROADMAP is to ORADPAM as JOURNEY is to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 3 # 2 = 13, 4 # 3 = 25, then 5 # 4 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statements: 
 A > B = C, D ≤ E < B, F > A 
 Conclusions: 
 I. F > C 
 II. D < A' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the letters to form the name of a fruit:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statement: 
 The price of petrol has increased. 
 Conclusions: 
 I. Transportation costs may rise. 
 II. People will stop using vehicles.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statement: 
 Online education provides flexibility but requires reliable internet access. 
 Assumptions: 
 I. Students have access to the internet. 
 II. Flexibility improves learning outcomes. 
 III. Internet connectivity is essential for online education.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Pointing to a girl, a woman said, “She is the daughter of my brother’s wife.” How is the girl related to the woman?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Identify the relation between Statement I and Statement II. 
 Statement I: 
 The company’s sales increased this year. 
 Statement II: 
 The company expanded its distribution network.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What will come at the place of question mark? 7, 13, 25, 49, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 20% of a number is 40, what is the number?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Choose the address that is the same as the one given below. 
 No. 21, Green Park Residency, Bhopal, Madhya Pradesh - 462001' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 7 * 2 = 98 and 9 * 3 = 243, then 5 * 4 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What comes next? 2, 4, 12, 48, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statement: 
 Crime rates decreased after better street lighting. 
 Conclusions: 
 I. Visibility reduces crime. 
 II. Criminals prefer darkness.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If CAT is coded as BZS, how is DOG coded?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'What comes next? 
 BDF, EGI, HJL, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Find the odd one out: 
 Mahatma Gandhi, Subhash Chandra Bose, Jawaharlal Nehru, Bhagat Singh, Rani Lakshmibai' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which dynasty is credited with early fortifications around the Delhi region before the Sultanate period?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'In Hindustani music, the term describing the permitted notes and their sequence in a raga is:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Green Revolution in India mainly focused on:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Consider the following statements about the Hubble Space Telescope (HST): 
 1. It operates mainly in the visible, ultraviolet, and near-infrared wavelengths. 
 2. It is placed in a geostationary orbit above the Earth. 
 3. It has contributed to measuring the rate of expansion of the Universe. 
 Which of the above statements is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Statement 1: Inflation reduces purchasing power. 
 Statement 2: Inflation always benefits savers.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Read the following statements about photosynthesis: 
 1.Chlorophyll absorbs light energy. 
 2.It occurs only at night. 
 3.Oxygen is released as a by-product. 
 Which are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Assertion (A): GST created a unified tax system. 
 Reason (R): It replaced multiple indirect taxes.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Liberalisation refers to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following pairs is correctly matched?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Human Development Index mainly considers:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Match the dance with state: 
 1. Bhangra' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Consider the following statements about the Fifth Schedule of the Indian Constitution: 
 1. It deals with the administration and control of Scheduled Areas and Scheduled Tribes. 
 2. The Governor of a state with Scheduled Areas can issue regulations to restrict land transfer from tribals to non-tribals.
 Which of the above statements is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Perini Shivatandavam, a vigorous dance tradition associated with warrior rituals and later revived in the 20th century by Nataraja Ramakrishna, is
 primarily linked to which Indian state?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Read the following statements carefully: 
 Statement 1: The dockyard at Lothal indicates maritime trade activity. 
 Statement 2: Harappans used standardized weights for commerce. 
 Which of the following is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'The annual cultural festival that showcases the traditions of multiple Naga tribes is organized to coincide with the Statehood Day of Nagaland.This
 festival is scheduled every year beginning on which date?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which Article deals with the President’s ordinance-making power?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Which of the following initiatives focuses on enhancing climate resilience in drought-prone regions through integrated watershed management
 and community participation?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which Mughal structure is known for its extensive use of red sandstone combined with white marble decoration?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following statements about the Asian Games is/are correct? 
 1. They are regulated by the Olympic Council of Asia. 
 2. They are held every four years.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'India’s first individual Olympic gold medal in athletics was won in:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In athletics, the term “foul line” is commonly associated with:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'The National Games 2022 in India were hosted by:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Who authored the book “Ignited Minds”?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Minimum age to become a member of Rajya Sabha is:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'India and Bhutan mainly coordinate on hydropower development and management of shared river systems through which bilateral arrangement?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The area of a triangle is 25 cm². If a similar triangle has sides three times the corresponding sides of the first triangle, find its area.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'From an external point P, two tangents PA and PB are drawn to a circle. If the length of PA is 15 cm, find the length of PB.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If sinA + cosA = 7/5, find sin2A.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If A : B = 4 : 5, B : C = 6 : 7, and C : D = 10 : 11, find the compound ratio A : B : C : D.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = '27³ + 18³ − 45³ + 108 is equal to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A line L is the perpendicular bisector of the line segment joining points P(4, 6) and Q(10, 2). What is the y-intercept of line L?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If the radius of a cone is doubled and its height is reduced to half, how does the volume change?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If cotA = 3, find the value of (tanA + cotA).' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the minimum number of cuts required to divide a cube into 27 equal smaller cubes?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A triangle can have:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If a = 0.01, b = 0.02, c = −0.03 and a + b + c = 0, find (a³ + b³ + c³) ÷ (3abc).' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A circle is inscribed in a right-angled triangle whose perpendicular sides are 9 cm and 12 cm. Find the radius of the inscribed circle.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Simplify: 
 17+12 2' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If cosθ = 5/13 and θ lies in the first quadrant, find the vCaloupey orifg shitn ©θ. 2026 Adda247' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A sector of a circle subtends an angle of 90° at the centre and has radius 6 cm. Another sector of the same circle subtends an angle of π/2 radians.
 Find the ratio of the areas of the two sectors.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Find the value of 
 x = 15+ 15+ 15+⋯' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A shopkeeper buys 9 pens for the marked price of 8 pens. He sells each pen after allowing a discount of 5% on the marked price. Find his profit
 percentage.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If x + y = 7 and xy = 10, find: (x³ + y³)² - 9x²y²(x + y)²' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Find the slope of the line 4x − 5y = 10.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = '₹800 is lent at a certain rate of simple interest. After 4 months, another ₹1200 is lent at a rate which is twice the original rate. If the total simple
 interest after 1 year is ₹96, find the original rate.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A tower casts a shadow of 15 meters on the ground. If the height of the tower is 15√3 meters, find the angle of elevation of the sun.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The volume of a hemisphere is numerically equal to three times its curved surface area. Find the radius of the hemisphere.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A sum of ₹12000 is divided into two parts and lent at 6% and 11% simple interest respectively. If the total annual interest earned is ₹960, find the
 amount lent at 11%.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Pipe A can fill a tank in 18 minutes and Pipe B can fill it in 36 minutes. Both are opened together. After 6 minutes, the rate of Pipe A becomes half
 and Pipe B’s rate becomes double. How many more minutes are required to fill the tank?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A hollow iron sphere with an outer radius of 14 cm is melted and recast into 64 identical solid spheres, each of radius 3.5 cm. Find the inner radius
 (nearest to the integer) of the original sphere.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said to me, “You ought to study harder.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: EXIGUOUS' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the word that is spelled correctly and means the quality of being harshly sarcastic.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The envoy said that only after the truce would talks commence.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word. Abrogate' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct one-word substitute for: “Extremely ancient; belonging to a very remote period.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: LUMINOUS' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: 
 To chew over an idea' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Choose the correct one-word substitute for: “A person who advocates reform or improvement.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences in correct order to make a logical passage. 
 1. The plan is approved after consent from all partners. 
 2. First, a preliminary outline is drafted. 
 3. Then modifications are made after consultations. 
 4. Finally, implementation starts according to schedule.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. A core concept in this paradigm is the “class,” which serves as a template for creating objects. 
 2. Object-Oriented Programming (OOP) is a paradigm built around “objects,” which contain data as well as methods.
 3. This enables a developer to define the structure and behavior of programs in an object-based manner.
 4. A key benefit is that it mirrors real-world entities, making large systems easier to maintain and debug.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 Seldom had the tribunal entertained an appeal (1)/ so lacking in substance, nor so plainly designed (2)/ to invite publicity rather than justice. (3)/
 No error (4)/' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Change the following from active to passive: 
 They were broadcasting the match at 8 pm.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct option: 
 The sociologist’s conclusions were so contentious that they were initially ____.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 The revised guideline states (1)/ that every employee must comply with (2)/ the conduct policy (3)/ regardless of their designation. (4)/' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 A decision has been made to get the manuscript reviewed by an external committee.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 She is confident to clear the interview.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct spelling of a word meaning "light, witty talk or banter."' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 The researcher said, “We have been observing this phenomenon for months.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The bishop denounced the act as simony, citing church law.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 7 # 4 = 15 and 9 # 6 = 21, then 8 # 5 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What comes next? 
 5, 11, 23, 47, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Ravi is brother of Aman. Aman is brother of Sita. How is Ravi related to Sita?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Seema says, “He is the son of the only daughter of my father.” How is the man related to Seema?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Find the odd one out:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A two-digit number is 4 times the sum of its digits. If the digits are interchanged, the new number is 18 more than the original. Find the number.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Select the letter-cluster that will replace the question mark: 
 JKL, MNO, PQR, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘+’ means ‘×’, ‘×’ means ‘-’, ‘-’ means ‘÷’ and ‘÷’ means ‘+’, then: 16 + 4 × 18 - 2 ÷ 2 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Symbols meaning: P + Q → P is father of Q and P - Q → P is sister of Q 
 Statements: A + B - C. How A related to C?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'If the letters of the word NOTEBOOK are arranged alphabetically, how many letters are between the 2nd from left and 2nd from right in the new
 arrangement?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Select the letter-cluster that will replace the question mark: 
 ABB, BCC, CDD, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statement: 
 Online education is growing rapidly across the country. 
 Assumptions: 
 I. Internet access is increasing. 
 II. Traditional education will disappear completely.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'After interchanging ‘+’ and ‘×’, which equation is true?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If ‘ABCDE’ is coded as ‘EDCBA’ and ‘LMNOP’ is coded as ‘PONML’, then ‘QRSTU’ will be coded as:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'CLOCK : ENQEM :: TABLE : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A mixture contains milk and water in the ratio 3:2. If 20 litres of milk is added, what is the new ratio?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'In a code language: “The food tastes good” → ta na ka pa, “This movie was good” → la ta sa ra. What is the code for “good”?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Identify the group that does NOT follow the same pattern:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'If the letters of the word MARKET are arranged alphabetically, how many letters remain in the same position?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A box has 4 red, 5 blue and 6 green balls. What is the probability of drawing a non-blue ball? 
 4' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Identify the similar address: Mr. Rohit, A-12 Green Park, Delhi, 110016' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘+’ means ‘-’, ‘-’ means ‘×’, ‘×’ means ‘÷’ and ‘÷’ means ‘+’, then which equation is correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following statements about the Badami Caves is correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'The National Air Quality Index (AQI) uses how many pollutants to calculate the index?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which classical dance form is associated with the ‘Sattra’ monasteries of Assam?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The terms ‘Bull’ and ‘Bear’ are associated with:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The book “The Idea of India” is authored by:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'In Hindustani Classical music, the Thaat system was classified into 10 basic scales by:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the Sex Ratio of India as per the NFHS-5 (2019–21) report?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which Indian state launched the ‘Mukhyamantri Nijut Moina’ scheme in 2024 to promote girl education?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Who was appointed as the Chief of the Army Staff of India in June 2024?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = '‘Kyoto Protocol’ is related to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following terms in Athletics is correctly matched?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The speed required by a satellite to remain in a circular orbit around Earth is known as:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Assertion (A): The Kailashnath Temple at Ellora is a monolithic structure. 
 Reason (R): It was carved out of a single rock from top to bottom.**' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = '‘SAMPADA’ scheme is related to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Assertion (A): The PM-eBus Sewa aims to deploy 10,000 electric buses in cities. 
 Reason (R): It is designed to reduce carbon emissions and promote green mobility in public transport.**' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = '‘Mission Mausam’, approved by the Cabinet in 2024, focuses on:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Operation Flood is associated with:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The ‘Blue Carbon’ refers to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The Gini Coefficient is a measure of:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which instrument is used to measure atmospheric pressCuorpey?right © 2026 Adda247' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In the context of the Indian economy, ‘Liquidity Trap’ refers to a situation where:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'According to the World Press Freedom Index 2024, what is India''s rank?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Who won the gold medal in the Women’s 10m Air Pistol event at the ISSF World Cup 2024?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The ‘Pravasi Bharatiya Divas’ is celebrated on:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following is NOT a Fundamental Duty as per the 42nd Amendment?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If A : B = 3 : 4, B : C = 5 : 6, and C : D = 7 : 8, then find B : D.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the result of 3 ÷0.8 ? 
 5' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What should be subtracted from 8, 10, 11, 14 so that the remaining numbers may be proportional?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 50% of a number is 1.2 more than 35% of it, what is the number?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Rajesh started a business with ₹1,00,000. After 4 months, Suresh joined with ₹1,20,000. After another 4 months, Rajesh withdrew ₹40,000. What is
 the ratio of their profits at the end of the year?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two individuals, P and Q, rent a field together. P has 20 oxen grazed for 5 months. Q grazes 30 buffalo for 5 months and 40 sheep for 3 months.
 Relationships: 2 oxen = 5 buffalo, 3 buffalo = 6 sheep. What fraction of rent should P pay?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'P, Q, and R started a business with capitals in ratio 1:2:4. After 4 months, R withdrew 50% of his capital. After another 2 months, Q withdrew 25% of
 his capital. The business continued for 12 months total. Total profit is ₹2,40,000. Find profit ratio P : Q : R.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The average age of 30 students in a class is 15 years. When a new student is admitted, the average increases by 0.5 years. What is the age of the
 new student?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The monthly average salary for 6 employees plus one manager is ₹18,000. If the manager earns ₹30,000, what is the average salary of the 6
 employees?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A factory has 100 workers, of whom 40% are women. The average monthly salary of women is ₹50,000, while men earn ₹60,000. What is the overall
 average monthly salary (in ₹000s) of the workforce?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'An item is marked at ₹4,000. A discount offer changes from 12% to 18%. How much extra discount does a customer get?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Arun ordered 8 kg of type-A sugar and some additional kilograms of type-B sugar. Type-A costs twice as much per kg as type-B. When delivered,
 quantities were swapped, increasing the bill by 35%. Find the ratio of original type-A to type-B quantity.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A certain amount grows to ₹8000 in 2 years and ₹8800 in 3 years. Determine the simple interest rate per annum.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A shopkeeper sells 8 items for ₹240, but incurs a loss equal to the cost price of 2 items. What is the loss percent?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A vendor buys three types of apples. First at 6 for ₹15, second at 4 for ₹12, third at 3 for ₹9. Mixed in ratio 3:2:1 respectively. Sold at 5 for ₹14. Profit
 or loss percent approximately?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A shopkeeper marks an item 25% above cost price. He gives 12% discount and makes ₹240 profit. What is the cost price?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A trader marked an article 30% above cost price. He gave two consecutive discounts of 15% and 10%. Loss was ₹220. What is the marked price?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A container has liquids X, Y, Z in ratio 4 : 6 : 5. 20 liters removed, then 10L of X and 15L of Y added. New Y is 25L more than new X. What was initial
 total quantity?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Karan borrowed money at SI: 6% for first 4 years, 8% for next 3 years, 10% beyond 7 years. Total interest after 9 years is ₹4,760. How much did he
 borrow?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A cone has base area equal to its lateral surface area. If radius = r, find slant height l.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A square field of side 35 m has a circular pond. If pond area is 770 m², what is remaining area?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If height of right prism increased by 60% with same base area, what is volume percentage increase?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A wall clock (radius 18 cm) has a chord forming equilateral triangle with two radii at center. Smaller segment painted. What percentage of total
 area(approximate)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A cylinder (r = 5cm, h = 12cm) is bored by a hole (r = 3cm, full height). Percentage of original volume removed?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A sector of circle (r = 20cm) has central angle 60°. Another sector same circle has angle π/3 radians. Ratio of areas?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 I was discussing about the matter with him.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: PUERILE' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 He said that they had finished the work before he reached.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of the idiom: Blow hot and cold' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The contract is said to have been altered unlawfully by the contractor using fabricated records.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 The claim that critical voices are suppressed (1) / in the abCsoepnycreig ohft f©irm 20 p2r6o cAeddduar2a4l 7checks (2) / indicate a disturbing pattern of democratic decline
 (3) / visible at several layers of administration. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 It is essential that the agreement _____ approved prior to the deadline.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: ADULATORY' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Change the following from active to passive: 
 Scholars might reasonably reassess the manuscript once fresh findings come to light.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said to her, “Please shut the door.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This natural process is important for the survival of many plant species and supports biodiversity.
 2. Seed dispersal is the movement of seeds away from the parent plant to new locations. 
 3. The movement may occur through wind, water, animals, or even explosive mechanisms. 
 4. When seeds reach suitable ground, they can germinate and grow into new plants.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 You must stop your brother to do such acts.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This method, often called evaporation, plays a key role in the water cycle and helps regulate climate.
 2. Water bodies such as rivers, lakes, and oceans constantly release moisture into the air. 
 3. The sun’s heat provides the energy needed for water to change into vapour. 
 4. It starts when sunlight warms the surface, causing water molecules to rise into the atmosphere.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 ______ finalising the technical audit, the committee asked for further resources.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: Conciliatory' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 The belief that the instructions are merely advisory (1) / instead of mandatory have caused (2) / repeated lapses in adherence (3) / across multiple
 departments. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The scholar presented a detailed review of the tripos in nineteenth-century Cambridge examinations.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Spot the correct spelling of a sense related to body-movement awareness.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Choose the correct one-word substitute for: “A remark that seems absurd or self-opposing but can contain truth.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 Hardly had the rover activated ___ it began sending diagnostic signals.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Which of the following are identical? 
 1. Sunita Jain, H.No. 45, Green Park, Jaipur, 302017 
 2. Sunita Jain, H.No. 45, Green Park, Jaipur, 302017 
 3. Sunita Jain, H.No. 54, Green Park, Jaipur, 302017 
 4. Sunita Jaim, H.No. 45, Green Park, Jaipur, 302017' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Select the letter-cluster that will replace the question mark. 
 BCF, GHK, LMP, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Which of the following are identical? 
 1. Rahul Verma, Flat 21, Rose Apartments, Sector 10, Noida, 201301 
 2. Rahul Verma, Flat 21, Rose Apartments, Sector 10, Noida, 201301 
 3. Rahul Verma, Flat 12, Rose Apartments, Sector 10, Noida, 201301 
 4. Rahul Verma, Flat 21, Rose Apartment, Sector 10, Noida, 201301' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Introducing a girl, a man said, “She is the daughter of my mother’s only son.” How is the girl related to the man?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'In the following question, select the related word from the given alternatives: 
 BOOK : CPPL :: LAMP : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What comes next? 
 5, 10, 20, 40, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'In the following question, select the related word from the given alternatives: 
 Copper : Wire :: Iron : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Complete the series: 
 3, 9, 27, 81, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Select the letter-cluster that will replace the question mark. 
 ACE, BDF, CEG, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which group does not match the pattern?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Select the letter-cluster that will replace the question mark. 
 RST, UVW, XYZ, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A introduces B as the daughter of the only sister of his father. How is B related to A?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Identify the group that does NOT follow the same pattern.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'In the following question, select the related word from the given alternatives: 
 Justice : Law :: Medicine : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'In the following question, select the related word from the given alternatives: 
 LIGHT : TGHIL :: SOUND : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If (A = 1, B = 2, … Z = 26) DOG : 4×15×7 :: CAT : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Select the letter-cluster that will replace the question mark. 
 BDF, CEH, DFI, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'A + B means A is the father of B, 
 A - B means A is the sister of B, 
 A × B means A is the husband of B. 
 What does P × Q - R mean?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Select the letter-cluster that will replace the question mark. 
 JKL, MNO, PQR, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'If the letters of the word GARDEN are arranged alphabetically, how many letters will be between A and N?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘+’ means ‘−’, ‘−’ means ‘×’, ‘×’ means ‘÷’, ‘÷’ means ‘+’ Find the value of: 12 + 6 − 3 × 4 ÷ 2?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'One ampere of electric current is correctly defined as:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Consider the following statements about Olympic track events: 
 1. The 100 m and 200 m races are conducted for both men and women. 
 2. The 3000 m steeplechase is held only for men in the Olympics. 
 Which of the above statements is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following statements is/are correct? 1. The Vice-President of India is the ex-officio Chairman of Rajya Sabha. 2. He can vote in Rajya
 Sabha only in case of a tie.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'With reference to a Money Bill in the Indian Parliament, consider the following statements: 
 1. The Speaker of the Lok Sabha certifies whether a bill is a Money Bill. 
 2. A Money Bill must be passed by both Houses of Parliament to become law. 
 3. The Rajya Sabha must return a Money Bill within 14 days. 
 Which of the statements given above is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Consider the following statements: 1. India has a written Constitution. 2. India follows a parliamentary system. Which of the statements is/are
 correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which gland in the human body secretes insulin?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The naval exercise ‘Varuna’ is conducted between India and which country?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Assertion (A): The first nationwide census in independent India was conducted in 1951. 
 Reason (R): Census operations are held every ten years in India.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Under the Right to Information Act, information must generally be provided within:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which traditional percussion instrument is commonly used in folk performances of Rajasthan and resembles a pair of small drums?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which Fundamental Right ensures equality before law?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which mission is India’s first solar mission?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Statement 1: Polar satellites move in low Earth orbit. Statement 2: They are useful for earth observation.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following best distinguishes a delta from an estuary?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Consider the following statements about Amrita Pritam: 
 1. She was a noted Punjabi poet. 
 2. She wrote the novel “Pinjar”. 
 3. She received the Jnanpith Award. 
 Which of the above statements is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Consider the following pairs of folk dances and the states with which they are associated: 
 1. Yakshagana — Karnataka 
 2. Chhau — Odisha 
 3. Rouf — Himachal Pradesh 
 4. Lai Haraoba — Manipur 
 Which of the pairs given above are correctly matched?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The 2023 Asian Games were officially hosted in which city?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In which year was the Sports Authority of India (SAI) established?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A higher Human Development Index (HDI) indicates:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following is a mineral-based industry?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Assertion (A): Digital India promotes e-governance. Reason (R): It aims to improve online infrastructure.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following best describes the book “The Discovery of India” by Jawaharlal Nehru?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which of the following best reflects the significance of the Wangala Festival of Meghalaya?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Kaziranga National Park is famous for the conservation of:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Consider the following statements about Mathura school of art beyond sculptures: 
 1. A terracotta female figurines with elaborate ornaments were widely produced. 
 2. Decorated railings with narrative panels were found at ancient shrines. 
 Which of the above statements is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Simplify: 5.6−2 + 1 ÷0.55 
 ( 5 ) ( 8 )' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A ₹54,000 grant is distributed among Research, Teaching, and Administration in a 6:8:4 ratio. Teaching department uses ₹5,000 for equipment and
 ₹3,000 for books, then distributes the rest to four faculty members in a 4:3:2:1 ratio. How much does the faculty member with the smallest share
 receive?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following represents the correct simplified value of the continued fraction: 
 1 
 z = 3+ 
 4+ 1 
 4+1 
 4' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Amit invested ₹1,50,000 in a business. After 5 months, Rajesh joined with ₹1,20,000. After 2 more months, Amit withdrew ₹60,000. Find their profit
 ratio at the end of the year.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'X invests ₹85,000 while Y invests ₹1,10,000, with X''s investment lasting for 14 months and Y''s for 11 months. The total profit amounts to ₹65,000.
 What is X''s share?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The overall average marks for all students in a school is 72. Science stream students have an average of 85, while Arts stream students have an
 average of 65. If there are 25 Science students, determine the number of Arts students.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Three numbers are such that when the sum of any two of them is added to one-fourth of the third, the results are 156, 148, and 140 respectively.
 What is the average of the three numbers?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In an entrance test with 180 questions, there are three sections: Physics (40 questions), Chemistry (70 questions), and Biology (70 questions). A
 student answered 75% of Physics, 55% of Chemistry, and 45% of Biology questions correctly. If the minimum passing score is 62%, how many more
 questions did the student need to answer correctly to pass?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Find the compound interest on ₹9,500 at 11% p.a. for 2 years 6 months, compounded annually.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If the amount at the end of the 4th year and 5th year on a certain principal at compound interest is ₹24,000 and ₹26,400 respectively, find the rate
 of interest per annum.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A shopkeeper buys three types of pens. The first type costs him 6 pens for ₹35, the second 4 pens for ₹24, and the third 12 pens for ₹75. He mixes
 them in the ratio 4:3:5. If he sells all the pens at 5 for ₹32, what is his approximate gain or loss percentage?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A retailer bought three different types of bags, B1, B2, and B3. The ratio of their cost prices was 4:5:6. He made a profit of 35% on B1, 18% on B2,
 but incurred a loss of 15% on B3. What was his approximate percent gain or loss in the entire transaction?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A luxury smartphone is initially marked up by 70% above its cost price. During a clearance sale, it is offered at a discount of 30% on its marked
 price. However, a corporate buyer receives an additional discount of w% on the discounted price, bringing the final selling price to ₹56,700. If the
 shopkeeper still makes a profit of 15.5% on the cost price after all discounts, what was the original cost price of the smartphone and the value of
 w?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'P and Q can complete a work in 16 days and 24 days, respectively. They begin the work together, but Q leaves after 6 days. How many more days
 will P take to finish the remaining work? 
 1' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A trader mixes two qualities of coffee. The first quality costs ₹240 per kg and is mixed with the second quality in the ratio 5:7. If the mixture is sold
 at ₹200 per kg (at no profit, no loss), what is the cost per kg of the second quality of coffee(to the nearest integer)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'M and N can complete a certain project together in 36 days. After M works for 20 days, N is left to finish the remaining work by himself in 52 days.
 How many days would it take for N to complete the entire project on his own?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A tank holds a mixture of Strawberry, Blueberry, and Raspberry juices in the ratio of 6:9:5 respectively. 40 litres of this mixture is taken out, and
 then 15 litres of strawberry juice and 10 litres of raspberry juice are added to the tank. If the resultant quantity of blueberry juice is 22 litres more
 than the resultant quantity of strawberry juice, what was the initial quantity of mixture(approximate) in the tank (in litres)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A taxi travels at a constant speed of 75 km/h to cover a certain distance in 3 hours and 12 minutes. If road construction increases the time taken by
 24 minutes, by what percentage must the taxi''s average speed decrease to complete the journey?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A person cycles from home to work at a speed of 8 km/h and reaches 18 minutes late. If he increases his speed to 12 km/h, he reaches 6 minutes
 early. What is the distance (in km) from home to work?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The cost of fencing a circular garden at ₹180/m is ₹6,786. Find the radius of the garden.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A circular medallion of radius 28 cm is fitted perfectly inside a square box. Find the area of unused square space around the circle.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A circular wall clock has a radius of 28 cm. Calculate the distance covered by the tip of the hour hand in 9 hours, assuming it is positioned at the
 edge of the clock face? (Use π = 22/7)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'What is the slope of line perpendicular to y = 5x - 8?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Given, m + = 6, find the value of m4 + 
 m m4' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = '4.5% of 600 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. One major approach is to broaden energy options by shifting from fossil fuels to renewable sources like solar, wind, and geothermal energy.
 2. To reduce the most damaging consequences of climate change, nations must significantly cut dependence on carbon-heavy energy production.
 3. This transition not only lowers greenhouse gas emissions but also enhances air quality and generates fresh economic prospects.
 4. Moreover, measures that increase energy efficiency in buildings and transport can further reduce total energy usage.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The final report has been reviewed by several experts.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 The manager could not decide whether to approve the merger (1)/ or if the announcement were merely a diversion (2)/ intended to calm investors
 (3)/ after the recent financial losses. (4)/' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said, “My friends will leave tonight.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: Oppugn' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct one-word substitute for: “A feeling of listless dissatisfaction arising from lack of interest.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 The assumption, not that the reforms themselves were poorly designed but rather that their public messaging—filled with concepts distant from
 local conversations— (1)/ have led more to voter indifference (2)/ than administrative lapses as such, points to a wider institutional disconnect (3)/
 than earlier admitted. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The researcher prepared a brief digest of the new regulations.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 If the firewall ___ disabled, the network notifies the security team immediately.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 Despite careful planning, last-minute complications ___ the credibility of the final report.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 The committee insisted that ethical standards must not be compromised ___ the sake of profit.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Change the following from active to passive: 
 The committee can grant special awards to outstanding researchers.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He moved cautiously lest he should slip.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: Rearrange deck chairs on the Titanic' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: ROSEATE' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 She answered the questions quick.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 She said that she wanted to meet the principal.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Identify the correctly spelt adjective that means “a fortunate discovery by chance.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. It involves a careful and unbiased study of a topic to discover new information or verify what is already known.
 2. Research plays a crucial role in academic and scientific development. 
 3. It may be theoretical, aiming to expand understanding, or applied, seeking solutions to practical issues.
 4. The results are then recorded and reviewed by experts to confirm accuracy and reliability.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Find the option that best completes the analogy. 
 AC : FH :: BD : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following number sets is different from the others? 
 (9, 18, 36) 
 (12, 24, 48) 
 (7, 14, 29) 
 (5, 10, 20)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Introducing a man, a woman said, “He is the brother of the daughter of my father.” How is the man related to the woman?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'How many letters in the given word are between the first vowel and the last consonant? “COMMUNICATION”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which of the following address(es) is/are exactly the same as the given address? 
 Given Address: Amit Sharma, Flat 21A, Green Residency, Bhopal, 462016 
 1. Amit Sharma, Flat 21A, Green Residency, Bhopal, 462016 
 2. Amit Sharma, Flat 21, Green Residency, Bhopal, 462016 
 3. Amit Sharma, Flat 21A, Green Residencies, Bhopal, 462016 
 4. Amit Sharma, Flat 21A, Green Residency, Bhopal, 462018' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If CLOUD is coded as ENQWF, how is RAIN coded?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A mixture contains milk and water in the ratio 3 : 5. If the total quantity is 40 litres, how much milk should be added to make the ratio 1 : 1?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Read the following statement carefully and identify the conclusion(s) that follow. 
 Statement: 
 All registered voters received voter ID cards. 
 Conclusions: 
 I. Some people received voter ID cards. 
 II. No unregistered person received a voter ID card.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Each letter of the word given below is arranged in alphabetical order. How many letters are there between the 4th letter from the left and the 3rd
 letter from the right in the new arrangement? HOSPITAL' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What should come at the place of the question mark (?) in the following series? 
 2, 3, 8, 9, 26, 27, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Select the letter-cluster from the given options that will replace the question mark (?) in the following series.
 ABZ, BCY, CDX, DEW, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'In the following question, the second word is formed by rearranging the letters of the first word using a specific pattern. Apply the same pattern
 to the third word. 
 PLANET : LPAENT :: ORANGE : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Select the letter-cluster that can replace the question mark (?) in the given series. 
 LMP, NOR, PQT, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 9/11 = A and 3/7 = B, then find the value of A - B.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Pointing to a woman, Rahul said, “She is the wife of my father’s only son.”How is the woman related to Rahul?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'How many meaningful four-letter English words can be formed using the 1st, 3rd, 5th and 6th letters of the word “TEACHER”, using each letter
 only once in each word?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What comes next in the given number series? 
 1, 8, 27, 64, 125, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following alternatives will replace the question mark? 
 Ignition, Acceleration, Motion, Deceleration, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'In the following question, select the related word from the given alternatives. 
 Ontology : Being :: Aesthetics : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If the sum of 48 and 52 is multiplied by 3, what will be the result?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Identify the assumptions that must be implicit for the statement to be valid. 
 Statement: 
 Despite improved internet speeds, cybersecurity threats continue to increase globally. 
 Assumptions: 
 I. Faster internet increases digital exposure. 
 II. Cyber threats are unaffected by internet speed. 
 III. Cybersecurity measures are inadequate worldwide.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 4 @ 2 = 12 and 6 @ 3 = 27, then what is the value of 8 @ 4?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following statements correctly reflect India''s recent digital governance initiatives? 
 1. DigiLocker enables citizens to store official documents digitally. 
 2. BharatNet focuses on urban metro connectivity only.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Assertion (A): GST is a destination-based tax. 
 Reason (R): GST is levied only on manufacturing.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the main objective of the Right to Information Act, 2005?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'What change did the Charter Act of 1813 bring to the East India Company?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following statements about Red Fort are correct? 
 1. It was constructed during the reign of Shah Jahan. 
 2. It is located on the banks of the Yamuna River. 
 3. It served as the main residence of Mughal emperors.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'According to recent reports, which factor has significantly impacted global peace trends?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The dependency ratio refers to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which statement highlights a key feature of India''s IT industry?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Under recent climate action plans, which sector receives major focus for adaptation?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which Article of the Constitution deals with the appointment of the Prime Minister?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Why are footballs generally spherical in shape?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following statements about the atmosphere is correct? 
 1. Troposphere is the lowest layer of the atmosphere. 
 2. Ionosphere lies above the mesosphere.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which statement best describes the contribution of Kabir to Indian literature?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the primary function of mitochondria?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'At the 1980 Moscow Olympics, which timing did India record in men''s hockey final?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Examine the statements about Chandrayaan-3 mission: 
 1. It successfully landed near the Moon’s south pole. 
 2. It carried an orbiter along with the lander and rover.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which Indian state has the highest literacy rate as per Census 2011?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Where is the Jawaharlal Nehru Stadium located?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which commission recommended reforms in Centre-State financial relations?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which statement correctly represents the Nobel Prize in Literature?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The National Food Security Act primarily aims to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In which type of terrain are waterfalls most commonly formed?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In Indian philosophy, which two major paths to liberation are emphasized?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Why is aluminium widely used in aircraft construction?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Who inaugurated India''s first metro rail service in Kolkata?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Table – Daily production (in units) of 5 machines over 4 days. 
 Day M1M2M3M4M5 
 Day 1150140180130160 
 Day 2160135190135165 
 Day 3155145185140170 
 Day 4165150195145175 
 What is the average daily production of Machine M3?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The budget of a factory is distributed among raw materials, wages, and maintenance in the ratio 4:3:3. During a year, the cost of raw materials rises
 by 12%, wages by 8%, and maintenance falls by 10%. What is the overall percentage change in the total budget?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Suppose p = √3 + √7, q = √8 + √2 and r = 2√3 + 2. Which of the following is true?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = '3 1 1 1 
 Evaluate: 7− ÷ + × 1− 
 [4 {8 (2 ( 4 ))}]' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'X and Y started a business by investing ₹60,000 and ₹90,000 respectively. After 6 months, X doubled his capital, while Y reduced his capital by
 ₹30,000. If the total annual profit is ₹62,000, what is Y''s share(to the nearest integer)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'P, Q, and R invested ₹30,000, ₹40,000, and ₹50,000 respectively in a business. If the profit at the end of the year is ₹36,000, what is Q''s share of the
 profit?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A vendor sold 18 pens for ₹1,440 and gained a profit of 20%. How many pens must he sell for ₹1,408 to make a profit of 12%(to the nearest
 integer)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'From a 54-litre container of pure milk, 9 litres are removed and replaced by water. This process is repeated three times in total. What is the final
 quantity of milk left in the container?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In a town, the present number of employed people is 40,000. If the number of employed men decreases by 4% and the number of employed
 women increases by 12%, the total employed population becomes 40,480. What is the present number of employed men?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A shopkeeper ordered 12 kg of premium coffee and some kg of regular coffee. The price of premium coffee per kg was three times that of regular
 coffee. Due to a billing mistake, the quantities of the two types were interchanged, which reduced the total bill by 30%. What was the ratio of the
 quantity of premium coffee to regular coffee in the original order?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'P and Q together can complete a job in 16 days. Q and R together can complete it in 24 days, and R and P together can do it in 32 days. In how
 many days can P alone complete the job? 
 1' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A trader sells one variety of sugar at ₹36 per kg, incurring a 10% loss, and another variety at ₹48 per kg, incurring a 20% loss. If he mixes the two
 varieties in equal quantities and sells the mixture at ₹42 per kg, what is his overall profit or loss percentage?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the area of a sector of a circle with radius 9 cm and central angle 80°?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following lines is parallel to 4x − 3y = 7?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If cos(90° − θ) = sin(2θ), what is θ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Given that angles A and B are complementary and cosA = 5/13, what is tanB?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In a cyclic quadrilateral PQRS, if angle P is 110°, what is the measure of angle R?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A milkman mixes water with pure milk. If he sells the mixture at the cost price of pure milk and makes a profit of 25%, what is the ratio of water to
 milk in the mixture?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two cyclists start from the same point on a circular track of length 900 m at 7:00 a.m. and ride in opposite directions. Their speeds are 6 km/h and
 9 km/h respectively. At what time will they meet for the fourth time?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In triangles DEF and PQR, if DE = PQ, EF = QR, and FD = RP, which congruence criterion shows that triangle DEF is congruent to triangle PQR?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A bus covers 30% of a journey at a speed of 24 km/h and the remaining distance at a speed of 36 km/h. What is the average speed of the bus for
 the entire journey?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The area of a sector of a circle of radius 6 cm with central angle 120° is:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If t = √6 + 3, find t² − 6√6.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'What is the radian measure of 135°?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If sin²θ − cos²θ = −1/3, find the value of cos²θ.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: FLEETING' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 During the ceremony, the fanon lay across the bishop’s shoulder.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 I am used to get up early every morning.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 The initiatives praised by the committee (1)/ are not only designed to modernise reporting systems (2)/ but also improving transparency in funding
 distribution (3)/ across all districts. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. Such stories frequently examine the moral and societal impact of technological progress, from AI to genetic modification.
 2. Science fiction is a form of speculative writing that commonly presents imaginative ideas related to future science and technology.
 3. As a result, it becomes a strong medium for social critique and for forecasting upcoming problems and dilemmas.
 4. Though it entertains readers, the genre offers more than simple escapism.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Spot the correct spelling of a metamorphic rock texture with large, conspicuous crystals.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 What the organization did not examine thoroughly enough (1)/ were not the scheme’s objectives themselves, (2)/ but the political consequences it
 (3)/ might have caused if carried out without wider agreement. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 The speaker’s explanation was so packed with technical jargon that it veered into __________.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: CUTTING' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 I suggested that he goes to the veterinary surgeon immediately as his dog was not well.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 Only after ten years of fieldwork __ she truly understand the dialect’s nuances.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 Ritika said, “Rajiv does not listen to me.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Change the following from active to passive: 
 The research team will have reverified the samples before sunrise.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 Her rebuttal, although polished, did not __________ the core issue raised by the opposition.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Choose the correct one-word substitute for: “A government controlled by the rich and powerful.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Identify the incorrectly spelt word:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 Ancient artifacts are believed to have been quietly removed from the location by trespassers before the audit.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This process helps ensure that the food we consume is safe and free from harmful microbes or other impurities.
 2. Food processing refers to a set of techniques used to convert raw ingredients into edible products.
 3. These techniques may include simple steps like chopping and grinding, as well as advanced procedures such as pasteurization and
 fermentation. 
 4. In addition, it supports preservation by increasing shelf life and can also improve nutritional value.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: Pull no punches' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The supervisor told the staff that the submission deadline had been pushed back by two days.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Select the letters from among the given options that can replace the question mark (?) in the following series.
 K, M, O, ?, S, U, ?, Y' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Choose the odd one:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ''X'' means ''+'', ''Y'' means ''-'', ''Z'' means ''x'', and ''W'' means ''÷'' what is the value of the following expression?
 15 W 3 X 2 Y 4 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Complete the pattern: 120, 96, 76.8, 61.44, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 YMW, VJT, SGQ, PDN, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Ten persons are sitting in two parallel rows containing five persons each, such that there is an equal distance between adjacent persons.
 Line 1: Five men (A-E) are seated and all of them are facing South. 
 Line 2: Five women (M-Q) are seated and all of them are facing North. 
 Based on the arrangement, answer the question: 
 D is opposite to M. 
 M is at one of the extreme ends of Line 2. 
 O is at the center position of Line 2. 
 Who is second to the right of M in Line 2 (facing North)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following is/are identical to the address given: Sunil Kumar 21/4, Ashok Vihar, Delhi, 110052
 1. Sunil Kumar 21/4, Ashok Vihar, Delhi, 1100522 
 2. Sunil Kumar 21/4, Ashok Vihar, Delhi, 110052 
 3. Sunil Kumar 21/4, Ashok Vihar, New Delhi, 110052 
 4. Sunil Kumar 21/4, Ashok Vihar, Delhi, 110053' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In each of the following questions, a group of three numbers/symbols is given in each option. Identify the group that does NOT follow the same
 pattern as the others.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Find the best option that best completes the analogy. 
 CAB : EDF :: GIH : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series:
 RBEH, RGOW, RLYL, RQIA, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Introducing a boy, a girl says, "He is the son of my mother''s only son." Who is the boy to the girl?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series:
 CDEF, CKSA, CRGV, CYUQ, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Each of the letters in the word CONTRAST is arranged in alphabetical order. How many letters are there in the English alphabetical series between
 the letter that is first from the left and the one that is fifth from the right in the new letter-cluster formed?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Find the option that best completes the analogy. 
 DP: XZ :: EN:?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'In each of the following questions, a specific rearrangement pattern is applied to the first word to form the second. Identify the same pattern and
 apply it to the third word to determine the correct answer from the given alternatives. 
 AROUND : RAUODN :: GROUND : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Which of the following addresses are identical to each other: 
 1. S. lyer 17-D, Coral Residency, Thiruvananthapuram, 695014 
 2. S. lyer 17-D, Coral Residency, Thiruvananthapuram, 695014 
 3. S. lyer 17-D Coral Residency, Thiruvananthapuram, 695014 
 4. S. Iyer 17-D Coral Residency, Thiruvananthapuram, 695013' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'In each of the following questions, the second group of letters is formed from the first using a specific alphabetical transformation. Apply the same
 pattern to the third group and find the correct option that completes the analogy. 
 QDXM : SFYN :: UIOZ : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'In the following question, select the related word from the given alternatives. 
 Architect : Design :: Chef : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'In the following question, select the related word from the given alternatives. 
 Utilitarianism : Consequence :: Deontology : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 PQR, STU, VWX, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'B is the daughter of' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ''+'' means ''–'', ''–'' means ''+'', ''x'' means ''÷'', then 50 + 10 – 5 × 5 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The orbit of geostationary satellites is:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Chief Minister of a state is appointed by:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Arrange the following ancient sites in chronological order based on the development of temple architecture:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Assertion (A): The novel ‘The White Tiger’ highlights social inequalities in modern India. 
 Reason (R): The novel primarily documents ancient Indian history.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The Digital India initiative primarily focuses on:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Assertion (A): Population growth can be expressed in absolute and percentage terms. 
 Reason (R): Percentage growth alone provides complete demographic trends.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'What is the primary function of ribosomes?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which statement correctly reflects Article 200 regarding state bills?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The first edition of Khelo India University Games was held in:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Choose the correctly matched landform and its formation:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Consider the following statements regarding the Election Commission of India: 
 1. It is a constitutional body. 
 2. The Chief Election Commissioner is appointed by the President. 
 3. Its tenure is fixed at ten years. Which of the above is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the primary purpose of the IRNSS/NavIC satellite system?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Who won the national record in the men''s 10,000m event at the National Athletics Meet 2024?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the term for rhythmic cycles in Hindustani classical music?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Assertion (A): The National Sports Awards recognize excellence in sports. 
 Reason (R): They are awarded by the Ministry of Youth Affairs and Sports.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Consider the following statements regarding Taekwondo competitions: 
 1. Black belt indicates advanced proficiency. 
 2. A safety zone is maintained around the competition area. 
 Which of the above statements is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Consider the following statements: 
 1. The President can dissolve the Lok Sabha. 
 2. The Governor can recommend President’s Rule in a state. 
 Which of the above is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'As per Article 368, the Constitution of India can be amended by:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following statements about the Hornbill Festival is correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Human Development Index (HDI) measures progress in:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following industries is classified as a heavy industry?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'When light travels from water to air, which property remains unchanged?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Consider the following statements regarding G20 cooperation in science and technology: 
 1. It encourages collaborative innovation among member nations. 
 2. It operates only through annual leaders’ summits. 
 Which of the statements is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which factor poses a major threat to coral reefs worldwide?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Gatka is a traditional martial art of which state?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the value of 5 + 55 + 555 + 5555 + 55555?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Simplify: 2 +3.8 −2 
 ( 4 ) 5' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Evaluate: − + − + = ? 
 ( 16− 15 ) ( 15− 14 ) ( 14− 13 ) ( 13− 12 ) ( 12− 11 )' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In a sports survey of 150 students, determine the ratio of students who play Cricket to those who play Badminton.
 Play Cricket and Badminton: 30 
 Play Cricket but not Badminton: 50 
 Play Badminton but not Cricket: 40 
 Play neither sport: 30' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Raj and Priya started a business with ₹1,50,000 and ₹1,20,000 respectively. After 6 months, Priya invested an additional ₹60,000 and Raj withdrew
 ₹30,000. What is their profit-sharing ratio at the end of 1 year?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'X invests ₹25,000 and Y invests ₹40,000 in a business. X receives an additional 15% bonus for administration work. The total profit is ₹75,000. What
 is X''s share(approximate)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A cricketer''s average score over a series of matches is 42. If she scores 138 runs in the next match, her average increases to 46. How many matches
 did she play before this?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The average of 15 numbers is 72. The average of the first 6 numbers is 65. The average of the next 5 numbers is 20% higher than the average of the
 first 6. The 12th number is 8 less than the 15th, and the 13th is 5 greater than the 15th and if 14th number is 78. What is the average of the 12th and
 13th numbers?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In an election, 75% of eligible voters participated. Of these, 4% were invalid votes. If a winning candidate got 13,500 votes which was 55% of valid
 votes, what was the total number of eligible voters(to the nearest integer)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The compound interest on a principal at 20% p.a. for 1.5 years, compounded annually, is ₹3,400. Find the principal.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If the compound interest on a sum at 14⅔% per annum for 3 years is ₹1,680, find the simple interest for the same period and rate.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A spice merchant bought 18 kg of Turmeric at ₹320/kg and 28 kg of Coriander at ₹260/kg. He mixed them. Due to market conditions, he had to sell
 the mixture at ₹290/kg. Calculate the loss or gain.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A retailer sold three products X, Y, and Z with selling prices in the ratio 3:5:7. He incurred a 12% loss on X, a 40% profit on Y, and broke even on Z.
 What was his overall profit or loss percentage?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'An 84-litre mixture has milk and water in the ratio 5:2. If 21 litres of the mixture is removed and 12 litres of pure milk is added, what is the new
 ratio of milk to water?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A supplier buys items at ₹P with a 60% markup. The retailer gets a 25% discount and sells at ₹2.8P. The customer pays ₹19,040 after a 15%
 discount. What is the original cost P per item?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'X can complete a project in 14 days, Y in 10 days. When Z joins them, the work is finished in 3.5 days. How many days would Z need alone?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Four varieties of wheat costing ₹30/kg, ₹45/kg, ₹60/kg and an unknown price are mixed in ratio 1:2:3:4. The mixture is sold at ₹46/kg with 15%
 profit. What is the cost of the fourth variety?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'P can complete a task in 6 days, Q can destroy it in 4 days. P works for 3 days, then Q joins for 2 days. In how many days will P finish the
 remaining work alone?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A helicopter covers a distance in 4 hours at 280 km/h. To complete the same journey in 50 minutes, what speed is needed?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A person travels between two towns. At 60 km/h, he arrives 1.5 hours early. At 40 km/h, he arrives 1 hour late. What is the distance between the
 towns?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'An annular (ring-shaped) disc has outer and inner radii of 12 cm and 8 cm. What percentage of the full circle is this ring?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A garden is circular with a border 3 m wide around it. The total area including border is 794 m², and the garden area alone is 379.94 m². What is
 the radius of the garden?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The circumferences of two circular paths are in ratio 2:7. If the smaller path has radius 8 m, what is the radius of the larger path?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the equation of a line passing through (0,4) with slope -2?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If m + = 6, find the value of m² + 
 m m2' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: The fact that citizens have no remedy available (1)/ when environmental breaches are ignored
 at the ministerial level (2)/ highlight a broader decline in (3)/ constitutional accountability. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Spot the correct spelling of an electron-transport protein.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 Sikha said, “I like this pen as it is very useful.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: MELANCHOLY' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: Has a second string to his bow' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Choose the correct one-word substitute for: “A condition of temporary suspension or being kept on hold.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 The researcher found the correlation to be ________ weak to shape policy.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. The fast-growing spread of misleading and false content on social media poses a serious threat to healthy public discussion.
 2. This approach involves carefully checking claims, evidence, and sources to judge how accurate a statement really is.
 3. This trend can weaken people’s trust in journalism and damage informed choices in a democratic setup.
 4. Therefore, professional fact-checking bodies have become an important shield against the rise of fabricated narratives.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The old oriel window jutted gracefully from the manor’s outer wall.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 The court declared the accused as guilty.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 Her reasoning sounded persuasive; ________, it relied on old figures.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. The magistrate declared that justice must be upheld regardless of the consequences.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: BIBLIOMANIAC' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Change the following from active to passive: 
 We shall have issued the notices before Friday evening.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: Without her prompt intervention, the discussion might well have ___ into an acrimonious stalemate.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. It is an organised and unbiased inquiry carried out to uncover new information or verify what is already known.
 2. Research forms the backbone of progress in academics as well as science. 
 3. This may be theoretical in nature to expand understanding, or applied to address a real-world issue.
 4. The outcomes are then recorded and evaluated through peer review to ensure reliability and authenticity.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: The authority’s choice to delay the rollout (1)/ was linked partly to pressure from the industry
 (2)/ and partly because of legal uncertainty (3)/ related to the latest amendments. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He is eagerly looking forward to meet sakshi soon.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The certificates will be prepared by the office within an hour.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Pointing to a boy, a woman said, “He is the son of my father’s only daughter.” How is the boy related to the woman?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 4 ⊕ 3 = 19 and 5 ⊕ 2 = 17, then 6 ⊕ 4 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 3x + 7 = 28, find x.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Apply the same pattern used in the following group and find the correct option. 
 METAL : LATEM :: FIBER : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ''+'' = ''-'' and ''-'' = ''×'', find the value of: 
 12 + 4 - 3 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Eight people P, Q, R, S, T, U, V, W sit around a circle facing the center. P is second right of Q. R is opposite P. S is immediate left of R. T is third to the
 right of Q. U is sits to the immediate left of S. W is opposite T. Who is immediate right of Q?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Find the missing term in the series. 
 ACE, EGI, IKM, MOQ, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What will come in place of (?) 
 2, 6, 18, 54, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which word cannot be formed from DEMOCRACY?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What comes next? 
 8, 20, 44, 92, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'In a certain code language, "apple is sweet fruit" is written as "ka lo mi te", "mango is sweet" is written as "lo mi ra" and "apple mango fresh" is
 written as "ka ra su". How is "sweet" coded?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The ratio of two numbers is 5 : 7 and their sum is 96. Find the numbers.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'If A is the brother of B, and B is the mother of C, how is A related to C?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If “ROAD” is coded as *4@# and “READ” as *@4#, what is the code for “RAOD”?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In a tournament of 9 players, each plays every other player once. How many matches are played?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Identify the similar address: 
 12, Lake View Road, Anna Nagar, Chennai - 600040' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statement: 
 Online education is expanding rapidly; hence quality standards must be maintained. 
 Assumptions: 
 I. Online education affects learning outcomes. 
 II. Quality control is necessary in education.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 8 $ 3 = 32 and 6 $ 4 = 30, then 5 $ 4 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If + means × and - means ÷, which is incorrect?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Apply the same pattern used in the following group and find the correct option. 
 COUNTRY : FRXQWUB :: SCHOOL : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Find the missing term: 
 3, 7, 15, 31, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'On Electrical Safety Day 2025, MoS Power and New & Renewable Energy Shri Shripad Naik unveiled:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Anglo-Indian nomination in State Assemblies was terminated by:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which is generally not classified as a weather parameter?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which pair correctly pairs a temple roof type with its structural feature?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Strict regulation of cricket ball weight and size in international games ensures:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Bharatiya Nagarik Suraksha Sanhita (BNSS) introduces:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Order these classical dance forms by their earliest documented mentions (earliest first): 
 1. Bharatanatyam 
 2. Kathak 
 3. Mohiniyattam 
 4. Manipuri' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The Tutsa tribe of Arunachal Pradesh observes the PongCtoup Fyersigtihvta ©l m 2a0i2n6ly A todd ina2vo47ke blessings from which god prior to millet sowing?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What characterizes the book ‘Hot Stage’?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Assertion (A): Iron and steel qualifies as a heavy industry. 
 Reason (R): It uses lightweight inputs such as cotton and rubber.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Regarding the 61st National Chess Championship: 
 1. GM Karthik Venkataraman triumphed in Gurgaon, earning ₹6 lakh. 
 2. IM Neelash Saha took silver but was edged out in a tiebreak against Ganguly.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Assertion (A): PSLV is ISRO''s reliable mainstay launch vehicle. 
 Reason (R): PSLV''s flexibility allows multi-payload launches to multiple orbits with excellent reliability.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'IMD World Competitiveness Ranking 2025 shows Switzerland topping which dimension in both 2024 and 2025?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Kalbelia dance symbolizes the sinuous motion of ______.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'On MISHTI Scheme: 
 1. Targets mangrove afforestation via scientific techniques. 
 2. Introduced in Budget 2023–24. 
 3. Permits commercial mangrove leasing.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Who claimed India’s inaugural Paralympic archery gold at Paris 2024?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Assertion (A): Chotanagpur Plateau forms the eastern continuation of Central Highlands. 
 Reason (R): It is chiefly drained by Chambal and Betwa rivers.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The BRICS Foreign Ministers'' Meeting on 4 June 2018 took place in which city?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Abrogation of Article 370''s special status for Jammu and Kashmir occurred via:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which program enables postmen to deliver financial services?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In Teen Taal from Hindustani music, the Khali beat falls on the ______ matra.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Approval by both Houses of Parliament for a National Emergency Proclamation is needed within:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The 2025 ‘Mangrove Cell’ program is associated primarily with which state?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Non-metallic minerals in India are best described as:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The initial module of Bharatiya Antariksh Station (BAS) is slated for launch in:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A shopkeeper sells rice at a discount of 6% on the marked price but uses a weight that is 25% less than the actual weight. Find his overall profit
 percentage.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The profit made on an article sold for ₹2400 is equal to the loss incurred when it is sold for ₹2000. What will be the profit or loss percentage if the
 article is sold for ₹2200?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A right circular cone has a radius of 9 cm and a height of 40 cm. What is its slant height?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If 40% of P = 0.5 of Q = 1/8 of R, find P : Q : R.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Evaluate: 15 % of 480 km +58 % of 300 km 
 3 3' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A sales agent earns 3% commission on laptops priced at ₹40,000 each and 8% commission on printers priced at ₹8,000 each. If in a week he sells 4
 laptops and 10 printers, what is his total commission for C5 ospuycrhig whet e©k s2?026 Adda247' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The radius of a circular plate is increased by 8%. What will be the approximate percentage increase in its area?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A rectangular prism has a base area of 36 cm². If its height is increased by 25% from the original height of 12 cm, what is the new volume?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A solid metal sphere of radius 6 cm is completely immersed in a vertical cylindrical vessel containing water, causing the water level to rise by 4 cm.
 What is the radius of the cylinder?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A train covers 1.2 km in 1 minute. How far will it travel in 2 hours 15 minutes?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two farmers, X and Y, hire a field. X keeps 18 oxen there for 5 months and 20 goats for 3 months. Y keeps 24 goats for 7 months and 30 sheep for 6
 months. If 2 oxen eat as much as 5 goats, and 3 goats eat as much as 4 sheep, what fraction of the total rent should X pay?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Three batches of students have average ages 17, 19, and 23 years respectively. If their numbers are in the ratio 3 : 4 : 6, what is the overall average
 age of all the students?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The average of 13 numbers is 75. If the average of the first six numbers is 69 and the average of the last six numbers is 80, what is the 7th
 number?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the average of all integers between 200 and 350 that are exactly divisible by 11?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'How many kilograms of wheat costing ₹52 per kg must be mixed with 30 kg of wheat costing ₹40 per kg so that a 20% gain may be obtained by
 selling the mixture at ₹54 per kg?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A gardener has 80 m of fencing wire. He can use this wire to enclose either a circular lawn or a square lawn. If he uses the entire wire in each case,
 what is the approximate ratio of the area of the circular lawn to the area of the square lawn?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = '1 1 10 
 Simplify: + − 
 (5+ 3 ) (5− 3 ) (25−3 )' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A family spends on groceries, rent, and other expenses in the ratio 3 : 5 : 2. Next year, groceries are expected to rise by 8%, rent by 4%, and other
 expenses to fall by 10%. What will be the overall percentage change in total expenditure?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'C and D invested ₹1,40,000 and ₹1,80,000, respectively. C remained for 9 months and D for 8 months. If C''s share in the profit is ₹18,900, what is
 the total profit?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A television set is sold for ₹Q and the shopkeeper earns a profit of 25%. During a clearance sale, he marks the same set at 1.4Q and allows a
 discount of 15% on the marked price. What is his profit percentage during the sale?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A trader marks his goods 30% above the cost price and then allows a discount of 12%. What is his profit percentage?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A shopkeeper marks his products 50% above the cost price and allows a discount of 20% on the marked price. He also gives an additional cash
 discount of ₹120 and still makes a profit of 16% on cost. What is the cost price of the product?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'X lent ₹6,000 to Y for 3 years and ₹4,000 to Z for 2 years, both at the same simple interest rate. In total, he received ₹2,000 as interest from both.
 What is the rate of interest per annum(nearest integer)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A sector of a circle has a central angle of 150° and radius 10 cm. Another sector of the same circle has a central angle of 5π/6 radians. What is the
 ratio of the area of the first sector to that of the second?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two men, M and N, rent a pasture. M uses 12 cows for 4 months and 18 goats for 5 months, while N uses 26 goats for 7 months. If 3 cows are
 equivalent to 7 goats, what is M''s share of the rent?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: Polymathic' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: Eulogy' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 It has been claimed that important data was being disclosed by employees within the firm.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences in correct order to make a logical passage: 
 1. The team examined the feedback results. 
 2. The findings were applied to enhance the customer journey. 
 3. A focused promotional campaign was designed. 
 4. The information was gathered through multiple sources.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The manager told the staff that due dates must be met strictly.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The researcher cited a bailey in Norman defensive design.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 No one knows where is he staying.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: Blow a fuse' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 The new rules, though seemingly driven by fiscal necessity, were actually a covert move to __ dissent under “austerity.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 She demanded me to swallow the medication.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. These influences include how much sunlight is received, the make-up of the atmosphere, and the Earth’s orbital path.
 2. Long-term shifts in Earth’s climate are shaped by an intricate mix of natural and human-driven influences.
 3. The most prominent human-driven influence is the release of greenhouse gases from industrial processes.
 4. Together, these components control the planet’s overall energy balance and, as a result, its average temperature.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 The higher the office was (1)/ the more pressing became the need (2)/ for prudence, propriety, and (3)/ avoiding of early disclosure. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 The report’s focus on tech-utopianism, though praiseworthy, (1)/ ignore the deep-rooted inequities (2)/ that continue in data availability and
 digital competence (3)/ across demographic and regional gaps. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: AMORPHOUS' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Identify the correct spelling of the term chromosomal “three copies”.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 So fragile __ the talks that one disclosure could sabotage them.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 Her analysis was __ than impressive; it was nearly revelatory.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said, “I am not feeling fine.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Identify the correct one-word substitute for: “A condition of disuse or inactivity.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Change the following from active to passive: 
 Why did the editor disregard the major stylistic irregularities?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If FLOWER is coded as GMPXFS, then GARDEN is coded as:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'A man says, “She is the daughter of my father’s only son.” How is the woman related to the man?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Introducing a woman, Ravi says, “She is the wife of my father’s only son.” How is the woman related to Ravi?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A says, “My mother’s brother is the father of B.” How is B related to A?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'There are 45 students in a row. Rohan is 18th from the left and Aman is 20th from the right. How many students are between them?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which of the following pairs of addresses are identical? 
 1. Mr. Arun, 54/B Lake View, Bhopal, 462016 
 2. Mr Arun, 54-B, Lake View, Bhopal - 462016 
 3. Mr. Arun, 54/B Lakeview, Bhopal, 462016 
 4. Mr. Arjun, 54/B Lake View, Bhopal, 462016' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Find the missing term: 
 SHOP : TIPQ :: MEGA : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following pairs are exactly the same? 
 1. Dr. Neha Jain, 21 Park Street, Jaipur-302001 
 2. Dr. Neha Jain, 21 Park Street, Jaipur-302001 
 3. Dr. Neha Jain, 21 Park St., Jaipur, 302001 
 4. Dr. Neha Jaiswal, 21 Park Street, Jaipur, 302001' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If + means ×, - means ÷, × means + and ÷ means -, then: 
 12 + 6 × 4 - 2 ÷ 2 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Apply the same rearrangement pattern: 
 PLAYING : GNIYALP :: READING : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Find the missing term: 
 BDF, EGH, HJJ, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Watch : Time :: Barometer : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Find the missing number: 
 2, 6, 12, 20, ?, 42' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Find the missing group: 
 EFG, HIJ, LMN, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Accused : Crime :: Student : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Complete the series: 
 B E H, D G J, F I L, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'A says to B, “The woman I met is the daughter of your mother.” How is the woman related to B?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What comes next? 
 2, 6, 14, 30, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Find the missing term: 
 MNO, QRS, UVW, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'If the letters of the word COMPUTER are arranged alphabetically, how many letters will have the same position as in the original word?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A set of letters is followed by the product of their alphabetical positions. 
 ACE : 15 :: BDF : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Complete the series: 
 XZB - UWY - RTV - ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Identify the number which does NOT satisfy: Sum of digits is a factor of the number.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In judo, which action results in scoring an ippon?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following statements about the Baisakhi festival is correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The approximate percentage of nitrogen in Earth’s atmosphere is:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which statements correctly describe rivers in arid regions?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following Padma award and field pairs is correctly matched?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'How are Money Bills treated in Parliament under the Constitution?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Based on the statements given below, choose the correct option: 
 Statement I: Gandhara art was influenced by Greco-Roman styles. 
 Statement II: Gandhara sculptures avoided depicting human figures.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which initiative was launched in 2024 to strengthen regional digital payment cooperation in South Asia?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which wetland is famous for migratory birds in Rajasthan?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The Lavani dance is traditionally associated with which community?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Difficulty in starting or stopping motion of a body is due to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Assertion (A): The National Green Hydrogen Mission promotes clean energy. 
 Reason (R): It is implemented by the Ministry of New and Renewable Energy.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Article 356 of the Constitution deals with:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Consider the statements about the novel ‘The Palace of Illusions’: 
 Statement I :It retells the Mahabharata from Draupadi’s perspective. 
 Statement II: It is a biography of an Indian freedom fighter. 
 Statement III: It is a futuristic science fiction novel.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which technological achievement was demonstrated in ISRO’s reusable launch vehicle landing experiment?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Consider the following statements: 
 1.The Supreme Court can transfer cases between High Courts. 
 2.Article 139A empowers the Supreme Court in this regard.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Global Energy Transition Index is published by:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Assertion (A): Census data is crucial for planning social welfare policies. 
 Reason (R): Census operations are conducted every five years in India.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The Bharatiya Sakshya Adhiniyam primarily relates to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In ancient Indian music, Desi Sangeet refers to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which of the following is a consumer goods industry product?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Who defeated the Cuban boxer in the semi-finals to secure India’s first Olympic boxing silver medal?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The Netaji Subhas National Institute of Sports is located in:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'The term ‘polygenic inheritance’ refers to:' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Read the statements below: 
 1.The Attorney General of India is appointed by the President of India. 
 2. The security deposit for contesting the Vice-President election is ₹15,000. 
 Which of the above statements is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Train A leaves Station X at 5:00 AM at 50 km/h. Train B leaves Station Y at 7:30 AM at 80 km/h. Both trains move towards each other. Distance =
 500 km. When do they meet?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A wholesaler marks up goods by 50% and gives 12% trade discount. Retailer marks up by 20% and offers 8% discount. Customer pays ₹12,216.
 What is wholesaler''s cost price approximately?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A traveller goes from City P to Q at 24 km/h in 5 hours. To complete it in 3 hours, by how much should speed increase?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The number of workers in two departments X and Y with different experience levels is shown in the table:
 Experience LevelDept XDept Y 
 < 5 years 8 6 
 5-10 years 12 10 
 > 10 years 5 4 
 What is the ratio of workers with < 10 years experience in Dept X to Dept Y?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'P, Q, and R invest ₹50,000, ₹75,000, and ₹1,00,000 respectively for 1 year. What is Q''s share in ₹60,000 profit?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'One grain is sold for ₹84/kg at 20% profit. Another is sold for ₹72/kg at 20% profit. Mixed in ratio 3:2 and sold at ₹78/kg, what is the profit/loss
 percentage?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'X can do a job in 10 days, Y in 15 days. They work together for 4 days. What part of work remains?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the value of ? 
 (0.4×0.4×0.4+0.08×0.08×0.08)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A merchant mixes 50 kg of rice costing ₹60/kg with another variety costing ₹90/kg. He sells at ₹75/kg with 8% profit. How much of the second
 variety(approximate) did he mix?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'M and N invest ₹80,000 and ₹1,20,000 respectively. After one year, profit including 8% simple interest on capital is ₹30,000. What is M''s share?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Three numbers are such that when the average of any two is added to the third, the results are 200, 180, and 160. What is the average of the three
 numbers?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A store sold 3 items with selling prices in ratio 4:5:6. Profit/loss: 25% profit, 15% loss, 20% profit respectively. What is approximate total profit/loss
 percentage?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Find the compound interest on ₹12,000 at 8% per annum for 2 years 6 months, compounded annually.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A certain amount invested at 15% compound interest per annum, compounded annually, becomes ₹4,235 in 2 years. What is 120% of the
 principal?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Find the product: 1.5×3 × 
 3 5' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Table - Sales of 3 Items over 3 Months 
 ItemJanFeb Mar 
 X 150180 170 
 Y 120110 130 
 Z 200210 190 
 Which item had the highest average sales?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A company organized training for 120 employees and 15 supervisors. Each employee got a kit with items equal to 12% of total employees. Each
 supervisor got a kit with items equal to 20% of total employees. How many total kit items were distributed?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A 50-litre mixture of oil and water has 16% water. How many litres of oil must be added to make water content 10%?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'X and Y complete a task in 14 days, Y and Z in 18 days. X works 6 days, Y works 8 days, Z works 12 days to complete it. How many days for Z
 alone(approximate)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A circular park with 8 m diameter is surrounded by 0.5 m wide path. What is the percentage increase in area?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Find y-intercept of 5x + 3y = 15.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A sector with radius 12 cm has area 132 cm². Find the central angle.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A circular board radius 3 m. Painting costs ₹50/m². If 15% is unpainted, what is total cost?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Given x + = 5, find x³ + 
 x x3' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = '0.2 + 0.02 + 0.002 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This is why it is widely used for tasks such as spam detection, speech recognition, and disease prediction.
 2. Data science involves extracting useful insights from data using statistical methods and computational tools.
 3. By examining large datasets, it uncovers hidden trends and supports better decision-making. 
 4. Rather than relying on guesses, analysts work with evidence drawn from real-world data.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 It is high time you must follow a proper routine.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word: OBLITERATE' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Had I been aware of the delay, I will start earlier.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech: 
 She said, “Finish it right now.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 The committee issued several directives, none of _______ were implemented.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech: 
 The manager remarked that employees needed to submit their reports by Monday.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 Her interpretation was diametrically ________ to the accepted doctrine.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. The key aim of this process is to make items safer to consume by reducing germs and impurities. 
 2. Food preservation refers to techniques used to keep perishable items from spoiling quickly. 
 3. These techniques may include drying, freezing, canning, and methods like salting or pickling. 
 4. Moreover, it helps retain quality, improves storage duration, and reduces overall food waste.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 It was not only the scattering of administrative authority across multiple agencies (1)/ that weakened coordinated policy-making, but the rigidity
 built into intersecting compliance frameworks (2)/ which, though intended to preserve procedural independence, (3)/ end up stalling inter-
 departmental coordination completely. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Change the following from active to passive: 
 The panel had been reviewing sensitive proposals when the alarm sounded.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 No sooner _________ the report released than the media erupted with criticism.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 The guideline seeks to neither prosecute minor violations (1)/ nor to overlook repeated breaches (2)/ arising from procedural confusion (3)/ rather
 than deliberate misconduct. (4)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: INFANTILE' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 A report is submitted to the supervisor by the intern every Monday.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Spot the correct spelling of an early film material.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: Mend fences' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Choose the correct one-word substitute for: 
 “A person who is excessively fond of eating and drinking.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The knight adjusted his pauldron before the joust.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Select the correct letter-cluster to replace (?). 
 AEEI, BFJN, CGOS, DHTX, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Complete the analogy: 
 BDGK : YWTP :: CEHL : ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the address that is exactly the same as the one given below. 
 B-45, Green Park Extension, New Delhi, Delhi - 110016' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If A = +, B = -, C = ×, D = ÷ Find the value of: 
 20 B 5 C 2 A 10 D 5?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Compute: √169 + ³√64 = ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Delhi is a busy city and Paris is a famous capital. What is the total number of words that begin with a consonant?
 Delhi is a busy city and Paris is a famous capital.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statement: 
 A ≥ B < C = D > E ; C ≥ F 
 Conclusions: 
 I. B < D 
 II. F ≤ D' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Complete the pattern: 
 5, 15, 45, 135, 405, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If the sum of 18 and 32 is multiplied by 4, what is the result?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'A pen costs ₹12 and a notebook costs ₹35. If a customer buys 4 pens and 2 notebooks, what is the total cost?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Select the letter-cluster that will replace the question mark (?). 
 CHI, FKL, INO, LQR, ?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Statement: 
 The company introduced a flexible work-from-home policy. 
 Conclusions: 
 I. The company wants to improve employee satisfaction. 
 II. All employees will work from home daily.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statement: 
 1. Some teachers are writers. 
 2. Some writers are poets. 
 Conclusions: 
 I. Some teachers are poets. 
 II. All poets are teachers.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Statement: 
 The increasing use of artificial intelligence in healthcare improves diagnosis accuracy but raises concerns about data privacy.
 Assumptions: 
 I. AI can improve medical diagnosis. 
 II. Data privacy is a concern in healthcare technology. III. AI benefits outweigh privacy concerns.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'If MONEY is written as NPOFZ, how will PAPER be writteCno?pyright © 2026 Adda247' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'M is the father of N. N is the brother of P. How is M related to P?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'In a code language: TRAIN → 59321 and COLD → 4826. How is CARD coded?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If ‘+’ means ‘×’, ‘×’ means ‘-’, ‘-’ means ‘÷’, ‘÷’ means ‘+’, then which is correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The 5th term of a GP is 81 and the first term is 3. Find the common ratio.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'A + B means A is the sister of B, 
 A - B means A is the father of B, 
 A × B means A is the brother of B, 
 A ÷ B means A is the mother of B. 
 What does X - Y + Z mean?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Select the word which cannot be formed using the letters of the given word: 
 COMMUNICATION' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which of the following pairs of Indian folk dance and its state is correctly matched?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following statements best reflects the symbolic significance of the Ashoka Chakra in the Indian National Flag?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Which of the following statements correctly identifies the venue and schedule of the BWF World Championships 2025?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which corridor is associated with enhancing India’s connectivity with Russia and Europe via Iran?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is India’s urban population percentage as per the UN World Urbanization Prospects (latest estimate, around 2025)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which Article of the Indian Constitution allows Parliament to legislate on a subject in the State List with the consent of States?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which theme was adopted for World Environment Day 2025?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'What is the primary objective of the PLI (Production Linked Incentive) Scheme?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the primary objective of the PM Gati Shakti National Master Plan?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Read the following Assertion (A) and Reason (R) carefully and choose the correct option: 
 Assertion (A): India adopted economic liberalisation in 1991. 
 Reason (R): This was done to integrate the Indian economy with the global market.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Consider the following statements: 
 1. Article 352 of the Indian Constitution deals with National Emergency. 
 2. A National Emergency can be proclaimed due to war, external aggression, or armed rebellion. 
 Which of the above is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Read the below statements marked as Assertion (A) and Reason (R). Mark the correct option: 
 Assertion (A): The Human Development Index (HDI) includes indicators of health, education, and income.
 Reason (R): The HDI is published by the United Nations Development Programme (UNDP).' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Consider the following statements: 
 1. Comets are icy bodies that develop a glowing coma when they approach the Sun. 
 2. Asteroids are mostly found in the Kuiper Belt beyond Neptune. 
 Which of the above is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following statements about the Mahamatya during Mauryan administration is correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'What is the central theme of Aravind Adiga’s novel “The White Tiger”, which won the Booker Prize?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'What does Article 269 of the Indian Constitution primarily deal with?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Which of the following sequences correctly represents the flow of energy in an ecosystem?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If the speed of light in vacuum is m/s and its frequency is Hz, what is its wavelength?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Which of the following is a typical feature of Buddhist Stupa architecture?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The Bhilai Steel Plant, one of India’s major public sector steel plants, is located in which state?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '09a446a1-dc37-4f48-9fa3-0fb6633abdbc' WHERE question_text = 'Consider the following statements: 
 The Strait of Malacca is one of the most important sea routes in the world. 
 It connects the Indian Ocean with the Pacific Ocean. 
 Which of the above statement(s) is/are correct?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Why is renewable energy expansion important for India’s climate commitments?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'What is the central theme of Salman Rushdie’s novel “Midnight’s Children”, which won the Booker Prize?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'What is the maximum payload capacity of India’s Next Generation Launch Vehicle (NGLV) to Low Earth Orbit (LEO)?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'c969517b-9203-4790-a06b-ce74b6885cf9' WHERE question_text = 'Match the dynasties listed in Column A with the regions they primarily ruled over, as given in Column B:
 Column A: Dynasty Column B: Region' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Alloy X contains copper and zinc in ratio 3:2, and Alloy Y in ratio 4:5. If 15 kg of X and 18 kg of Y are melted together, find the ratio of copper to
 zinc in the new alloy.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two circles of radii 9 cm and 4 cm touch each other externally. Find the length of their direct common tangent.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Simplify: + ÷ ÷ − × 
 4 3 9 2 4 5' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A container holds 8 litres of oil. If 1.125 litres are removed three times, how much oil is left? 
 2 
 1' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A square pyramid has a base side of 12 cm and a slant height of 10 cm. Find its lateral surface area.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'In a circle PM and QN intersect at point O. If PM = 15 cm, find the length of OM.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Simplify: 3 +4.8÷1.2+2.5× 
 4 5' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The marked price of a cycle is ₹8,000. After two successive discounts, it is sold for ₹5,760. If the first discount is 10%, find the second discount
 rate.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'P and Q invested in a venture in the ratio 4:7. The profit was shared in the ratio 8:7. If P invested for 14 months, for how long did Q invest?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'MonTueWedThuFri 
 Appliance 
 AC 1 12 15 14 13 16 
 AC 2 18 17 19 20 18 
 What is the overall average daily unit usage for both ACs?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'When two circles do not intersect and do not touch each other, how many common tangents can be drawn?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If A : B = 4 : 9, B : C = 3 : 7 and C : D = 5 : 2, find A : B : C : D.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The average weight of 11 players is 72 kg. If the coach''s weight is excluded, the average decreases by 1 kg. What is the weight of the coach?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'If the side of a cube is tripled, what is the ratio of the new total surface area to the original, and the ratio of the new volume to the original
 volume?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A box contains ₹2, ₹1, and 50p coins in the ratio 3 : 4 : 5. If the total value is ₹250, find the number of 50p coins.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A cylinder and a cone have the same base radius and the same volume. What is the ratio of the height of the cylinder to the height of the cone?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'The circumferences of two circles are in the ratio 4:5. If the area of the larger circle is 625 sq. units, find the area of the smaller circle.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A chord of length 16 cm is at a distance of 6 cm from the center of a circle. What is the length of the radius?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A sum of money amounts to ₹13,225 in 2 years at 15% Compound Interest annually. Find the sum.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A circle of radius 12 cm has a sector with a central angle of 90°. Find the area of the minor segment formed by the chord of this sector. (π = 3.14)' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A right-angled triangle ABC (∠B = 90∘ ) has sides AB = 8 cm and BC = 15 cm. A perpendicular BD is dropped onto the hypotenuse AC. Find the
 length of AD.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A trader bought 40 kg of wheat at ₹25/kg and 30 kg at ₹35/kg. He mixed them and sold the mixture at ₹32/kg. Find his net gain or loss.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A retailer marks his goods 40% above the cost price. He allows a discount and still gains 19%. What was the discount percentage?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Two triangles △XYZ and △LMN are such that XY = LM, YZ = MN and XZ = LN. By which property are they congruent?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'A solid metallic sphere of radius 12 cm is melted to form three smaller spheres. If the radii of two spheres are 6 cm and 8 cm, find the radius of the
 third sphere.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate synonym of the given word: INTRANSIGENT' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This sequence is important because it ensures reliability and repeatability in scientific outcomes.
 2. Scientific inquiry begins by framing a testable hypothesis from an observation or question. 
 3. The information from these experiments is then evaluated to draw conclusions about the hypothesis.
 4. Next, a controlled experiment is planned and conducted to gather evidence.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word. Incorrigible' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The injured passenger was carried to the clinic by a few locals.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the most appropriate antonym of the given word. Pulchritude' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Fill in the blank with the most appropriate option: 
 Rarely ____ witnessed such unanimous agreement among reviewers.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Spot the correct spelling of an adjective related to causing hallucinations.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = 'ebcf0f4f-1a02-496c-b379-351a3a7b9715' WHERE question_text = 'Choose the correct one-word substitute for: ‘A formal division within a religious body’.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct meaning of idiom: 
 Down in the dumps' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 He chose the current route to reach the station faster.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 He suggested that, if stochastic volatility had been included, the valuation might have been more conservative.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 They said, “We are leaving for a tour.”' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Ragini insisted that she comes along with us.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Select the correct option: 
 Only after years of meticulous study could the researcher ___ the conflicting narratives of the empire’s downfall.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the correct one-word substitution for: ‘A person who renounces his religious faith’.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. Human-driven climate change, caused by greenhouse gas emissions, is disrupting global ecosystems in many ways.
 2. Polar ice melt and shrinking glaciers have accelerated, contributing to rising sea levels. 
 3. This has resulted in more frequent and severe extreme weather events such as droughts, floods, and heatwaves.
 4. Together, these impacts pose a major threat to biodiversity and human societies.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 He is good in Physics.' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 Little did the board knew (1)/ about the concealed risks (2)/ when it endorsed the acquisition (3)/ late last year. (4)/' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Change the following from active to passive: 
 Have the technicians fixed the alignment fault yet?' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    UPDATE questions SET topic_id = '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8' WHERE question_text = 'Find the part of the sentence that contains an error: 
 All that is required for the motion to succeed (1)/ are a two-thirds vote (2)/ and approval from the chairperson (3)/ to validate the decision. (4)/' AND topic_id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';

    -- 2. Delete Invalid Nodes
    -- Delete 'SSC CGL 2025 Tier I'
    DELETE FROM topics WHERE id = 'c8ae6e02-c5f5-4e24-9cc1-363e6496fc19';
    -- Delete 'Previous Year Papers'
    DELETE FROM topics WHERE id = 'f92e9d02-2e6c-410e-9f8f-096cba207491';

END $$;

COMMIT;
