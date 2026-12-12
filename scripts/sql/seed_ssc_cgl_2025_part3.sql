BEGIN;

DO $$
BEGIN

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statements about Bihu dance: 
 1. It is associated with Assam. 
 2. It celebrates the harvest season.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Statements about Bihu dance: 
 1. It is associated with Assam. 
 2. It celebrates the harvest season.', '["Only 1 correct", "Only 2 correct", "Both 1 & 2 correct", "Neither 1 nor 2 correct"]'::jsonb, 2, 'The correct answer is (C) Both 1 & 2 correct 
 Explanation: 
 • Statement 1 is correct: Bihu is the most popular folk dance of Assam, performed by both men and women.
 • Statement 2 is correct: It is intrinsically linked to the Bihu festival, which celebrates various stages of the agricultural cycle, particularly the harvest.
 • The dance is characterized by brisk steps, rapid hand movements, and rhythmic swaying of the hips. 
 • Traditional attire for Bihu includes the ''Muga Silk'' Mekhela Chador for women and ''Gamosa'' for men.
 Information Booster: 
 • Three Types of Bihu: There are three Bihu festivals in Assam: ''Rongali'' or ''Bohag Bihu'' (Spring/New Year), ''Kongali'' or ''Kati Bihu'' (Autumn), and
 ''Bhogali'' or ''Magh Bihu'' (Harvest). 
 • Instruments: Common instruments used include the Dhol (drum), Tal (cymbals), Pepa (horn made of buffalo horn), and Gogona (bamboo
 instrument). 
 • Guinness World Record: In 2023, Assam created a world record by having over 11,000 Bihu dancers and drummers perform together at a single
 venue. 
 Additional Knowledge: 
 • Sattriya: While Bihu is a folk dance, Sattriya is the Classical dance form of Assam, introduced by the saint Srimanta Sankardev.
 • Other Harvest Dances: Examples include Bhangra (Punjab), Pongal (Tamil Nadu celebrations), and Onam (Kerala), each having its own unique
 cultural identity.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who received the Padma Shri for promoting traditional Puppetry art in Rajasthan?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Who received the Padma Shri for promoting traditional Puppetry art in Rajasthan?', '["Ram Chandra Bhatt", "Mahipat Kavi", "Shankar Lal Meghwal", "Devendra Sharma"]'::jsonb, 0, 'The correct answer is (A) Ram Chandra Bhatt 
 Explanation: 
 • Ram Chandra Bhatt is a renowned puppeteer from Jaipur, Rajasthan, who was awarded the Padma Shri for his significant contributions to the field
 of traditional arts. 
 • He belongs to a family that has been practicing the ''Kathputli'' (string puppet) art for generations.
 • He has been instrumental in taking Rajasthani puppetry to international stages, performing in numerous countries.
 • His work focuses on preserving the traditional stories while incorporating modern themes to keep the art relevant for contemporary audiences.
 Information Booster: 
 • Kathputli: It is a string puppet theater, native to Rajasthan, and is the most popular form of Indian puppetry. The word ''Kath'' means wood and
 ''Putli'' means a doll. 
 • Bhatt Community: The traditional puppeteers of Rajasthan belong to the Bhatt community, who claim divine origin for their craft.
 • Padma Awards: These are among the highest civilian honors in India, announced annually on Republic Day.
 Additional Knowledge: 
 • Mahipat Kavi (Option B): A noted puppeteer from Gujarat, known for ''Shadow Puppetry'' or Ravanchhaya, but not specifically the Rajasthan
 Padma Shri recipient in this context. 
 • Devendra Sharma (Option D): Awarded Padma Shri for his contribution to ''Nautanki'' (folk theater), not puppetry.
 • Shankar Lal Meghwal (Option C): Often associated with folk music or local crafts, but Bhatt is the primary name associated with the recent
 recognition of Rajasthani puppetry at the Padma level.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The President of India promulgates ordinances under:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The President of India promulgates ordinances under:', '["Article 110", "Article 123", "Article 356", "Article 368"]'::jsonb, 1, 'The correct answer is (B) Article 123 
 Explanation: 
 • Article 123 of the Indian Constitution grants the President the power to promulgate ordinances during the recess of Parliament.
 • These ordinances have the same force and effect as an Act of Parliament but are temporary in nature.
 • The President can only issue an ordinance when both Houses of Parliament are not in session and if he is satisfied that circumstances exist which
 render it necessary for him to take immediate action. 
 • Every ordinance must be laid before both Houses of Parliament when they reassemble and ceases to operate after six weeks from the reassembly
 unless approved earlier. 
 Information Booster: 
 • Maximum Life: The maximum life of an ordinance can be six months and six weeks (as the maximum gap between two sessions of Parliament is
 six months). 
 • Governor''s Power: Under Article 213, the Governor of a state has similar powers to promulgate ordinances when the state legislature is not in
 session. 
 • Judicial Review: The satisfaction of the President while issuing an ordinance can be challenged in court if it is proved to be mala fide.
 Additional Knowledge: 
 • Article 110 (Option A): Defines ''Money Bills'' and the special procedure regarding them in Parliament.
 • Article 356 (Option C): Deals with ''President''s Rule'' in a state in case of the failure of constitutional machinery.
 • Article 368 (Option D): Grants Parliament the power to amend the Constitution and specifies the procedure for it.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Match the feature with boundary: 1. Rift valley 2. Island arc 3. Strike-slip fault') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Match the feature with boundary: 1. Rift valley 2. Island arc 3. Strike-slip fault', '["1-Divergent, 2-Convergent, 3-Transform", "1-Convergent, 2-Transform, 3-Divergent", "1-Transform, 2-Divergent, 3-Convergent", "1-Divergent, 2-Transform, 3-Convergent"]'::jsonb, 0, 'The correct answer is (A) 1-Divergent, 2-Convergent, 3-Transform 
 Explanation: 
 • Divergent Boundary (1): Occurs where plates pull apart. This stretching of the crust creates Rift Valleys (e.g., East African Rift) and mid-ocean
 ridges. 
 • Convergent Boundary (2): Occurs where plates collide. When two oceanic plates or an oceanic and continental plate converge, subduction
 occurs, leading to the formation of volcanic Island Arcs (e.g., Japan or Aleutian Islands). 
 • Transform Boundary (3): Occurs where plates slide past each other horizontally. This movement creates Strike-slip faults (e.g., the San Andreas
 Fault). 
 Information Booster: 
 • Plate Tectonics: This theory describes the large-scale motion of seven large plates and the movements of a larger number of smaller plates of
 Earth''s lithosphere. 
 • Asthenosphere: The lithospheric plates float on the semi-fluid layer below them called the asthenosphere.
 • Seismicity: Transform boundaries are famous for shallow-focus earthquakes, while subduction zones (convergent) can produce the deepest and
 most powerful earthquakes. 
 Additional Knowledge: 
 • Fold Mountains: Formed at continental-continental convergent boundaries (e.g., the Himalayas). 
 • Sea-floor Spreading: A process that occurs at divergent boundaries in the ocean, creating new oceanic crust.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the statements: 1. Finance Commission is constituted every five years. 2. It is mentioned under Article 280.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Consider the statements: 1. Finance Commission is constituted every five years. 2. It is mentioned under Article 280.', '["Only 1", "Only 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 
 Explanation: 
 • Statement 1 is correct: The Finance Commission is a constitutional body that is usually constituted by the President of India every five years or at
 such earlier time as the President considers necessary. 
 • Statement 2 is correct: Article 280 of the Indian Constitution provides for a Finance Commission to recommend the distribution of financial
 resources between the Union and the States. 
 • Its recommendations are advisory in nature and not binding on the government. 
 • The commission consists of a chairman and four other members appointed by the President. 
 Information Booster: 
 • 16th Finance Commission: Recently, the government constituted the 16th Finance Commission with Arvind Panagariya as its Chairman.
 • Core Function: The main job is to define the vertical and horizontal tax devolution (how much money goes to states and how it''s divided among
 them). 
 • Qualifications: The Constitution authorizes Parliament Ctoo pdyertiegrhmt i©ne 2 t0h2e6 q Audaldifaic2a4t7ions of members of the commission and the manner of their
 selection. 
 Additional Knowledge: 
 • Article 281: Requires the President to lay the recommendations of the Finance Commission before each House of Parliament.
 • State Finance Commission: Under Articles 243-I and 243-Y, the Governor of a state constitutes a State Finance Commission every five years to
 review the financial position of Panchayats and Municipalities.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following is a classical percussion instrument strongly associated with Andhra Pradesh?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following is a classical percussion instrument strongly associated with Andhra Pradesh?', '["Ghatam", "Santoor", "Rabab", "Algoza"]'::jsonb, 0, 'The correct answer is (A) Ghatam 
 Explanation: 
 • The Ghatam is one of the most ancient percussion instruments of India, essentially a clay pot with a narrow mouth.
 • It is a staple in Carnatic music performances, which is the classical music tradition predominant in South Indian states including Andhra Pradesh,
 Telangana, Tamil Nadu, and Karnataka. 
 • The player uses the fingers, thumbs, palms, and heels of the hands to strike the outer surface of the pot.
 • While it is used across South India, it has deep roots and famous exponents from the Telugu-speaking regions and Tamil Nadu.
 Information Booster: 
 • Material: A Ghatam is not an ordinary pot; it is made of special clay baked with iron filings to give it a sharp, metallic ring.
 • Adi Tala: It is often used to provide rhythmic accompaniment alongside the Mridangam. 
 • Famous Players: T.H. ''Vikku'' Vinayakram is perhaps the most world-renowned Ghatam player. 
 Additional Knowledge: 
 • Santoor (Option B): A stringed instrument associated with the folk music of Jammu and Kashmir. 
 • Rabab (Option C): A stringed instrument (lute) popular in Afghanistan and North-Western India (Punjab/Kashmir).
 • Algoza (Option D): A double flute used in Punjabi and Sindhi folk music, not a percussion instrument.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'How many storeys are there in the main vimana (tower) of the Brihadeeswara Temple at Thanjavur?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'How many storeys are there in the main vimana (tower) of the Brihadeeswara Temple at Thanjavur?', '["9", "11", "13", "15"]'::jsonb, 2, 'The correct answer is (C) 13 
 Explanation: 
 • The Brihadeeswara Temple, also known as Rajarajeswaram, features a massive pyramidal tower known as the ''Vimana''.
 • This Vimana rises to a height of about 66 meters (216 feet) and consists of 13 tapering storeys (talas).
 • At the top of the tower sits a single block of granite stone called the ''Kumbam'' or ''Shikhara'', which is estimated to weigh around 80 tons.
 • Built by Raja Raja Chola I between 1003 and 1010 AD, it is a masterpiece of Dravidian architecture.
 Information Booster: 
 • UNESCO World Heritage Site: It is part of the ''Great Living Chola Temples'' UNESCO site. 
 • Shadow Mystery: A popular claim is that the Vimana does not cast a shadow on the ground at noon during any part of the year, though this is a
 subject of much debate and observation. 
 • Nandi: The temple also features one of the largest monolithic statues of Nandi (the sacred bull) in India at the entrance.
 Additional Knowledge: 
 • Dravidian Style: Characteristic features include the Vimana (main tower), Gopurams (gateways), and large temple tanks.
 • Material: The temple is made entirely of granite, which was not locally available and had to be transported from at least 60 km away.
 • Inscriptions: The walls are covered with detailed inscriptions recording the gifts given to the temple and the administrative details of the Chola
 empire.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who is the author of the novel ‘The Guide’?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Who is the author of the novel ‘The Guide’?', '["R.K. Narayan", "Khushwant Singh", "Chetan Bhagat", "Vikram Seth"]'::jsonb, 0, 'The correct answer is (A) R.K. Narayan 
 Explanation: 
 • ‘The Guide’ is a 1958 novel written in English by the legendary Indian author R.K. Narayan. 
 • Set in the fictional town of Malgudi, the story revolves around Raju, a tour guide who undergoes a spiritual transformation to become a spiritual
 guru and eventually a martyr. 
 • The novel brought R.K. Narayan the Sahitya Akademi Award in 1960, making it the first English work to receive this prestigious honor.
 • It was later adapted into a highly successful 1965 film starring Dev Anand and Waheeda Rehman. 
 Information Booster: 
 • Malgudi: This fictional South Indian town is the setting for almost all of Narayan''s works, symbolizing the simplicity and complexity of Indian life.
 • Sahitya Akademi: Narayan was one of the earliest Indian writers in English to gain international fame, alongside Raja Rao and Mulk Raj Anand.
 • Style: His writing is known for its irony, humor, and keen observation of the middle-class social structure.
 Additional Knowledge: 
 • Khushwant Singh (Option B): Best known for his novel ‘Train to Pakistan’, which depicts the partition of India in 1947.
 • Chetan Bhagat (Option C): A contemporary author known for commercial fiction like ‘Five Point Someone’ and ‘2 States’.
 • Vikram Seth (Option D): Famous for his massive novel ‘A Suitable Boy’, one of the longest novels ever published in a single volume in English.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the main objective of the International Solar Alliance?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'What is the main objective of the International Solar Alliance?', '["Promote nuclear energy", "Encourage solar energy adoption globally", "Regulate oil prices", "Fund coal projects"]'::jsonb, 1, 'The correct answer is (B) Encourage solar energy adoption globally 
 Explanation: 
 • The International Solar Alliance (ISA) is an action-oriented, member-driven, collaborative platform for increased deployment of solar energy
 technologies. 
 • Its primary goal is to help developing countries reduce their carbon footprint and increase energy access by making solar energy affordable and
 scalable. 
 • It focuses on mobilizing more than $1,000 billion of investment needed by 2030 for the massive deployment of solar energy.
 • It aims to reduce the cost of finance and the cost of solar technology through collective demand aggregation.
 Information Booster: 
 • Origin: Launched by the Prime Minister of India and the President of France on 30 November 2015 at the COP21 in Paris.
 • Headquarters: The ISA is headquartered in Gurugram, Haryana, India, making it the first international intergovernmental organization
 headquartered in India. 
 • Membership: Initially launched for ''Suryaputra'' countries (located between the Tropics), membership is now open to all UN member states.
 Additional Knowledge: 
 • Nuclear Energy (Option A): This is promoted by organizations like the International Atomic Energy Agency (IAEA), not the ISA.
 • Oil Prices (Option C): Regulating oil prices and production is the primary function of OPEC (Organization of the Petroleum Exporting Countries).
 • Coal Projects (Option D): Global climate goals are currently focused on phasing out coal rather than funding new projects, which is opposite to
 the ISA''s mission.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which biomolecule forms the basic structure of enzymes?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which biomolecule forms the basic structure of enzymes?', '["Lipids", "Proteins", "Carbohydrates", "Nucleic acids"]'::jsonb, 1, 'The correct answer is (B) Proteins 
 Explanation: 
 • Enzymes are biological catalysts that speed up chemical reactions in living organisms without being consumed in the process.
 • Almost all enzymes are made of proteins, which are long chains of amino acids folded into specific three-dimensional shapes.
 • The ''active site'' of an enzyme is a specific region where substrate molecules bind and undergo a chemical reaction.
 • The shape of an enzyme is crucial; if it is denatured (unfolded) by heat or pH changes, it loses its catalytic activity.
 Information Booster: 
 • Ribozymes: While most enzymes are proteins, some RNA molecules also act as catalysts; these are called ribozymes.
 • Specificity: Enzymes are highly specific, meaning each enzyme typically catalyzes only one particular reaction (Lock and Key hypothesis).
 • Cofactors: Some enzymes require non-protein components called cofactors (like metal ions) or coenzymes (like vitamins) to function.
 Additional Knowledge: 
 • Lipids (Option A): These include fats and oils and are primarily used for energy storage and forming cell membranes.
 • Carbohydrates (Option C): These are sugars and starches used for immediate energy (glucose) and structural support in plants (cellulose).
 • Nucleic acids (Option D): DNA and RNA are nucleic acids responsible for storing and transferring genetic information.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which district–state pair is correctly matched for bauxite reserves?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which district–state pair is correctly matched for bauxite reserves?', '["Koraput \u2013 Odisha", "Gaya \u2013 Bihar", "Jalgaon \u2013 Maharashtra", "Hisar \u2013 Haryana"]'::jsonb, 0, 'The correct answer is (A) Koraput – Odisha 
 Explanation: 
 • Odisha is the leading producer of Bauxite in India, accounting for over 50% of the country''s total production.
 • The Koraput district, specifically the Panchpatmali deposits, is home to one of the largest bauxite mines in Asia (operated by NALCO).
 • Bauxite is the primary ore used to produce Aluminum. 
 • Other major bauxite-producing areas in Odisha include Rayagada, Kalahandi, and Sambalpur. 
 Information Booster: 
 • Bauxite Formation: It is formed by the decomposition of a wide variety of rocks rich in aluminum silicates under tropical climatic conditions.
 • States: After Odisha, other major producers are Gujarat (Jamnagar/Kutch), Jharkhand (Lohardaga), and Chhattisgarh (Amarkantak plateau).
 • NALCO: National Aluminium Company Limited (NALCO) has its massive refinery and smelter operations centered around the Odisha bauxite belt.
 Additional Knowledge: 
 • Gaya (Option B): Known for mica and some agricultural limestone, but not a major bauxite hub. 
 • Jalgaon (Option C): Famous for bananas and gold trade, not bauxite mining. 
 • Hisar (Option D): An industrial and agricultural hub in Haryana, which lacks significant metallic mineral reserves like bauxite.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The average height of 15 students is 160 cm. If two students leave, the new average becomes 159 cm. What is the average height of the two
 students who left?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The average height of 15 students is 160 cm. If two students leave, the new average becomes 159 cm. What is the average height of the two
 students who left?', '["164.5 cm", "166.5 cm", "168.5 cm", "170.5 cm"]'::jsonb, 1, 'Given: 
 Average height of 15 students = 160 
 Number of students = 15 
 New average height = 159 
 Remaining students = 13 
 Formula Used: 
 Total = Average×Number 
 Solution: 
 15×160 = 2400 
 13×159 = 2067 
 2400−2067 = 333 
 333 
 Average of two students = = 166.5 
 2 
 Final Answer: 
 166.5 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If P : Q = 5 : 3, Q : R = 4 : 7, and R : S = 2 : 3, find the ratio P : S.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If P : Q = 5 : 3, Q : R = 4 : 7, and R : S = 2 : 3, find the ratio P : S.', '["20 : 63", "40 : 63", "35 : 72", "15 : 28"]'::jsonb, 1, 'Given: 
 P : Q = 5 : 3,Q : R = 4 : 7,R : S = 2 : 3 
 Formula Used: 
 A : B = x : y,B : C = m : n => A : C = xm : yn 
 Solution: 
 P : Q = 5 : 3 => 20 : 12 
 Q : R = 4 : 7 => 12 : 21 
 ∴ P : R = 20 : 21 
 R : S = 2 : 3 => 42 : 63 
 P : R = 40 : 42 
 ∴ P : S = 40 : 63 
 Final Answer: 
 P : S = 40 : 63 
 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '5 7 
 Simplify: 2.5+ − ×2.4 
 ( 8 ) (4 )') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', '5 7 
 Simplify: 2.5+ − ×2.4 
 ( 8 ) (4 )', '["5.5656", "6.2225", "7.0625", "8.0625"]'::jsonb, 0, 'Given: 
 2 
 5 7 
 2.5+ − ×2.4 
 ( 8 ) (4 ) 
 Solution: 
 2 
 2 
 5 5 7 12 
 + − × 
 (2 8 ) (4 5 ) 
 2 
 20 5 84 
 = + − 
 ( 8 8 ) (20 ) 
 2 
 25 21 
 = − 
 ( 8 ) 5 
 625 21 
 = − 
 64 5 
 3125 1344 
 = − 
 320 320 
 1781 
 = 
 320 
 = 5.565625', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Table: Quarterly Revenue. 
 Item Q1Q2Q3Q4 
 Product A45555060 
 Product B70726875 
 What is the average quarterly revenue of Product B?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Table: Quarterly Revenue. 
 Item Q1Q2Q3Q4 
 Product A45555060 
 Product B70726875 
 What is the average quarterly revenue of Product B?', '["Rs. 71.25 lakhs", "Rs. 71.5 lakhs", "Rs. 72 lakhs", "Rs. 72.5 lakhs"]'::jsonb, 0, 'Given: 
 Q1 = 70,Q2 = 72,Q3 = 68,Q4 = 75 
 Formula Used: 
 Sum of observations 
 Average = 
 Number of observations 
 Solution: 
 70+72+68+75 = 285 
 Number of quarters = 4 
 285 
 Average = = 71.25 
 4 
 Final Answer: 
 71.25 
 9 18 8 4', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Simplify: ÷ × ÷ 
 (4 7 ) (3 9 )') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Simplify: ÷ × ÷ 
 (4 7 ) (3 9 )', '["21/4", "7/2", "9/2", "4/3"]'::jsonb, 0, 'Given: 
 9 18 8 4 
 ÷ × ÷ 
 (4 7 ) (3 9 ) 
 Solution: 
 9 18 8 4 
 ÷ × ÷ 
 (4 7 ) (3 9 ) 
 9 7 8 4 
 = × × ÷ 
 (4 18 ) (3 9 ) 
 63 8 4 
 = × ÷ 
 72 (3 9 ) 
 7 8 9 
 = × × 
 8 (3 4 ) 
 7 72 
 = × 
 8 12 
 7 
 = ×6 
 8 
 42 
 = 
 8 
 21 
 = 
 4', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A circular disc of radius 6 cm is inscribed in a square. What is the approximate area of the remaining portion of the square?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A circular disc of radius 6 cm is inscribed in a square. What is the approximate area of the remaining portion of the square?', '["28.30 cm\u00b2", "45.75 cm\u00b2", "30.96 cm\u00b2", "72.50 cm\u00b2"]'::jsonb, 2, 'Given: 
 r = 6 
 Formula Used: 
 Side of square = 2r 
 Area of square = a2 
 Area of circle = πr2 
 Solution: 
 a = 2×6 = 12 
 Area of square = 122 = 144 
 Area of circle = π ×62 = 36π 
 36×3.14 = 113.04 
 Remaining area = 144−113.04 = 30.96 
 Final Answer: 
 30.96 cm2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A manufacturer offers a product to a retailer at a 25% discount on the marked price. An additional shipping charge of 8% is applied. The retailer
 sells for Rs. 2400 more, earning a 35% profit. What was the original marked price?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A manufacturer offers a product to a retailer at a 25% discount on the marked price. An additional shipping charge of 8% is applied. The retailer
 sells for Rs. 2400 more, earning a 35% profit. What was the original marked price?', '["Rs. 8,465.60", "Rs. 9,127.45", "Rs. 10,050.76", "Rs. 11,254.90"]'::jsonb, 0, 'Given: 
 Discount = 25% 
 Shipping charge = 8% 
 Profit % = 35% 
 Profit = 2400 
 Formula Used: 
 d 
 Discounted Price = MP 1− 
 ( 100 ) 
 s 
 CP = Discounted Price 1+ 
 ( 100 ) 
 Profit % 
 Profit = CP× 
 100 
 Solution: 
 Let MP = M 
 Discounted Price = 0.75M 
 CP = 0.75M ×1.08 = 0.81M 
 0.35×CP = 2400 
 2400 
 CP = = 6857.14 
 0.35 
 0.81M = 6857.14 
 6857.14 
 M = = 8465.6 
 0.81 
 Final Answer: 
 Marked Price = ₹8465.6', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'How many smaller hemispheres with radius 4 cm can be formed by melting a hemisphere with radius 16 cm?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'How many smaller hemispheres with radius 4 cm can be formed by melting a hemisphere with radius 16 cm?', '["16", "32", "48", "64"]'::jsonb, 3, 'Given: 
 R = 16 
 r = 4 
 Concept Used: 
 Volume remains constant during melting 
 Formula Used: 
 2 
 V = πr3 
 3 
 Solution: 
 2 2 
 π(16)3 = n× π(4)3 
 3 3 
 3 
 16 
 n = 
 ( 4 ) 
 n = 43 
 n = 64 
 Final Answer: 
 64', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A cone and a hemisphere have the same radius. Their combined height is 24 cm. If both have equal volumes, find the radius.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A cone and a hemisphere have the same radius. Their combined height is 24 cm. If both have equal volumes, find the radius.', '["8 cm", "9 cm", "10 cm", "12 cm"]'::jsonb, 0, 'Given: 
 Cone and hemisphere have same radius r 
 Combined height = 24 
 Volumes are equal 
 Concept Used: 
 Volume of cone and hemisphere 
 Formula Used: 
 1 
 V = πr2h 
 c 
 3 
 2 
 V = πr3 
 h 
 3 
 Solution: 
 1 2 
 πr2h = πr3 
 3 3 
 h = 2r 
 h+r = 24 
 2r+r = 24 
 3r = 24 
 r = 8 
 Final Answer: 
 8 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A trader buys 8 items for the price of 5 items. If he sells each item at a 5% discount on its marked price, what is his profit percentage?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A trader buys 8 items for the price of 5 items. If he sells each item at a 5% discount on its marked price, what is his profit percentage?', '["56%", "58%", "60%", "52%"]'::jsonb, 3, 'Given: 
 8 items bought for the price of 5 items 
 Discount = 5% 
 Formula Used: 
 Discount 
 SP = MP 1− 
 ( 100 ) 
 Solution: 
 Let MP of 1 item = 100 
 95 
 SP of 1 item = 100× = 95 
 100 
 CP of 8 items = 5×100 = 500 
 SP of 8 items = 8×95 = 760 
 Profit = 760−500 = 260 
 260 
 Profit % = ×100 = 52% 
 500 
 Final Answer: 
 52%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A tank contains 120 liters of pure juice. 15 liters are drawn and replaced by water twice. What is the ratio of juice to water in the final mixture?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A tank contains 120 liters of pure juice. 15 liters are drawn and replaced by water twice. What is the ratio of juice to water in the final mixture?', '["49 : 15", "81 : 39", "73 : 47", "65 : 55"]'::jsonb, 0, 'Given: 
 Total quantity = 120 
 Quantity replaced each time = 15 
 Number of operations = 2 
 Formula Used: 
 x n 
 Final quantity = V 1− 
 ( V ) 
 Solution: 
 15 
 120 1− = 105 
 ( 120 ) 
 15 11025 
 105 1− = = 91.875 
 ( 120 ) 120 
 Water = 120−91.875 = 28.125 
 91.875 : 28.125 = 49 : 15 
 Final Answer: 
 49 : 15', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In how many years will Rs. 80,000 become Rs. 1,06,480 at 10% compound interest per annum?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In how many years will Rs. 80,000 become Rs. 1,06,480 at 10% compound interest per annum?', '["3", "4", "5", "7"]'::jsonb, 0, 'Given: 
 P = 80000 
 A = 106480 
 R = 10% 
 Time = n years 
 Formula Used: 
 n 
 R 
 A = P 1+ 
 ( 100 ) 
 Solution: 
 n 
 10 
 106480 = 80000 1+ 
 ( 100 ) 
 106480 = 80000(1.1)n 
 106480 
 106480 
 = (1.1)n 
 80000 
 1.331 = (1.1)n 
 1.13 = 1.331 
 n = 3 
 Final Answer: 
 3 years', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The ratio of profit to the cost price of an item is 3 : 8. What is the ratio of selling price to profit?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The ratio of profit to the cost price of an item is 3 : 8. What is the ratio of selling price to profit?', '["11 : 3", "9 : 4", "7 : 5", "12 : 7"]'::jsonb, 0, 'Given: 
 Profit : Cost Price = 3 : 8 
 Formula Used: 
 SP = CP+P 
 Solution: 
 Let Profit = 3x,Cost Price = 8x 
 Selling Price = 8x+3x = 11x 
 SP : Profit = 11x : 3x = 11 : 3 
 Final Answer: 
 11 : 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two circles have radii 14 cm and 6 cm. If the length of a direct common tangent is 24 cm, what is the distance between their centers?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two circles have radii 14 cm and 6 cm. If the length of a direct common tangent is 24 cm, what is the distance between their centers?', '["9 10 cm", "8 10 cm", "12 10 cm", "8 cm"]'::jsonb, 1, 'Given: 
 R = 14 
 r = 6 
 Length of direct common tangent = 24 
 Concept Used: 
 Direct common tangent of two circles 
 Formula Used: 
 L2 = d2 −(R−r)2 
 Solution: 
 242 = d2 −(14−6)2 
 576 = d2 −64 
 d2 = 640 
 d = 640 = 8 10 
 Final Answer: 
 8 10 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A cone has a base area of 78.5 cm² and height 12 cm. What is its volume? (Use π ≈ 3.14)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A cone has a base area of 78.5 cm² and height 12 cm. What is its volume? (Use π ≈ 3.14)', '["314 cm\u00b3", "392 cm\u00b3", "471 cm\u00b3", "628 cm\u00b3"]'::jsonb, 0, 'Given: 
 Base area = 78.5 
 h = 12 
 π = 3.14 
 Formula Used: 
 1 
 Volume of a cone = ×Base Area×h 
 3 
 Solution: 
 1 
 V = ×78.5×12 
 3 
 942 
 V = 
 3 
 V = 314 
 Final Answer: 
 314 cm3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In triangle PQR, medians PX, QY, and RZ intersect at the centroid O. What is the ratio of the area of triangle PQO to the area of triangle PQR?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In triangle PQR, medians PX, QY, and RZ intersect at the centroid O. What is the ratio of the area of triangle PQO to the area of triangle PQR?', '["1 : 2", "1 : 3", "2 : 3", "1 : 4"]'::jsonb, 1, 'Given: 
 △PQR 
 Medians intersect at centroid O 
 Concept Used: 
 Centroid divides median in the ratio 2 : 1 
 Formula Used: 
 Ratio of areas = Ratio of corresponding heights 
 Solution: 
 1 
 Distance of O from PQ = distance of R from PQ 
 3 
 Triangles PQO and PQR have same base PQ 
 Area of △PQO 1 
 = 
 Area of △PQR 3 
 Final Answer: 
 1 : 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A solid metal sphere of radius 15 cm is melted and recast into 27 identical smaller spheres. What is the ratio of the surface area of the original
 sphere to the total surface area of all 27 smaller spheres?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A solid metal sphere of radius 15 cm is melted and recast into 27 identical smaller spheres. What is the ratio of the surface area of the original
 sphere to the total surface area of all 27 smaller spheres?', '["1 : 3", "1 : 6", "1 : 9", "1 : 15"]'::jsonb, 0, 'Given: 
 R = 15 
 Number of smaller spheres = 27 
 Concept Used: 
 Volume remains constant during melting 
 Formula Used: 
 4 
 V = πr3 
 3 
 S = 4πr2 
 Solution: 
 4 4 
 π(15)3 = 27× πr3 
 3 3 
 153 = 27r3 
 r3 = 125 
 r = 5 
 Surface area of original sphere = 4π(15)2 = 900π 
 Surface area of one small sphere = 4π(5)2 = 100π 
 Total surface area of 27 spheres = 2700π 
 900π : 2700π = 1 : 3 
 Final Answer: 
 1 : 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In ∆MNO, line segment LK is parallel to NO. If the ratio of area of ∆MLK to trapezoid LKNO is 9 : 40, what is the ratio of ML to LN?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In ∆MNO, line segment LK is parallel to NO. If the ratio of area of ∆MLK to trapezoid LKNO is 9 : 40, what is the ratio of ML to LN?', '["3 : 4", "3 : 7", "4 : 5", "4 : 9"]'::jsonb, 0, 'Given: 
 △MNO 
 LK ∥ NO 
 Area of △MLK : Area of trapezoid LKNO = 9 : 40 
 Concept Used: 
 Ratio of areas of similar triangles equals square of ratio of sides 
 Formula Used: 
 2 
 Area of smaller triangle Corresponding side 
 = 
 Area of whole triangle ( Whole side ) 
 Solution: 
 Let area of △MLK = 9x 
 Area of trapezoid LKNO = 40x 
 Area of △MNO = 49x 
 Area of △MLK 9 
 = 
 Area of △MNO 49 
 2 
 ML 9 
 = 
 (MN ) 49 
 ML 3 
 = 
 MN 7 
 LN = MN −ML 
 ML : LN = 3 : 4 
 Final Answer: 
 3 : 4', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A right triangle has sides 5, 12, and 13. A smaller similar triangle is inscribed with a perimeter of 10. What is its area?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A right triangle has sides 5, 12, and 13. A smaller similar triangle is inscribed with a perimeter of 10. What is its area?', '["2.5", "3.33", "5", "7.5"]'::jsonb, 1, 'Given: 
 Sides of right triangle = 5,12,13 
 Perimeter of original triangle = 30 
 Perimeter of smaller triangle = 10 
 Concept Used: 
 Ratio of perimeters equals ratio of sides 
 Ratio of areas equals square of ratio of sides 
 Formula Used: 
 P S 
 1 1 
 = 
 P S 
 2 2 
 A S 2 
 1 1 
 = 
 A (S ) 
 2 2 
 1 
 Area = ab 
 2 
 Solution: 
 10 1 
 = 
 30 3 
 1 
 Ratio of sides = 
 3 
 1 
 Area of original triangle = ×5×12 = 30 
 2 
 2 
 1 1 
 Ratio of areas = = 
 (3 ) 9 
 1 10 
 Area of smaller triangle = 30× = 
 9 3 
 Final Answer: 
 10 
 = 3.33 
 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '3 1 
 Simplify: 2.5+ ÷ 3.5− +0.75 
 (( 5) ( 4 ))') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', '3 1 
 Simplify: 2.5+ ÷ 3.5− +0.75 
 (( 5) ( 4 ))', '["1.3714", "1.7038", "3.1429", "4.1429"]'::jsonb, 1, 'Given: 
 3 1 
 2.5+ ÷ 3.5− +0.75 
 (( 5 ) ( 4 )) 
 Solution: 
 5 3 7 1 3 
 + ÷ − + 
 ((2 5 ) (2 4 )) 4 
 25 6 14 1 3 
 = + ÷ − + 
 ((10 10 ) ( 4 4 )) 4 
 31 13 3 
 = ÷ + 
 (10 4 ) 4 
 31 4 3 
 = × + 
 (10 13 ) 4 
 124 3 
 = + 
 130 4 
 62 3 
 = + 
 65 4 
 248 195 
 248 195 
 = + 
 260 260 
 443 
 = 
 260 
 ≈ 1.7038', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A container holds three liquids X, Y, and Z in the ratio 3 : 4 : 5. If 8 liters of X, 10 liters of Y, and a certain amount of Z are added, the new ratio
 becomes 7 : 9 : 12 . Find the quantity (in liters) of Z added.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A container holds three liquids X, Y, and Z in the ratio 3 : 4 : 5. If 8 liters of X, 10 liters of Y, and a certain amount of Z are added, the new ratio
 becomes 7 : 9 : 12 . Find the quantity (in liters) of Z added.', '["11 liters", "14 liters", "16 liters", "18 liters"]'::jsonb, 1, 'Given: 
 X : Y : Z = 3 : 4 : 5 
 X = 8,Y = 10,Z = x 
 New ratio = 7 : 9 : 12 
 Formula Used: 
 a : b : c => ka : kb : kc 
 Solution: 
 X = 3k,Y = 4k,Z = 5k 
 3k +8,4k +10,5k +x 
 3k +8 7 
 = 
 4k +10 9 
 9(3k +8) = 7(4k +10) 
 27k +72 = 28k +70 
 k = 2 
 3k +8 7 
 = 
 5k +x 12 
 14 7 
 = 
 10+x 12 
 10+x = 24 
 x = 14 
 Final Answer: 
 Z = 14 liters', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Priya started a business with Rs. 75,000. Ravi joined 6 months later with Rs. 50,000. At what ratio will they share the profit after two years?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Priya started a business with Rs. 75,000. Ravi joined 6 months later with Rs. 50,000. At what ratio will they share the profit after two years?', '["2 : 5", "5 : 4", "2 : 1", "9 : 7"]'::jsonb, 2, 'Given: 
 Priya’s investment = 75000 
 Time = 24 months 
 Ravi’s investment = 50000 
 Time = 18 months 
 Concept Used: 
 Profit is proportional to investment × time 
 Formula Used: 
 Profit Ratio = I T : I T 
 1 1 2 2 
 Solution: 
 75000×24 = 1800000 
 50000×18 = 900000 
 1800000 : 900000 = 2 : 1 
 Final Answer: 
 2 : 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The distance between two circle centers is d. The lengths of direct and transverse common tangents are L and M respectively. If L² + M² = 320 and
 sum of squares of radii is 160, what is d?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The distance between two circle centers is d. The lengths of direct and transverse common tangents are L and M respectively. If L² + M² = 320 and
 sum of squares of radii is 160, what is d?', '["12", "8\u221a5", "10\u221a5", "14"]'::jsonb, 1, 'Given: 
 L2 +M2 = 320 
 r2 +r2 = 160 
 1 2 
 Formula Used: 
 L2 = d2 −(r −r )2 
 1 2 
 M2 = d2 −(r +r )2 
 1 2 
 L2 +M2 = 2d2 −2(r2 +r2) 
 1 2 
 Solution: 
 320 = 2d2 −2(160) 
 320 = 2d2 −320 
 2d2 = 640 
 d2 = 320 
 d = 320 = 8 5 
 Final Answer: 
 8 5', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two parallel chords measuring 20 cm and 14 cm exist on the same side of center. The distance between them is 3 cm. What is the radius?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two parallel chords measuring 20 cm and 14 cm exist on the same side of center. The distance between them is 3 cm. What is the radius?', '["143 cm", "140 cm", "149 cm", "134 cm"]'::jsonb, 2, 'Given: 
 Lengths of chords = 20,14 
 Distance between chords = 3 
 Concept Used: 
 Perpendicular from center bisects a chord 
 Formula Used: 
 r2 = d2 +a2 
 Solution: 
 Let distance of 20 cm chord from center = x 
 Distance of 14 cm chord from center = x+3 
 20 14 
 = 10, = 7 
 2 2 
 r2 = x2 +102 
 r2 = (x+3)2 +72 
 x2 +100 = x2 +6x+58 
 6x = 42 
 x = 7 
 r2 = 49+100 = 149 
 r = 149 
 Final Answer: 
 149 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the area of a segment formed by a chord in a circle of radius 10 cm, when the angle subtended at center is 120°?
 100π') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the area of a segment formed by a chord in a circle of radius 10 cm, when the angle subtended at center is 120°?
 100π', '["\u221225 3 \n 3 \n 100\u03c0", "\u221250 3 \n 3", "50\u03c0 - 25\u221a3", "50\u03c0 - 50\u221a3"]'::jsonb, 0, 'Given: 
 r = 10 
 θ = 120∘ 
 Concept Used: 
 Area of segment = Area of sector−Area of triangle 
 Formula Used: 
 θ 
 Sector area = πr2 
 360∘ 
 1 
 Triangle area = r2sinθ 
 2 
 Solution: 
 120 100π 
 Sector area = π ×102 = 
 360 3 
 3 
 sin120∘ = 
 2 
 1 3 
 Triangle area = ×100× = 25 3 
 2 2 
 100π 
 Segment area = −25 3 
 3 
 Final Answer: 
 100π 
 −25 3 
 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 She do not understand this concept properly.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 She do not understand this concept properly.', '["do not understood", "does not understand", "did not understands", "is not understand"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: The subject of the sentence is She, which is a third person singular subject. In the simple present tense, when the subject is third person
 singular (he/she/it or a singular noun), the auxiliary verb used in negative sentences is does not (not do not). The main verb then remains in its base
 form. 
 Therefore, the correct replacement is: does not understand. 
 Grammatical rule used: 
 Simple Present (Negative): Subject (3rd person singular) + does not + base verb 
 Simple Present (Negative): I/We/You/They + do not + base verb 
 Example (rule based): He does not like noise. 
 Why other options are incorrect: 
 A: “do not understood” is incorrect because after do/does, the verb must be in base form, not past form.
 C: “did not understands” is incorrect because with did not, the verb must be base form (understand), not understands.
 D: “is not understand” is incorrect because after is, we need understanding (continuous) or a correct structure; “is not understand” is
 ungrammatical. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitution for: ‘The practice of spying to obtain secret information.’') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct one-word substitution for: ‘The practice of spying to obtain secret information.’', '["Diplomacy", "Espionage", "Arbitration", "Mediation"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: The practice of spying to obtain secret information, especially for political or military purposes, is called Espionage. It involves covert
 observation, intelligence gathering, and secret operations. 
 Espionage (Hindi meaning: जासूसी) refers to spying activities conducted to collect confidential information.
 Example: The agency arrested the officer for espionage and leaking classified files. 
 Meanings of the given other options: 
 A Diplomacy: Managing international relations through negotiation (कू टनीित). 
 C Arbitration: Settlement of a dispute by a neutral third party (मध्यस्थ िनणय/पंचाट). 
 D Mediation: Intervention to help settle a dispute (मध्यस्थता). 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: CALLOUS') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: CALLOUS', '["Restless", "Uneasy", "Alarmed", "Unconcerned"]'::jsonb, 3, 'The correct option is (d). 
 Explanation: The word callous means emotionally insensitive or showing no sympathy for others’ suffering. A callous person appears indifferent and
 does not feel concerned about pain or hardship of others. 
 Given word: Callous (Hindi meaning: िनदयी/भावनाहीन). It describes someone who is hard-hearted and lacks compassion.
 Example: His callous remarks hurt the team members who were already stressed. 
 Correct answer word: Unconcerned (Hindi meaning: बेपरवाह/अिचंितत). It means not worried and not showing care or interest, which matches the
 sense of emotional indifference. 
 Example: She remained unconcerned about the criticism and continued her work calmly. 
 Synonyms: indifferent, insensitive, heartless, unfeeling. 
 Antonyms: compassionate, sensitive, caring, sympathetic. 
 Meanings of all the other given options: 
 A Restless: Unable to rest; uneasy and constantly moving (बेचैन/अस्थर). 
 B Uneasy: Slightly worried or uncomfortable (असहज/िचंितत). 
 C Alarmed: Suddenly frightened or worried (घबराया हुआ). 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: Hold at arm’s length') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: Hold at arm’s length', '["To treat someone warmly", "To keep someone at a distance", "To imitate someone closely", "To support someone openly"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: The idiom “hold at arm’s length” means to keep someone emotionally or socially distant, not allowing closeness or intimacy. It suggests
 a deliberate effort to avoid becoming too friendly or too involved with a person. 
 Given idiom: Hold at arm’s length (Hindi meaning: दूरी बनाकर रखना / नज़दीक न आने देना). 
 Example: After the argument, she decided to hold him at arm’s length and avoid personal conversations.
 Other related idioms and their meanings: 
 Keep someone at bay: To prevent someone from coming closer or interfering (िकसी को पास न आने देना).
 Give someone the cold shoulder: To ignore someone deliberately (जानबूझकर अनदेखा करना). 
 Keep one’s distance: To stay away from someone (दूरी बनाए रखना). 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitute for: ‘Fear of closed spaces.’') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Choose the correct one-word substitute for: ‘Fear of closed spaces.’', '["Claustrophobia", "Arachnophobia", "Acrophobia", "Hydrophobia"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: The fear of closed or confined spaces is called Claustrophobia. A person with claustrophobia experiences anxiety in elevators, small
 rooms, crowded trains, or any tightly enclosed area. 
 Claustrophobia (Hindi meaning: बंद जगहो ंका डर) is a specific phobia related to confinement. 
 Example: Due to claustrophobia, he avoided travelling in crowded lifts. 
 Meanings of the given other options: 
 B Arachnophobia: Fear of spiders (मकिड़यो ंका डर). 
 C Acrophobia: Fear of heights (ऊँ चाई का डर). 
 D Hydrophobia: Fear of water; also associated with rabies symptoms (पानी का डर). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Spot the correct spelling of adjective ‘relating to the nervous system’.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Spot the correct spelling of adjective ‘relating to the nervous system’.', '["Neuroligical", "Neurological", "Neuroligecal", "Neurolojjical"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: The adjective that means “relating to the nervous system” is correctly spelled as Neurological. It comes from the noun neurology (the
 study of the nervous system) and follows the correct spelling pattern with the suffix -ical. 
 Correct spelling: Neurological (Hindi meaning: तंित्रका-तंत्र से संबंिधत). It refers to anything connected with the brain, nerves, or the nervous system.
 Example: The doctor conducted a neurological examination to check nerve function. 
 Meanings of all the given options: 
 A Neuroligical: Incorrect spelling (no standard meaning) (Hindi: गलत वतनी). 
 B Neurological: Relating to the nervous system (तंित्रका-तंत्र से संबंिधत). 
 C Neuroligecal: Incorrect spelling (no standard meaning) (Hindi: गलत वतनी). 
 D Neurolojjical: Incorrect spelling (no standard meaning) (Hindi: गलत वतनी). 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 He slipped a compact umbrella into his backpack.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the sentence containing the homonym of the highlighted word: 
 He slipped a compact umbrella into his backpack.', '["The engineer designed a compact engine for small cars.", "The workers compacted the gravel before laying the tiles.", "The two nations entered a compact to share water resources.", "She wrote her report in a compact format to save space."]'::jsonb, 2, 'The correct option is (c). 
 Explanation: In the given sentence, the highlighted word compact is used as an adjective meaning small and neatly packed (Hindi: छोटा/सघन). A
 homonym is a word that has the same spelling and pronunciation but a different meaning (and often a different part of speech).
 Option (c) uses compact as a noun meaning an agreement or treaty between two parties (Hindi: समझौता/संिध). This is a different meaning of the
 same word, so it is the homonym usage. 
 Why other options are incorrect: 
 A: “compact engine” uses the same adjective meaning (small), not a different meaning. 
 B: “compacted” is a different word form (verb/past tense), not the same word with different meaning.
 D: “compact format” again uses the adjective meaning (concise/small), not the noun meaning. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This helps teams track changes and collaborate without overwriting each other’s work. 
 2. Version control systems are tools that manage code modifications over time. 
 3. A widely used example is Git, which stores snapshots of a project in repositories. 
 4. As a result, software development becomes more organized and reliable.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. This helps teams track changes and collaborate without overwriting each other’s work. 
 2. Version control systems are tools that manage code modifications over time. 
 3. A widely used example is Git, which stores snapshots of a project in repositories. 
 4. As a result, software development becomes more organized and reliable.', '["2, 1, 3, 4", "3, 2, 1, 4", "2, 3, 4, 1", "1, 2, 3, 4"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: A coherent paragraph usually begins with a general definition, then explains its benefit, then provides an example, and finally ends with
 a concluding result. 
 Sentence 2 is the best opening line because it defines what version control systems are. 
 Sentence 1 logically follows, as “This” refers to the version control system mentioned in sentence 2 and explains its practical benefit (tracking
 changes and collaboration). 
 Sentence 3 then gives a concrete example (Git) to support the explanation. 
 Sentence 4 concludes the paragraph with a result: development becomes organized and reliable. 
 Thus, the correct order is 2, 1, 3, 4. 
 How to identify the correct sequence: 
 Start with the sentence that introduces/defines the topic. 
 Place sentences with pronouns like “This/These” after the sentence they refer to. 
 Examples (“for example”, “a widely used example”) usually come after concept explanation. 
 Result/conclusion lines (“As a result”, “Therefore”) generally come at the end. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The coach said that they had played well and would win the match.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The coach said that they had played well and would win the match.', '["\"You played well and you will win the match,\" said the coach.", "\"They has played well and will win the match,\" the coach said.", "\"You had played well and would win the match,\" said the coach.", "\"They played well and they win the match,\" said the coach."]'::jsonb, 0, 'The correct option is (a). 
 Explanation: While converting indirect speech to direct speech, we reverse the narration changes: 
 they (reported as a group) can become you when the coach is addressing the team directly. 
 had played (past perfect) typically changes back to played (simple past) in direct speech when removing the backshift caused by reporting.
 would win changes back to will win. 
 Quotation marks and reporting clause are added correctly. 
 Thus, the accurate direct speech is: “You played well and you will win the match,” said the coach. 
 Why other options are incorrect: 
 B: “They has played” is grammatically incorrect (should be “have played”). 
 C: Keeps “had played” and “would win”, which remains like indirect/backshifted form, not proper direct speech.
 D: “they win” is incorrect tense; it should be “they will win”, and overall grammar is faulty. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 Hardly had the meeting begun ____ the power went out.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 Hardly had the meeting begun ____ the power went out.', '["when", "than", "then", "while"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: The construction Hardly/Scarcely/Barely + had + subject + past participle is used to show that one action happened immediately
 before another. This pattern is commonly followed by when, not “than”. 
 Here, the meaning is: as soon as the meeting began, the power went out. Therefore, when is the correct connector.
 Grammatical rule used: 
 Hardly/Scarcely/Barely (negative adverbs) cause inversion: Hardly had + subject + V3 + when + clause
 No sooner pairs with than: No sooner had + subject + V3 + than + clause 
 Example: Hardly had I reached home when it started raining. 
 Why other options are incorrect: 
 B: “than” is used with “no sooner”, not with “hardly”. 
 C: “then” indicates time sequence but does not fit this fixed correlative structure. 
 D: “while” shows simultaneity, but the sentence shows immediate succession. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 Meera said, "I can finish the task today."') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 Meera said, "I can finish the task today."', '["Meera said that she can finish the task today.", "Meera said that I could finish the task that day.", "Meera said that she could finish the task that day.", "Meera said she will finish the task today."]'::jsonb, 2, 'The correct option is (c). 
 Explanation: To convert direct speech into indirect speech, we apply the rules of narration: 
 The reporting verb is said (past), so the tense generally shifts back (if the statement is not a universal truth).
 Pronoun changes: “I” (Meera speaking) becomes she. 
 Modal change: can becomes could. 
 Time expression change: today becomes that day. 
 Thus, the correct indirect speech is: Meera said that she could finish the task that day. 
 Why other options are incorrect: 
 A: “can” and “today” are not changed; with a past reporting verb, “can” should become “could” and “today” should become “that day”.
 B: Uses “I” incorrectly; it should change to “she”. 
 D: “will” is not the correct backshift from “can” and “today” remains unchanged. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 The manager insisted (1)/ that every employee must submits the form (2)/ before the deadline (3)/ without any exceptions. (4)/') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 The manager insisted (1)/ that every employee must submits the form (2)/ before the deadline (3)/ without any exceptions. (4)/', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: The error is in part (2): “must submits”. After a modal verb such as must, can, should, may, might, will, the main verb must always be in
 its base form (V1), not in the third person singular form (V1+s/es). 
 Correct form: must submit, not must submits. 
 Correct sentence: The manager insisted that every employee must submit the form before the deadline without any exceptions.
 Grammatical rule used: 
 Modal + Base Verb: Modal verbs are followed by V1 (base form) only. 
 No “s/es/ed/ing” form is used immediately after a modal. 
 Example: She must complete the assignment today. 
 Information booster: Even if the subject is third person singular (he/she/it), after a modal we still use base form: “He must go”, not “He must goes”.
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 Were she to have submitted the files on time, (1)/ the delay could have been (2)/ avoided much sooner than it actually was, (3)/ preventing
 unnecessary confusion. (4)/') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 Were she to have submitted the files on time, (1)/ the delay could have been (2)/ avoided much sooner than it actually was, (3)/ preventing
 unnecessary confusion. (4)/', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: The sentence attempts to use an inverted conditional structure. However, the phrase “Were she to have submitted” is not the correct
 standard form for referring to a past unreal condition. 
 For a past unreal condition (third conditional), the correct inverted structure is: 
 Had + subject + past participle, ... 
 So the correct sentence should be: Had she submitted the files on time, the delay could have been avoided much sooner...
 “Were + subject + to + base verb” is generally used for hypothetical or less likely situations, usually in present/future reference (e.g., “Were I to resign,
 ...”). Mixing it with to have + V3 here makes the construction faulty for this exam-level standard pattern.
 Grammatical rule used: 
 Third Conditional (Past Unreal): If + had + V3, ... would/could/might have + V3. 
 Inversion (without if): Had + subject + V3, ... 
 Example: Had he reached earlier, he could have met the manager. 
 Therefore, part (1) contains the error. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. These solutions reduce waste by keeping materials in use for as long as possible. 
 2. As resources become scarce, industries are increasingly shifting toward a circular economy model.
 3. This approach emphasizes reuse, repair, and recycling instead of disposal. 
 4. Therefore, circular strategies are viewed as essential for sustainable growth.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. These solutions reduce waste by keeping materials in use for as long as possible. 
 2. As resources become scarce, industries are increasingly shifting toward a circular economy model.
 3. This approach emphasizes reuse, repair, and recycling instead of disposal. 
 4. Therefore, circular strategies are viewed as essential for sustainable growth.', '["1, 3, 2, 4", "2, 3, 1, 4", "3, 2, 1, 4", "2, 1, 3, 4"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: A coherent paragraph should begin with the main idea, then describe the approach, then mention its outcomes, and finally conclude
 with a result statement. 
 Sentence 2 introduces the topic and context: industries shifting toward a circular economy due to scarcity of resources.
 Sentence 3 explains what “this approach” (circular economy) focuses on: reuse, repair, recycling.
 Sentence 1 follows logically because “These solutions” refers to the reuse/repair/recycling methods in sentence 3 and states their benefit
 (reducing waste). 
 Sentence 4 concludes with “Therefore”, giving the final inference about sustainable growth. 
 Thus, the correct order is 2, 3, 1, 4. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: Utopian') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: Utopian', '["Idealistic", "Dreamlike", "Romantic", "Realistic"]'::jsonb, 3, 'The correct option is (d). 
 Explanation: The word Utopian refers to an ideal, perfect world or plan that is often impractical in real life. It is connected with unrealistic perfection
 or imagined ideal conditions. 
 Given word: Utopian (Hindi meaning: आदशवादी/काल्पिनक रूप से पूण). It describes ideas that are extremely ideal but often not practical.
 Example: His utopian plan ignored the real economic limitations of the country. 
 Correct antonym word: Realistic (Hindi meaning: यथाथवादी). It means practical and based on real facts and possibilities.
 Example: We need a realistic strategy to complete the project within the budget. 
 Synonyms: idealistic, visionary, impractical, fanciful. 
 Antonyms: realistic, practical, feasible, sensible. 
 Meanings of all the other given options: 
 A Idealistic: Having high ideals; often impractical (आदशवादी). 
 B Dreamlike: Like a dream; unreal (स्वप्न जैसा/अवास्तिवक). 
 C Romantic: Imaginative or emotional rather than practical (भावुक/कल्पनाशील). 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Change the following from active to passive: 
 Did the committee sanction the revised environmental policy?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Change the following from active to passive: 
 Did the committee sanction the revised environmental policy?', '["Has the revised environmental policy been sanctioned by the committee?", "Is the revised environmental policy being sanctioned by the committee?", "Was the revised environmental policy being sanctioned by the committee?", "Was the revised environmental policy sanctioned by the committee?"]'::jsonb, 3, 'The correct option is (d). 
 Explanation: The given sentence is in simple past tense interrogative form: Did + subject + base verb. While converting to passive, the object
 becomes the subject, and the tense must remain the same (simple past). 
 Active: Did the committee sanction the revised environmental policy? 
 Object: the revised environmental policy becomes the subject in passive. 
 Passive (Simple Past): Was + subject + V3 + by + agent 
 Hence: Was the revised environmental policy sanctioned by the committee? 
 Structure: 
 Active voice: Did + Subject + V1 + Object? 
 Passive voice: Was/Were + Object (as Subject) + V3 + by + Subject? 
 Why other options are incorrect: 
 A: “Has been sanctioned” is present perfect, but the active sentence is simple past. 
 B: “Is being sanctioned” is present continuous passive, not matching the tense. 
 C: “Was being sanctioned” suggests an ongoing past action, which the original does not indicate.
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 The consultant delivered a report, __ conclusions were supported by multiple audits, to the committee.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 The consultant delivered a report, __ conclusions were supported by multiple audits, to the committee.', '["whose", "whom", "which", "that"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: The blank requires a relative pronoun showing possession because the conclusions belong to the report. The possessive relative
 pronoun for both people and things is whose. 
 Correct sentence: The consultant delivered a report, whose conclusions were supported by multiple audits, to the committee.
 Grammatical rule used: 
 Whose is used to show ownership/possession: the report whose conclusions... 
 It can be used for things as well as people. 
 Example: I read a book whose ending was surprising. 
 Why other options are incorrect: 
 B whom: Used as an object pronoun for people, not for possession, and not for things here. 
 C which: Cannot express possession directly in this structure. 
 D that: Used for defining clauses and does not show possession; also less suitable with commas in non-defining clauses.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The suspect was thought to have been staying in a remote lodge before being arrested.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The suspect was thought to have been staying in a remote lodge before being arrested.', '["The suspect thought he was staying in a remote lodge.", "People thought the suspect stayed in a remote lodge.", "It was thought that the suspect had been staying in a remote lodge.", "Authorities thought the suspect had been staying in a remote lodge before they arrested him."]'::jsonb, 3, 'The correct option is (d). 
 Explanation: The given sentence uses an impersonal passive structure: “The suspect was thought ...”. In active voice, we must introduce an
 appropriate doer (agent) such as people/authorities/police as the subject, and convert the passive reporting verb into an active reporting verb.
 The phrase to have been staying indicates an action that was in progress before another past action (arrest). In active voice, this is best expressed
 using past perfect continuous: had been staying. 
 Also, “before being arrested” must become an active clause: before they arrested him. 
 Structure used: 
 Passive reporting: Subject + was/were thought + to have + V3 / to have been + V-ing 
 Active reporting: People/Authorities + thought + (that) + subject + had been + V-ing 
 Why other options are incorrect: 
 A: Wrong meaning because it makes the suspect the thinker, which changes the sense. 
 B: “stayed” does not correctly match the continuous idea “had been staying” and also misses the arrest clause.
 C: This remains passive/impersonal; it is not converted into active voice. 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Ravi is junior than his brother in the office.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 Ravi is junior than his brother in the office.', '["more junior than", "junior to", "junior than to", "younger than"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: The adjective junior is not followed by than. In standard English, certain comparative adjectives take the preposition to instead of “than”,
 such as junior to, senior to, superior to, inferior to, prior to. 
 Hence, the correct expression is: Ravi is junior to his brother in the office. 
 Grammatical rule used: 
 Use to after: junior, senior, superior, inferior, prior, posterior. 
 Do not use “than” with these adjectives in formal exam-standard usage. 
 Example: She is senior to me by two years. 
 Information booster / exception: In informal speech, “junior than” may be heard, but competitive exams follow the standard rule junior to.
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A says: “She is the daughter of my father’s only son.” How is the girl related to A?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A says: “She is the daughter of my father’s only son.” How is the girl related to A?', '["Sister \n Test Title / ID Exam Category Exam Test Type", "Cousin", "Mother \n 871294 Select Exam Category Select Exam Select Test Type", "Daughter \n Difficulty Level Paid Status Coming Soon Language \n Answer: D \n Select Difficulty Select Paid Status All Select Language \n Sol: Given: \n Created From Date Created To Date \n A says: \u201cShe is the daughter of my father\u2019s only son.\u201d \n mm/dd/yyyy --:-- -- mm/dd/yyyy --:-- -- Search Clear \n Mapping Exam Time Updated Created S3 Sf \n Id Id Title Language Subject Category Exams Marks (mins) At At Path Json \n From the given information blood relation diagram will be. \n 871400 871294 SSC Hindi FULL- SSC SSC 200 60 Fri, Jan 30, Tue, Dec View View \n CGL T- LENGTH CGL 2026, 30, 2025, \n I 16:24:26 01:56:21 \n Similar \n Paper \n (Held \n on 13 \n Sep \n 2025 \n S3) \n So, the girl is daughter of A. \n Thus, correct option is (d). \n 871294 871294 SSC English FULL- SSC SSC 200 60 Fri, Jan 30, Tue, Dec View View \n CGL T- LENGTH CGL 2026, 30, 2025, \n I 16:24:23 06:20:57 \n Similar \n Paper \n (Held \n Q.2 If 4 # 3 = 19 ando 6n # 1 35 = 41, then 8 # 7 = ? \n A. 63 Sep \n 2025 \n B. 65 \n C. 71 S3) \n D. 73"]'::jsonb, 2, 'Given: If 4 # 3 = 19 and 6 # 5 = 41 
 Logic: 1st number2+ 2nd number = 3rd number 
 For, 4 # 3 = 19 
 42+ 3 = 16 + 3 = 19 
 For, 6 # 5 = 41 
 62+ 5 = 36 + 5 = 41 
 Similarly, 
 8 # 7 = ? 
 82+ 7 = 64 + 7 = 71 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If LIGHT is coded as KJFIS, then HEAVY is coded as?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If LIGHT is coded as KJFIS, then HEAVY is coded as?', '["GEZWX", "GFZWX", "GFZXX", "GFYWX"]'::jsonb, 1, 'Given: If LIGHT is coded as KJFIS. 
 Logic: Letters are - 1 and + 1 place alternately. 
 For, LIGHT - KJFIS 
 L - 1 = K, I + 1 = J, G - 1 = F, H + 1 = I, T - 1 = S 
 Similary, 
 HEAVY - ? 
 H - 1 = G, E + 1 = F, A - 1 = Z, V + 1 = W, Y - 1 = X 
 So, HEAVY is coded as GFZWX. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 7x + 5 = 61, then x = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 7x + 5 = 61, then x = ?', '["7", "8", "9", "10"]'::jsonb, 1, 'Given: 
 If 7x + 5 = 61 
 Solution: 
 7x + 5 = 61 
 7x = 61 - 5 
 7x = 56 
 56 
 x = 
 7 
 x = 8 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: 
 “The government should regulate plastic usage strictly.” 
 Assumptions: 
 I. Plastic causes environmental damage. 
 II. Regulations can reduce plastic usage.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statement: 
 “The government should regulate plastic usage strictly.” 
 Assumptions: 
 I. Plastic causes environmental damage. 
 II. Regulations can reduce plastic usage.', '["Only I", "Only II", "Both I and II", "Neither I nor II"]'::jsonb, 2, 'Statement: 
 “The government should regulate plastic usage strictly.” 
 Assumptions: 
 I. Plastic causes environmental damage. 
 This is implied; otherwise, there would be no need for strict regulation. 
 II. Regulations can reduce plastic usage. 
 This is also implied; recommending regulation assumes it will be effective. 
 So, both I and II are implied. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the option similar to the following numbers: 
 21, 34, 55, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Choose the option similar to the following numbers: 
 21, 34, 55, ?', '["89", "90", "87", "91"]'::jsonb, 0, 'Given: 21, 34, 55, ? 
 Logic: Each number is the sum of the previous two numbers. 
 21 + 34 = 55 
 34 + 55 = 89 
 So, the next number is 89. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'How many letters will remain unchanged if the word MOBILE is arranged alphabetically?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'How many letters will remain unchanged if the word MOBILE is arranged alphabetically?', '["2", "1", "0", "3"]'::jsonb, 2, 'Given: MOBILE 
 Given Letters MOBI L E 
 Alphabetical OrderBEILMO 
 Transformed word: BEILMO 
 So, 0 letters will remain unchanged if the word is arranged alphabetically. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If + is ×, × is -, - is ÷ and ÷ is +, then 6 + 4 × 24 - 8 ÷ 4 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If + is ×, × is -, - is ÷ and ÷ is +, then 6 + 4 × 24 - 8 ÷ 4 = ?', '["30", "25", "20", "35"]'::jsonb, 1, 'Given: 6 + 4 × 24 - 8 ÷ 4 = ? 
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
 New equation: 6 × 4 - 24 ÷ 8 + 4 = ? 
 6 × 4 - 3 + 4 = ? 
 24 - 3 + 4 = ? 
 28 - 3 = ? 
 ? = 25 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In a row of students, R is 10th from left and S is 12th from right. If they interchange positions, R becomes 14th from left. Total students?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In a row of students, R is 10th from left and S is 12th from right. If they interchange positions, R becomes 14th from left. Total students?', '["23", "24", "25", "26"]'::jsonb, 2, 'Given: 
 R is 10th from the left. 
 S is 12th from the right. 
 After interchanging positions, R becomes 14th from the left. 
 Solution: 
 When R and S interchange positions, R takes S’s original position and becomes 14th from the left. 
 So, S’s original position from the left = 14. 
 Now convert S’s position from right to left: 
 Position from left = N - (position from right) + 1 
 14 = N - 12 + 1 
 14 = N - 11 
 N = 14 + 11 
 N = 25 
 So, 25 total students. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the incorrect term from the given options.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Select the incorrect term from the given options.', '["RED", "QDC", "TGF", "KLM"]'::jsonb, 3, 'Logic: 1st letter - 13 = 2nd letter and 2nd letter - 1 = 3rd letter 
 Now, we check each options. 
 Option (a): RED (Follow) 
 R - 13 = E, E - 1 = D 
 Option (b): QDC (Follow) 
 Q - 13 = D, D - 1 = C 
 Option (c): TGF (Follow) 
 T - 13 = G, G - 1 = G 
 Option (d): KLM (Not Follow) 
 K - 13 = L, L - 1 = M 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P is brother of Q. Q is mother of R. How is P related to R?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'P is brother of Q. Q is mother of R. How is P related to R?', '["Uncle", "Father", "Brother", "Cousin"]'::jsonb, 0, 'Given: 
 P is brother of Q. 
 Q is mother of R. 
 From the given information blood relation diagram will be. 
 So, P is uncle of R. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Complete the series: 
 2, 5, 10, 17, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Complete the series: 
 2, 5, 10, 17, ?', '["24", "26", "25", "27"]'::jsonb, 1, 'Given: 2, 5, 10, 17, ? 
 Logic: Differences increase by 2 each time (odd numbers). 
 5 - 2 = 3 
 10 - 5 = 5 
 17 - 10 = 7 
 Next difference: 7 + 2 = 9 
 17 + 9 = 26 
 So, the missing term is 26. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If PEARL is coded as RGCUN, how is STONE coded?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If PEARL is coded as RGCUN, how is STONE coded?', '["UVQQG", "UVQPF", "UVRPF", "TUPOF"]'::jsonb, 0, 'Given: If PEARL is coded as RGCUN. 
 Logic: 1st letter + 2, 2nd letter + 2, 3rd letter + 2, 4th letter + 3 and 5th letter + 2 place. 
 For, PEARL - RGCUN 
 P + 2 = R, E + 2 = G, A + 2 = C, R + 3 = U, L + 2 = N 
 Similarly, 
 STONE - ? 
 S + 2 = U, T + 2 = V, O + 2 = Q, N + 3 = Q, E + 2 = G 
 So, STONE is coded as UVQQG. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘$’ means +, ‘@’ means ×, then 8 @ 3 $ 4 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘$’ means +, ‘@’ means ×, then 8 @ 3 $ 4 = ?', '["24", "32", "36", "28"]'::jsonb, 3, 'Given: 8 @ 3 $ 4 = ? 
 Given Symbols$@ 
 New Sign +× 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 New equation: 8 × 3 + 4 = ? 
 24 + 4 = ? 
 ? = 28 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Complete the series: 
 3, 6, 13, 28, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Complete the series: 
 3, 6, 13, 28, ?', '["55", "57", "59", "61"]'::jsonb, 2, 'Given: 3, 6, 13, 28, ? 
 Logic: Each difference follows: previous difference × 2 + 1 
 The differences between terms: 
 6 - 3 = 3 
 13 - 6 = 7 
 28 - 13 = 15 
 Now observe the pattern in differences: 
 3 → 7 → 15 
 3 × 2 + 1 = 7 
 7 × 2 + 1 = 15 
 Next difference: 
 15 × 2 + 1 = 31 
 Now add this to the last term: 
 28 + 31 = 59 
 So, the missing term is 59. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the sum of 48 and 32 is multiplied by 6, the result is:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If the sum of 48 and 32 is multiplied by 6, the result is:', '["420", "500", "480", "540"]'::jsonb, 2, 'Given: 
 If the sum of 48 and 32 is multiplied by 6. 
 Solution: 
 Sum of 48 and 32 = 80 
 80 × 6 = 480 
 So, the result is: 480 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Apply the same pattern used in the following group and find the correct option. 
 WRITE → UQGSC 
 BREAK → ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Apply the same pattern used in the following group and find the correct option. 
 WRITE → UQGSC 
 BREAK → ?', '["ZQCYI", "ZQCZI", "YOCYI", "YPCYI"]'::jsonb, 1, 'Given: 
 WRITE → UQGSC 
 BREAK → ? 
 Logic: Letters are decreasing - 2 and - 1 place alternately. 
 For, WRITE → UQGSC 
 W - 2 = U, R - 1 = Q, I - 2 = G, T - 1 = S, E - 2 = C 
 Similarly, 
 BREAK → ? 
 B - 2 = Z, R - 1 = Q, E - 2 = C, A - 1 = Z, K - 2 = I 
 So, BREAK → ZQCZI 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'How many meaningful English words can be formed using letters of PLANT, each letter used once?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'How many meaningful English words can be formed using letters of PLANT, each letter used once?', '["2", "1", "4", "3"]'::jsonb, 1, 'Given: PLANT 
 Each letter must be used once. 
 Check meaningful English words: PLANT (valid English word) 
 Other arrangements like PANTL, LTNAP and ANTPL are not meaningful English words. 
 So, 1 meaningful English word can be formed. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the option that will replace the question mark. 
 ABDF, CEGH, EHJJ, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Select the option that will replace the question mark. 
 ABDF, CEGH, EHJJ, ?', '["GKML", "FHJK", "GKJL", "HJKL"]'::jsonb, 0, 'Given: ABDF, CEGH, EHJJ, ? 
 Logic: 1st letter + 2, 2nd letter + 3, 3rd letter + 3 and 4th letter + 2 place. 
 For, 1st letter 
 A + 2 = C, C + 2 = E, E + 2 = G 
 For, 2nd letter 
 B + 3 = E, E + 3 = H, H + 3 = K 
 For, 3rd letter 
 D + 3 = G, G + 3 = J, J + 3 = M 
 For, 4th letter 
 F + 2 = H, H + 2 = J, J + 2 = L 
 So, the missing term is GKML. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If CAT = DBU, then DOG = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If CAT = DBU, then DOG = ?', '["EPJ", "FPH", "EPH", "EOJ"]'::jsonb, 2, 'Given: If CAT = DBU 
 Logic: Letters are increasing + 1 place. 
 For, CAT = DBU 
 C + 1 = D, A + 1 = B, T + 1 = U 
 Similarly, 
 DOG = ? 
 D + 1 = E, O + 1 = P, G + 1 = H 
 So, DOG = EPH 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 6 @ 4 = 40, 5 @ 3 = 24, then 8 @ 5 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 6 @ 4 = 40, 5 @ 3 = 24, then 8 @ 5 = ?', '["60", "65", "55", "75"]'::jsonb, 1, 'Given: If 6 @ 4 = 40, 5 @ 3 = 24, then 8 @ 5 = ? 
 Logic: (1st number × 2nd number) + 2nd number2= 3rd number 
 For, 6 @ 4 = 40 
 (6 × 4) + 42= 24 + 16 = 40 
 For, 5 @ 3 = 24 
 (5 × 3) + 32= 15 + 9 = 24 
 Similarly, 
 8 @ 5 = ? 
 (8 × 5) + 52= 40 + 25 = 65 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the option exactly similar to: 
 Flat No. 45, Block C, Sector 18, Noida, UP – 201301') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Choose the option exactly similar to: 
 Flat No. 45, Block C, Sector 18, Noida, UP – 201301', '["Flat No. 45, Block B, Sector 18, Noida, UP \u2013 201301", "Flat No. 45, Block C, Sector 19, Noida, UP \u2013 201301", "Flat No. 54, Block C, Sector 18, Noida, UP \u2013 201301", "Flat No. 45, Block C, Sector 18, Noida, UP \u2013 201301"]'::jsonb, 3, 'Given: Flat No. 45, Block C, Sector 18, Noida, UP – 201301 
 Now check each option: 
 Option (a): Flat No. 45, Block B, Sector 18, Noida, UP – 201301 
 Block changed from C → B. 
 Option (b): Flat No. 45, Block C, Sector 19, Noida, UP – 201301 
 Sector changed from 18 → 19. 
 Option (c): Flat No. 54, Block C, Sector 18, Noida, UP – 201301 
 Flat number changed from 45 → 54. 
 Option (d): Flat No. 45, Block C, Sector 18, Noida, UP – 201301 
 All details match exactly with the given address. 
 So, Flat No. 45, Block C, Sector 18, Noida, UP – 201301 address is identical. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'How many diagonals does a pentagon have?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'How many diagonals does a pentagon have?', '["5", "7", "10", "15"]'::jsonb, 0, 'Given: 
 Shape: Pentagon 
 Number of sides (n) = 5 
 Formula Used: 
 Number of diagonals in a polygon 
 = n(n − 3) ÷ 2 
 Substitute n = 5 in the formula: 
 = 5(5 − 3) ÷ 2 
 = 5 × 2 ÷ 2 
 = 5 × 1 
 = 5 
 So, 5 diagonals does a pentagon have. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 14 + 6 = 84 and 10 + 8 = 80, then 12 + 8 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 14 + 6 = 84 and 10 + 8 = 80, then 12 + 8 = ?', '["76", "82", "84", "96"]'::jsonb, 3, 'Given: If 14 + 6 = 84 and 10 + 8 = 80, then 12 + 8 = ? 
 Logic: 1st number × 2nd number = 3rd number 
 For, 14 + 6 = 84 
 14 × 6 = 84 
 For, 10 + 8 = 80 
 10 × 8 = 80 
 Similarly, 
 12 + 8 = ? 
 12 × 8 = 96 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Arrange the steps in the passage of an Ordinary Bill in Parliament:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Arrange the steps in the passage of an Ordinary Bill in Parliament:', '["Introduction in either House", "Passage by both Houses D. Consideration in\n the second House", "President\u2019s assent \n A. A-B-D-C \n B. A-D-B-C \n C. B-A-D-C", "D-A-B-C"]'::jsonb, 1, 'The correct answer is (B) A-D-B-C 
 Explanation: 
 • The legislative process for an Ordinary Bill follows a specific sequence under the Indian Constitution.
 • Step 1 (A): Introduction in either House (First Reading). Unlike Money Bills, Ordinary Bills can originate in either the Lok Sabha or Rajya Sabha.
 • Step 2 (D): After passing the first House, the bill is sent to the second House for consideration. It undergoes three readings there as well.
 • Step 3 (B): Passage by both Houses. The bill must be passed by both Houses (either with or without amendments) or a joint sitting must resolve
 any deadlock. 
 • Step 4 (C): President''s Assent. Once passed by both Houses, it is sent to the President. Upon receiving the assent, the Bill becomes an Act.
 Information Booster: 
 • Article 107: Deals with the introduction and passing of Ordinary Bills. 
 • Joint Sitting: Under Article 108, if there is a deadlock between the two Houses, the President can summon a joint sitting presided over by the
 Speaker of Lok Sabha. 
 • President''s Veto: The President can give assent, withhold assent, or return the bill (if not a Money Bill) for reconsideration.
 Additional Knowledge: 
 • Option A (A-B-D-C): Logical error; a bill cannot be ''passed by both'' before it is ''considered'' in the second.
 • Option C (B-A-D-C): Logical error; introduction must happen before passage. 
 • Option D (D-A-B-C): Logical error; consideration in the second house cannot happen before introduction in the first.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The ‘Mission Karmayogi’ programme is implemented by which department?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The ‘Mission Karmayogi’ programme is implemented by which department?', '["Department of Personnel and Training", "Ministry of Defence", "Ministry of Finance", "NITI Aayog"]'::jsonb, 0, 'The correct answer is (A) Department of Personnel and Training 
 Explanation: 
 • Mission Karmayogi (National Programme for Civil Services Capacity Building - NPCSCB) was launched by the Government of India in September
 2020. 
 • The programme is designed to overhaul the capacity building of civil servants to make them more creative, proactive, professional, and technology-
 enabled. 
 • The Department of Personnel and Training (DoPT), which falls under the Ministry of Personnel, Public Grievances and Pensions, is the nodal
 department for its implementation. 
 Information Booster: 
 • iGOT Karmayogi: An online platform under the mission that provides training content to millions of government employees.
 • Capacity Building Commission (CBC): A key body created to harmonize training standards and supervise training institutions.
 • Focus: Shifting the mind-set from ''Rule-based'' to ''Role-based'' governance. 
 Additional Knowledge: 
 • Ministry of Defence (Option B): While it has its own training academies, it does not oversee the general civil service reform mission.
 • Ministry of Finance (Option C): Deals with budgetary allocations but not the HR management of the entire civil service.
 • NITI Aayog (Option D): It is a policy think-tank that provides strategic input but is not an implementing department for personnel training.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Under the Bharatiya Nyaya Sanhita, digital evidence is treated as:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Under the Bharatiya Nyaya Sanhita, digital evidence is treated as:', '["Secondary evidence only", "Primary evidence if authenticated", "Invalid evidence", "Oral testimony"]'::jsonb, 1, 'The correct answer is (B) Primary evidence if authenticated 
 Explanation: 
 • The Bharatiya Nyaya Sanhita (BNS) along with the Bharatiya Sakshya Adhiniyam (BSA) replaced the old IPC and Evidence Act.
 • One of the landmark changes is the expansion of the definition of ''documents'' to include electronic or digital records.
 • Under the new laws, digital records are granted the status of primary evidence, provided they are authenticated as per the prescribed technical
 standards and procedures (replacing the old Section 65B requirements with more modern frameworks). 
 Information Booster: 
 • BSA: The Bharatiya Sakshya Adhiniyam is the new law governing evidence in India. 
 • Scope: Digital evidence includes emails, server logs, documents on computers, smartphone messages, and location data.
 • Objective: To modernize the criminal justice system and improve conviction rates in cyber and technology-related crimes.
 Additional Knowledge: 
 • Secondary Evidence (Option A): Previously, digital evidence was often treated as secondary evidence requiring stringent certification. The new
 law elevates its status. 
 • Invalid Evidence (Option C): Incorrect. The entire focus of the new reform is to make digital evidence valid and central to investigation.
 • Oral Testimony (Option D): Oral testimony is spoken word in court; digital evidence is recorded data and belongs to the documentary category.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'According to recent energy transition strategies, which measure improves grid stability?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'According to recent energy transition strategies, which measure improves grid stability?', '["Increasing coal imports", "Expanding energy storage systems", "Reducing renewable energy capacity", "Limiting digital monitoring"]'::jsonb, 1, 'The correct answer is (B) Expanding energy storage systems 
 Explanation: 
 • Grid stability refers to the grid''s ability to maintain a constant voltage and frequency despite fluctuations in supply or demand.
 • Renewable energy sources like solar and wind are intermittent (they don''t produce power 24/7). Energy Storage Systems (ESS) like Battery Energy
 Storage (BESS) or Pumped Hydro Storage help bridge this gap. 
 • ESS stores excess energy during peak production and releases it during peak demand, balancing the grid.
 • Expanding ESS is a core pillar of India''s target to achieve 500 GW of non-fossil fuel capacity by 2030.
 Information Booster: 
 • BESS: Battery Energy Storage Systems are crucial for short-term frequency regulation. 
 • Pumped Storage Projects (PSP): Acts like a giant battery using water and gravity; India is actively promoting PSP for long-duration storage.
 • Green Hydrogen: Also considered a form of long-term energy storage and a clean fuel. 
 Additional Knowledge: 
 • Coal Imports (Option A): While coal provides ''baseload'' power, increasing imports goes against energy security and decarbonization goals.
 • Reducing Renewable Capacity (Option C): This contradicts the global and national goals of reaching Net Zero.
 • Limiting Digital Monitoring (Option D): Incorrect. Smart grids and real-time digital monitoring are essential to manage modern, complex
 energy systems.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): India is developing small satellite launch vehicles (SSLVs). 
 Reason (R): SSLVs are designed to provide cost-effective and rapid launch capabilities.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Assertion (A): India is developing small satellite launch vehicles (SSLVs). 
 Reason (R): SSLVs are designed to provide cost-effective and rapid launch capabilities.', '["Both A and R are true, and R is the correct explanation of A", "Both A and R are true, but R is not the correct explanation of A", "A is true, but R is false", "A is false, but R is true"]'::jsonb, 0, 'The correct answer is (A) Both A and R are true, and R is the correct explanation of A 
 Explanation: 
 • Assertion (A): Is true. ISRO has developed the SSLV to cater to the growing global demand for small satellite launches. The first successful flight
 was SSLV-D2 in February 2023. 
 • Reason (R): Is also true and provides the logic behind the development. Unlike PSLV, which takes months and hundreds of people to assemble,
 SSLV can be integrated in just a few days by a small team. 
 • The primary motivation for SSLV is ''launch on demand'' and significantly lower costs compared to larger rockets.
 Information Booster: 
 • Payload Capacity: SSLV can carry up to 500 kg to Low Earth Orbit (LEO). 
 • Commercial Arm: NewSpace India Limited (NSIL) is responsible for the commercialization of SSLV technology.
 • Comparison: PSLV is a 4-stage rocket, whereas SSLV is a 3-stage all-solid vehicle with a liquid propulsion-based Velocity Trimming Module (VTM).
 Additional Knowledge: 
 • Option B: Incorrect because R directly explains ''why'' India is developing them (the purpose of the vehicle).
 • Option C & D: Incorrect because both statements are factually verified technological goals of India''s space program.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following are features of glacial landforms?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which of the following are features of glacial landforms?', '["Formation of moraines and drumlins", "Development of sand dunes", "Creation of coral reefs", "Formation of deltas"]'::jsonb, 0, 'The correct answer is (A) Formation of moraines and drumlins 
 Explanation: 
 • Glacial landforms are created by the action of glaciers (moving ice). They are classified into erosional and depositional landforms.
 • Moraines: These are accumulations of dirt and rocks that have been pushed along by a glacier as it moves and left behind when it melts.
 • Drumlins: These are oval-shaped hills formed by glacial ice acting on underlying unconsolidated till or ground moraine.
 • Other glacial features include Cirques, U-shaped valleys, Horns, and Eskers. 
 Information Booster: 
 • Erosional Landforms: Cirques (bowl-shaped depressions), Aretes (sharp ridges), and Hanging Valleys.
 • Depositional Landforms: Outwash plains, Eskers (winding ridges of sand), and Kames. 
 • Permafrost: Ground that remains completely frozen for at least two years, commonly found in glacial environments.
 Additional Knowledge: 
 • Sand Dunes (Option B): These are aeolian landforms created by wind action, primarily found in deserts.
 • Coral Reefs (Option C): These are biological/marine landforms built by coral polyps in warm, shallow ocean waters.
 • Deltas (Option D): These are fluvial landforms created at the mouth of a river where it empties into a larger body of water and deposits sediment.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In the Wangala festival, the term ‘Rongchugala’ symbolizes:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In the Wangala festival, the term ‘Rongchugala’ symbolizes:', '["War", "Harvest celebration", "Mourning", "Isolation"]'::jsonb, 1, 'The correct answer is (B) Harvest celebration 
 Explanation: 
 • The Wangala Festival is the most significant harvest festival of the Garo tribe living in Meghalaya, Assam, and Nagaland.
 • It is also known as the ''100 Drums Festival''. It marks the end of the agricultural year and is a way of thanking the Sun God (Misi Saljong) for a rich
 harvest. 
 • ''Rongchugala'' is a specific ritual performed during the festival where the first-fruits of the harvest are offered to the deity before being consumed
 by the people. 
 Information Booster: 
 • Tribal Identity: The Garos call themselves Achik-mande (hill people). 
 • The 100 Drums: During the climax of the festival, men play long oval-shaped drums while women dance in traditional attire.
 • Misi Saljong: The Great Giver who blesses the people with crops. 
 Additional Knowledge: 
 • War (Option A): While some Naga festivals have warrior traditions, Wangala is purely agrarian and social.
 • Mourning (Option C): Tribal festivals in the Northeast like Wangala are vibrant and joyful; mourning rituals are separate and usually private.
 • Isolation (Option D): Wangala is a community festival that encourages social gathering and collective dancing, the opposite of isolation.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements about the book ‘Playing It My Way’:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Consider the following statements about the book ‘Playing It My Way’:', '["It is an autobiography of a former Indian cricketer.", "It was written by a sports journalist.", "It focuses only on domestic cricket tournaments.", "It was published by the ICC."]'::jsonb, 0, 'The correct answer is (A) It is an autobiography of a former Indian cricketer. 
 Explanation: 
 • ''Playing It My Way'' is the autobiography of legendary Indian cricketer Sachin Tendulkar. 
 • Released in November 2014, it covers his early life, his 24-year long international career, and personal anecdotes that were never shared before.
 • It entered the Limca Book of Records for being the best-selling adult hardback in both fiction and non-fiction categories upon its release.
 Information Booster: 
 • Co-author: The book was co-authored by Boria Majumdar, a well-known sports historian and journalist.
 • Key Content: It provides insights into the 2011 World Cup win, his relationship with coaches, and the ''Monkeygate'' controversy.
 • Record: Sachin Tendulkar is the only player to score 100 international centuries. 
 Additional Knowledge: 
 • Written by Journalist (Option B): While Boria Majumdar co-authored it, the book is categorized as an ''autobiography'' (his own story), not a
 biography written solely by a journalist. 
 • Domestic Focus (Option C): Incorrect. The vast majority of the book is dedicated to his International career (Tests and ODIs).
 • ICC (Option D): The book was published by Hodder & Stoughton and Hachette India, not the International Cricket Council.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements: 
 1. The Finance Commission is a constitutional body. 
 2. Its recommendations are legally binding on the government.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Consider the following statements: 
 1. The Finance Commission is a constitutional body. 
 2. Its recommendations are legally binding on the government.', '["Only 1", "Only 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 0, 'The correct answer is (A) Only 1 
 Explanation: 
 • Statement 1: Is correct. The Finance Commission is a constitutional body established under Article 280 of the Indian Constitution. It is constituted
 by the President of India every five years or earlier. 
 • Statement 2: Is incorrect. The recommendations made by the Finance Commission are only of an advisory nature and hence, not legally binding
 on the government. 
 • However, it is a convention that the government generally accepts its recommendations regarding the distribution of taxes.
 Information Booster: 
 • Purpose: Its main job is to define the financial relations between the Centre and the States (Vertical and Horizontal devloution of taxes).
 • Composition: It consists of a Chairman and four other members. 
 • 16th Finance Commission: Dr. Arvind Panagariya was appointed as the Chairman of the 16th Finance Commission in late 2023/early 2024.
 Additional Knowledge: 
 • Option B & C: Incorrect because they wrongly assume the Commission has mandatory power. In India''s parliamentary system, the Cabinet holds
 the final authority on fiscal policy. 
 • Option D: Incorrect because Statement 1 is a well-defined constitutional fact.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who among the following was awarded Padma Shri for contribution to traditional Pattachitra art?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Who among the following was awarded Padma Shri for contribution to traditional Pattachitra art?', '["Jitendra Maharana", "Rameshwar Broota", "Bhuri Bai", "Syed Haider Raza"]'::jsonb, 0, 'The correct answer is (A) Jitendra Maharana 
 Explanation: 
 • Jitendra Maharana is a renowned artist from Odisha who has dedicated his life to preserving and promoting Pattachitra, a traditional cloth-based
 scroll painting. 
 • Pattachitra is one of the oldest and most popular art forms of Odisha, closely linked to the Jagannath cult.
 • Maharana was recognized with the Padma Shri (India''s fourth highest civilian award) for his exquisite craftsmanship and for training younger
 generations in this heritage art. 
 Information Booster: 
 • Pattachitra: Derived from Sanskrit words ''Patta'' (cloth) and ''Chitra'' (picture). It involves natural colors and intricate details.
 • Raghurajpur: A heritage crafts village in Odisha famous for Pattachitra artists. 
 • Themes: Mostly revolves around Lord Jagannath, Krishna Leela, and epic stories from Ramayana and Mahabharata.
 Additional Knowledge: 
 • Rameshwar Broota (Option B): A famous contemporary Indian painter known for his large-scale paintings and ''man'' series; not associated with
 Pattachitra. 
 • Bhuri Bai (Option C): A celebrated Bhil artist from Madhya Pradesh who was awarded Padma Shri for Pithora painting and Bhil art.
 • Syed Haider Raza (Option D): A legendary modern Indian artist and a co-founder of the Progressive Artists'' Group; famous for his ''Bindu'' series.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The folk dance ‘Chhau’ is associated with which region?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The folk dance ‘Chhau’ is associated with which region?', '["Rajasthan", "Eastern India", "Western Himalayas", "Deccan Plateau"]'::jsonb, 1, 'The correct answer is (B) Eastern India 
 Explanation: 
 • Chhau is a semi-classical Indian dance with martial, tribal, and folk traditions, primarily found in the states of Odisha, West Bengal, and Jharkhand.
 • There are three distinct styles named after the locations where they are performed: Seraikella Chhau (Jharkhand), Mayurbhanj Chhau (Odisha), and
 Purulia Chhau (West Bengal). 
 • It is performed during the spring festival of Chaitra Parva and often depicts episodes from epics like Ramayana and Mahabharata.
 Information Booster: 
 • UNESCO Recognition: Chhau dance was inscribed in the UNESCO Representative List of the Intangible Cultural Heritage of Humanity in 2010.
 • Masks: Seraikella and Purulia styles use masks, while the Mayurbhanj style does not. 
 • Sangeet Natak Akademi: Recognizes Chhau as a classical dance (making the total 9), although the Ministry of Culture has its own classifications.
 Additional Knowledge: 
 • Rajasthan (Option A): Famous for Ghoomar, Kalbelia, and Bhavai. 
 • Western Himalayas (Option C): Known for dances like Nati (Himachal Pradesh) and Dumhal (Kashmir). 
 • Deccan Plateau (Option D): Associated with Yakshagana (Karnataka) and Kuchipudi (Andhra Pradesh/Telangana).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A raga that uses five notes is classified under which jaati?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'A raga that uses five notes is classified under which jaati?', '["Sampoorna", "Shadav", "Audav", "Mishra"]'::jsonb, 2, 'The correct answer is (C) Audav 
 Explanation: 
 • In Indian Classical Music (both Hindustani and Carnatic), ''Jaati'' refers to the classification of a Raga based on the number of notes (Swaras) used in
 its ascending (Arohana) and descending (Avarohana) structure. 
 • Audav: A Raga that uses exactly 5 notes. Example: Raga Bhupali or Raga Malkauns. 
 • This classification helps musicians understand the scale and character of the Raga. 
 Information Booster: 
 • 7-Note Scale: The full scale (Sa Re Ga Ma Pa Dha Ni) is called a Septatonic scale. 
 • Combinations: A Raga can be Audav-Sampoorna (5 notes in ascent, 7 in descent) or any other combination.
 • Thaats: In Hindustani music, Ragas are also classified into 10 parent scales called Thaats. 
 Additional Knowledge: 
 • Sampoorna (Option A): This Jaati uses all 7 notes in the scale. Example: Raga Yaman. 
 • Shadav (Option B): This Jaati uses 6 notes in the scale. Example: Raga Marwa. 
 • Mishra (Option D): Not a Jaati based on note count; it refers to ''mixed'' Ragas where elements of two or more Ragas are combined.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following pairs is correctly matched with Mauryan pillar locations?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following pairs is correctly matched with Mauryan pillar locations?', '["Vaishali \u2013 Bihar", "Dhauli \u2013 Rajasthan", "Rampurva \u2013 Uttar Pradesh", "Amaravati \u2013 Karnataka"]'::jsonb, 0, 'The correct answer is (A) Vaishali – Bihar 
 Explanation: 
 • Ashokan pillars are a series of columns dispersed throughout the Indian subcontinent, erected or at least inscribed with edicts by the Mauryan King
 Ashoka during his reign in the 3rd century BCE. 
 • The Vaishali Pillar (Kolhua) is located in Bihar. It is unique because it consists of a single lion capital facing north, which is believed to be the
 direction Buddha took on his last voyage. 
 • These pillars were typically made of Chunar sandstone and represent a pinnacle of Mauryan engineering and art.
 Information Booster: 
 • Sarnath Pillar: Located in UP, its lion capital is the National Emblem of India. 
 • Lauria Nandangarh: Another famous pillar located in Bihar. 
 • Polishing: Mauryan pillars are famous for their characteristic ''Mauryan polish'' which gives the stone a mirror-like finish.
 Additional Knowledge: 
 • Dhauli (Option B): Located in Odisha (not Rajasthan), it is famous for the rock edict and the elephant sculpture, marking the site of the Kalinga
 War. 
 • Rampurva (Option C): Located in Bihar (not UP); it is famous for the bull capital. 
 • Amaravati (Option D): Located in Andhra Pradesh (not Karnataka); it is famous for its great Stupa (Mahachaitya) from the Satavahana period.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Ox-bow lakes are most commonly formed in:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Ox-bow lakes are most commonly formed in:', '["Glacial regions", "Floodplains of meandering rivers", "Coastal deserts", "Mountain plateaus"]'::jsonb, 1, 'The correct answer is (B) Floodplains of meandering rivers 
 Explanation: 
 • An ox-bow lake is a U-shaped body of water that forms when a wide meander from the main stem of a river is cut off, creating a free-standing body
 of water. 
 • In the lower course of a river (mature stage), the river meanders across a flat floodplain. Continuous erosion at the outer curve and deposition at the
 inner curve makes the meander loop more pronounced. 
 • Over time, the neck of the meander narrows and during a flood, the river cuts through the neck, taking a straighter path. The abandoned loop
 becomes an ox-bow lake. 
 Information Booster: 
 • Fluvial Landform: Ox-bow lakes are classic examples of depositional and erosional fluvial (river-related) landforms.
 • Kanwar Lake: Located in Bihar, it is Asia''s largest freshwater ox-bow lake. 
 • Stages: Meander -> Cut-off -> Ox-bow lake. 
 Additional Knowledge: 
 • Glacial Regions (Option A): Associated with Tarns, Cirque lakes, and Finger lakes. 
 • Coastal Deserts (Option C): Associated with Playas (salt lakes) or Oasis formations, but not ox-bows.
 • Mountain Plateaus (Option D): Rivers here are usually in their youthful stage, characterized by V-shaped valleys and waterfalls rather than wide
 meanders and ox-bow lakes.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which river basin is associated with major iron ore deposits in India?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which river basin is associated with major iron ore deposits in India?', '["Mahanadi basin", "Godavari basin", "Narmada basin", "Kaveri basin"]'::jsonb, 0, 'The correct answer is (A) Mahanadi basin 
 Explanation: 
 • The Mahanadi river basin, specifically covering parts of Odisha and Chhattisgarh, is exceptionally rich in mineral resources, particularly iron ore.
 • The Chota Nagpur plateau region, which is partially drained by the Mahanadi and its tributaries, contains some of the highest-grade iron ore
 (Hematite) in the world. 
 • Major iron ore mines like Bailadila (Chhattisgarh) and those in the Keonjhar and Mayurbhanj districts (Odisha) are located within or adjacent to this
 basin area. 
 Information Booster: 
 • Hematite & Magnetite: The two most important iron ores found in India. Hematite is primarily found in the East, while Magnetite is found in
 Karnataka and Andhra Pradesh. 
 • Odisha: The largest producer of iron ore in India, followed by Chhattisgarh and Karnataka. 
 • Industrial Hub: The presence of iron ore in the Mahanadi basin led to the establishment of major steel plants like Rourkela and Bhilai.
 Additional Knowledge: 
 • Godavari Basin (Option B): Known more for its coal deposits (Singareni) rather than primary iron ore belts.
 • Narmada Basin (Option C): Flows through a rift valley; while it has some minerals, it is not a major iron ore hub compared to the eastern basins.
 • Kaveri Basin (Option D): Mainly associated with agriculture and some granite/limestone deposits; iron ore is more prominent in the adjacent
 Bababudan hills of Karnataka (Krishna/Tungabhadra drainage).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements about the 2022 SAFF Championship final is correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following statements about the 2022 SAFF Championship final is correct?', '["India defeated Nepal in Kathmandu.", "India defeated Bangladesh in Dhaka.", "India defeated Nepal in Mal\u00e9.", "India defeated Sri Lanka in Colombo."]'::jsonb, 2, 'The correct answer is (C) India defeated Nepal in Malé. 
 Explanation: 
 • The 2021/22 SAFF (South Asian Football Federation) Championship was held in Malé, Maldives. 
 • In the final, the Indian men''s national team defeated Nepal 3-0 to clinch their 8th SAFF title. 
 • Goals were scored by Sunil Chhetri, Suresh Singh Wangjam, and Sahal Abdul Samad. 
 • This victory reinforced India''s dominance in South Asian football. 
 Information Booster: 
 • Sunil Chhetri: During this tournament, he equaled Pelé''s international goal tally, a significant milestone in Indian football history.
 • Tournament Format: It was played as a round-robin followed by a final between the top two teams. 
 • SAFF: Includes India, Pakistan, Bangladesh, Sri Lanka, Maldives, Nepal, and Bhutan. 
 Additional Knowledge: 
 • Kathmandu/Dhaka (Options A & B): While these cities have hosted SAFF editions in the past, they were not the venues for the 2022/late-2021
 final match won by India. 
 • Sri Lanka (Option D): Sri Lanka was not the finalist in this edition; they were knocked out in the group stages.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements about India’s cement industry is correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following statements about India’s cement industry is correct?', '["It depends entirely on imported limestone.", "It is one of the largest producers in the world.", "Production is limited to coastal states.", "It is controlled only by public sector companies."]'::jsonb, 1, 'The correct answer is (B) It is one of the largest producers in the world. 
 Explanation: 
 • India is the second-largest producer of cement in the world, accounting for over 7-8% of global installed capacity, second only to China.
 • The industry is a key driver of the Indian economy, providing employment to millions and supporting the massive infrastructure and housing
 sectors. 
 • The availability of huge limestone deposits across India has facilitated this massive growth. 
 Information Booster: 
 • Decontrol: The cement industry was fully decontrolled in 1989, leading to rapid modernization and capacity addition.
 • Clusters: Major production clusters are located in Andhra Pradesh, Rajasthan, and Tamil Nadu. 
 • Green Cement: The industry is increasingly moving towards ''Green Cement'' by using fly ash and slag to reduce carbon footprint.
 Additional Knowledge: 
 • Limestone Imports (Option A): Incorrect. India has vast domestic reserves of limestone, which is the primary raw material for cement.
 • Coastal Limitation (Option C): Incorrect. While coastal plants are important for exports, many large plants are landlocked near limestone mines
 in Central and North India. 
 • Public Sector Only (Option D): Incorrect. The Indian cement industry is dominated by private sector giants like UltraTech, Adani (ACC/Ambuja),
 and Shree Cement.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The main objective of the ‘National Green Hydrogen Mission’ is to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The main objective of the ‘National Green Hydrogen Mission’ is to:', '["Promote nuclear energy", "Develop hydrogen as a clean energy source", "Expand coal mining", "Increase petroleum imports"]'::jsonb, 1, 'The correct answer is (B) Develop hydrogen as a clean energy source 
 Explanation: 
 • The National Green Hydrogen Mission was approved by the Union Cabinet in early 2023 with an outlay of ₹19,744 crore.
 • The mission aims to make India a global hub for the production, usage, and export of Green Hydrogen and its derivatives.
 • Green Hydrogen: Is produced by splitting water using electrolysis, powered by renewable energy (Solar, Wind). It produces zero carbon emissions.
 • It is seen as a vital solution for decarbonizing ''hard-to-abate'' sectors like steel, refineries, and heavy transport.
 Information Booster: 
 • Target 2030: India aims to produce at least 5 Million Metric Tonnes (MMT) of Green Hydrogen per annum by 2030.
 • Energy Independence: The mission aims to reduce dependence on fossil fuel imports and achieve Net Zero by 2070.
 • SIGHT Scheme: ''Strategic Interventions for Green Hydrogen Transition'' is a sub-component of the mission providing incentives for electrolyser
 manufacturing. 
 Additional Knowledge: 
 • Nuclear Energy (Option A): While India is expanding nuclear power, it falls under the Department of Atomic Energy, not the Green Hydrogen
 Mission. 
 • Coal Mining (Option C): The mission specifically seeks to replace coal in industrial processes with clean hydrogen.
 • Petroleum Imports (Option D): The goal is to ''decrease'' imports to improve the current account deficit and energy security.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who scored the highest number of goals for India in the 1952 Helsinki Olympic hockey final?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Who scored the highest number of goals for India in the 1952 Helsinki Olympic hockey final?', '["Balbir Singh Sr.", "Dhyan Chand", "Roop Singh", "Leslie Claudius"]'::jsonb, 0, 'The correct answer is (A) Balbir Singh Sr. 
 Explanation: 
 • In the 1952 Helsinki Olympics hockey final, India defeated the Netherlands 6-1 to win the gold medal.
 • Balbir Singh Sr. scored 5 out of the 6 goals for India. This remains an Olympic record for the most goals scored by an individual in an Olympic men''s
 hockey final. 
 • He was the captain of the Indian team during the 1956 Melbourne Olympics where India won gold again.
 Information Booster: 
 • Olympic Hat-trick: Balbir Singh Sr. won three Olympic gold medals (1948 London, 1952 Helsinki, and 1956 Melbourne).
 • Padma Shri: He was the first sportsperson to be honored with the Padma Shri in 1957. 
 • Manager Role: He was the manager of the Indian team that won the 1975 World Cup. 
 Additional Knowledge: 
 • Dhyan Chand (Option B): The ''Wizard'' of hockey, but his last Olympics was 1936 Berlin. He retired before the 1952 games.
 • Roop Singh (Option C): Dhyan Chand''s brother and a great player, but he was active during the 1932 and 1936 Olympics.
 • Leslie Claudius (Option D): A legendary half-back who played alongside Balbir Singh Sr., but his role was as a playmaker/defender, not the
 primary goal-scorer in that final.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements about football rules is correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following statements about football rules is correct?', '["A goalkeeper cannot handle the ball inside the penalty area.", "Offside is judged only when the ball is passed forward.", "A player is sent off for receiving two yellow cards.", "A corner kick is taken from the centre circle."]'::jsonb, 2, 'The correct answer is (C) A player is sent off for receiving two yellow cards. 
 Explanation: 
 • According to FIFA Laws of the Game, a player who receives a second caution (yellow card) in the same match is shown a red card and must leave the
 field of play immediately. 
 • This is known as an indirect sending-off. Once sent off, the player cannot be replaced, and their team must continue the game with one fewer
 player. 
 • Disciplinary actions like yellow and red cards were introduced to ensure player safety and fair play.
 Information Booster: 
 • Yellow Card: Indicates a formal caution for offenses like unsporting behavior, dissent, or persistent infringement of rules.
 • Red Card: Issued for serious foul play, violent conduct, spitting, or receiving two yellow cards. 
 • VAR (Video Assistant Referee): A technology used to review major decisions such as goals, penalties, and direct red cards.
 Additional Knowledge: 
 • Goalkeeper Handling (Option A): Incorrect. The goalkeeper is the only player allowed to use their hands, provided they are inside their own
 penalty area. 
 • Offside Rule (Option B): Incorrect. Offside is judged based on the player''s position relative to the second-to-last opponent and the ball at the
 moment it is played, regardless of whether the pass is forward, though typically most offside occurs on forward passes.
 • Corner Kick (Option D): Incorrect. A corner kick is taken from the corner arc nearest to where the ball crossed the goal line, not the centre circle.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'When did India successfully conduct the first Gaganyaan TV-D1 test flight?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'When did India successfully conduct the first Gaganyaan TV-D1 test flight?', '["October 2022", "October 2023", "January 2024", "December 2024"]'::jsonb, 1, 'The correct answer is (B) October 2023 
 Explanation: 
 • ISRO successfully conducted the first Test Vehicle Development Flight (TV-D1) on October 21, 2023, from the Satish Dhawan Space Centre in
 Sriharikota. 
 • This mission was a critical part of the Gaganyaan program, designed to test the Crew Escape System (CES) performance.
 • The mission demonstrated the ability to safely terminate the flight and protect the crew module in case of an emergency during the initial phase of
 launch. 
 • The liquid-propelled single-stage Test Vehicle (TV) carried the Crew Module (CM) and Crew Escape System (CES) to an altitude of approximately 17
 km before initiating the abort sequence. 
 Information Booster: 
 • Gaganyaan Mission: India''s first human spaceflight mission aiming to send a crew of 3 members to an orbit of 400 km for a 3-day mission.
 • Vyommitra: A female humanoid robot developed by ISRO to accompany the uncrewed Gaganyaan missions to simulate human functions.
 • Launch Vehicle: The LVM3 (Launch Vehicle Mark 3) is the designated launch vehicle for the actual human flight.
 Additional Knowledge: 
 • October 2022 (Option A): This period saw the successful launch of OneWeb satellites by LVM3 but not the Gaganyaan TV-D1.
 • January 2024 (Option C): ISRO launched the XPoSat mission in this month, focusing on X-ray polarimetry.
 • December 2024 (Option D): This is a future projected timeline for subsequent unmanned test flights in the Gaganyaan sequence.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which initiative was launched by India under G20 to promote startup ecosystems among member nations?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which initiative was launched by India under G20 to promote startup ecosystems among member nations?', '["G20 Innovation Network", "Startup Bridge Forum", "Global MSME Platform", "Digital Economy Alliance"]'::jsonb, 1, 'The correct answer is (B) Startup Bridge Forum 
 Explanation: 
 • During India''s G20 Presidency in 2023, a new engagement group called Startup20 was established. 
 • Under this framework, initiatives like the ''Startup Bridge Forum'' and collective policy recommendations were developed to facilitate cross-border
 collaboration between startups, investors, and incubators. 
 • The goal was to harmonize the global startup ecosystem and allow startups from member nations to scale up more easily in different markets.
 Information Booster: 
 • Startup20 Shikhar Summit: Was held in Gurugram, where the ''Policy Communiqué'' was officially released.
 • Definition: India pushed for a global definition of startups and a $1 trillion investment target for the global startup ecosystem by 2030.
 • Success: Brazil, the 2024 G20 host, committed to continuing the Startup20 engagement group. 
 Additional Knowledge: 
 • G20 Innovation Network (Option A): An older concept from previous presidencies focusing broadly on tech, whereas Startup20 was India''s
 specific institutional contribution. 
 • Global MSME Platform (Option C): While MSMEs are discussed in the G20 Trade and Investment track, it wasn''t the primary branding for the
 startup-specific initiative. 
 • Digital Economy Alliance (Option D): Refers to the broader ''Digital Economy Working Group'' which covers DPI (Digital Public Infrastructure) and
 cyber security.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements regarding renewable energy certificates (RECs): 
 1. They are issued for electricity generated from renewable sources. 
 2. They help utilities meet renewable purchase obligations.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Consider the following statements regarding renewable energy certificates (RECs): 
 1. They are issued for electricity generated from renewable sources. 
 2. They help utilities meet renewable purchase obligations.', '["Only 1 is correct", "Only 2 is correct", "Both 1 and 2 are correct", "Neither 1 nor 2 is correct"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 are correct 
 Explanation: 
 • Statement 1: Is correct. RECs are market-based instruments that certify that the bearer owns one megawatt-hour (MWh) of electricity generated
 from a renewable energy source. 
 • Statement 2: Is correct. In India, Obligated Entities (like Power Distribution Companies/DISCOMs) have a legal requirement called Renewable
 Purchase Obligation (RPO) to buy a certain percentage of their power from renewable sources. If they cannot buy physical renewable power, they can
 buy RECs from the market to meet their targets. 
 • This system provides a financial incentive to renewable energy developers by allowing them to sell the ''green attribute'' of their power separately.
 Information Booster: 
 • Exchange: RECs are traded on the Indian Energy Exchange (IEX) and Power Exchange India Ltd (PXIL). 
 • CERC: The Central Electricity Regulatory Commission regulates the REC framework. 
 • No Floor/Forbearance Price: Recent reforms have removed the floor and ceiling prices to make the REC market more dynamic and market-
 driven. 
 Additional Knowledge: 
 • Option A & B: Are incorrect because they are incomplete; both functions are fundamental to the REC mechanism.
 • Option D: Is incorrect because both statements accurately describe the regulatory and functional aspects of RECs in India.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A new All-India Service can be created by Parliament through a resolution passed in the:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A new All-India Service can be created by Parliament through a resolution passed in the:', '["Lok Sabha", "Rajya Sabha", "Supreme Court", "State Assemblies"]'::jsonb, 1, 'The correct answer is (B) Rajya Sabha 
 Explanation: 
 • Under Article 312 of the Indian Constitution, the Rajya Sabha has the exclusive power to initiate the creation of a new All-India Service.
 • If the Rajya Sabha passes a resolution supported by not less than two-thirds of the members present and voting, declaring that it is necessary or
 expedient in the national interest to create one or more All-India Services, Parliament can then create such services by law.
 • This power highlights the federal character of the Indian Constitution, as All-India Services serve both the Centre and the States.
 Information Booster: 
 • Current All-India Services: Indian Administrative Service (IAS), Indian Police Service (IPS), and Indian Forest Service (IFoS).
 • Article 312: Is considered one of the ''special powers'' of the Rajya Sabha. 
 • IFoS: The Indian Forest Service was created in 1966 as the third All-India Service. 
 Additional Knowledge: 
 • Lok Sabha (Option A): While Lok Sabha passes the final law, the specific constitutional ''resolution'' to trigger the process must originate in the
 Rajya Sabha. 
 • Supreme Court (Option C): The judiciary has no role in the creation of administrative services. 
 • State Assemblies (Option D): They do not have the power to create All-India Services, though the services work under them.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In tribal traditions of Odisha, the ‘Chaitra Parva’ festival primarily symbolizes:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In tribal traditions of Odisha, the ‘Chaitra Parva’ festival primarily symbolizes:', '["Beginning of the agricultural season", "Victory in war", "Funeral rituals", "Trade activities"]'::jsonb, 0, 'The correct answer is (A) Beginning of the agricultural season 
 Explanation: 
 • Chaitra Parva is one of the most important festivals for many tribal communities in Odisha (like the Bhuyan, Gond, and others).
 • It marks the tribal New Year and the onset of the spring season. More importantly, it signals the start of the new agricultural cycle.
 • Rituals involve the worship of the earth and forest deities to ensure a good harvest and protection from wild animals.
 • It is during this festival that the famous Chhau dance is traditionally performed as a ritual offering.
 Information Booster: 
 • Hunting Expedition: A key part of the festival in some tribes is the ritual hunting (Akhand Shikar) where the community goes to the forest.
 • Timing: It falls in the Hindu month of Chaitra (March-April). 
 • Significance: It reinforces the deep connection between tribal culture and nature. 
 Additional Knowledge: 
 • Victory in War (Option B): While some dances have martial movements, the festival''s core is agrarian, not militaristic.
 • Funeral Rituals (Option C): These are usually somber and specific to the family; Chaitra Parva is a joyous community-wide celebration.
 • Trade Activities (Option D): While local fairs (Melas) may occur, the primary spiritual and social symbol is farming and nature worship.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A retailer sells an item for ₹Z with a loss of 12%. He then marks it at 0.9Z and gives a 10% discount. What is the overall loss percentage?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A retailer sells an item for ₹Z with a loss of 12%. He then marks it at 0.9Z and gives a 10% discount. What is the overall loss percentage?', '["19.6%", "28.7%", "21.2%", "26.4%"]'::jsonb, 1, 'Given: 
 Selling price = Z 
 Loss = 12% 
 Marked price = 0.9Z 
 Discount = 10% 
 Formula Used: 
 CP −SP 
 Loss % = ×100 
 CP 
 Solution: 
 Z = 0.88×CP 
 Z 25Z 
 CP = = 
 0.88 22 
 SP = 0.9Z ×0.9 = 0.81Z 
 25Z 
 Loss = −0.81Z 
 22 
 25 81 
 = − Z 
 (22 100 ) 
 359 
 = Z 
 1100 
 359 Z 
 Loss % = 1100 ×100 
 25Z 
 22 
 7898 
 = 
 275 
 = 28.72% 
 Final Answer: 
 28.72%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A vendor mixes two types of tea - one costing ₹150 per kg and another costing ₹200 per kg, in the ratio 2 : 3. If he sells the mixture at ₹180 per kg,
 find his gain or loss percent.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A vendor mixes two types of tea - one costing ₹150 per kg and another costing ₹200 per kg, in the ratio 2 : 3. If he sells the mixture at ₹180 per kg,
 find his gain or loss percent.', '["4% Gain", "4% Loss", "6% Loss", "no loss, no gain"]'::jsonb, 3, 'Given: 
 Cost of first tea = 150 per kg 
 Cost of second tea = 200 per kg 
 Ratio = 2 : 3 
 Selling price = 180 per kg 
 Formula Used: 
 C q +C q 
 1 1 2 2 
 Mean CP = 
 q +q 
 1 2 
 SP −CP 
 Gain or Loss % = ×100 
 CP 
 Solution: 
 150×2+200×3 
 Mean CP = 
 2+3 
 300+600 
 = 
 5 
 900 
 = = 180 
 5 
 SP = CP 
 Gain or Loss % = 0 
 Final Answer: 
 No gain, no loss (0%)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A merchant incurred a loss of ₹200 on an item. If the loss percentage was 8%, what was the cost price?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A merchant incurred a loss of ₹200 on an item. If the loss percentage was 8%, what was the cost price?', '["\u20b92,250", "\u20b92,500", "\u20b92,750", "\u20b93,000"]'::jsonb, 1, 'Given: 
 Loss = 200 
 Loss percentage = 8% 
 Formula Used: 
 Loss 
 Loss % = ×100 
 Cost Price 
 Solution: 
 200 
 8 = ×100 
 CP 
 200×100 
 CP = 
 8 
 CP = 2500 
 Final Answer: 
 ₹2500', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two concentric circles have circumferences in ratio 4:7. If smaller circle has area 80 m², what is the approximate area of the larger circle?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two concentric circles have circumferences in ratio 4:7. If smaller circle has area 80 m², what is the approximate area of the larger circle?', '["245 m\u00b2", "280 m\u00b2", "308 m\u00b2", "336 m\u00b2"]'::jsonb, 0, 'Given: 
 Circumference ratio = 4 : 7 
 Area of smaller circle = 80 
 Concept Used: 
 Circumference ∝ Radius, Area ∝ r2 
 Formula Used: 
 C r 
 1 1 
 = 
 C r 
 2 2 
 2 
 A r 
 1 1 
 = 
 A (r ) 
 2 2 
 Solution: 
 r : r = 4 : 7 
 1 2 
 A : A = 16 : 49 
 1 2 
 16 parts = 80 
 1 part = 5 
 A = 49×5 = 245 
 2 
 Final Answer: 
 245', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The average monthly salary of 30 workers is ₹35,000. The average salary of 10 junior staff is ₹25,000. What is the average salary for the remaining
 workers?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The average monthly salary of 30 workers is ₹35,000. The average salary of 10 junior staff is ₹25,000. What is the average salary for the remaining
 workers?', '["\u20b937,500", "\u20b940,000", "\u20b942,500", "\u20b945,000"]'::jsonb, 1, 'Given: 
 Average salary of 30 workers = 35000 
 Average salary of 10 junior staff = 25000 
 Formula Used: 
 Total salary = Average×Number 
 Solution: 
 Total salary of 30 workers = 30×35000 = 1050000 
 Total salary of 10 junior staff = 10×25000 = 250000 
 Remaining total salary = 1050000−250000 = 800000 
 Remaining workers = 20 
 800000 
 Average salary = = 40000 
 20 
 Final Answer: 
 ₹40000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sum of ₹1,25,000 is invested at 12% compound interest per annum. After how many years will it grow to ₹1,75,616?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A sum of ₹1,25,000 is invested at 12% compound interest per annum. After how many years will it grow to ₹1,75,616?', '["2", "3", "4", "5"]'::jsonb, 1, 'Given: 
 P = 125000 
 r = 12% per annum 
 A = 175616 
 Formula Used: 
 r n 
 A = P 1+ 
 ( 100 ) 
 Solution: 
 175616 = 125000(1.12)n 
 175616 
 n 
 = (1.12) 
 125000 
 1.404928 = (1.12)n 
 (1.12)3 = 1.404928 
 n = 3 
 Final Answer: 
 3 years', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A student''s average score in 12 exams is 72. If his highest score is excluded, the average becomes 70. What is his highest score?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A student''s average score in 12 exams is 72. If his highest score is excluded, the average becomes 70. What is his highest score?', '["92", "94", "96", "98"]'::jsonb, 1, 'Given: 
 Average of 12 exams = 72 
 Average after excluding highest score = 70 
 Remaining exams = 11 
 Formula Used: 
 Total score = Average×Number of exams 
 Solution: 
 Total score of 12 exams = 12×72 = 864 
 Total score of 11 exams = 11×70 = 770 
 Highest score = 864−770 = 94 
 Final Answer: 
 94', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P and Q start a business. P invests 3 times the capital of Q. After 7 months, P withdraws one-third of his capital, and Q doubles his capital. If the
 total duration of the business is 12 months and the total profit is ₹60,000, find Q''s share.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'P and Q start a business. P invests 3 times the capital of Q. After 7 months, P withdraws one-third of his capital, and Q doubles his capital. If the
 total duration of the business is 12 months and the total profit is ₹60,000, find Q''s share.', '["\u20b912,000", "\u20b921,250", "\u20b918,000", "\u20b920,250"]'::jsonb, 1, 'Given: 
 P invests 3 times the capital of Q 
 Total time = 12 months 
 Total profit = 60000 
 Concept Used: 
 Partnership (Capital×Time) 
 Formula Used: 
 Profit share ∝ Capital×Time 
 Solution: 
 Let Q = x, P = 3x 
 First 7 months: 
 P = 3x×7 = 21x 
 Q = x×7 = 7x 
 Remaining 5 months: 
 2 
 P = ×3x×5 = 10x 
 3 
 Q = 2x×5 = 10x 
 P = 21x+10x = 31x 
 Q = 7x+10x = 17x 
 P : Q = 31 : 17 
 17 
 Q’s share = ×60000 = 21250 
 48 
 Final Answer: 
 ₹21250', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'M and N share a rented property. M uses 16 machines for 6 months, while N uses 24 equipment for 5 months and 36 tools for 4 months. If 3
 machines are equivalent to 6 equipment, and 2 equipment equal 3 tools. What portion of rent does M pay?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'M and N share a rented property. M uses 16 machines for 6 months, while N uses 24 equipment for 5 months and 36 tools for 4 months. If 3
 machines are equivalent to 6 equipment, and 2 equipment equal 3 tools. What portion of rent does M pay?', '["10/17", "9/17", "15/17", "8/17"]'::jsonb, 3, 'Given: 
 M uses 16 machines for 6 months 
 N uses 24 equipment for 5 months and 36 tools for 4 months 
 3 machines = 6 equipment 
 2 equipment = 3 tools 
 Formula Used: 
 Share ∝ Units×Time 
 Solution: 
 1 
 1 equipment = machine 
 2 
 1 
 1 tool = machine 
 3 
 M = 16×6 = 96 
 1 1 
 N = 24× ×5+36× ×4 
 2 3 
 = 60+48 = 108 
 M : N = 96 : 108 = 8 : 9 
 8 
 Portion of rent paid by M = 
 17 
 Final Answer: 
 8 
 17', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'X, Y, and Z invested ₹50,000, ₹75,000, and ₹1,25,000 respectively in a business. If the total profit is ₹50,000, what is Y''s share?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'X, Y, and Z invested ₹50,000, ₹75,000, and ₹1,25,000 respectively in a business. If the total profit is ₹50,000, what is Y''s share?', '["\u20b910,000", "\u20b912,500", "\u20b915,000", "\u20b917,500"]'::jsonb, 2, 'Given: 
 Investment of X = 50000 
 Investment of Y = 75000 
 Investment of Z = 125000 
 Total profit = 50000 
 Formula Used: 
 Individual investment 
 Share = ×Total profit 
 Total investment 
 Solution: 
 Ratio = 50000 : 75000 : 125000 
 = 2 : 3 : 5 
 Sum of ratio = 2+3+5 = 10 
 3 
 Y’s share = ×50000 
 10 
 = 15000 
 Final Answer: 
 15000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A bookstore ordered 10 boxes of hardcover books and some boxes of paperback books. Hardcovers cost twice as much per box as paperbacks. Due
 to an order error, the quantities were swapped, increasing the bill by 20%. What is the ratio of hardcover to paperback boxes originally?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A bookstore ordered 10 boxes of hardcover books and some boxes of paperback books. Hardcovers cost twice as much per box as paperbacks. Due
 to an order error, the quantities were swapped, increasing the bill by 20%. What is the ratio of hardcover to paperback boxes originally?', '["4:7", "1:3", "2:3", "3:2"]'::jsonb, 0, 'Given: 
 Number of hardcover boxes = 10 
 Let number of paperback boxes = x 
 Cost of paperback per box = p 
 Cost of hardcover per box = 2p 
 Increase in bill = 20% 
 Formula Used: 
 New amount = 1.2×Original amount 
 Solution: 
 Original bill = (20+x)p 
 New bill = (2x+10)p 
 (2x+10)p = 1.2(20+x)p 
 2x+10 = 24+1.2x 
 0.8x = 14 
 x = 17.5 
 Required ratio = 10 : 17.5 = 4 : 7 
 Final Answer: 
 4 : 7', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Table: Test Scores (out of 100) 
 Student Test 1Test 2Test 3 
 Student X 82 78 85 
 Student Y 88 86 90 
 Which student had a higher average score?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Table: Test Scores (out of 100) 
 Student Test 1Test 2Test 3 
 Student X 82 78 85 
 Student Y 88 86 90 
 Which student had a higher average score?', '["Student X", "Student Y", "Both are equal", "Cannot be determined"]'::jsonb, 1, 'Given: 
 Student X scores = 82,78,85 
 Student Y scores = 88,86,90 
 Formula Used: 
 Sum of scores 
 Average = 
 Number of scores 
 Solution: 
 Sum of X = 82+78+85 = 245 
 245 
 Average of X = = 81.67 
 3 
 Sum of Y = 88+86+90 = 264 
 264 
 Average of Y = = 88 
 3 
 Final Answer: 
 Student Y', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A pipe is divided in the ratio 3/7 : 2/5 : 3/4. Total length = 8 m. Find the largest piece.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A pipe is divided in the ratio 3/7 : 2/5 : 3/4. Total length = 8 m. Find the largest piece.', '["3.2 m", "3.8 m", "4.0 m", "4.4 m"]'::jsonb, 1, 'Given: 
 3 2 3 
 Ratio of parts = : : 
 7 5 4 
 Total length = 8 m 
 Formula Used: 
 individual ratio 
 Part = ×Total 
 sum of ratios 
 Solution: 
 LCM of 7,5,4 = 140 
 3 60 2 56 3 105 
 = , = , = 
 7 140 5 140 4 140 
 Ratio = 60 : 56 : 105 
 Sum of ratios = 60+56+105 = 221 
 105 
 Largest piece = ×8 
 221 
 840 
 = = 3.8 m 
 221 
 Final Answer: 
 3.8 m', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If P is 30% more than Q, and R is 25% more than P, then what is Q : R?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If P is 30% more than Q, and R is 25% more than P, then what is Q : R?', '["4 : 5", "8 : 13", "5 : 4", "33 : 20"]'::jsonb, 1, 'Given: 
 P = 30% more than Q 
 R = 25% more than P 
 Formula Used: 
 x 
 New value = 1+ ×Original value 
 ( 100 ) 
 Solution: 
 130 13 
 P = 130% of Q = Q = Q 
 100 10 
 125 5 
 R = 125% of P = P = P 
 100 4 
 5 13 65 
 R = × Q = Q 
 4 10 40 
 65 
 Q : R = Q : Q = 40 : 65 = 8 : 13 
 40 
 Final Answer: 
 8 : 13', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'An item is marked at ₹850. A dealer allows 20% discount and still makes 12% profit. What is the cost price(Approximate)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'An item is marked at ₹850. A dealer allows 20% discount and still makes 12% profit. What is the cost price(Approximate)?', '["\u20b9580", "\u20b9610", "\u20b9607", "\u20b9604"]'::jsonb, 2, 'Given: 
 Marked price = 850 
 Discount = 20% 
 Profit = 12% 
 Formula Used: 
 Discount 
 SP = MP × 1− 
 ( 100 ) 
 Profit 
 SP = 1+ ×CP 
 ( 100 ) 
 Solution: 
 80 
 SP = 850× = 680 
 100 
 680 = 1.12×CP 
 680×100 
 CP = 
 112 
 CP = 607.14 
 Final Answer: 
 607.14', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A pump fills 0.625 liters of water every second. How much does it fill in 6 seconds?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A pump fills 0.625 liters of water every second. How much does it fill in 6 seconds?', '["3.5 L", "3.75 L", "4.0 L", "4.25 L"]'::jsonb, 1, 'Given: 
 Rate of filling = 0.625 liters per second 
 Time = 6 seconds 
 Formula Used: 
 Water filled = Rate×Time 
 Solution: 
 Water filled = 0.625×6 
 625 
 = ×6 
 1000 
 3750 
 = 
 1000 
 = 3.75 liters 
 Final Answer: 
 3.75 liters', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A container holds 4,000 milliliters of liquid. If its full capacity is 0.008 kiloliters, what percentage is empty?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A container holds 4,000 milliliters of liquid. If its full capacity is 0.008 kiloliters, what percentage is empty?', '["25%", "40%", "50%", "60%"]'::jsonb, 2, 'Given: 
 Liquid in container = 4000 milliliters 
 Full capacity = 0.008 kiloliters 
 Formula Used: 
 Empty quantity 
 Percentage empty = ×100 
 Total capacity 
 Solution: 
 1 kiloliter = 1000 liters 
 0.008×1000 = 8 liters 
 8 liters = 8000 milliliters 
 Empty quantity = 8000−4000 = 4000 
 4000 
 Percentage empty = ×100 = 50% 
 8000 
 Final Answer: 
 50%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A manufacturer sells goods to a wholesaler at a 20% discount on marked price plus a 5% surcharge. The wholesaler then sells the goods at ₹3,150
 more than his cost price, making a profit of 25%. What was the marked price?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A manufacturer sells goods to a wholesaler at a 20% discount on marked price plus a 5% surcharge. The wholesaler then sells the goods at ₹3,150
 more than his cost price, making a profit of 25%. What was the marked price?', '["\u20b915,000", "\u20b917,500", "\u20b919,200", "\u20b920,480"]'::jsonb, 0, 'Given: 
 Discount = 20% 
 Surcharge = 5% 
 Wholesaler profit = 25% 
 Profit amount = 3150 
 Formula Used: 
 20 
 Price after discount = MP × 1− 
 ( 100 ) 
 5 
 Price after surcharge = Price× 1+ 
 ( 100 ) 
 25 
 Profit = CP × 
 100 
 Solution: 
 Let marked price = M 
 After discount = 0.8M 
 After surcharge = 0.8M ×1.05 = 0.84M 
 Selling price = 1.25×0.84M = 1.05M 
 1.05M = 0.84M +3150 
 0.21M = 3150 
 M = 15000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Three types of grain costing ₹50/kg, ₹70/kg, and unknown price are mixed in ratio 2:3:2. If sold at ₹64/kg with 20% profit, what is the price of the
 third variety?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Three types of grain costing ₹50/kg, ₹70/kg, and unknown price are mixed in ratio 2:3:2. If sold at ₹64/kg with 20% profit, what is the price of the
 third variety?', '["\u20b931.6/kg", "\u20b932.8/kg", "\u20b924.2/kg", "\u20b936/kg"]'::jsonb, 0, 'Given: 
 Cost of first grain = 50 
 Cost of second grain = 70 
 Cost of third grain = x 
 Ratio = 2 : 3 : 2 
 Selling price = 64 
 Profit = 20% 
 Formula Used: 
 20 
 SP = CP × 1+ 
 ( 100 ) 
 ∑(Cost×Quantity) 
 Mean CP = 
 ∑Quantity 
 Solution: 
 64 = CP ×1.2 
 64 160 
 CP = = 
 1.2 3 
 2×50+3×70+2x 160 
 = 
 7 3 
 310+2x 160 
 = 
 7 3 
 1120 
 310+2x = 
 3 
 190 
 2x = 
 3 
 95 
 x = = 31.67 
 3 
 Final Answer: 
 31.67', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Three concentric circles have diameters in arithmetic progression. Smallest circumference is 8π cm, largest is 18π cm. What is the middle
 circumference?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Three concentric circles have diameters in arithmetic progression. Smallest circumference is 8π cm, largest is 18π cm. What is the middle
 circumference?', '["11\u03c0 cm", "12\u03c0 cm", "13\u03c0 cm", "14\u03c0 cm"]'::jsonb, 2, 'Given: 
 Smallest circumference = 8π 
 Largest circumference = 18π 
 Concept Used: 
 Circumference ∝ Diameter, Arithmetic Progression 
 Formula Used: 
 C = πd 
 First+Last 
 Middle term of A.P. = 
 2 
 Solution: 
 8π 
 d = = 8 
 1 
 π 
 18π 
 d = = 18 
 3 
 π 
 8+18 
 d = = 13 
 2 
 2 
 C = π ×13 = 13π 
 2 
 Final Answer: 
 13πcm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sphere and a cone have the same volume and base radius. Find the ratio of height of cone to its radius.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A sphere and a cone have the same volume and base radius. Find the ratio of height of cone to its radius.', '["2:1", "3:1", "4:1", "8:1"]'::jsonb, 2, 'Given: 
 A sphere and a cone have equal volume 
 Both have the same radius r 
 Formula Used: 
 4 
 Volume of sphere = πr3 
 3 
 1 
 Volume of cone = πr2h 
 3 
 Solution: 
 4 1 
 πr3 = πr2h 
 3 3 
 4r = h 
 Ratio of height to radius = 4r : r = 4 : 1 
 Final Answer: 
 4 : 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A person invests ₹24,000 in two schemes - Scheme A at 18% and Scheme B at 12%, both simple interest. After 1 year, total interest is ₹3,840. How
 much in Scheme A?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A person invests ₹24,000 in two schemes - Scheme A at 18% and Scheme B at 12%, both simple interest. After 1 year, total interest is ₹3,840. How
 much in Scheme A?', '["\u20b98,000", "\u20b910,000", "\u20b912,000", "\u20b916,000"]'::jsonb, 3, 'Given: 
 Total investment = 24000 
 Rate of Scheme A = 18% 
 Rate of Scheme B = 12% 
 Time = 1 year 
 Total interest = 3840 
 Formula Used: 
 P ×R×T 
 SI = 
 100 
 Solution: 
 Let investment in Scheme A = x 
 Investment in Scheme B = 24000−x 
 Interest from A = 0.18x 
 Interest from B = 0.12(24000−x) 
 0.18x+0.12(24000−x) = 3840 
 0.06x = 960 
 x = 16000 
 Final Answer: 
 ₹16000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A hexagonal prism has a regular hexagon base with side 8 cm and height 12 cm. What is its volume?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A hexagonal prism has a regular hexagon base with side 8 cm and height 12 cm. What is its volume?', '["1920\u221a3 cm\u00b3", "1728\u221a2 cm\u00b3", "1152\u221a3 cm\u00b3", "2304\u221a3 cm\u00b3"]'::jsonb, 2, 'Given: 
 Side of hexagon a = 8 cm 
 Height of prism h = 12 cm 
 Concept Used: 
 Volume of prism = Area of base×Height 
 Formula Used: 
 3 3 
 Area of regular hexagon = a2 
 2 
 Volume = Area×h 
 Solution: 
 3 3 
 Area = ×82 
 2 
 3 3 
 = ×64 
 2 
 = 96 3 
 Volume = 96 3×12 
 = 1152 3 
 Final Answer: 
 1152 3cm3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A solid cylinder (radius 6 cm) has five cylindrical holes (radius 1.5 cm each) drilled throughout its length. Approximately what percent of volume is
 removed?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A solid cylinder (radius 6 cm) has five cylindrical holes (radius 1.5 cm each) drilled throughout its length. Approximately what percent of volume is
 removed?', '["25.25%", "36.60%", "42.75%", "31.25%"]'::jsonb, 3, 'Given: 
 Radius of solid cylinder = 6 
 Number of holes = 5 
 Radius of each hole = 1.5 
 Formula Used: 
 Volume = πr2h 
 Volume removed 
 Percentage removed = ×100 
 Original volume 
 Solution: 
 Let height = h 
 Original volume = π ×62 ×h = 36πh 
 Volume of one hole = π ×1.52 ×h = 2.25πh 
 Volume of 5 holes = 5×2.25πh = 11.25πh 
 11.25πh 
 Percentage removed = ×100 
 36πh 
 11.25 
 = ×100 
 36 
 = 31.25% 
 Final Answer: 
 31.25%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sector has central angle 144° and radius 7 cm. Another sector with the same radius has a central angle 4π/5 radians. What is the ratio of their
 areas?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A sector has central angle 144° and radius 7 cm. Another sector with the same radius has a central angle 4π/5 radians. What is the ratio of their
 areas?', '["1:1", "4:5", "5:6", "7:8"]'::jsonb, 0, 'Given: 
 θ = 144∘, r = 7 
 1 
 4π 
 θ = radians, r = 7 
 2 
 5 
 Formula Used: 
 θ 
 Area of sector(degrees) = πr2 
 360 
 1 
 Area of sector (radians) = r2θ 
 2 
 Solution: 
 144 
 A = ×π ×72 
 1 
 360 
 2 98π 
 = ×49π = 
 5 5 
 1 4π 
 A = ×72 × 
 2 
 2 5 
 98π 
 = 
 5 
 A : A = 1 : 1 
 1 2 
 Final Answer: 
 1 : 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 They reverted back to their original plan after the discussion.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 They reverted back to their original plan after the discussion.', '["returned back to their plan", "reverted to original plan", "reverted to their original plan", "went back to original plan"]'::jsonb, 2, 'The correct option is (c). 
 Explanation: The highlighted phrase reverted back is grammatically incorrect because it contains redundancy. The verb revert itself means to go
 back or to return to a previous state. Therefore, adding back after reverted repeats the same meaning and should be avoided in formal exam-level
 writing. 
 Option (c) removes the unnecessary word back and keeps the sentence complete and correct: reverted to their original plan.
 Grammatical rule used: Avoid tautology (unnecessary repetition). Certain verbs already include the idea of “back” (revert, return, repeat, etc.), so
 adding “back” makes the expression wordy and incorrect in standard usage. 
 Example: After realizing the mistake, the company reverted to the earlier policy. 
 Why other options are incorrect: 
 Option (a): “returned back” is also redundant because return already means “go back”. 
 Option (b): It omits the article and possessive clarity; “reverted to original plan” sounds incomplete compared to “their original plan”.
 Option (d): Meaning is acceptable, but it is not a direct substitution for the highlighted phrase in the most precise way; option (c) keeps the
 original verb and structure correctly. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: DISCORD') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: DISCORD', '["Uproar", "Concord", "Racket", "Clatter"]'::jsonb, 1, 'The correct option is (b). 
 DISCORD: Discord means lack of agreement, conflict, or disharmony among people or groups. It refers to a situation where there is difference of
 opinion and absence of peace. (Hindi meaning: असहमित/कलह) 
 Example: Constant discord in the team reduced productivity. 
 CONCORD: Concord means agreement, harmony, and peaceful relations. It is the direct opposite of discord because it shows unity and mutual
 understanding. (Hindi meaning: सामंजस्य/मेल-िमलाप) 
 Example: The neighbours lived in concord for many years. 
 Synonyms of DISCORD: conflict, disagreement, strife, disharmony. 
 Antonyms of DISCORD: concord, harmony, agreement, unity. 
 Meanings of other options: 
 Option (a) Uproar: a loud disturbance or commotion (Hindi meaning: हंगामा). 
 Option (c) Racket: loud unpleasant noise; also illegal activity (Hindi meaning: शोर/धंधा). 
 Option (d) Clatter: a rattling sound of repeated striking (Hindi meaning: खड़खड़ाहट). 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: RUSE') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: RUSE', '["Trickery", "Candor", "Deceit", "Fraud"]'::jsonb, 1, 'The correct option is (b). 
 RUSE: A ruse means a clever trick or deception used to mislead someone. It is generally a planned strategy to create a false impression. (Hindi
 meaning: चाल/धोखा) 
 Example: The thief used a ruse to distract the guard. 
 CANDOR: Candor means honesty, openness, and frankness in speech and behaviour. It is the opposite of ruse because it shows truthfulness rather
 than deception. (Hindi meaning: ईमानदारी/स्पष्टता) 
 Example: Her candor during the interview impressed everyone. 
 Synonyms of RUSE: trick, ploy, stratagem, deception. 
 Antonyms of RUSE: candor, honesty, sincerity, openness. 
 Meanings of other options: 
 Option (a) Trickery: the practice of deceiving people (Hindi meaning: धोखेबाज़ी). 
 Option (c) Deceit: intentional misleading or lying (Hindi meaning: छल/कपट). 
 Option (d) Fraud: wrongful deception for gain (Hindi meaning: धोखाधड़ी). 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: DETRIMENTAL') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: DETRIMENTAL', '["Damaging", "Beneficial", "Soothing", "Supportive"]'::jsonb, 0, 'The correct option is (a). 
 DETRIMENTAL: Detrimental means harmful or causing damage. It refers to something that produces a negative effect and is not good for health,
 progress, or success. (Hindi meaning: हािनकारक) 
 Example: Smoking is detrimental to human health. 
 DAMAGING: Damaging means causing harm, injury, or loss. It matches the meaning of detrimental because both indicate negative impact. (Hindi
 meaning: नुकसानदेह) 
 Example: Harsh words can be damaging to relationships. 
 Synonyms of DETRIMENTAL: harmful, damaging, injurious, adverse. 
 Antonyms of DETRIMENTAL: beneficial, helpful, advantageous, wholesome. 
 Meanings of other options: 
 Option (b) Beneficial: producing good results; helpful (Hindi meaning: लाभकारी). 
 Option (c) Soothing: calming; relieving discomfort (Hindi meaning: शांत करने वाला). 
 Option (d) Supportive: giving help or encouragement (Hindi meaning: सहायक). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 The man was charged for fraud.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 The man was charged for fraud.', '["charged with fraud", "charged by fraud", "charged of fraud", "charged on fraud"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: In standard English, when someone is accused of a crime, the verb charge is followed by the preposition with. Therefore, the correct
 expression is charged with fraud, not “charged for fraud”. “For” is used more naturally for reasons/punishment (e.g., punished for a crime), but with
 “charged” (accused), the fixed pattern is charge someone with something. 
 Hence, the sentence should be: The man was charged with fraud. 
 Grammatical rule used: Correct prepositional collocation: charge + with + offence. 
 Example: The driver was charged with reckless driving. 
 Why other options are incorrect: 
 Option (b): “charged by” would incorrectly indicate the agent (who charged him), not the offence.
 Option (c): “charged of” is not a correct collocation in formal English. 
 Option (d): “charged on” is incorrect for offences; “on” is used in different contexts (e.g., on a charge of), not directly after “charged”.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The report will have been submitted by the analyst before the deadline.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The report will have been submitted by the analyst before the deadline.', '["The analyst will submit the report before the deadline.", "The analyst had submitted the report before the deadline.", "The analyst has submitted the report before the deadline.", "The analyst will have submitted the report before the deadline."]'::jsonb, 3, 'The correct option is (d). 
 Explanation: The given sentence is in Future Perfect Passive: will have been + past participle. To convert it into active voice, we make the agent
 (doer) the subject and keep the same tense (future perfect). 
 Passive: The report will have been submitted by the analyst before the deadline. 
 Active must be: The analyst will have submitted the report before the deadline. 
 This matches option (d). The tense remains future perfect because the action will be completed before a future time (the deadline).
 Structure: 
 Active voice: Subject + will have + V3 + object + time phrase. 
 Passive voice: Object + will have been + V3 + by + agent + time phrase. 
 Why other options are incorrect: 
 Option (a): “will submit” is simple future, not future perfect; it changes the tense. 
 Option (b): “had submitted” is past perfect; tense becomes past, which is incorrect. 
 Option (c): “has submitted” is present perfect; tense changes and does not fit the original meaning.
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 Each of the reports ____________ been verified before submission.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 Each of the reports ____________ been verified before submission.', '["has", "have", "is", "has been being"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: The subject is Each, which is a singular distributive pronoun. Even though “reports” is plural in form, the phrase each of treats every item
 individually, so the verb must be singular. 
 The sentence also requires the structure of present perfect passive: has been verified. Since the blank comes before “been verified”, the correct
 helping verb is has. 
 Correct sentence: Each of the reports has been verified before submission. 
 Grammar rule used: Each / each of + plural noun takes a singular verb. 
 Example: Each of the students has submitted the assignment. 
 Why other options are incorrect: 
 Option (b) have: plural verb; does not agree with “each”. 
 Option (c) is: would create “is been verified”, which is ungrammatical. 
 Option (d) has been being: incorrect and unnecessary progressive passive form; it does not fit the completed action sense here.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 She said, “ Where have you been living for the past few months?”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 She said, “ Where have you been living for the past few months?”', '["She asked where had I been living for the past few months.", "She asked where I had been living for the past few months.", "She asked where I have been living for the past few months.", "She said where I had been living for the past few months."]'::jsonb, 1, 'The correct option is (b). 
 Explanation: The given sentence is a wh-question in direct speech. While converting a question into indirect speech, the following rules apply:
 Reporting verb changes to asked/inquired (not “said”). 
 The question form changes to a statement form, so no inversion is used (subject comes before verb).
 Since the reporting verb is in the past (“said”), the tense usually backshifts: present perfect continuous (have been living) becomes past
 perfect continuous (had been living). 
 The question mark is removed. 
 Therefore: “Where have you been living...?” becomes: She asked where I had been living for the past few months.
 Why other options are incorrect: 
 Option (a): Uses inversion “had I been living”, which is incorrect in indirect speech. 
 Option (c): Does not backshift the tense; “have been living” should become “had been living”. 
 Option (d): Uses “said” instead of “asked” and does not correctly report a question. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The manager said that the employees were adapting to the new system quickly.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The manager said that the employees were adapting to the new system quickly.', '["\u201cThe employees are adapting to the new system quickly,\u201d said the manager.", "\u201cThe employees were adapting to the new system quickly,\u201d said the manager.", "\u201cThe employees adapted to the new system quickly,\u201d said the manager.", "\u201cThe employees had adapted to the new system quickly,\u201d said the manager."]'::jsonb, 0, 'The correct option is (a). 
 Explanation: The given sentence is in indirect speech with reporting verb said (past). In reported speech, present continuous often changes to past
 continuous. 
 Indirect: The manager said that the employees were adapting to the new system quickly. 
 Here, were adapting indicates a backshift from the direct form are adapting. So, the direct speech should be:
 “The employees are adapting to the new system quickly,” said the manager. 
 Rules applied: 
 Remove “that” and place the original statement inside quotation marks. 
 Reverse the tense back to the original probable direct form: were adapting → are adapting. 
 Keep the reporting clause “said the manager” outside the quotes. 
 Why other options are incorrect: 
 Option (b): Keeps the backshifted tense; direct speech typically uses the original tense (are adapting).
 Option (c): Simple past “adapted” changes the aspect and meaning. 
 Option (d): Past perfect “had adapted” shows completion, which is not intended here. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 That none of the applicants considered the policy fair (1)/ is hardly shocking given (2)/ that neither the supervisor nor the HR officer (3)/ were
 informed in advance. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 That none of the applicants considered the policy fair (1)/ is hardly shocking given (2)/ that neither the supervisor nor the HR officer (3)/ were
 informed in advance. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 3, 'The correct option is (d). 
 Explanation: The error lies in the subject-verb agreement in part (4): were informed. The subject is a correlative conjunction structure: neither the
 supervisor nor the HR officer. In “neither...nor...” constructions, the verb agrees with the subject closest to it (rule of proximity).
 Here, the nearer subject is the HR officer, which is singular. Therefore, the verb must also be singular: was informed, not “were informed”.
 Correct sentence: ...that neither the supervisor nor the HR officer was informed in advance. 
 Grammatical rule used: With neither...nor / either...or, the verb agrees with the nearest subject. 
 Example: Neither the teacher nor the students are ready. (nearest subject: students, plural) 
 Information booster: If both subjects are singular, use a singular verb; if the nearer subject is plural, use a plural verb, even if the first subject is
 singular. 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitute for: “A professional who makes detailed maps showing terrain/features”.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Choose the correct one-word substitute for: “A professional who makes detailed maps showing terrain/features”.', '["Archivist", "Topographer", "Pharmacist", "Sculptor"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: A topographer is a professional who studies and describes the physical features of land and prepares detailed maps showing terrain,
 elevations, and natural/man-made features. Such mapping is called topography. (Hindi meaning: स्थलाकृ ितक मानिचत्रकार)
 Example: The topographer prepared a precise map of the hilly region for the project. 
 Meanings of the other options: 
 Option (a) Archivist: a person who manages and preserves records/documents (Hindi meaning: अिभलेखागार-पालक).
 Option (c) Pharmacist: a person qualified to prepare and dispense medicines (Hindi meaning: औषध िवे ता).
 Option (d) Sculptor: an artist who makes sculptures by carving or modelling (Hindi meaning: मूितकार).
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: Get cold feet') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: Get cold feet', '["To lose courage at the last moment", "To request urgent help", "To act bravely under pressure", "To accept failure politely"]'::jsonb, 0, 'The correct option is (a). 
 Meaning of idiom (Get cold feet): The idiom “get cold feet” means to suddenly become nervous or afraid and lose courage at the last moment,
 especially before doing something important or risky. (Hindi idiom/meaning: आिख़री समय पर डर जाना/िहम्मत हार जाना)
 Example: He decided to start a business, but he got cold feet just before investing the money. 
 Why option (a) is correct: It directly matches the standardC iodpioymrigahtitc ©m e2a0n2i6n gA:d ldoass2 4o7f courage at the crucial time.
 Why other options are incorrect: 
 Option (b): This is not connected to fear or hesitation; it suggests seeking help. 
 Option (c): This is the opposite meaning; “cold feet” indicates fear, not bravery. 
 Option (d): Politely accepting failure is unrelated to the idiom. 
 Other related idioms and meanings: 
 Lose heart: to lose hope or confidence. 
 Back out: to withdraw from an agreement or plan. 
 Have butterflies in the stomach: to feel nervous before an event. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Change the following from active to passive: 
 Will the committee review the amended policy immediately?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Change the following from active to passive: 
 Will the committee review the amended policy immediately?', '["Will the amended policy be reviewed immediately by the committee?", "Will the amended policy being reviewed immediately by the committee?", "Will the amended policy have been reviewed immediately by the committee?", "Will the amended policy reviewed immediately by the committee?"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: The given sentence is an interrogative sentence in simple future (will + base verb) in active voice:
 Active: Will the committee (subject) review (V1) the amended policy (object) immediately? 
 To change active to passive: 
 Make the object the new subject: “the amended policy”. 
 Use the passive structure for simple future: will + be + V3. 
 Keep the question form by placing “will” before the subject. 
 Add the agent with “by” if required: “by the committee”. 
 Passive: Will the amended policy be reviewed immediately by the committee? 
 Why other options are incorrect: 
 Option (b): “being reviewed” is grammatically incorrect after “will” in simple future passive. 
 Option (c): “will have been reviewed” changes the tense to future perfect. 
 Option (d): Missing auxiliary “be”; passive cannot be formed without it. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Spot the correct spelling of microorganism-based pollution cleanup.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Spot the correct spelling of microorganism-based pollution cleanup.', '["Bioremediation", "Bioremydiation", "Biorimediation", "Bioremedation"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: The correct spelling for microorganism-based pollution cleanup is Bioremediation. Bioremediation refers to the process of using living
 organisms (mainly microbes/plants) to break down or remove pollutants from soil, water, or the environment. (Hindi meaning: जैव-उपचार/जैव-
 परशोधन) 
 Example: Oil-contaminated soil can be cleaned through bioremediation using specific bacteria. 
 Meanings of all the given options: 
 Option (a) Bioremediation: pollution cleanup using organisms (Hindi meaning: जैव-परशोधन). 
 Option (b) Bioremydiation: incorrect spelling; not a standard word (Hindi meaning: अशुद्ध वतनी).
 Option (c) Biorimediation: incorrect spelling; not a standard word (Hindi meaning: अशुद्ध वतनी).
 Option (d) Bioremedation: incorrect spelling; missing “i” before “ation” (Hindi meaning: अशुद्ध वतनी).
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. It begins with identifying a clear question and collecting relevant information through observation or study.
 2. Scientific inquiry plays a crucial role in developing reliable knowledge and improving human life.
 3. The results are then analysed and presented so others can examine, replicate, and evaluate them. 
 4. This approach may be exploratory to understand ideas, or experimental to test a specific hypothesis.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. It begins with identifying a clear question and collecting relevant information through observation or study.
 2. Scientific inquiry plays a crucial role in developing reliable knowledge and improving human life.
 3. The results are then analysed and presented so others can examine, replicate, and evaluate them. 
 4. This approach may be exploratory to understand ideas, or experimental to test a specific hypothesis.', '["2, 1, 4, 3", "1, 2, 4, 3", "2, 4, 1, 3", "4, 1, 3, 2"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: Sentence (2) is the best opening because it introduces the topic broadly by defining the importance of scientific inquiry. After
 introducing the concept, sentence (1) logically follows by explaining how scientific inquiry starts (a clear question and data collection). Sentence (4)
 then adds further detail by describing the two common forms of this approach (exploratory or experimental). Finally, sentence (3) completes the
 process by describing what happens after the inquiry: results are analysed and presented for replication and evaluation.
 Correct sequence logic: 
 2: Introduces the main idea and importance of scientific inquiry. 
 1: Explains the first step of the process (question and observation/study). 
 4: Classifies the approach into types (exploratory/experimental). 
 3: Concludes with outcome and sharing of results for verification. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. The most common model is a peer-to-peer setup, where control is shared rather than held by one authority.
 2. A decentralized ledger system records transactions across multiple nodes instead of storing them in a single place.
 3. This shared structure increases trust because updates are accepted only after agreement across the network.
 4. It works by distributing identical copies of the record to many computers connected through the internet.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. The most common model is a peer-to-peer setup, where control is shared rather than held by one authority.
 2. A decentralized ledger system records transactions across multiple nodes instead of storing them in a single place.
 3. This shared structure increases trust because updates are accepted only after agreement across the network.
 4. It works by distributing identical copies of the record to many computers connected through the internet.', '["2, 4, 1, 3", "4, 2, 1, 3", "1, 4, 2, 3", "2, 1, 3, 4"]'::jsonb, 0, 'The correct option is (a). 
 Explanation: Sentence (2) should start because it defines what a decentralized ledger system is. Sentence (4) follows naturally because “It” refers to
 the decentralized ledger system and explains how it works by distributing identical copies. Sentence (1) then adds a key structural feature: a peer-to-
 peer model with shared control. Finally, sentence (3) concludes by stating the benefit of this shared structure, i.e., increased trust due to network
 agreement. 
 Correct sequence logic: 
 2: Definition of decentralized ledger (records across multiple nodes). 
 4: Mechanism (identical copies distributed to many computers). 
 1: Common model explained (peer-to-peer shared control). 
 3: Result/benefit (trust increases through network agreement). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 The panel opted ___________ extending the deadline due to strict compliance rules.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 The panel opted ___________ extending the deadline due to strict compliance rules.', '["for", "against", "with", "on"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: The verb opt forms fixed collocations: opt for (choose in favour of) and opt against (choose not to; decide against). The sentence
 meaning is that the panel decided not to extend the deadline because of strict compliance rules. Therefore, opted against extending is correct.
 Correct sentence: The panel opted against extending the deadline due to strict compliance rules. 
 Example: The committee opted against postponing the examination. 
 Why other options are incorrect: 
 Option (a) for: would mean the panel chose to extend, which contradicts the implied restriction “due to strict compliance rules”.
 Option (c) with: “opt with” is not a correct collocation. 
 Option (d) on: “opt on” is not used in this meaning. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 Neither the captain nor the players _______________ ready to begin without the referee.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 Neither the captain nor the players _______________ ready to begin without the referee.', '["is", "were", "has been", "was"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: The subject uses neither...nor.... In such structures, the verb agrees with the subject closest to it (rule of proximity). The nearest subject
 here is the players, which is plural. Therefore, the verb must be plural: were. 
 Correct sentence: Neither the captain nor the players were ready to begin without the referee. 
 Grammar rule used: With neither...nor / either...or, verb agreement follows the nearest subject. 
 Example: Neither the manager nor the workers were satisfied with the decision. 
 Why other options are incorrect: 
 Option (a) is: singular; does not agree with nearest plural subject “players”. 
 Option (c) has been: singular present perfect; incorrect agreement and tense. 
 Option (d) was: singular past; incorrect agreement with “players”. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the sentence with the correct homonym of the highlighted word: 
 The guards stood in pike formation along the causeway.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the sentence with the correct homonym of the highlighted word: 
 The guards stood in pike formation along the causeway.', '["At dawn, the angler reeled in a pike from the quiet river.", "The captive was sentenced to be displayed on the pike as a warning.", "The long pike of the foot-soldier helped break the rival ranks.", "Beside the knight\u2019s shield, the pike reflected the torchlight."]'::jsonb, 0, 'The correct answer is option (a). 
 • In the given sentence, pike refers to a type of weapon/spear used in military formation. 
 • A homonym is a word that has the same spelling/pronunciation but different meaning. 
 • In option (a), pike refers to a kind of fish (a freshwater predatory fish), which is a completely different meaning from “pike” (weapon). Hence, it
 contains the homonym of the highlighted word. 
 • Meaning of the highlighted word (pike) in the question: 
 – Pike (weapon): a long spear used by soldiers (Hindi: भाला/लंबा बरछा) 
 – Example: The soldiers marched forward holding their pikes upright. 
 • Meaning of “pike” in option (a): 
 – Pike (fish): a freshwater fish (Hindi: एक प्रकार की मछली) 
 – Example: He caught a pike during the winter fishing trip. 
 Why other options are incorrect: 
 • (b) “displayed on the pike” → pike is used as a stake/spear, still the weapon sense, not a different meaning.
 • (c) “foot-soldier… pike” → clearly the weapon, same meaning as in the question. 
 • (d) “the pike reflected the torchlight” → again indicates a metal weapon, same meaning as in the question.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 Neither the analysis of revenue nor the forecast of expenditure patterns (1)/ seem to reflect the supply bottlenecks (2)/ that medium-sized
 manufacturers experience (3)/ during sudden market contractions. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 Neither the analysis of revenue nor the forecast of expenditure patterns (1)/ seem to reflect the supply bottlenecks (2)/ that medium-sized
 manufacturers experience (3)/ during sudden market contractions. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 1, 'The correct option is (b). 
 Explanation: The error is in part (2): seem to reflect. The subject is: Neither the analysis of revenue nor the forecast of expenditure patterns. Both
 “analysis” and “forecast” are singular nouns. In a “neither...nor...” structure, the verb agrees with the nearest subject; however, here both subjects are
 singular, so the verb must be singular. 
 Therefore, seem (plural verb) should be replaced with seems (singular verb). 
 Correct sentence: Neither the analysis of revenue nor the forecast of expenditure patterns seems to reflect the supply bottlenecks that medium-sized
 manufacturers experience during sudden market contractions. 
 Grammatical rule used: Subject-verb agreement with neither...nor; verb agrees with the nearest subject, and if both are singular, use singular verb.
 Example: Neither the teacher nor the principal is available today. 
 Information booster: Many candidates mistakenly use a plural verb after “neither...nor...” because the sentence feels long. Always identify the head
 nouns and apply agreement accurately. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If + = ×, - = ÷, × = +, ÷ = -, then find: 
 24 + 6 - 2 × 4 ÷ 2 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If + = ×, - = ÷, × = +, ÷ = -, then find: 
 24 + 6 - 2 × 4 ÷ 2 = ?', '["76", "72", "78", "74"]'::jsonb, 3, 'Given: 24 + 6 - 2 × 4 ÷ 2 = ? 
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
 New equation: 24 × 6 ÷ 2 + 4 - 2 = ? 
 24 × 3 + 4 - 2 = ? 
 72 + 4 - 2 = ? 
 76 - 2 = ? 
 ? = 74 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 CFG, EHI, GJK, ILM, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Select the letter-cluster from among the given options that can replace the question mark (?) in the following series.
 CFG, EHI, GJK, ILM, ?', '["KNO", "JMN", "JMO", "KMN"]'::jsonb, 0, 'Given: CFG, EHI, GJK, ILM, ? 
 Logic: Letters are increasing + 2 place. 
 C + 2 = E, E + 2 = G, G + 2 = I, I + 2 = K 
 F + 2 = H, H + 2 = J, J + 2 = L, L + 2 = N 
 G + 2 = I, I + 2 = K, K + 2 = M, M + 2 = O 
 So, the missing term is KNO. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following is/are identical to the address given? 
 1. Rohit Kumar, Flat 12A, Sunrise Apartments, Andheri East, Mumbai - 400069 
 2. Rohit Kumar, Flat 12A, Sunrise Apartments, Andheri East, Mumbai - 400069 
 3. Rohit Kumar, Flat 12-A, Sunrise Apartments, Andheri East, Mumbai - 400069 
 4. Rohit Kumar, Flat 12A, Sunrise Apartment, Andheri East, Mumbai - 400069') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which of the following is/are identical to the address given? 
 1. Rohit Kumar, Flat 12A, Sunrise Apartments, Andheri East, Mumbai - 400069 
 2. Rohit Kumar, Flat 12A, Sunrise Apartments, Andheri East, Mumbai - 400069 
 3. Rohit Kumar, Flat 12-A, Sunrise Apartments, Andheri East, Mumbai - 400069 
 4. Rohit Kumar, Flat 12A, Sunrise Apartment, Andheri East, Mumbai - 400069', '["1 and 2", "1 and 3", "2 and 4", "3 and 4"]'::jsonb, 0, 'Given: 
 1. Rohit Kumar, Flat 12A, Sunrise Apartments, Andheri East, Mumbai - 400069 
 2. Rohit Kumar, Flat 12A, Sunrise Apartments, Andheri East, Mumbai - 400069 
 3. Rohit Kumar, Flat 12-A, Sunrise Apartments, Andheri East, Mumbai - 400069 
 4. Rohit Kumar, Flat 12A, Sunrise Apartment, Andheri East, Mumbai - 400069 
 Now, we check each options. 
 Option (a):1 and 2 
 Both addresses are exactly the same. 
 Option (b): 1 and 3 
 Address 3 has 12-A instead of 12A, so it is not identical. 
 Option (c): 2 and 4 
 Address 4 has Apartment instead of Apartments, so it is not identical. 
 Option (d): 3 and 4 
 Both addresses differ from the given address, so this option is incorrect. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘+’ means ‘×’, ‘-’ means ‘÷’, ‘×’ means ‘+’ and ‘÷’ means ‘-’. Find the value of: 10 ÷ 4 + 6 × 32 - 8 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘+’ means ‘×’, ‘-’ means ‘÷’, ‘×’ means ‘+’ and ‘÷’ means ‘-’. Find the value of: 10 ÷ 4 + 6 × 32 - 8 = ?', '["-6", "-8", "-10", "-12"]'::jsonb, 2, 'Given: 10 ÷ 4 + 6 × 32 - 8 = ? 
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
 New equation: 10 - 4 × 6 + 32 ÷ 8 = ? 
 10 - 4 × 6 + 4 = ? 
 10 - 24 + 4 = ? 
 14 - 24 = ? 
 ? = - 10 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The following equation is correct. Which two signs should be interchanged to correct it? 
 24 - 6 ÷ 3 × 2 + 4 = 24') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The following equation is correct. Which two signs should be interchanged to correct it? 
 24 - 6 ÷ 3 × 2 + 4 = 24', '["- and \u00f7", "\u00d7 and +", "\u00f7 and \u00d7", "- and +"]'::jsonb, 3, 'Given: 24 - 6 ÷ 3 × 2 + 4 = 24 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 Now, we check each options. 
 Option (a): - and ÷ 
 New equation: 24 ÷ 6 - 3 × 2 + 4 = 24 
 4 - 3 × 2 + 4 = 24 
 4 - 6 + 4 = 24 
 8 - 6 = 24 
 2 = 24 
 Option (b): × and + 
 New equation: 24 - 6 ÷ 3 + 2 × 4 = 24 
 24 - 2 + 2 × 4 = 24 
 24 - 2 + 8 = 24 
 32 - 2 = 24 
 30 = 24 
 Option (c): ÷ and × 
 New equation: 24 - 6 × 3 ÷ 2 + 4 = 24 
 24 - 18 ÷ 2 + 4 = 24 
 24 - 9 + 4 = 24 
 28 - 9 = 24 
 19 = 24 
 Option (d): - and + 
 New equation: 24 + 6 ÷ 3 × 2 - 4 = 24 
 24 + 2 × 2 - 4 = 24 
 24 + 4 - 4 = 24 
 28 - 4 = 24 
 24 = 24 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'ROADMAP is to ORADPAM as JOURNEY is to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'ROADMAP is to ORADPAM as JOURNEY is to:', '["OJURYEN", "UOJRNEY", "UOJRENY", "OJURNEY"]'::jsonb, 0, 'Given: ROADMAP is to ORADPAM as JOURNEY is to: 
 Logic: Position of letters are interchanged. 
 For, ROADMAP - ORADPAM 
 Similarly, 
 JOURNEY - ? 
 So, JOURNEY is to OJURYEN. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 3 # 2 = 13, 4 # 3 = 25, then 5 # 4 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 3 # 2 = 13, 4 # 3 = 25, then 5 # 4 = ?', '["39", "41", "43", "45"]'::jsonb, 1, 'Given: If 3 # 2 = 13, 4 # 3 = 25 
 Logic: 1st number2+ 2nd number2= 3rd number 
 For, 3 # 2 = 13 
 32+ 22= 9 + 4 = 13 
 For, 4 # 3 = 25 
 42+ 32= 16 + 9 = 25 
 Similarly, 
 5 # 4 = ? 
 52+ 42= 25 + 16 = 41 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statements: 
 A > B = C, D ≤ E < B, F > A 
 Conclusions: 
 I. F > C 
 II. D < A') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statements: 
 A > B = C, D ≤ E < B, F > A 
 Conclusions: 
 I. F > C 
 II. D < A', '["Only I is true", "Only II is true", "Both I and II are true", "Neither I nor II is true"]'::jsonb, 2, 'Statements: 
 A > B = C, D ≤ E < B, F > A 
 Conclusions: 
 I. F > C 
 From F > A and A > B = C ⟹ F > A > C. 
 Conclusion I is true. 
 II. D < A 
 From D < B and B < A ⟹ D < A. 
 Conclusion II is true. 
 So, Both I and II are true. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the letters to form the name of a fruit:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the letters to form the name of a fruit:', '["lpeap", "appel", "paple", "apple"]'::jsonb, 3, 'Explanation of all options: 
 Option (a): lpeap 
 Letters are not in the correct order to form a fruit name. 
 Option (b): appel 
 Spelling is incorrect; letters are misplaced. 
 Option (c): paple 
 Extra p is misplaced; spelling is incorrect. 
 Option (d): apple 
 Correct rearrangement forming the fruit name apple. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: 
 The price of petrol has increased. 
 Conclusions: 
 I. Transportation costs may rise. 
 II. People will stop using vehicles.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statement: 
 The price of petrol has increased. 
 Conclusions: 
 I. Transportation costs may rise. 
 II. People will stop using vehicles.', '["Only I follows", "Only II follows", "Both follow", "Neither follows"]'::jsonb, 0, 'Statement: 
 The price of petrol has increased. 
 Conclusions: 
 I. Transportation costs may rise. 
 This logically follows. Petrol is a major input for transportation, so an increase in petrol price can increase transport costs.
 II. People will stop using vehicles. 
 This does not logically follow. Even if petrol prices rise, people may reduce usage or look for alternatives, but they will not completely stop using
 vehicles. 
 So, Only I follows. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: 
 Online education provides flexibility but requires reliable internet access. 
 Assumptions: 
 I. Students have access to the internet. 
 II. Flexibility improves learning outcomes. 
 III. Internet connectivity is essential for online education.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statement: 
 Online education provides flexibility but requires reliable internet access. 
 Assumptions: 
 I. Students have access to the internet. 
 II. Flexibility improves learning outcomes. 
 III. Internet connectivity is essential for online education.', '["Only I and III are implicit", "Only II and III are implicit", "Only I is implicit", "All are implicit"]'::jsonb, 0, 'Statement: 
 Online education provides flexibility but requires reliable internet access. 
 Assumptions: 
 I. Students have access to the internet. 
 This is implicit. Talking about online education assumes that students can access the internet; otherwise, online education wouldn’t be possible.
 II. Flexibility improves learning outcomes. 
 This is n ot implicit. The statement only says online education provides flexibility, not that flexibility necessarily improves learning outcomes.
 III. Internet connectivity is essential for online education. 
 This is implicit. The statement explicitly mentions that online education requires reliable internet access, which assumes internet connectivity is
 essential. 
 So, Only I and III are implicit. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Pointing to a girl, a woman said, “She is the daughter of my brother’s wife.” How is the girl related to the woman?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Pointing to a girl, a woman said, “She is the daughter of my brother’s wife.” How is the girl related to the woman?', '["Mother", "Niece", "Sister", "Cousin"]'::jsonb, 1, 'Given: Pointing to a girl, a woman said, “She is the daughter of my brother’s wife.” 
 From the given information blood relation diagram will be. 
 So, the girl is niece of the woman. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Identify the relation between Statement I and Statement II. 
 Statement I: 
 The company’s sales increased this year. 
 Statement II: 
 The company expanded its distribution network.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Identify the relation between Statement I and Statement II. 
 Statement I: 
 The company’s sales increased this year. 
 Statement II: 
 The company expanded its distribution network.', '["I is the cause and II is the effect", "II is the cause and I is the effect", "Both are independent", "No relation"]'::jsonb, 1, 'Statement I: 
 The company’s sales increased this year.This describes a result or outcome—it tells us what happened but not the reason.
 Statement II: 
 The company expanded its distribution network. 
 This describes an action/cause—expanding distribution helps reach more customers. 
 Relation: Because expanding the distribution network can lead to higher sales, Statement II is the cause and Statement I is the effect.
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What will come at the place of question mark? 7, 13, 25, 49, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What will come at the place of question mark? 7, 13, 25, 49, ?', '["95", "97", "99", "101"]'::jsonb, 1, 'Given: 7, 13, 25, 49, ? 
 Logic: Numbers are multiply by 2 and - 1 place. 
 7 × 2 - 1 = 13 
 13 × 2 - 1 = 25 
 25 × 2 - 1 = 49 
 49 × 2 - 1 = 97 
 So, the missing term is 97. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 20% of a number is 40, what is the number?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 20% of a number is 40, what is the number?', '["160", "180", "200", "240"]'::jsonb, 2, 'Given: If 20% of a number is 40. 
 Solution: 
 20% of a number = 40 
 40×100 
 Number = = 200 
 20 
 So, 200 is the number. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the address that is the same as the one given below. 
 No. 21, Green Park Residency, Bhopal, Madhya Pradesh - 462001') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Choose the address that is the same as the one given below. 
 No. 21, Green Park Residency, Bhopal, Madhya Pradesh - 462001', '["No. 21, Green Park Residency, Bhopal, MP - 462001", "No. 21, Green Park Residency, Bhopal, Madhya Pradesh - 462001", "No. 12, Green Park Residency, Bhopal, Madhya Pradesh - 462001", "No. 21, Green Park Residency, Indore, Madhya Pradesh - 462001"]'::jsonb, 1, 'Given: 
 No. 21, Green Park Residency, Bhopal, Madhya Pradesh - 462001 
 Now check each options. 
 Option (a): No. 21, Green Park Residency, Bhopal, MP - 462001 
 “MP” is used instead of Madhya Pradesh, so it is not exactly the same. 
 Option (b): No. 21, Green Park Residency, Bhopal, Madhya Pradesh - 462001 
 Matches the given address exactly in all details. 
 Option (c): No. 12, Green Park Residency, Bhopal, Madhya Pradesh - 462001 
 House number is 12 instead of 21. 
 Option (d): No. 21, Green Park Residency, Indore, Madhya Pradesh - 462001 
 City is Indore instead of Bhopal. 
 So, No. 21, Green Park Residency, Bhopal, Madhya Pradesh - 462001 is same. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 7 * 2 = 98 and 9 * 3 = 243, then 5 * 4 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 7 * 2 = 98 and 9 * 3 = 243, then 5 * 4 = ?', '["100", "120", "125", "140"]'::jsonb, 0, 'Given: If 7 * 2 = 98 and 9 * 3 = 243 
 Logic: (1st number)2 × 2nd number = 3rd number 
 For, 7 * 2 = 98 
 (7)2× 2 = 49 × 2 = 98 
 For, 9 * 3 = 243 
 (9)2× 3 = 81 × 3 = 243 
 Similarly, 
 5 * 4 = ? 
 (5)2× 4 = 25 × 4 = 100 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What comes next? 2, 4, 12, 48, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What comes next? 2, 4, 12, 48, ?', '["230", "240", "220", "384"]'::jsonb, 1, 'Given: 2, 4, 12, 48, ? 
 Logic: Numbers are multiply by natural number from 2. 
 2 × 2 = 4 
 4 × 3 = 12 
 12 × 4 = 48 
 48 × 5 = 240 
 So, the missing term is 240. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: 
 Crime rates decreased after better street lighting. 
 Conclusions: 
 I. Visibility reduces crime. 
 II. Criminals prefer darkness.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statement: 
 Crime rates decreased after better street lighting. 
 Conclusions: 
 I. Visibility reduces crime. 
 II. Criminals prefer darkness.', '["Only I follows", "Only II follows", "Both follow", "Neither follows"]'::jsonb, 2, 'Statement: 
 Crime rates decreased after better street lighting. 
 Conclusions: 
 I. Visibility reduces crime. 
 Better street lighting improves visibility, which helps reduce crime — this follows from the statement.
 II. Criminals prefer darkness. 
 If crime decreases after better lighting, it implies criminals prefer darkness — this also follows. 
 So, Both follow. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If CAT is coded as BZS, how is DOG coded?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If CAT is coded as BZS, how is DOG coded?', '["CNF", "CPF", "DNF", "BNF"]'::jsonb, 0, 'Given: If CAT is coded as BZS. 
 Logic: Letters are decreasing - 1 place. 
 For, CAT - BZS 
 C - 1 = B, A - 1 = Z, T - 1 = S 
 Similarly, 
 DOG - ? 
 D - 1 = C, O - 1 = N, G - 1 = F 
 So, DOG is coded as CNF. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What comes next? 
 BDF, EGI, HJL, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'What comes next? 
 BDF, EGI, HJL, ?', '["LNP", "KNO", "MPR", "KMO"]'::jsonb, 3, 'Given: BDF, EGI, HJL, ? 
 Logic: Letters are increasing + 3 place. 
 B + 3 = E, E + 3 = H, H + 3 = K 
 D + 3 = G, G + 3 = J, J + 3 = M 
 F + 3 = I, I + 3 = L, L + 3 = O 
 So, the missing term is KMO. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the odd one out: 
 Mahatma Gandhi, Subhash Chandra Bose, Jawaharlal Nehru, Bhagat Singh, Rani Lakshmibai') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Find the odd one out: 
 Mahatma Gandhi, Subhash Chandra Bose, Jawaharlal Nehru, Bhagat Singh, Rani Lakshmibai', '["Mahatma Gandhi", "Subhash Chandra Bose", "Jawaharlal Nehru", "Bhagat Singh"]'::jsonb, 2, 'Mahatma Gandhi, Subhash Chandra Bose, Bhagat Singh and Rani Lakshmibai were freedom fighters or revolutionaries.
 Jawaharlal Nehru was the only one who became the Prime Minister of India. 
 So, Jawaharlal Nehru is odd one out. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which dynasty is credited with early fortifications around the Delhi region before the Sultanate period?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which dynasty is credited with early fortifications around the Delhi region before the Sultanate period?', '["Paramaras", "Chahamanas", "Tomaras", "Palas"]'::jsonb, 2, 'The correct answer is (C) Tomaras 
 Explanation: 
 • The Tomara dynasty is credited with establishing the first city in the Delhi region, known as ''Dhillika''.
 • Anangpal Tomar, a prominent ruler of this dynasty, is often cited as the founder of Delhi in the 8th century and built the citadel of Lal Kot.
 • These early fortifications formed the nucleus around which subsequent rulers, including the Chauhans and later the Delhi Sultans, expanded their
 capitals. 
 • The Tomaras were originally feudatories of the Gurjara-Pratiharas before becoming independent. 
 Information Booster: 
 • Iron Pillar of Delhi: Though much older (Gupta period), the Tomaras are believed to have moved the famous Iron Pillar to its current location in
 the Qutb complex. 
 • Succession: The Tomaras were defeated by the Chahamanas (Chauhans) of Ajmer in the mid-12th century, who then occupied Delhi.
 • Suraj Kund: An ancient reservoir in Haryana, near Delhi, is also attributed to the Tomara king Surajpal.
 Additional Knowledge: 
 • Paramaras (Option A): A Rajput dynasty that ruled the Malwa region (Central India), with their capital at Dhar and Ujjain; Raja Bhoj was their most
 famous ruler. 
 • Chahamanas (Option B): Also known as Chauhans, they ruled from Ajmer. Prithviraj Chauhan expanded Lal Kot into Qila Rai Pithora, but they
 came after the Tomaras in Delhi. 
 • Palas (Option D): A powerful empire based in the Bengal and Bihar regions known for their patronage of Buddhism; they were not involved in the
 early fortification of Delhi.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In Hindustani music, the term describing the permitted notes and their sequence in a raga is:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'In Hindustani music, the term describing the permitted notes and their sequence in a raga is:', '["Tala", "Bandish", "Aroha\u2013Avaroha", "Laya"]'::jsonb, 2, 'The correct answer is (C) Aroha–Avaroha 
 Explanation: 
 • In Hindustani Classical Music, every Raga is defined by a specific set of musical notes (Swaras) and the order in which they are played or sung.
 • Aroha refers to the ascending scale of notes in a Raga, while Avaroha refers to the descending scale.
 • Together, they establish the structure, boundaries, and melodic character of the Raga, determining which notes are emphasized, omitted, or played
 in a specific sequence (Vakra). 
 • The movement between notes in a raga is not just a linear scale but involves specific ornaments and phrasing that distinguish one raga from
 another even if they share the same notes. 
 Information Booster: 
 • Vadi and Samvadi: These are the most important and second most important notes in a raga, often called the ''King'' and ''Queen'' of the raga.
 • Thaat: Hindustani music uses a system of 10 parent scales (Thaats) to classify ragas, a system standardized by Vishnu Narayan Bhatkhande.
 • Pakad: A catchphrase or a specific sequence of notes that summarizes the essence of a raga. 
 Additional Knowledge: 
 • Tala (Option A): This refers to the rhythmic cycle or beat pattern in Indian music, not the sequence of notes.
 • Bandish (Option B): A fixed, melodic composition in a particular raga, set to a specific tala, which serves as the basis for improvisation.
 • Laya (Option D): This refers to the tempo or speed of the music (e.g., Vilambit/slow, Madhya/medium, Drut/fast).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Green Revolution in India mainly focused on:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Green Revolution in India mainly focused on:', '["Pulses", "Oilseeds", "Wheat and rice", "Cotton"]'::jsonb, 2, 'The correct answer is (C) Wheat and rice 
 Explanation: 
 • The Green Revolution, initiated in the mid-1960s, aimed to achieve self-sufficiency in food grains in India.
 • It focused heavily on High-Yielding Variety (HYV) seeds, particularly for wheat (initially) and later rice.
 • Developed by M.S. Swaminathan (in India) and Norman Borlaug (internationally), the movement utilized chemical fertilizers, modern irrigation, and
 pesticides to boost production. 
 • The most significant impact was seen in the states of Punjab, Haryana, and Western Uttar Pradesh. 
 Information Booster: 
 • Father of Green Revolution: Norman Borlaug is the global father, while M.S. Swaminathan is the father of the Green Revolution in India.
 • Impact: It transformed India from a ''ship-to-mouth'' economy (dependent on food aid like PL 480 from the USA) to a leading food exporter.
 • Negative Aspects: Over-reliance on wheat and rice led to a decline in the cultivation of coarse cereals and pulses, soil degradation, and depletion
 of groundwater. 
 Additional Knowledge: 
 • Pulses (Option A): Despite being a major protein source, pulses did not see a ''revolution'' during this phase, leading to what is sometimes called
 the ''protein gap''. 
 • Oilseeds (Option B): The ''Yellow Revolution'' was specifically launched in the late 1980s to increase oilseed production.
 • Cotton (Option D): The ''Silver Fibre Revolution'' is associated with cotton production, whereas the Green Revolution was strictly about food crops.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements about the Hubble Space Telescope (HST): 
 1. It operates mainly in the visible, ultraviolet, and near-infrared wavelengths. 
 2. It is placed in a geostationary orbit above the Earth. 
 3. It has contributed to measuring the rate of expansion of the Universe. 
 Which of the above statements is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Consider the following statements about the Hubble Space Telescope (HST): 
 1. It operates mainly in the visible, ultraviolet, and near-infrared wavelengths. 
 2. It is placed in a geostationary orbit above the Earth. 
 3. It has contributed to measuring the rate of expansion of the Universe. 
 Which of the above statements is/are correct?', '["Only 1 and 2", "Only 1 and 3", "Only 2 and 3", "All 1, 2 and 3"]'::jsonb, 1, 'The correct answer is (B) Only 1 and 3 
 Explanation: 
 • Statement 1 is Correct: Unlike the James Webb Space Telescope (which is primarily infrared), Hubble observes the universe in the ultraviolet, visible,
 and near-infrared regions of the electromagnetic spectrum. 
 • Statement 2 is Incorrect: Hubble is in Low Earth Orbit (LEO), approximately 547 kilometers above the Earth, not a geostationary orbit (which is at
 ~35,786 km). 
 • Statement 3 is Correct: One of Hubble''s primary missions was to determine the ''Hubble Constant,'' which measures the rate at which the universe is
 expanding. Its data led to the discovery of Dark Energy. 
 Information Booster: 
 • Launch: Hubble was launched in 1990 aboard the Space Shuttle Discovery (STS-31). 
 • Collaboration: It is a project of international cooperation between NASA and the ESA (European Space Agency).
 • Maintenance: It is unique because it was designed to be repaired and upgraded in space by astronauts during five Servicing Missions.
 Additional Knowledge: 
 • Geostationary Orbit (Relating to Option A/C/D): Satellites in this orbit stay above the same spot on Earth, which is useful for communications
 and weather monitoring, but not for deep-space telescopes that need to move or avoid Earth''s glare. 
 • James Webb (Comparison): While Hubble orbits Earth, the James Webb Space Telescope orbits the Sun at the second Lagrange point (L2), nearly
 1.5 million kilometers away.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement 1: Inflation reduces purchasing power. 
 Statement 2: Inflation always benefits savers.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Statement 1: Inflation reduces purchasing power. 
 Statement 2: Inflation always benefits savers.', '["Only Statement 1 is correct", "Only Statement 2 is correct", "Both are correct", "Neither is correct"]'::jsonb, 0, 'The correct answer is (A) Only Statement 1 is correct 
 Explanation: 
 • Statement 1 is Correct: Inflation is the rate at which the general level of prices for goods and services is rising. As prices rise, every unit of currency
 buys fewer goods; thus, the purchasing power of the consumer decreases. 
 • Statement 2 is Incorrect: Inflation generally hurts savers and benefits debtors. If the rate of inflation is higher than the interest rate on savings,
 the ''real'' value of the saved money decreases over time. 
 Information Booster: 
 • CPI and WPI: In India, inflation is primarily measured through the Consumer Price Index (CPI) and the Wholesale Price Index (WPI).
 • Deflation: The opposite of inflation, where prices decrease, which can also be harmful as it may lead to lower production and higher
 unemployment. 
 • Targeting: The RBI has an inflation target of 4% (with a tolerance band of +/- 2%). 
 Additional Knowledge: 
 • Beneficiaries of Inflation: Borrowers (debtors) benefit because they repay their loans with money that is worth less than when they borrowed it.
 • Losers of Inflation: Fixed-income earners, savers, and creditors are generally the losers because the real value of their income or assets
 diminishes.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Read the following statements about photosynthesis: 
 1.Chlorophyll absorbs light energy. 
 2.It occurs only at night. 
 3.Oxygen is released as a by-product. 
 Which are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Read the following statements about photosynthesis: 
 1.Chlorophyll absorbs light energy. 
 2.It occurs only at night. 
 3.Oxygen is released as a by-product. 
 Which are correct?', '["1 and 3 only", "2 and 3 only", "1 only", "1, 2 and 3"]'::jsonb, 0, 'The correct answer is (A) 1 and 3 only 
 Explanation: 
 • Statement 1 is Correct: Chlorophyll is a green pigment found in chloroplasts that is essential for photosynthesis as it captures/absorbs light energy
 (mostly from the sun). 
 • Statement 2 is Incorrect: Photosynthesis requires light energy, so the ''Light-Dependent Reactions'' occur during the day. While some plants (CAM
 plants) fix CO2 at night, the primary process of energy production happens during daylight. 
 • Statement 3 is Correct: During the process, water molecules are split (photolysis), and Oxygen (O2) is released into the atmosphere as a by-
 product, which is vital for aerobic life. 
 Information Booster: 
 • Equation: $6CO_2 + 6H_2O + light \rightarrow C_6H_{12}O_6 + 6O_2$ 
 • Site: The process primarily takes place in the leaves, specifically in the mesophyll cells within chloroplasts.
 • Two Phases: Light reactions (in thylakoids) and Dark reactions/Calvin Cycle (in the stroma). 
 Additional Knowledge: 
 • Respiration: Plants respire both day and night (taking in oxygen and releasing CO2), but photosynthesis (releasing oxygen) happens only when
 light is available. 
 • Analysis: Since statement 2 is scientifically false, any option containing ''2'' (B and D) is eliminated. Since 1 and 3 are both facts, A is the correct
 choice.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): GST created a unified tax system. 
 Reason (R): It replaced multiple indirect taxes.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Assertion (A): GST created a unified tax system. 
 Reason (R): It replaced multiple indirect taxes.', '["Both A and R are true and R explains A", "Both true but R not explanation", "A true, R false", "A false, R true"]'::jsonb, 0, 'The correct answer is (A) Both A and R are true and R explains A 
 Explanation: 
 • Assertion (A) is true because the Goods and Services Tax (GST) was introduced with the motto ''One Nation, One Tax'', creating a common national
 market. 
 • Reason (R) is also true and is the direct cause of A. GST subsumed various indirect taxes like Excise Duty, VAT, Service Tax, and Luxury Tax, thereby
 unifying the tax structure and removing the cascading effect of taxes. 
 • It was implemented on 1st July 2017 via the 101st Constitutional Amendment Act. 
 Information Booster: 
 • Components: GST has three components: CGST (Central), SGST (State), and IGST (Integrated - for inter-state trade).
 • GST Council: A constitutional body (Article 279A) chaired by the Union Finance Minister that makes recommendations on GST rates and
 regulations. 
 • Exclusions: Petroleum products, alcohol for human consumption, and electricity are currently outside the purview of GST.
 Additional Knowledge: 
 • Cascading Effect: This refers to ''tax on tax''. By allowing Input Tax Credit (ITC), GST ensures tax is only paid on the ''Value Added'' at each stage of
 the supply chain. 
 • Option B/C/D Analysis: Since the reason provided (replacement of multiple taxes) directly leads to the outcome (unified system), R is the correct
 explanation for A, making Option A the only valid choice.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Liberalisation refers to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Liberalisation refers to:', '["Increased government control", "Reduction of trade barriers", "Nationalisation", "Currency demonetisation"]'::jsonb, 1, 'The correct answer is (B) Reduction of trade barriers 
 Explanation: 
 • Liberalisation in an economic context refers to the loosening of government regulations and restrictions in exchange for greater participation by
 private entities. 
 • It involves the removal of ''License Raj'' (licensing requiremCoepnytsr)ig, rhetd ©uc 2ti0o2n6 o Af dtadraif2f4s,7 and the elimination of quotas or trade barriers that restrict the
 movement of goods and services between countries. 
 • In India, this was a key part of the 1991 Economic Reforms (LPG - Liberalisation, Privatisation, and Globalisation) introduced by the Narasimha Rao
 government and Finance Minister Manmohan Singh. 
 Information Booster: 
 • New Economic Policy 1991: Aimed at making the Indian economy more market-oriented and service-oriented.
 • FDI: Liberalisation often leads to increased Foreign Direct Investment (FDI) as rules for foreign companies are relaxed.
 • Deregulation: It also involves deregulating interest rates and giving more autonomy to the private sector in decision-making.
 Additional Knowledge: 
 • Increased government control (Option A): This is the opposite of liberalisation; it is often termed ''Socialism'' or ''Command Economy'' practices.
 • Nationalisation (Option C): This refers to the process of the government taking control/ownership of private assets (e.g., Bank Nationalisation in
 1969), which is contrary to liberalisation. 
 • Currency demonetisation (Option D): This is the act of stripping a currency unit of its status as legal tender (as seen in India in 2016), which is a
 monetary policy tool and not synonymous with liberalisation.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following pairs is correctly matched?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following pairs is correctly matched?', '["Wood\u2019s Despatch \u2014 Promotion of English education system", "Hunter Commission \u2014 Abolition of universities", "Sadler Commission \u2014 Focus on primary schooling only", "Raleigh Commission \u2014 Vernacular press control"]'::jsonb, 0, 'The correct answer is (A) Wood’s Despatch — Promotion of English education system 
 Explanation: 
 • Wood’s Despatch (1854): Known as the ''Magna Carta of English Education in India'', it recommended the spread of English education and
 established a system of departments of public instruction in five provinces. 
 • It encouraged the use of vernacular languages in primary schools but promoted English as the medium of instruction for higher education.
 • It also led to the establishment of the first universities in India (Calcutta, Bombay, and Madras) in 1857.
 Information Booster: 
 • Macaulay’s Minute (1835): Preceded Wood''s Despatch and aimed at creating a class of Indians ''English in taste, in opinions, in morals, and in
 intellect''. 
 • Sargent Plan (1944): Aimed at creating a system of education in India similar to that in Britain within 40 years.
 Additional Knowledge: 
 • Hunter Commission (Option B): Appointed in 1882 to review the progress of education since Wood''s Despatch; it focused on primary and
 secondary education, not the abolition of universities. 
 • Sadler Commission (Option C): Appointed in 1917 to look into the problems of Calcutta University; it recommended a 10+2+3 pattern of
 education, not just primary schooling. 
 • Raleigh Commission (Option D): Appointed in 1902 to inquire into the condition and prospects of universities in India; it led to the Universities
 Act of 1904. It had nothing to do with the Vernacular Press (which was related to the Vernacular Press Act of 1878).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Human Development Index mainly considers:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The Human Development Index mainly considers:', '["Income, health, and education", "Population growth", "Inflation rate", "Export levels"]'::jsonb, 0, 'The correct answer is (A) Income, health, and education 
 Explanation: 
 • The Human Development Index (HDI) is a statistical tool used to measure a country''s overall achievement in its social and economic
 dimensions. 
 • It is based on three key dimensions: 1. Long and healthy life (measured by Life Expectancy at birth), 2. Knowledge (measured by Mean Years of
 Schooling and Expected Years of Schooling), and 3. A decent standard of living (measured by GNI per capita in PPP terms).
 • It was created by Pakistani economist Mahbub ul Haq and Indian economist Amartya Sen and is published annually by the UNDP.
 Information Booster: 
 • UNDP: United Nations Development Programme is the publisher of the Human Development Report. 
 • Scale: The HDI is expressed on a scale from 0 to 1. Closer to 1 indicates higher human development.
 • India''s Rank: As per the 2022/2023 report, India was ranked 134th out of 193 countries. 
 Additional Knowledge: 
 • Population growth (Option B): While important for demographics, it is not a direct component used to calculate the HDI value.
 • Inflation rate (Option C): This is a macroeconomic indicator of price stability, not a measure of human capability or development in the HDI
 framework. 
 • Export levels (Option D): Measures trade performance but does not reflect the well-being or educational attainment of the population.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Match the dance with state: 
 1. Bhangra') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Match the dance with state: 
 1. Bhangra', '["Gujarat \n 2. Garba", "Punjab \n 3. Lavani", "Maharashtra \n 4. Yakshagana", "Karnataka \n A. 1-B 2-A 3-C 4-D \n B. 1-A 2-B 3-D 4-C \n C. 1-B 2-C 3-A 4-D \n D. 1-D 2-A 3-B 4-C"]'::jsonb, 0, 'The correct answer is (A) 1-B 2-A 3-C 4-D 
 Explanation: 
 • Bhangra (1-B): An energetic folk dance originating from the Punjab region, traditionally performed by farmers during the Vaisakhi festival to
 celebrate the harvest. 
 • Garba (2-A): A circular folk dance from Gujarat, performed during the nine-day Navratri festival, usually around a centrally lit lamp or a
 picture/statue of Goddess Shakti. 
 • Lavani (3-C): A popular folk dance of Maharashtra known for its powerful rhythm and traditional attire (nine-yard saree), often performed to the
 beats of a Dholki. 
 • Yakshagana (4-D): A traditional theater form from Karnataka that combines dance, music, dialogue, costume, make-up, and stage techniques
 with a unique style and form. 
 Information Booster: 
 • Gidda: This is the female counterpart to Bhangra in Punjab. 
 • UNESCO Status: Garba was recently included in the UNESCO Representative List of the Intangible Cultural Heritage of Humanity in 2023.
 • Dandiya Raas: Another famous dance from Gujarat often performed alongside Garba. 
 Additional Knowledge: 
 • Option B Analysis: Incorrectly matches Bhangra with Gujarat. 
 • Option C Analysis: Incorrectly matches Garba with Maharashtra and Lavani with Gujarat. 
 • Option D Analysis: Incorrectly matches Bhangra with Karnataka and Yakshagana with Maharashtra.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements about the Fifth Schedule of the Indian Constitution: 
 1. It deals with the administration and control of Scheduled Areas and Scheduled Tribes. 
 2. The Governor of a state with Scheduled Areas can issue regulations to restrict land transfer from tribals to non-tribals.
 Which of the above statements is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Consider the following statements about the Fifth Schedule of the Indian Constitution: 
 1. It deals with the administration and control of Scheduled Areas and Scheduled Tribes. 
 2. The Governor of a state with Scheduled Areas can issue regulations to restrict land transfer from tribals to non-tribals.
 Which of the above statements is/are correct?', '["Only 1", "Only 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 
 Explanation: 
 • Statement 1 is Correct: The Fifth Schedule contains provisions regarding the administration and control of Scheduled Areas and Scheduled Tribes in
 any state except the four states of Assam, Meghalaya, Tripura, and Mizoram (which are covered under the Sixth Schedule).
 • Statement 2 is Correct: The Governor is vested with significant powers under the Fifth Schedule. He/she can make regulations for the peace and
 good government of a Scheduled Area, specifically to prohibit or restrict the transfer of land by or among members of the Scheduled Tribes and
 regulate the business of money-lending. 
 Information Booster: 
 • Tribes Advisory Council (TAC): Each state having scheduled areas must establish a TAC to advise on matters pertaining to the welfare and
 advancement of the Scheduled Tribes in the state. 
 • Presidential Power: The President of India has the power to declare an area as a ''Scheduled Area'' and can also alter its boundaries.
 • Report: The Governor must submit an annual report to the President regarding the administration of Scheduled Areas.
 Additional Knowledge: 
 • Sixth Schedule: It differs from the Fifth Schedule as it provides for ''Autonomous District Councils'' (ADCs) with much broader legislative and
 judicial powers in specific Northeast states. 
 • Analysis: Because both statements accurately describe the constitutional role and scope of the Fifth Schedule, Option C is the only correct choice.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Perini Shivatandavam, a vigorous dance tradition associated with warrior rituals and later revived in the 20th century by Nataraja Ramakrishna, is
 primarily linked to which Indian state?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Perini Shivatandavam, a vigorous dance tradition associated with warrior rituals and later revived in the 20th century by Nataraja Ramakrishna, is
 primarily linked to which Indian state?', '["Odisha", "Telangana", "Tamil Nadu", "Karnataka"]'::jsonb, 1, 'The correct answer is (B) Telangana 
 Explanation: 
 • Perini Shivatandavam (or Perini Thandavam) is an ancient dance form that originated in the Kakatiya dynasty of Telangana.
 • It was historically performed by warriors before they went to the battlefield as a way to invoke Lord Shiva and gain strength and courage.
 • The dance is characterized by ''Prerana'' (inspiration) and is performed to the beat of drums. The movements are vigorous, rhythmic, and masculine
 in nature. 
 • It had almost disappeared after the fall of the Kakatiyas until it was revived in the 20th century by the renowned dance scholar Dr. Nataraja
 Ramakrishna, who reconstructed the dance based on sculptures in the Ramappa Temple. 
 Information Booster: 
 • Ramappa Temple: The temple (a UNESCO World Heritage site) contains exquisite carvings that provided the visual evidence for Nataraja
 Ramakrishna to revive the lost movements of Perini. 
 • Warrior Dance: It is also known as the ''Dance of Warriors''. 
 • Revivalist: Nataraja Ramakrishna is also credited with the propagation of Andhra Natyam. 
 Additional Knowledge: 
 • Odisha (Option A): Famous for Odissi (classical) and Chhau (martial/folk) dances. 
 • Tamil Nadu (Option C): Known for Bharatanatyam, one of the oldest classical dance forms. 
 • Karnataka (Option D): Famous for Yakshagana (dance-drama) and Dollu Kunitha (drum dance).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Read the following statements carefully: 
 Statement 1: The dockyard at Lothal indicates maritime trade activity. 
 Statement 2: Harappans used standardized weights for commerce. 
 Which of the following is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Read the following statements carefully: 
 Statement 1: The dockyard at Lothal indicates maritime trade activity. 
 Statement 2: Harappans used standardized weights for commerce. 
 Which of the following is/are correct?', '["Only S1", "Only S2", "Both S1 and S2 are correct", "Neither S1 nor S2 is correct"]'::jsonb, 2, 'The correct answer is (C) Both S1 and S2 are correct 
 Explanation: 
 • Statement 1 is Correct: Lothal, located in modern-day Gujarat, featured a massive brick structure identified as a dockyard. This connected the city
 to an old course of the Sabarmati river, facilitating trade with Mesopotamia (Sumeria) and Egypt. 
 • Statement 2 is Correct: The Indus Valley Civilization was highly sophisticated in its commercial practices. They used a standardized system of
 weights and measures, mostly based on the binary system (1, 2, 4, 8, 16, 32, 64) for lower denominations and a decimal system for higher ones.
 Weights were typically made of a stone called chert and were generally cubical in shape. 
 Information Booster: 
 • Bead Making: Lothal was also a major center for bead making, and finished products were exported across the Arabian Sea.
 • Seals: Harappan seals (made of steatite) have been found in Mesopotamia, and Mesopotamian seals have been found in Harappan sites, proving
 extensive long-distance trade. 
 • Urban Planning: Both statements highlight the advanced nature of Harappan urban life, characterized by organized commerce and engineering.
 Additional Knowledge: 
 • Lothal Excavation: It was excavated by S.R. Rao in 1954. 
 • Incorrect Options Analysis: Since both statements are historically verified facts of the Indus Valley Civilization, options A, B, and D are incorrect as
 they imply at least one statement is false.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The annual cultural festival that showcases the traditions of multiple Naga tribes is organized to coincide with the Statehood Day of Nagaland.This
 festival is scheduled every year beginning on which date?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'The annual cultural festival that showcases the traditions of multiple Naga tribes is organized to coincide with the Statehood Day of Nagaland.This
 festival is scheduled every year beginning on which date?', '["1 December", "15 January", "26 November", "5 March"]'::jsonb, 1, 'The correct answer is (A) 1 December 
 Explanation: 
 • The festival described is the Hornbill Festival, known as the ''Festival of Festivals'' in Nagaland. 
 • It is held annually from 1st to 10th December at the Kisama Heritage Village, near Kohima. 
 • 1st December is significant because it marks the Statehood Day of Nagaland (Nagaland became the 16th state of India on Dec 1, 1963).
 • The festival aims to protect and revive the rich culture of Nagaland and display its extravaganza and traditions through folk dances, songs, and
 indigenous games. 
 Information Booster: 
 • Naming: The festival is named after the Indian Hornbill, a bird that is deeply respected and featured in the folklore of most of the state''s tribes.
 • Participation: All 17 major tribes of Nagaland participate in the festival to promote inter-tribal interaction.
 • Tourism: It is a major global tourist attraction and plays a vital role in the state''s economy and cultural branding.
 Additional Knowledge: 
 • 15 January (Option B): Often associated with Makar Sankranti/Pongal in mainland India, but not Nagaland''s Statehood Day.
 • 26 November (Option C): Celebrated as Constitution Day in India. 
 • 5 March (Option D): Has no specific significance regarding Nagaland''s statehood or the Hornbill Festival.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which Article deals with the President’s ordinance-making power?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which Article deals with the President’s ordinance-making power?', '["Article 110", "Article 123", "Article 356", "Article 368"]'::jsonb, 1, 'The correct answer is (B) Article 123 
 Explanation: 
 • Article 123 of the Indian Constitution grants the President the power to promulgate ordinances during the recess of Parliament.
 • An ordinance has the same force and effect as an Act of Parliament but is a temporary law. 
 • It can only be issued when both Houses (or one of them) are not in session and the President is satisfied that circumstances exist which render it
 necessary for him to take immediate action. 
 • The ordinance must be approved by Parliament within six weeks of its reassembly; otherwise, it ceases to operate.
 Information Booster: 
 • Governor''s Power: Article 213 grants similar ordinance-making powers to the Governor of a state. 
 • Maximum Life: The maximum life of an ordinance can be six months and six weeks (as the maximum gap between two sessions of Parliament is
 six months). 
 • Judicial Review: The President''s satisfaction is not immune from judicial review if it is proved to be mala fide.
 Additional Knowledge: 
 • Article 110 (Option A): Defines ''Money Bills'' in the Parliament. 
 • Article 356 (Option C): Deals with the imposition of ''President''s Rule'' in a state due to the failure of constitutional machinery.
 • Article 368 (Option D): Deals with the power of Parliament to amend the Constitution and the procedure therefor.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following initiatives focuses on enhancing climate resilience in drought-prone regions through integrated watershed management
 and community participation?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Which of the following initiatives focuses on enhancing climate resilience in drought-prone regions through integrated watershed management
 and community participation?', '["National Afforestation Programme", "Integrated Watershed Management Programme", "Green India Mission", "Desert Development Scheme"]'::jsonb, 1, 'The correct answer is (B) Integrated Watershed Management Programme 
 Explanation: 
 • The Integrated Watershed Management Programme (IWMP) (now a part of PMKSY - WDC) is designed to restore ecological balance by
 harnessing, conserving, and developing degraded natural resources such as soil, vegetative cover, and water.
 • The primary objective is to improve climate resilience and the livelihood of people in drought-prone and rainfed areas through the management
 of watersheds. 
 • It emphasizes ''community participation'' where the local community is involved in planning, implementation, and maintenance of the watershed
 projects. 
 Information Booster: 
 • PMKSY: Pradhan Mantri Krishi Sinchayee Yojana (PMKSY) aims to provide ''Har Khet Ko Pani'' (Water for every field) and ''Per Drop More Crop''.
 • Watershed: It is a geo-hydrological unit of an area that drains at a common point. 
 • Benefits: Reducing soil erosion, increasing groundwater recharge, and improving crop productivity. 
 Additional Knowledge: 
 • National Afforestation Programme (Option A): Focuses on ecological restoration of degraded forests with a people-centric approach, but its
 primary focus is forest cover rather than integrated water management. 
 • Green India Mission (Option C): One of the eight missions under the National Action Plan on Climate Change (NAPCC), focusing on increasing
 forest/tree cover and improving ecosystem services. 
 • Desert Development Scheme (Option D): Specifically targets the control of desertification and conservation of natural resources in identified
 desert areas, but the broad ''integrated watershed'' approach is most synonymous with IWMP.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which Mughal structure is known for its extensive use of red sandstone combined with white marble decoration?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which Mughal structure is known for its extensive use of red sandstone combined with white marble decoration?', '["Jama Masjid, Delhi", "Agra Fort", "Bibi Ka Maqbara", "Moti Masjid"]'::jsonb, 1, 'The correct answer is (B) Agra Fort 
 Explanation: 
 • Agra Fort, largely built by Emperor Akbar, is a prime example of the transition in Mughal architecture where red sandstone was the primary
 material, but marble was used for decorative inlay and interior structures. 
 • While the massive outer walls and gates (like Delhi Gate) are red sandstone, later additions by Shah Jahan within the fort (like the Khas Mahal and
 Diwan-i-Khas) shifted toward pure white marble. 
 • The contrast between the rugged red sandstone and the delicate marble work is a hallmark of this period.
 Information Booster: 
 • UNESCO Site: Agra Fort was designated a UNESCO World Heritage site in 1983. 
 • Architectural Transition: Akbar''s period is known as the ''Red Sandstone Era'', while Shah Jahan''s period is called the ''Age of Marble''.
 • Humayun''s Tomb: This was actually the first major Mughal structure to use red sandstone and white marble in such a significant, balanced
 combination. 
 Additional Knowledge: 
 • Jama Masjid, Delhi (Option A): Built by Shah Jahan, it uses red sandstone and white marble strips, but it is more famous for its scale and
 minarets than the specific ''fortification'' style of the earlier period. 
 • Bibi Ka Maqbara (Option C): Located in Aurangabad, it was built by Azam Shah (son of Aurangzeb) and is known as the ''Taj of the Deccan''. It
 uses less marble and more lime plaster due to declining Mughal resources. 
 • Moti Masjid (Option D): There are several (in Agra Fort, Lahore Fort, and Red Fort), but they are almost entirely made of white marble, not a
 combination with sandstone.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements about the Asian Games is/are correct? 
 1. They are regulated by the Olympic Council of Asia. 
 2. They are held every four years.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following statements about the Asian Games is/are correct? 
 1. They are regulated by the Olympic Council of Asia. 
 2. They are held every four years.', '["Only 1", "Only 2", "Both 1 and 2 are correct", "Neither 1 nor 2"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 are correct 
 Explanation: 
 • Statement 1 is Correct: The Olympic Council of Asia (OCA) is the governing body for all sports in Asia and is responsible for organizing the
 Asian Games. 
 • Statement 2 is Correct: Like the Olympics, the Asian Games are a multi-sport event held every four years among athletes from all over Asia.
 • The first Asian Games were held in New Delhi, India, in 1951. Since then, they have grown to become the second-largest multi-sport event in the
 world after the Olympic Games. 
 Information Booster: 
 • 19th Asian Games: These were held in Hangzhou, China (delayed to 2023), where India achieved its best-ever tally of 107 medals.
 • Symbol: The symbol of the Asian Games is a bright sun with 16 rays and a white circle in the middle.
 • Motto: The official motto is ''Ever Onward''. 
 Additional Knowledge: 
 • International Olympic Committee (IOC): While the OCA regulates the Asian Games, the IOC regulates the Olympic Games globally.
 • Analysis: As both statements are fundamental facts regarding the governance and frequency of the Asian Games, Option C is the accurate choice.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'India’s first individual Olympic gold medal in athletics was won in:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'India’s first individual Olympic gold medal in athletics was won in:', '["Tokyo Olympics", "Rio Olympics", "Paris Olympics", "Beijing Olympics"]'::jsonb, 0, 'The correct answer is (A) Tokyo Olympics 
 Explanation: 
 • Neeraj Chopra won the gold medal in the men''s Javelin Throw at the Tokyo 2020 Olympics (held in 2021 due to the pandemic).
 • This was a historic moment as it was India''s first-ever Olympic gold medal in athletics (track and field events).
 • His winning throw was recorded at 87.58 meters. 
 • Before this, India''s only individual Olympic gold had come from Abhinav Bindra (Shooting) in 2008. 
 Information Booster: 
 • Golden Boy: Neeraj Chopra''s victory made him the second Indian to win an individual Olympic gold medal.
 • National Javelin Day: In honor of his feat, the Athletics Federation of India declared August 7 (the day he won) as ''National Javelin Day''.
 • Background: Neeraj Chopra is also a Subedar in the Indian Army. 
 Additional Knowledge: 
 • Rio Olympics (Option B): India won two medals (P.V. Sindhu - Silver, Sakshi Malik - Bronze), but no gold.
 • Paris Olympics (Option C): Refers to the 2024 games; Neeraj Chopra won a Silver medal in this edition.
 • Beijing Olympics (Option D): This is where Abhinav Bindra won India''s first individual gold, but it was in Shooting, not athletics.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In athletics, the term “foul line” is commonly associated with:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In athletics, the term “foul line” is commonly associated with:', '["High jump", "Shot put", "Marathon", "Hurdles"]'::jsonb, 1, 'The correct answer is (B) Shot put 
 Explanation: 
 • In Shot put (and other throwing events like Discus), the athlete must stay within a designated circular area.
 • The ''foul line'' (or the edge of the circle/stop board) marks the boundary. If an athlete steps on or over this line (the rim of the circle) during or after
 the throw before the shot hits the ground, the attempt is declared a foul and is not measured. 
 • Specifically, the front of the circle has a ''stop board'' to prevent the athlete''s foot from going over.
 Information Booster: 
 • The Circle: The diameter of the shot put circle is 2.135 meters (7 feet). 
 • Exit: After a throw is completed and the shot has landed, the athlete must exit from the rear half of the circle to avoid a foul.
 • Other Foul Conditions: The shot must land within the designated ''sector'' (an angle of about 34.92 degrees) to be valid.
 Additional Knowledge: 
 • High jump (Option A): Uses a ''take-off area'' and a crossbar. A foul occurs if the bar is knocked down or if the athlete touches the ground beyond
 the plane of the bar. 
 • Marathon (Option C): This is a long-distance road race (42.195 km) where ''foul lines'' are not a standard technical term for performance
 measurement. 
 • Hurdles (Option D): Involves jumping over barriers. A disqualification can occur for lane infringements or deliberately knocking down hurdles with
 hands, but it doesn''t use a ''foul line'' in the same context as throwing events.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The National Games 2022 in India were hosted by:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'The National Games 2022 in India were hosted by:', '["Kerala", "Maharashtra", "Gujarat", "Punjab"]'::jsonb, 2, 'The correct answer is (C) Gujarat 
 Explanation: 
 • The 36th National Games were held in 2022 across six cities in Gujarat: Ahmedabad, Gandhinagar, Surat, Vadodara, Rajkot, and Bhavnagar.
 • This was significant as the National Games were being held after a gap of seven years (the previous edition was in Kerala in 2015).
 • The official mascot was ''Savaj'', an Asiatic lion, reflecting the wildlife heritage of Gujarat. 
 • The theme of the games was ''Celebrating Unity Through Sports''. 
 Information Booster: 
 • Winner: The Services Sports Control Board (SSCB) topped the medal tally and won the Raja Bhalindra Singh Trophy.
 • Best Athletes: Sajan Prakash (Swimming) was named the Best Male Athlete, and Hashika Ramachandra (Swimming) was named the Best Female
 Athlete. 
 • Next Games: The 37th National Games (2023) were hosted by Goa. 
 Additional Knowledge: 
 • Kerala (Option A): Hosted the 35th National Games in 2015. 
 • Maharashtra (Option B): Often a top performer in the games but was not the host for the 2022 edition. Maharashtra won the maximum number
 of medals overall in 2022 (though Services won more Gold). 
 • Punjab (Option D): A powerhouse of Indian sports, it has hosted the games in the past (e.g., 2001) but not in 2022.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who authored the book “Ignited Minds”?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Who authored the book “Ignited Minds”?', '["R. Narayan", "A.P.J. Abdul Kalam", "Vikram Seth", "Amartya Sen"]'::jsonb, 1, 'The correct answer is (B) A.P.J. Abdul Kalam 
 Explanation: 
 • Ignited Minds: Unleashing the Power Within India is a motivational book written by the late Dr. A.P.J. Abdul Kalam, the 11th President of India.
 • Published in 2002, the book is dedicated to an intermediate school student named Snehal Thakkar, who asked him a question about who our
 enemy is during an interaction. 
 • The book explores the potential of India''s youth and calls for a second green revolution and a transformation of India into a developed nation by
 2020. 
 • It emphasizes that the ''fire'' within the youth is the most powerful resource to propel the nation forward.
 Information Booster: 
 • Other Books by Dr. Kalam: Wings of Fire (autobiography), India 2020, Indomitable Spirit, and My Journey: Transforming Dreams into Actions.
 • Missile Man: Dr. Kalam is known as the ''Missile Man of India'' for his work on the development of ballistic missile and launch vehicle technology
 (Agni and Prithvi missiles). 
 • Bharat Ratna: He was awarded India''s highest civilian honor, the Bharat Ratna, in 1997. 
 Additional Knowledge: 
 • R.K. Narayan (Option A): A famous novelist known for his works set in the fictional South Indian town of Malgudi, such as ''Swami and Friends''
 and ''The Guide''. 
 • Vikram Seth (Option C): A renowned poet and novelist known for ''A Suitable Boy'' and ''The Golden Gate''.
 • Amartya Sen (Option D): A Nobel Prize-winning economist and philosopher known for ''The Argumentative Indian'' and ''Development as
 Freedom''.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Minimum age to become a member of Rajya Sabha is:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Minimum age to become a member of Rajya Sabha is:', '["25", "30", "35", "40"]'::jsonb, 1, 'The correct answer is (B) 30 
 Explanation: 
 • According to Article 84 of the Indian Constitution, a person must be at least 30 years of age to be qualified for a seat in the Rajya Sabha (Council
 of States). 
 • The Rajya Sabha is the ''Upper House'' of the Parliament of India and represents the States and Union Territories.
 • This higher age requirement (compared to Lok Sabha) is intended to ensure that the House consists of more experienced and seasoned individuals
 who can act as a ''House of Elders'' to provide a check on impulsive legislation from the lower house. 
 Information Booster: 
 • Term: Unlike the Lok Sabha, the Rajya Sabha is a permanent body and not subject to dissolution. Members are elected for a term of six years.
 • Retirement: One-third of the members retire every second year. 
 • Chairman: The Vice-President of India is the ex-officio Chairman of the Rajya Sabha. 
 Additional Knowledge: 
 • 25 Years (Option A): This is the minimum age required to become a member of the Lok Sabha (House of the People) and the State Legislative
 Assemblies (Vidhan Sabha). 
 • 35 Years (Option C): This is the minimum age required to hold the office of the President, Vice-President, or the Governor of a State.
 • 40 Years (Option D): There is no constitutional office or legislative body in India that specifically requires a minimum age of 40 for membership.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'India and Bhutan mainly coordinate on hydropower development and management of shared river systems through which bilateral arrangement?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'India and Bhutan mainly coordinate on hydropower development and management of shared river systems through which bilateral arrangement?', '["India\u2013Bhutan Energy Dialogue", "Joint Group of Experts on Hydropower", "South Asian Power Pool", "Himalayan River Commission"]'::jsonb, 1, 'The correct answer is (B) Joint Rivers Commission 
 Explanation: 
 • The Indo-Bangladesh Joint Rivers Commission (JRC) was established in 1972 following the independence of Bangladesh.
 • Its primary purpose is to maintain liaison between the two countries to maximize benefits from common river systems and to resolve disputes
 related to water sharing, flood control, and irrigation. 
 • India and Bangladesh share 54 common rivers, making this bilateral mechanism crucial for ecological and economic stability in the region.
 • The Ganges Water Treaty of 1996 is one of the most significant outcomes of diplomatic efforts between the two nations.
 Information Booster: 
 • Teesta Dispute: Currently, the sharing of Teesta river water remains a major point of discussion within the JRC framework.
 • Kushiyara River: In 2022, both nations signed an interim water-sharing agreement for the Kushiyara river, the first such major agreement in 25
 years. 
 • Functions: The JRC works on flood forecasting, bank protection works, and common basin management. 
 Additional Knowledge: 
 • SAARC Tribunal (Option A): SAARC does not have a fCoormpyarli gjuhdt i©cia 2l 0tr2ib6u Andadl fao2r4 s7ettling bilateral water disputes; it focuses more on regional
 cooperation. 
 • WTO Mechanism (Option C): The World Trade Organization handles international trade disputes, not environmental or river water sharing issues.
 • UN Water Council (Option D): While the UN provides frameworks (like the 1997 Watercourses Convention), India and Bangladesh rely on their
 specific bilateral JRC rather than a ''UN Water Council'' for direct resolution.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The area of a triangle is 25 cm². If a similar triangle has sides three times the corresponding sides of the first triangle, find its area.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The area of a triangle is 25 cm². If a similar triangle has sides three times the corresponding sides of the first triangle, find its area.', '["75 cm\u00b2", "150 cm\u00b2", "225 cm\u00b2", "300 cm\u00b2"]'::jsonb, 2, 'Given: 
 Area of first triangle = 25 cm2 
 Sides of second triangle are three times the corresponding sides of the first triangle 
 Formula Used: 
 2 
 Area Corresponding side 
 1 
 = 
 1 
 Area (Corresponding side ) 
 2 2 
 Solution: 
 Ratio of corresponding sides = 1 : 3 
 Ratio of areas = 12 : 32 = 1 : 9 
 Let area of second triangle = x 
 25 1 
 = 
 x 9 
 x = 25×9 = 225 
 Area of the second triangle = 225 cm2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'From an external point P, two tangents PA and PB are drawn to a circle. If the length of PA is 15 cm, find the length of PB.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'From an external point P, two tangents PA and PB are drawn to a circle. If the length of PA is 15 cm, find the length of PB.', '["10 cm", "12 cm", "15 cm", "18 cm"]'::jsonb, 2, 'Given: 
 From an external point P, two tangents PA and PB are drawn to a circle. 
 PA = 15 cm 
 Formula Used: 
 Tangents drawn from an external point to a circle are equal in length. 
 PA = PB 
 Solution: 
 PB = PA = 15 cm 
 PB = 15 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If sinA + cosA = 7/5, find sin2A.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If sinA + cosA = 7/5, find sin2A.', '["9/25", "24/25", "7/10", "12/25"]'::jsonb, 1, 'Given: 
 7 
 sinA+cosA = 
 5 
 Formula Used: 
 (sinA+cosA)2 = sin2A+cos2A+2sinAcosA 
 sin2A+cos2A = 1 
 sin2A = 2sinAcosA 
 Solution: 
 2 
 7 
 (sinA+cosA)2 = 
 (5 ) 
 49 
 = 
 25 
 49 
 1+sin2A = 
 25 
 49 
 sin2A = −1 
 25 
 24 
 = 
 25 
 Final Answer: 
 24 
 25', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If A : B = 4 : 5, B : C = 6 : 7, and C : D = 10 : 11, find the compound ratio A : B : C : D.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If A : B = 4 : 5, B : C = 6 : 7, and C : D = 10 : 11, find the compound ratio A : B : C : D.', '["48 : 60 : 70 : 77", "4 : 5 : 7 : 11", "24 : 30 : 35 : 44", "8 : 10 : 14 : 11"]'::jsonb, 0, 'Given: 
 A : B = 4 : 5 
 B : C = 6 : 7 
 C : D = 10 : 11 
 Solution: 
 A : B = 4 : 5 
 B : C = 6 : 7 
 LCM of 5 and 6 = 30 
 A : B = 24 : 30 
 B : C = 30 : 35 
 A : B : C = 24 : 30 : 35 
 C : D = 10 : 11 
 LCM of 35 and 10 = 70 
 A : B : C = 48 : 60 : 70 
 C : D = 70 : 77 
 A : B : C : D = 48 : 60 : 70 : 77 
 Final Answer: 
 48 : 60 : 70 : 77', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '27³ + 18³ − 45³ + 108 is equal to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', '27³ + 18³ − 45³ + 108 is equal to:', '["\u221265502", "0", "\u221246656", "1"]'::jsonb, 0, 'Given: 
 273 +183 −453 +108 
 Formula Used: 
 a3 +b3 +c3 −3abc = (a+b+c)(a2 +b2 +c2 −ab−bc−ca) 
 If a+b+c = 0,then a3 +b3 +c3 = 3abc 
 Solution: 
 Let a = 27,b = 18,c = −45 
 a+b+c = 27+18−45 = 0 
 => a3 +b3 +c3 = 3abc 
 273 +183 −453 = 3×27×18×(−45) 
 = −65610 
 Now add 108 : 
 −65610+108 = −65502 
 −65502', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

END $$;

COMMIT;
