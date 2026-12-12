BEGIN;

DO $$
BEGIN

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A line L is the perpendicular bisector of the line segment joining points P(4, 6) and Q(10, 2). What is the y-intercept of line L?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A line L is the perpendicular bisector of the line segment joining points P(4, 6) and Q(10, 2). What is the y-intercept of line L?', '["4", "-6.5", "6", "7"]'::jsonb, 1, 'Given: 
 P(4,6),Q(10,2) 
 Line L is the perpendicular bisector of PQ 
 Formula Used: 
 x +x y +y 
 1 2 1 2 
 Midpoint M , 
 ( 2 2 ) 
 y −y 
 Slope m = 2 1 
 x −x 
 2 1 
 1 
 Slope of perpendicular line m = − 
 ⊥ 
 m 
 Point-slope form: y −y = m(x−x ) 
 1 1 
 Solution: 
 Midpoint of PQ : 
 4+10 6+2 
 M = , = (7,4) 
 ( 2 2 ) 
 Slope of PQ : 
 2−6 −4 2 
 m = = = − 
 PQ 
 10−4 6 3 
 Slope of line L : 
 3 
 m = 
 L 
 2 
 Equation of line L through (7,4) : 
 3 
 y −4 = (x−7) 
 2 
 3 21 8 
 y = x− + 
 2 2 2 
 3 13 
 y = x− 
 2 2 
 Y-intercept (put x = 0) : 
 13 
 y = − 
 2 
 13 
 − 
 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the radius of a cone is doubled and its height is reduced to half, how does the volume change?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If the radius of a cone is doubled and its height is reduced to half, how does the volume change?', '["Becomes half of the original", "Becomes double of the original", "Remains unchanged", "Becomes four times the original"]'::jsonb, 1, 'Given: 
 Let original radius of the cone = r 
 Let original height of the cone = h 
 New radius r = 2r 
 1 
 h 
 New height h = 
 1 
 2 
 Formula Used: 
 1 
 Volume of a cone = πr2h 
 3 
 Solution: 
 Original volume: 
 1 
 V = πr2h 
 3 
 New volume: 
 1 h 
 V = π(2r)2 
 1 
 3 (2 ) 
 1 h 
 V = π ⋅4r2 ⋅ 
 1 
 3 2 
 1 
 V = π ⋅2r2h 
 1 
 3 
 1 
 V = 2 πr2h 
 1 
 (3 ) 
 V = 2V 
 1 
 The volume becomes twice the original volume', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If cotA = 3, find the value of (tanA + cotA).') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If cotA = 3, find the value of (tanA + cotA).', '["10/3", "4/3", "13/3", "3/10"]'::jsonb, 0, 'Given: 
 cotA = 3 
 Formula Used: 
 1 
 tanA = 
 cotA 
 Solution: 
 1 
 tanA = 
 3 
 1 
 tanA+cotA = +3 
 3 
 1+9 
 = 
 3 
 10 
 = 
 3 
 Final Answer: 
 10 
 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the minimum number of cuts required to divide a cube into 27 equal smaller cubes?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the minimum number of cuts required to divide a cube into 27 equal smaller cubes?', '["4", "5", "6", "3"]'::jsonb, 2, 'Given: 
 A cube is to be divided into 27 equal smaller cubes. 
 Formula / Concept Used: 
 If a cube is divided into n³ smaller cubes, then each edge is divided into n equal parts. 
 Minimum cuts are made parallel to the faces of the cube. 
 Solution: 
 27 = 3³, so each edge must be divided into 3 equal parts. 
 To divide an edge into 3 parts, 2 cuts are required in one direction. 
 Since a cube has 3 dimensions: 
 Total cuts = 2 + 2 + 2 = 6', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A triangle can have:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A triangle can have:', '["Two obtuse angles", "One acute angle and two right angles", "Only one obtuse angle", "Three angles each equal to 70\u00b0"]'::jsonb, 2, 'Given: 
 Different angle combinations of a triangle 
 Formula Used: 
 Sum of angles of a triangle = 180∘ 
 Solution: 
 Option A: Two obtuse angles > 180∘ Not possible 
 Option B: Two right angles = 180∘ Not possible 
 Option C: One obtuse and two acute angles = 180∘ Possible 
 Option D: 70∘ +70∘ +70∘ = 210∘ Not possible 
 Final Answer: 
 Only one obtuse angle', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If a = 0.01, b = 0.02, c = −0.03 and a + b + c = 0, find (a³ + b³ + c³) ÷ (3abc).') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If a = 0.01, b = 0.02, c = −0.03 and a + b + c = 0, find (a³ + b³ + c³) ÷ (3abc).', '["\u22121", "0", "1", "2"]'::jsonb, 2, 'Given: 
 a = 0.01, b = 0.02, c = −0.03 
 a+b+c = 0 
 Formula Used: 
 If a+b+c = 0,then a3 +b3 +c3 = 3abc 
 Solution: 
 a = 0.01, b = 0.02, c = −0.03 
 a+b+c = 00.01+0.02−0.03 = 0 
 a3 +b3 +c3 
 3abc 
 3abc 
 = 
 3abc 
 = 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A circle is inscribed in a right-angled triangle whose perpendicular sides are 9 cm and 12 cm. Find the radius of the inscribed circle.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A circle is inscribed in a right-angled triangle whose perpendicular sides are 9 cm and 12 cm. Find the radius of the inscribed circle.', '["2 cm", "3 cm", "4 cm", "5 cm"]'::jsonb, 1, 'Given: 
 A right-angled triangle with perpendicular sides a = 9 cm,b = 12 cm 
 Formula Used: 
 Hypotenuse: c = a2 +b2 
 Radius of inscribed circle in a right-angled triangle: 
 a+b−c 
 r = 
 2 
 Solution: 
 Find the hypotenuse: 
 c = 92 +122 
 = 81+144 
 = 225 = 15 cm 
 Find the radius of the inscribed circle: 
 9+12−15 
 r = 
 2 
 6 
 = = 3 cm 
 2 
 r = 3 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Simplify: 
 17+12 2') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Simplify: 
 17+12 2', '["4 + \u221a2", "2 + 3\u221a2", "3 + 2\u221a2", "5 + \u221a4"]'::jsonb, 2, 'Given: 
 17+12 2 
 Formula Used: 
 ( m+ n)2 = m+n+2 mn 
 Solution: 
 17+12 2 = m+ n 
 m+n+2 mn = 17+12 2 
 m+n = 17 
 2 mn = 12 2 
 mn = 6 2 
 mn = 72 
 m = 9,n = 8 
 17+12 2 = 9+ 8 
 = 3+2 2 
 Final Answer: 
 3+2 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If cosθ = 5/13 and θ lies in the first quadrant, find the vCaloupey orifg shitn ©θ. 2026 Adda247') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If cosθ = 5/13 and θ lies in the first quadrant, find the vCaloupey orifg shitn ©θ. 2026 Adda247', '["12/13", "5/12", "13/12", "12/5"]'::jsonb, 0, 'Given: 
 5 
 cosθ = 
 13 
 θ lies in the first quadrant 
 Formula Used: 
 sin2θ+cos2θ = 1 
 Solution: 
 sin2θ = 1−cos2θ 
 2 
 5 
 = 1− 
 (13 ) 
 25 
 = 1− 
 169 
 144 
 = 
 169 
 θ is in first quadrant 
 144 
 sinθ = 
 169 
 12 
 = 
 13 
 Final Answer: 
 12 
 13', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sector of a circle subtends an angle of 90° at the centre and has radius 6 cm. Another sector of the same circle subtends an angle of π/2 radians.
 Find the ratio of the areas of the two sectors.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A sector of a circle subtends an angle of 90° at the centre and has radius 6 cm. Another sector of the same circle subtends an angle of π/2 radians.
 Find the ratio of the areas of the two sectors.', '["1 : 2", "2 : 1", "1 : 1", "3 : 2"]'::jsonb, 2, 'Given: 
 r = 6 cm 
 Angle of first sector: 
 π 
 θ = 90∘ = radians 
 1 
 2 
 Angle of second sector: 
 π 
 θ = radians 
 2 
 2 
 Formula Used: 
 1 
 Area of a sector = r2θ (θ in radians) 
 2 
 Solution: 
 Area of first sector: 
 1 π 
 A = ×62 × 
 1 
 2 2 
 1 π 
 = ×36× = 9π 
 2 2 
 Area of second sector: 
 1 π 
 A = ×62 × 
 2 
 2 2 
 = 9π 
 Ratio of areas: 
 A : A = 9π : 9π = 1 : 1 
 1 2 
 1 : 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the value of 
 x = 15+ 15+ 15+⋯') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Find the value of 
 x = 15+ 15+ 15+⋯', '["3", "2 \n 1+ 61", "2", "4"]'::jsonb, 2, 'Given: 
 x = 15+ 15+ 15+… 
 Formula Used: 
 If x = a+x 
 then, 
 x2 
 = a + x 
 Solution: 
 Let 
 x = 15+ 15+ 15+… 
 Since the radical repeats infinitely, 
 x = 15+x 
 Squaring: 
 x2 = 15+x 
 x2 −x−15 = 0 
 Solve using quadratic formula: 
 1± 1+60 
 x = 
 2 
 1± 61 
 x = 
 2 
 Since (x>0), 
 1+ 61 
 x = 
 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A shopkeeper buys 9 pens for the marked price of 8 pens. He sells each pen after allowing a discount of 5% on the marked price. Find his profit
 percentage.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A shopkeeper buys 9 pens for the marked price of 8 pens. He sells each pen after allowing a discount of 5% on the marked price. Find his profit
 percentage.', '["10%", "11.25%", "6.875%", "15%"]'::jsonb, 2, 'Formula Used: 
 Profit 
 Profit % = ×100 
 (Cost Price ) 
 Solution: 
 Let the marked price (MP) of 1 pen = ₹100 
 Shopkeeper buys 9 pens for the marked price of 8 pens 
 => Cost Price (CP) of 9 pens = 8×100 = ₹800 
 Discount = 5% 
 => Selling Price (SP) of 1 pen = 95% of MP = ₹95 
 => SP of 9 pens = 9×95 = ₹855 
 Profit = SP−CP = 855−800 = ₹55 
 55 
 Profit % = ×100 
 (800 ) 
 = 6.875% 
 Profit Percentage = 6.875%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If x + y = 7 and xy = 10, find: (x³ + y³)² - 9x²y²(x + y)²') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If x + y = 7 and xy = 10, find: (x³ + y³)² - 9x²y²(x + y)²', '["24011", "\u2212-26411", "12255", "\u221212251"]'::jsonb, 1, 'Given: 
 x+y = 7 
 xy = 10 
 Formula Used: 
 x3 +y3 = (x+y)3 −3xy(x+y) 
 Solution: 
 x3 +y3 = 73 −3(10)(7) 
 = 343−210 
 = 133 
 (x3 +y3)2 = 1332 
 = 17689 
 9x2y2(x+y)2 = 9(102)(72) 
 = 9(100)(49) 
 = 44100 
 Required expression = 17689−44100 
 = −26411 
 Final Answer: 
 −26411', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the slope of the line 4x − 5y = 10.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Find the slope of the line 4x − 5y = 10.', '["4/5", "\u22125/4", "5/4", "\u22124/5"]'::jsonb, 0, 'Given: 
 4x−5y = 10 
 Formula Used: 
 a 
 slope = − 
 b 
 Solution: 
 4x−5y −10 = 0 
 a = 4,b = −5 
 4 
 slope = − 
 −5 
 4 
 4 
 = 
 5 
 Final Answer: 
 4 
 5', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '₹800 is lent at a certain rate of simple interest. After 4 months, another ₹1200 is lent at a rate which is twice the original rate. If the total simple
 interest after 1 year is ₹96, find the original rate.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', '₹800 is lent at a certain rate of simple interest. After 4 months, another ₹1200 is lent at a rate which is twice the original rate. If the total simple
 interest after 1 year is ₹96, find the original rate.', '["4%", "5%", "8%", "7%"]'::jsonb, 0, 'Given: 
 P = ₹800 
 1 
 T = 1 year 
 1 
 P = ₹1200 
 2 
 Second sum is lent after 4 months 
 4 2 
 => T = 1− = year 
 2 
 12 3 
 Total Simple Interest = ₹96 
 Formula Used: 
 P ×R×T 
 Simple Interest = 
 100 
 Solution: 
 Let original rate = R% p.a. 
 => Rate for second sum = 2R% p.a. 
 Interest on first sum: 
 800×R×1 
 SI = = 8R 
 1 
 100 
 Interest on second sum: 
 1200×2R× 2 
 SI = 3 
 2 
 100 
 1200×4R 
 = = 16R 
 300 
 Total Interest: 
 8R+16R = 96 
 24R = 96 
 R = 4 
 Original Rate = 4% per annum', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A tower casts a shadow of 15 meters on the ground. If the height of the tower is 15√3 meters, find the angle of elevation of the sun.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A tower casts a shadow of 15 meters on the ground. If the height of the tower is 15√3 meters, find the angle of elevation of the sun.', '["30\u00b0", "45\u00b0", "60\u00b0", "75\u00b0"]'::jsonb, 2, 'Given: 
 Height of tower = 15 3m 
 Length of shadow = 15m 
 Formula Used: 
 Opposite 
 tanθ = 
 Adjacent 
 Solution: 
 15 3 
 tanθ = 
 15 
 = 3 
 θ = 60∘ 
 Final Answer: 
 60∘', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The volume of a hemisphere is numerically equal to three times its curved surface area. Find the radius of the hemisphere.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The volume of a hemisphere is numerically equal to three times its curved surface area. Find the radius of the hemisphere.', '["9 cm", "10.5 cm", "12 cm", "14 cm"]'::jsonb, 0, 'Given: 
 Volume of the hemisphere is numerically equal to three times its curved surface area 
 Formula Used: 
 2 
 Volume of a hemisphere = πr3 
 3 
 Curved surface area of a hemisphere = 2πr2 
 Solution: 
 Let the radius of the hemisphere be r 
 2 
 πr3 = 3×2πr2 
 3 
 2 
 πr3 = 6πr2 
 3 
 Dividing both sides by πr2 : 
 2 
 r = 6 
 3 
 3 
 r = 6× 
 2 
 r = 9 
 r = 9 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sum of ₹12000 is divided into two parts and lent at 6% and 11% simple interest respectively. If the total annual interest earned is ₹960, find the
 amount lent at 11%.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A sum of ₹12000 is divided into two parts and lent at 6% and 11% simple interest respectively. If the total annual interest earned is ₹960, find the
 amount lent at 11%.', '["\u20b95000", "\u20b94800", "\u20b97000", "\u20b98000"]'::jsonb, 1, 'Given: 
 Total sum = ₹12000 
 Let the amount lent at 11% p.a. be x 
 Then the amount lent at 6% p.a. = 12000−x 
 Total annual simple interest = ₹960 
 Formula Used: 
 P ×R×T 
 Simple Interest = 
 100 
 Solution: 
 Interest at 11% : 
 11x 
 100 
 Interest at 6% : 
 6(12000−x) 
 100 
 Total interest: 
 11x 6(12000−x) 
 + = 960 
 100 100 
 Multiplying both sides by 100 : 
 11x+6(12000−x) = 96000 
 11x+72000−6x = 96000 
 5x = 24000 
 x = 4800 
 Amount lent at 11% = ₹4800 
 Exam Hall Method:', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Pipe A can fill a tank in 18 minutes and Pipe B can fill it in 36 minutes. Both are opened together. After 6 minutes, the rate of Pipe A becomes half
 and Pipe B’s rate becomes double. How many more minutes are required to fill the tank?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Pipe A can fill a tank in 18 minutes and Pipe B can fill it in 36 minutes. Both are opened together. After 6 minutes, the rate of Pipe A becomes half
 and Pipe B’s rate becomes double. How many more minutes are required to fill the tank?', '["5 min", "6 min", "7 min", "8 min"]'::jsonb, 1, 'Given: 
 Pipe A can fill the tank in 18 minutes 
 Pipe B can fill the tank in 36 minutes 
 After 6 minutes: 
 Rate of Pipe A becomes half 
 Rate of Pipe B becomes double 
 Formula Used 
 Work = Rate×Time 
 Assume total work = LCM of given times 
 Solution: 
 LCM of 18 and 36 = 36 units 
 36 
 Initial rate of Pipe A = = 2 units/min 
 18 
 36 
 Initial rate of Pipe B = = 1 unit/min 
 36 
 Combined initial rate = 2+1 = 3 units/min 
 Work done in first 6 minutes = 3×6 = 18 units 
 Remaining work = 36−18 = 18 units 
 New rate of Pipe A (half) = 1 unit/min 
 New rate of Pipe B (double) = 2 units/min 
 New combined rate = 1+2 = 3 units/min 
 18 
 Time to complete remaining work = = 6 minutes 
 3 
 Additional time required = 6 minutes', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A hollow iron sphere with an outer radius of 14 cm is melted and recast into 64 identical solid spheres, each of radius 3.5 cm. Find the inner radius
 (nearest to the integer) of the original sphere.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A hollow iron sphere with an outer radius of 14 cm is melted and recast into 64 identical solid spheres, each of radius 3.5 cm. Find the inner radius
 (nearest to the integer) of the original sphere.', '["10 cm", "11 cm", "12 cm", "9 cm"]'::jsonb, 0, 'Given: 
 Outer radius of hollow sphere R = 14 cm 
 Number of solid spheres = 64 
 Radius of each solid sphere r = 3 cm 
 Let inner radius of hollow sphere = x cm 
 Formula Used: 
 4 
 Volume of a sphere = πr3 
 3 
 4 
 Volume of a hollow sphere = π(R3 −x3) 
 3 
 Solution: 
 4 
 Volume of hollow sphere = π(143 −x3) 
 3 
 4 
 Total volume of 64 solid spheres = 64× π(3)3 
 3 
 Since volumes are equal: 
 4 4 
 π(143 −x3) = 64× π ×27 
 3 3 
 4 
 Cancelling π from both sides: 
 3 
 143 −x3 = 64×27 
 2744−x3 = 1728 
 x3 = 2744−1728 = 1016 
 x = 3 1016 = 10 
 Inner radius of the original sphere = 10 cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said to me, “You ought to study harder.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said to me, “You ought to study harder.”', '["He said me that I ought to study harder.", "He told me that I ought to study harder.", "He told me that you ought to study harder.", "He told that I ought to study harder."]'::jsonb, 1, 'The correct option is (b). 
 To change the given sentence from Direct to Indirect Speech, we must apply the standard reporting rules for advice/obligation with “ought to”. In
 Direct Speech: He said to me indicates the listener (“me”), so in Indirect Speech we must use told + object.
 Reporting verb rule: “said to” changes to “told” when an object is present. Hence, “He said to me” becomes “He told me”.
 Pronoun rule: The speaker says “You” to “me”; in Indirect Speech, “you” changes according to the listener, i.e., it becomes “I”.
 Modal rule: “Ought to” usually does not change in Indirect Speech because it already expresses obligation/advice in a fixed way.
 Therefore, the correct indirect form is: He told me that I ought to study harder. 
 Why other options are incorrect: 
 Option (A): “said me” is grammatically incorrect; we use “said to me” or “told me”. 
 Option (C): Pronoun is not changed correctly; “you” should become “I” because the advice is given to “me”.
 Option (D): “told” must take an object (told someone); “He told that” is incorrect here. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: EXIGUOUS') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: EXIGUOUS', '["Meagre", "Immense", "Redundant", "Plentiful"]'::jsonb, 0, 'The correct option is (a). 
 The word exiguous means very small in amount, scanty, or insufficient. It is used for quantities that are hardly enough for a need. (Hindi meaning:
 अल्प / बहुत कम) 
 Example (given word): The village survived on an exiguous supply of water during the drought. 
 The synonym that matches this meaning is meagre, which means very small in quantity, poor, or scanty. (Hindi meaning: कम / अल्प) It correctly
 conveys the sense of “exiguous”. 
 Example (correct word): He lived on a meagre salary but managed his expenses wisely. 
 Synonyms of exiguous: scanty, paltry, negligible, meagre. 
 Antonyms of exiguous: abundant, ample, plentiful, copious. 
 Meanings of other options: 
 Option (B) Immense: extremely large (Hindi: िवशाल). 
 Option (C) Redundant: unnecessary; more than needed (Hindi: अनावश्यक). 
 Option (D) Plentiful: available in large quantity (Hindi: प्रचुर). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the word that is spelled correctly and means the quality of being harshly sarcastic.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the word that is spelled correctly and means the quality of being harshly sarcastic.', '["Causticity", "Caustisity", "Caustyciti", "Costicity"]'::jsonb, 0, 'The correct option is (a). 
 The required word should be spelled correctly and should mean the quality of being harshly sarcastic. The correct spelling is Causticity, which means
 caustic nature—biting sarcasm or corrosive sharpness in speech. (Hindi meaning: तीखी ंग्यात्मकता / कटाक्ष)
 Example: The causticity of his remarks offended everyone in the meeting. 
 Why other options are incorrect: They are misspellings and do not represent the standard word. 
 Meanings of all the given options (with spelling status): 
 Option (A) Causticity: harsh sarcasm; biting quality (Hindi: कटाक्ष) – correctly spelt. 
 Option (B) Caustisity: incorrect spelling (intended word: causticity) (Hindi: गलत वतनी). 
 Option (C) Caustyciti: incorrect spelling (Hindi: गलत वतनी). 
 Option (D) Costicity: incorrect spelling; changes the root and is not the required word (Hindi: गलत वतनी).
 Part of speech note: “Causticity” is a noun formed from the adjective “caustic” + “-ity”, showing a quality/state.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The envoy said that only after the truce would talks commence.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 The envoy said that only after the truce would talks commence.', '["\u201cTalks commence only after the truce,\u201d said the envoy.", "\u201cOnly after the truce, talks would commence,\u201d said the envoy.", "\u201cOnly after the truce will talks commence,\u201d said the envoy.", "\u201cTalks would commence once the truce is declared,\u201d said the envoy."]'::jsonb, 2, 'The correct option is (c). 
 We must convert the given Indirect Speech into Direct Speech. The indirect sentence is: The envoy said that only after the truce would talks
 commence. Here, “said” is in past tense, but the message is a statement and can be presented in Direct Speech as a quoted sentence with the correct
 future sense. 
 Core meaning: Talks will begin only after the truce. 
 Modal structure in Indirect Speech: “would commence” here represents future-in-the-past, i.e., what was expected/declared to happen after
 another event. 
 Direct Speech rendering: In direct statement form, the most natural and grammatically correct version is “Only after the truce will talks
 commence,” because it clearly expresses the future action (“will commence”) with the fronted adverbial phrase “Only after the truce”.
 Why option (C) is best: It preserves the emphasis “Only after the truce” and uses correct future tense “will commence” to express the announced
 condition. 
 Why other options are incorrect: 
 Option (A): Uses present simple “commence” without “will”, which weakens the announced future sense and sounds less accurate as reported
 content. 
 Option (B): Keeps “would” in Direct Speech, which is not appropriate here because in direct form the envoy’s statement would normally be
 framed as “will”. Also the comma placement makes it awkward. 
 Option (D): Changes the original wording and adds “is declared”, which is not stated in the given sentence; it alters the exact meaning and
 structure. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word. Abrogate') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word. Abrogate', '["Rescind", "Annul", "Ratify", "Repeal"]'::jsonb, 2, 'The correct option is (c). 
 Abrogate means to отмен/abolish formally, especially a law, treaty, or agreement; to cancel officially. (Hindi meaning: रद्द करना / िनरस्त करना)
 Example (given word): The government decided to abrogate the outdated regulation. 
 The antonym must express the opposite idea: to approve, confirm, or make valid. Ratify means to formally approve or validate (a treaty, contract, or
 agreement). (Hindi meaning: अनुमोिदत करना / पुि करना) Hence, it is the correct antonym. 
 Example (correct word): The parliament ratified the international agreement after a long debate. 
 Synonyms of abrogate: repeal, annul, rescind, revoke. 
 Antonyms of abrogate: ratify, approve, confirm, validate. 
 Meanings of other options: 
 Option (A) Rescind: to revoke/cancel officially (Hindi: रद्द करना) – synonym of abrogate. 
 Option (B) Annul: to declare invalid; cancel (Hindi: िनरस्त करना) – synonym of abrogate. 
 Option (D) Repeal: to revoke a law (Hindi: कानून रद्द करना) – synonym of abrogate. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitute for: “Extremely ancient; belonging to a very remote period.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct one-word substitute for: “Extremely ancient; belonging to a very remote period.”', '["Antiquated", "Medieval", "Antediluvian", "Obsolete"]'::jsonb, 2, 'The correct option is (c). 
 The phrase “Extremely ancient; belonging to a very remote period” refers to something from an age so old that it feels prehistoric or before recorded
 history. The precise one-word substitute is antediluvian, which literally means “before the flood” and is used figuratively to mean extremely old-
 fashioned or very ancient. (Hindi meaning: अंत प्राचीन / महाप्राचीन) 
 Example: The museum displayed antediluvian tools that predated modern civilization. 
 Why other options are incorrect (meanings): 
 Option (A) Antiquated: old-fashioned; out of date (Hindi: पुराना / अप्रचिलत)—not necessarily “extremely ancient”, often used for styles/ideas.
 Option (B) Medieval: relating to the Middle Ages (Hindi: मध्ययुगीन)—a specific historical period, not “very remote” in the extreme sense.
 Option (D) Obsolete: no longer used; outdated (Hindi: अप्रचिलत)—focuses on disuse, not extreme antiquity.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: LUMINOUS') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: LUMINOUS', '["Gloomy", "Murky", "Opaque", "Resplendent"]'::jsonb, 3, 'The correct option is (d). 
 Luminous means giving off light, shining, or glowing brightly; it can also mean intellectually bright or clear. (Hindi meaning: चमकीला / प्रकाशमान)
 Example (given word): The luminous moon lit up the entire landscape. 
 The best synonym among the options is resplendent, which means shining brilliantly, dazzling, or splendidly bright. (Hindi meaning: दीमान / अंत
 चमकदार) It directly matches the sense of “luminous”. 
 Example (correct word): She appeared resplendent in her traditional attire under the stage lights. 
 Synonyms of luminous: radiant, shining, brilliant, resplendent. 
 Antonyms of luminous: dark, dim, gloomy, opaque. 
 Meanings of other options: 
 Option (A) Gloomy: dark; depressing (Hindi: उदास / अंधकारमय). 
 Option (B) Murky: dark and dirty; unclear (Hindi: धुंधला / मटमैला). 
 Option (C) Opaque: not transparent; not letting light pass through (Hindi: अपारदश). 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of idiom: 
 To chew over an idea') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of idiom: 
 To chew over an idea', '["Eat noisily", "Wander aimlessly in thought", "Think deeply and repeatedly", "Prepare aggressively for conflict"]'::jsonb, 2, 'The correct option is (c). 
 The idiom “to chew over an idea” means to think about something carefully for a long time, considering it again and again before deciding. It
 suggests slow, repeated mental processing, just as chewing is slow and repetitive. (Hindi idiom/meaning: िकसी िवचार को अी तरह से सोच-िवचार करना /
 मन ही मन मंथन करना) 
 Example: Before accepting the offer, he chewed over the idea for several days. 
 Why option (C) is correct: “Think deeply and repeatedly” expresses both elements—depth and repetition—which are central to the idiom.
 Why other options are incorrect: 
 Option (A): Takes the phrase literally; idioms are not interpreted word-for-word. 
 Option (B): “Wander aimlessly” means unfocused thinking, but “chew over” means focused reconsideration.
 Option (D): Refers to aggression/preparation for conflict, which is unrelated to careful thinking.
 Other related idioms and meanings: 
 “Think it over”: consider carefully (Hindi: सोच-िवचार करना). 
 “Mull over”: ponder for some time (Hindi: मनन करना). 
 “Turn over in one’s mind”: repeatedly think about (Hindi: बार-बार मन म लाना). 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitute for: “A person who advocates reform or improvement.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Choose the correct one-word substitute for: “A person who advocates reform or improvement.”', '["Traditionalist", "Reactionary", "Reformer", "Absolutist"]'::jsonb, 2, 'The correct option is (c). 
 A person who advocates reform or improvement is someone who supports changes to make a system better and more effective. The correct one-
 word substitute is reformer, meaning a person who works to bring improvement by removing faults or by introducing new methods. (Hindi meaning:
 सुधारक) 
 Example: The social reformer fought against outdated practices and promoted education. 
 Meanings of the other options: 
 Option (A) Traditionalist: a person who prefers old traditions and resists change (Hindi: परंपरावादी).
 Option (B) Reactionary: a person who opposes political or social reform; wants to return to earlier conditions (Hindi: प्रितियावादी).
 Option (D) Absolutist: a person who believes in absolute principles or absolute authority (Hindi: िनरंकु शतावादी / कट्टर िसांतवादी).
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences in correct order to make a logical passage. 
 1. The plan is approved after consent from all partners. 
 2. First, a preliminary outline is drafted. 
 3. Then modifications are made after consultations. 
 4. Finally, implementation starts according to schedule.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences in correct order to make a logical passage. 
 1. The plan is approved after consent from all partners. 
 2. First, a preliminary outline is drafted. 
 3. Then modifications are made after consultations. 
 4. Finally, implementation starts according to schedule.', '["2-3-1-4", "1-3-2-4", "3-2-1-4", "2-1-3-4"]'::jsonb, 0, 'The correct option is (a). 
 To form a logical passage, we must arrange the steps in the natural sequence of planning and execution. The passage describes a process: drafting,
 consulting/modifying, approval, and implementation. 
 Sentence (2) must come first: It begins with the marker “First” and introduces the initial stage: a preliminary outline is drafted.
 Sentence (3) follows logically: After drafting an outline, consultations happen and modifications are made. The connector “Then” supports this
 second step. 
 Sentence (1) comes next: Approval happens after partners give consent, which is reasonable only after drafting and modifying the plan.
 Sentence (4) must be last: “Finally” clearly indicates the last stage—implementation starts according to schedule.
 Thus, the correct order is 2-3-1-4, which matches option (A). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. A core concept in this paradigm is the “class,” which serves as a template for creating objects. 
 2. Object-Oriented Programming (OOP) is a paradigm built around “objects,” which contain data as well as methods.
 3. This enables a developer to define the structure and behavior of programs in an object-based manner.
 4. A key benefit is that it mirrors real-world entities, making large systems easier to maintain and debug.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. A core concept in this paradigm is the “class,” which serves as a template for creating objects. 
 2. Object-Oriented Programming (OOP) is a paradigm built around “objects,” which contain data as well as methods.
 3. This enables a developer to define the structure and behavior of programs in an object-based manner.
 4. A key benefit is that it mirrors real-world entities, making large systems easier to maintain and debug.', '["2, 1, 3, 4", "4, 3, 2, 1", "3, 1, 4, 2", "1, 2, 3, 4"]'::jsonb, 0, 'The correct option is (a). 
 To form a coherent paragraph, we must start with the definition of the topic and then proceed from the general concept to specific components and
 finally to benefits. 
 Sentence (2) should come first: It introduces the topic “Object-Oriented Programming (OOP)” and defines it as a paradigm built around
 objects. This is the proper opening for the paragraph. 
 Sentence (1) follows: After introducing OOP and objects, it explains a core concept of the paradigm—the “class”—which is essential to
 creating objects. This is a natural next step because it expands the concept. 
 Sentence (3) comes next: The pronoun “This” refers back to the concept just explained (OOP using objects/classes). It states the
 consequence/utility: developers can define structure and behavior in an object-based manner. 
 Sentence (4) should be last: It provides a concluding benefit: mirroring real-world entities makes large systems easier to maintain and debug.
 Benefits typically appear after explanation. 
 Therefore, the correct sequence is 2, 1, 3, 4, i.e., option (A). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 Seldom had the tribunal entertained an appeal (1)/ so lacking in substance, nor so plainly designed (2)/ to invite publicity rather than justice. (3)/
 No error (4)/') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 Seldom had the tribunal entertained an appeal (1)/ so lacking in substance, nor so plainly designed (2)/ to invite publicity rather than justice. (3)/
 No error (4)/', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 1, 'The correct option is (b). 
 The error lies in part (2): “nor so plainly designed”. After a negative adverb like seldom, the sentence structure generally uses parallel comparison
 with “so... as/that” or coordination with “or” for alternatives, not “nor” in this context. 
 Correct idea of the sentence: The tribunal rarely entertained an appeal that was so lacking in substance or so plainly designed to invite publicity
 rather than justice. 
 Rule (parallelism with negatives): When we use a negative sense such as “seldom/rarely/never”, we maintain parallel structure: “so + adjective
 ... or so + adjective ...”. 
 Why “nor” is wrong here: “Nor” is typically used with “neither” or in a clear “not... nor...” pairing. Here the sentence is not framed as “not...
 nor...” but as a comparison under “seldom”. Hence, “or” is preferred for correct coordination. 
 Corrected sentence (idea): Seldom had the tribunal entertained an appeal so lacking in substance, or so plainly designed to invite publicity rather
 than justice. 
 Example (similar structure): Rarely have I seen a report so poorly written or so carelessly edited. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Change the following from active to passive: 
 They were broadcasting the match at 8 pm.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Change the following from active to passive: 
 They were broadcasting the match at 8 pm.', '["The match is broadcast at 8 pm.", "The match was broadcast at 8 pm.", "The match was being broadcast at 8 pm.", "The match has been broadcast at 8 pm."]'::jsonb, 2, 'The correct option is (c). 
 The given sentence is in Past Continuous Tense (were broadcasting). While converting Active Voice to Passive Voice, we keep the same tense and
 move the object to the subject position. 
 Active sentence: They were broadcasting the match at 8 pm. 
 Identify parts: 
 Subject: They 
 Verb (Past Continuous): were broadcasting 
 Object: the match 
 Structure rule: 
 Active (Past Continuous): Subject + was/were + V1C o+p iynrgig +h tO ©b j2ec0t26 Adda247 
 Passive (Past Continuous): Object + was/were + being + V3 + (by + subject) 
 Therefore, “the match” becomes the subject and the passive form becomes: The match was being broadcast at 8 pm (by them). This matches option
 (C). 
 Why other options are incorrect: 
 Option (A): Present tense; does not match past continuous. 
 Option (B): Simple past passive; loses the continuous aspect (“was being”). 
 Option (D): Present perfect passive; incorrect tense for the given time-specific past continuous action.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct option: 
 The sociologist’s conclusions were so contentious that they were initially ____.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct option: 
 The sociologist’s conclusions were so contentious that they were initially ____.', '["dismissed", "applauded", "endorsed", "implemented"]'::jsonb, 0, 'The correct option is (a). 
 The sentence says the conclusions were so contentious, meaning they were highly controversial, likely to cause disagreement, and difficult for people
 to accept. (Contentious: िववादास्पद) When conclusions are controversial, the usual immediate reaction is to reject or set aside them rather than praise
 or approve them. 
 The word dismissed means rejected as unworthy of consideration or treated as not important. (Hindi meaning: खारज करना) Hence it fits the context
 best. 
 Example: The proposal was dismissed by the committee due to insufficient evidence. 
 Why other options are incorrect: 
 Option (B) applauded: praised strongly (Hindi: प्रशंसा करना), which contradicts “contentious”. 
 Option (C) endorsed: approved or supported publicly (Hindi: समथन/अनुमोदन करना), again opposite to the likely initial reaction.
 Option (D) implemented: put into effect (Hindi: लागू करना), which is an action taken after acceptance, not when something is controversial.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 The revised guideline states (1)/ that every employee must comply with (2)/ the conduct policy (3)/ regardless of their designation. (4)/') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 The revised guideline states (1)/ that every employee must comply with (2)/ the conduct policy (3)/ regardless of their designation. (4)/', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 3, 'The correct option is (d). 
 The error is in part (4): “regardless of their designation.” In strict competitive-exam grammar, “every employee” is treated as singular. Therefore, the
 possessive pronoun should also be singular for formal agreement, i.e., his/her (or “his or her”), not “their”.
 Rule (Subject–pronoun agreement): A singular indefinite subject like each/every/everyone generally takes a singular pronoun in formal grammar.
 Correct form (formal exam style): The revised guideline states that every employee must comply with the conduct policy regardless of his/her
 designation. 
 Example: Every candidate must bring his or her admit card to the examination center. 
 Note: In modern informal English, singular “they/their” is common, but many SSC/Banking questions still prefer strict singular agreement for
 correctness. 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 A decision has been made to get the manuscript reviewed by an external committee.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 A decision has been made to get the manuscript reviewed by an external committee.', '["An external committee has reviewed the manuscript.", "The manuscript is being reviewed by an external committee.", "They have decided to get the manuscript reviewed by an external committee.", "The manuscript was reviewed by the committee as per the decision."]'::jsonb, 2, 'The correct option is (c). 
 The given sentence is passive-like in sense: “A decision has been made...” where the doer (subject) is not mentioned. To convert it into Active Voice,
 we must introduce an appropriate subject (commonly “they/we/the authorities”) and keep the tense. 
 Given structure: “A decision has been made to get the manuscript reviewed by an external committee.” 
 Tense: Present Perfect (has been made). 
 Meaning: Someone has taken the decision; the manuscript will be reviewed by an external committee (causative structure: get + object + V3).
 Active conversion rule: When the agent is unknown, we use a general subject like “they”. Also, we keep the present perfect tense: have decided.
 Correct active sentence: They have decided to get the manuscript reviewed by an external committee. This is exactly option (C).
 Why other options are incorrect: 
 Option (A): Changes meaning; it states the review has already happened, which is not necessarily implied.
 Option (B): Remains passive and changes the structure to continuous; does not convert to active.
 Option (D): Changes tense to past and alters meaning by adding extra phrasing. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 She is confident to clear the interview.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 She is confident to clear the interview.', '["of to clear", "that she clears", "of clearing the interview", "on clearing interview"]'::jsonb, 2, 'The correct option is (c). 
 The highlighted part “to clear” is grammatically incorrect with the adjective confident. The correct collocation is confident of + V-ing or confident
 that + clause. Here, the simplest correct replacement among the given options is “of clearing the interview”.
 Correct sentence: She is confident of clearing the interview. 
 Grammatical rule used: 
 Adjective + preposition pattern: “confident” is commonly followed by of when a gerund is used: confident of doing something.
 Alternative pattern: “confident that + subject + verb” can also be used, but the option must be fully correct in tense and structure.
 Example (rule): He is confident of winning the match. 
 Why other options are incorrect: 
 Option (A): “of to clear” is incorrect because “of” is followed by a gerund (V-ing), not an infinitive.
 Option (B): “that she clears” is grammatically possible in some contexts, but it is less natural here and may require “will clear” depending on
 intended future meaning; the given option does not match the best standard replacement. 
 Option (D): “on clearing interview” is incorrect collocation; “confident on” is not standard, and the article “the” is missing before interview.
 Information booster: Similar adjective patterns: “fond of + V-ing”, “capable of + V-ing”, “afraid of + V-ing”.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct spelling of a word meaning "light, witty talk or banter."') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct spelling of a word meaning "light, witty talk or banter."', '["Persiflage", "Persiflaige", "Persiphlege", "Persiflagee"]'::jsonb, 0, 'The correct option is (a). 
 The word meaning “light, witty talk or banter” is correctly spelled as Persiflage. It refers to playful, teasing, or lightly mocking conversation. (Hindi
 meaning: हँसी-मजाक भरी बातचीत / हा ंग्य) 
 Example: The interview was filled with friendly persiflage tChoatp ymriagdhet t©he 2 a0t2m6 oAsdpdhae2re4 7relaxed.
 Meanings of all the given options: 
 Option (A) Persiflage: light, witty banter (Hindi: हा-फु ा मजाक) – correct spelling. 
 Option (B) Persiflaige: incorrect spelling (Hindi: गलत वतनी). 
 Option (C) Persiphlege: incorrect spelling (Hindi: गलत वतनी). 
 Option (D) Persiflagee: incorrect spelling (Hindi: गलत वतनी). 
 Part of speech note: “Persiflage” is used as a noun (a kind of talk). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 The researcher said, “We have been observing this phenomenon for months.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 The researcher said, “We have been observing this phenomenon for months.”', '["The researcher said they had been observing that phenomenon for months.", "The researcher said they have been observing this phenomenon for months.", "The researcher said that they were observing that phenomenon.", "The researcher said that we had observed this phenomenon."]'::jsonb, 0, 'The correct option is (a). 
 We must convert Direct Speech to Indirect Speech. The direct sentence is: The researcher said, “We have been observing this phenomenon for
 months.” The reporting verb is in the past (“said”), so the tense in the reported clause generally shifts back (backshift) according to standard rules.
 Step-by-step conversion: 
 Reporting verb: “said” remains “said” because it is a statement (no object is given that requires “told”).
 Pronoun change: “We” changes to “they” (as reported by a third person narrator). 
 Tense backshift: Present Perfect Continuous (“have been observing”) changes to Past Perfect Continuous (“had been observing”) when the
 reporting verb is in past tense. 
 Demonstrative change: “this” generally changes to “that” in indirect speech (this phenomenon → that phenomenon), especially when the
 report is not in the same immediate context. 
 Thus, the correct indirect sentence is: The researcher said they had been observing that phenomenon for months. This matches option (A).
 Why other options are incorrect: 
 Option (B): No backshift is applied (“have been observing” stays present perfect continuous), which is not standard with past reporting verb.
 Option (C): Changes the tense to past continuous (“were observing”), which loses the duration/continuity implied by “have been observing for
 months”. 
 Option (D): Keeps “we” and changes meaning; also “had observed” (past perfect simple) does not correctly express the ongoing action.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The bishop denounced the act as simony, citing church law.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the sentence containing the homonym of the highlighted word: 
 The bishop denounced the act as simony, citing church law.', '["The cleric was charged with simony for selling sacred offices.", "Historians noted that simony corrupted many medieval appointments.", "The chemist measured the simony of the compound under pressure.", "Simony was condemned repeatedly by reform councils."]'::jsonb, 2, 'The correct option is (c). 
 The highlighted word simony in the given sentence refers to the religious offence of buying or selling church offices or sacred things for money.
 (Hindi meaning: धािमक पदो/ं वस्तुओ ंकी खरीद-फरोख्त का अपराध) 
 A homonym is a word that has the same spelling or pronunciation as another word but a different meaning. In this question, we need the sentence
 where “simony” is used in a different sense (i.e., not the church-related offence), indicating a different meaning for the same form.
 Why option (C) is correct: “The chemist measured the simony of the compound under pressure.” Here, “simony” is presented as if it were a scientific
 property/measurement, which is clearly a different meaning from the religious offence. Therefore, it represents the homonym usage intended by the
 question. 
 Why other options are incorrect: 
 Option (A): Uses “simony” in the same church-related meaning (selling sacred offices). 
 Option (B): Still refers to corruption in medieval church appointments, i.e., the same meaning. 
 Option (D): Again uses “simony” in the same ecclesiastical context. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 7 # 4 = 15 and 9 # 6 = 21, then 8 # 5 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 7 # 4 = 15 and 9 # 6 = 21, then 8 # 5 = ?', '["11", "13", "15", "18"]'::jsonb, 3, 'Given: If 7 # 4 = 15 and 9 # 6 = 21, then 8 # 5 = ? 
 Logic: 2nd number × 2 + 1st number = 3rd number 
 For, 7 # 4 = 15 
 4 × 2 + 7 = 15 
 For, 9 # 6 = 21 
 6 × 2 + 9 = 21 
 Similarly, 
 8 # 5 = ? 
 5 × 2 + 8 = 18 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What comes next? 
 5, 11, 23, 47, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What comes next? 
 5, 11, 23, 47, ?', '["93", "95", "99", "97"]'::jsonb, 1, 'Given: 5, 11, 23, 47, ? 
 Logic: Numbers are multiply by 2 and + 1. 
 5 × 2 + 1 = 11 
 11 × 2 + 1 = 23 
 23 × 2 + 1 = 47 
 47 × 2 + 1 = 95 
 So, the missing term is 95. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Ravi is brother of Aman. Aman is brother of Sita. How is Ravi related to Sita?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Ravi is brother of Aman. Aman is brother of Sita. How is Ravi related to Sita?', '["Son", "Cousin", "Uncle", "Brother"]'::jsonb, 3, 'Given: 
 Ravi is brother of Aman. 
 Aman is brother of Sita. 
 From the given information blood relation diagram will be. 
 So, Ravi is the brother of Sita. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Seema says, “He is the son of the only daughter of my father.” How is the man related to Seema?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Seema says, “He is the son of the only daughter of my father.” How is the man related to Seema?', '["Brother", "Nephew", "Son", "Cousin"]'::jsonb, 2, 'Given: 
 Seema says, “He is the son of the only daughter of my father.” 
 From the given information blood relation diagram will be. 
 So, the man is the son of Seema. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the odd one out:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Find the odd one out:', '["Photoshop", "Illustrator", "CorelDRAW", "Windows"]'::jsonb, 3, 'Photoshop, Illustrator and CorelDRAW are graphic design software used for creating and editing images and illustrations.
 Windows is an operating system, not a design application. 
 So, Windows is the odd one out. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A two-digit number is 4 times the sum of its digits. If the digits are interchanged, the new number is 18 more than the original. Find the number.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A two-digit number is 4 times the sum of its digits. If the digits are interchanged, the new number is 18 more than the original. Find the number.', '["18", "24", "36", "42"]'::jsonb, 1, 'Given: 
 A two-digit number is 4 times the sum of its digits. If the digits are interchanged, the new number is 18 more than the original.
 Solution: 
 Let the two-digit number be 10x + y, where 
 x = tens digit, y = units digit. 
 Condition 1: 
 The number is 4 times the sum of its digits: 
 10x + y = 4(x + y) 
 10x + y = 4x + 4y 
 6x = 3y => y = 2x 
 Condition 2: 
 After interchanging the digits, the new number is 18 more than the original: 
 10y + x = 10x + y + 18 
 9(y - x) = 18 
 y - x = 2 
 Solving together 
 From ( y = 2x ) and ( y = x + 2 ): 
 2x = x + 2 => x = 2 
 y = 4 
 Number = 24 
 So, 24 is the number. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster that will replace the question mark: 
 JKL, MNO, PQR, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Select the letter-cluster that will replace the question mark: 
 JKL, MNO, PQR, ?', '["RST", "STU", "UVW", "OPQ"]'::jsonb, 1, 'Given: JKL, MNO, PQR, ? 
 Logic: Letters are increasing + 3 place. 
 J + 3 = M, M + 3 = P, P + 3 = S 
 K + 3 = N, N + 3 = Q, Q + 3 = T 
 L + 3 = O, O + 3 = R, R + 3 = U 
 So, the missing term is STU. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘+’ means ‘×’, ‘×’ means ‘-’, ‘-’ means ‘÷’ and ‘÷’ means ‘+’, then: 16 + 4 × 18 - 2 ÷ 2 = ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘+’ means ‘×’, ‘×’ means ‘-’, ‘-’ means ‘÷’ and ‘÷’ means ‘+’, then: 16 + 4 × 18 - 2 ÷ 2 = ?', '["55", "57", "59", "60"]'::jsonb, 1, 'Given: 16 + 4 × 18 - 2 ÷ 2 = ? 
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
 New equation: 16 × 4 - 18 ÷ 2 + 2 = ? 
 16 × 4 - 9 + 2 = ? 
 64 - 9 + 2 = ? 
 66 - 9 = ? 
 ? = 57 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Symbols meaning: P + Q → P is father of Q and P - Q → P is sister of Q 
 Statements: A + B - C. How A related to C?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Symbols meaning: P + Q → P is father of Q and P - Q → P is sister of Q 
 Statements: A + B - C. How A related to C?', '["A is uncle of C", "A is father of C", "A is grandfather of C", "A is brother of C"]'::jsonb, 1, 'Statements: A + B - C 
 Symbol + - 
 RelationFatherSister 
 From the given information blood relation diagram will be. 
 So, A is father of C. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the letters of the word NOTEBOOK are arranged alphabetically, how many letters are between the 2nd from left and 2nd from right in the new
 arrangement?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'If the letters of the word NOTEBOOK are arranged alphabetically, how many letters are between the 2nd from left and 2nd from right in the new
 arrangement?', '["3", "4", "5", "6"]'::jsonb, 1, 'Given: NOTEBOOK 
 Given Letters NOTEBOOK 
 Alphabetical OrderBEKNOOOT 
 New word: B, E, K, N, O, O, O, T 
 2nd from left: E 
 2nd from right: O 
 So, 4 letters are between the 2nd from left and 2nd from right in the new arrangement. 
 Thus. correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster that will replace the question mark: 
 ABB, BCC, CDD, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Select the letter-cluster that will replace the question mark: 
 ABB, BCC, CDD, ?', '["DEE", "CEE", "DFF", "EEE"]'::jsonb, 0, 'Given: ABB, BCC, CDD, ? 
 Logic: Letters are increasing + 1 place. 
 A + 1 = B, B + 1 = C, C + 1 = D 
 B + 1 = C, C + 1 = D, D + 1 = E 
 B + 1 = C, C + 1 = D, D + 1 = E 
 So, the missing term is DEE. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement: 
 Online education is growing rapidly across the country. 
 Assumptions: 
 I. Internet access is increasing. 
 II. Traditional education will disappear completely.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Statement: 
 Online education is growing rapidly across the country. 
 Assumptions: 
 I. Internet access is increasing. 
 II. Traditional education will disappear completely.', '["Only I is implicit", "Only II is implicit", "Both I and II are implicit", "Neither I nor II is implicit"]'::jsonb, 0, 'Statement: 
 Online education is growing rapidly across the country. 
 Assumptions: 
 I. Internet access is increasing. 
 This is necessary for online education to grow rapidly, so it is implicit. 
 II. Traditional education will disappear completely. 
 Growth of online education does not imply that traditional education will vanish. Both can coexist. 
 So, only I is implicit. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'After interchanging ‘+’ and ‘×’, which equation is true?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'After interchanging ‘+’ and ‘×’, which equation is true?', '["4 + 6 \u00d7 2 = 20", "8 \u00d7 4 + 5 = 28", "5 + 4 \u00d7 6 = 54", "7 \u00d7 2 + 3 = 20"]'::jsonb, 1, 'Given: 
 Given Sign + 
 Interchanged Sign× 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 Now, we check each options. 
 Option (a): 4 + 6 × 2 = 20 
 New equation: 4 × 6 + 2 = 20 
 24 + 2 = 20 
 26 = 20 
 Option (b): 8 × 4 + 5 = 28 
 New equation: 8 + 4 × 5 = 28 
 8 + 20 = 28 
 28 = 28 
 Option (c): 5 + 4 × 6 = 54 
 New equation: 5 × 4 + 6 = 54 
 20 + 6 = 54 
 26 = 54 
 Option (d): 7 × 2 + 3 = 20 
 New equation: 7 + 2 × 3 = 20 
 7 + 6 = 20 
 13 = 20 
 So, 8 × 4 + 5 = 28 is true. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘ABCDE’ is coded as ‘EDCBA’ and ‘LMNOP’ is coded as ‘PONML’, then ‘QRSTU’ will be coded as:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If ‘ABCDE’ is coded as ‘EDCBA’ and ‘LMNOP’ is coded as ‘PONML’, then ‘QRSTU’ will be coded as:', '["UTSRQ", "TSRQU", "RSTUQ", "UTRSQ"]'::jsonb, 0, 'Given: If ‘ABCDE’ is coded as ‘EDCBA’ and ‘LMNOP’ is coded as ‘PONML’, then ‘QRSTU’ will be coded as:
 Logic: Letters are written in reverse order. 
 For, ABCDE - EDCBA 
 Reverse order: ABCDE - EDCBA 
 For, LMNOP - PONML 
 Reverse order: LMNOP - PONML 
 Similarly, 
 QRSTU - ? 
 Reverse order: QRSTU - UTSRQ 
 So, QRSTU is coded as UTSRQ. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'CLOCK : ENQEM :: TABLE : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'CLOCK : ENQEM :: TABLE : ?', '["VCDMG", "VDDNG", "VCDNG", "VCENG"]'::jsonb, 2, 'Given: CLOCK : ENQEM :: TABLE : ? 
 Logic: Letters are increasing + 2 place. 
 For, CLOCK : ENQEM 
 C + 2 = E, L + 2 = N, O + 2 = Q, C + 2 = E, K + 2 = M 
 Similarly, 
 TABLE : ? 
 T + 2 = V, A + 2 = C, B + 2 = D, L + 2 = N, E + 2 = G 
 So, TABLE : VCDNG 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A mixture contains milk and water in the ratio 3:2. If 20 litres of milk is added, what is the new ratio?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A mixture contains milk and water in the ratio 3:2. If 20 litres of milk is added, what is the new ratio?', '["5:2", "7:2", "6:5", "4:3"]'::jsonb, 0, 'Give: 
 A mixture contains milk and water in the ratio 3:2. If 20 litres of milk is added. 
 Solution: 
 Let the initial quantities be: 
 Milk = 3x, Water = 2x 
 Total mixture = 5x 
 Assume Milk = 3 ×10 = 30 L, Water = 2 × 10 = 20 L 
 After adding milk → Milk = 30 + 20 = 50 L 
 New ratio = 50 : 20 = 5 : 2 
 So, 5 : 2 is the new ratio. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In a code language: “The food tastes good” → ta na ka pa, “This movie was good” → la ta sa ra. What is the code for “good”?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'In a code language: “The food tastes good” → ta na ka pa, “This movie was good” → la ta sa ra. What is the code for “good”?', '["la", "na", "ta", "pa"]'::jsonb, 2, 'Given: 
 In a code language: “The food tastes good” → ta na ka pa “The movie was good” → la ta sa ra. 
 So, the code of good is ta. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Identify the group that does NOT follow the same pattern:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Identify the group that does NOT follow the same pattern:', '["A2 : D5 : G8", "B3 : E6 : H9", "C4 : F7 : I10", "D5 : G9 : J13"]'::jsonb, 3, 'Logic: Letters and numbers are increasing + 3 place. 
 Now, we check each options. 
 Option (a): A2 : D5 : G8 (Follow) 
 A + 3 = D, D + 3 = G 
 2 + 3 = 5, 5 + 3 = 8 
 Option (b): B3 : E6 : H9 (Follow) 
 B + 3 = E, E + 3 = H 
 3 + 3 = 6, 6 + 3 = 9 
 Option (c): C4 : F7 : I10 (Follow) 
 C + 3 = F, F + 3 = I 
 4 + 3 = 7, 7 + 3 = 10 
 Option (d): D5 : G9 : J13 (Not Follow) 
 D + 3 = G, G + 3 = J 
 5 + 3 = 9, 9 + 3 = 13 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the letters of the word MARKET are arranged alphabetically, how many letters remain in the same position?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'If the letters of the word MARKET are arranged alphabetically, how many letters remain in the same position?', '["One", "Two", "Three", "None"]'::jsonb, 0, 'Given: MARKET 
 Given Letters MARKET 
 Alphabetical OrderAEKMRT 
 New word: AEKMRT 
 So, one letters remain in the same position. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A box has 4 red, 5 blue and 6 green balls. What is the probability of drawing a non-blue ball? 
 4') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A box has 4 red, 5 blue and 6 green balls. What is the probability of drawing a non-blue ball? 
 4', '["15 \n 9", "15 \n 10", "15 \n 6", "15"]'::jsonb, 2, 'Given: 
 A box has 4 red, 5 blue and 6 green balls. 
 Solution: 
 Total balls = 4 + 5 + 6 = 15 
 Non-blue balls = Red + Green = 4 + 6 = 10 
 10 2 
 Probability of non-blue ball = = 
 15 3 
 10 
 So, is the probability of drawing a non-blue ball. 
 15 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Identify the similar address: Mr. Rohit, A-12 Green Park, Delhi, 110016') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Identify the similar address: Mr. Rohit, A-12 Green Park, Delhi, 110016', '["Rohit, A/12 Green Park, Delhi-110016", "Mr. Rohit, A-12 Greenpark, Delhi, 110016", "Mr. Rohit, A-21 Green Park, Delhi, 110016", "Mr. Rohan, A-12 Green Park, Delhi, 110016"]'::jsonb, 1, 'Given: Mr. Rohit, A-12 Green Park, Delhi, 110016 
 Now, we check each options: 
 Option (a): Rohit, A/12 Green Park, Delhi-110016 
 Uses A/12 instead of A-12 and omits “Mr.” (not an exact match) 
 Option (b): Mr. Rohit, A-12 Greenpark, Delhi, 110016 
 All essential details match: 
 Name: Mr. Rohit 
 House No.: A-12 
 Locality: Green Park (spacing difference ignored) 
 City & PIN: Delhi, 110016 
 Option (c): Mr. Rohit, A-21 Green Park, Delhi, 110016 
 House number changed (A-21) 
 Option (d): Mr. Rohan, A-12 Green Park, Delhi, 110016 
 Name changed (Rohan instead of Rohit) 
 So, Mr. Rohit, A-12 Greenpark, Delhi, 110016 address is identical. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘+’ means ‘-’, ‘-’ means ‘×’, ‘×’ means ‘÷’ and ‘÷’ means ‘+’, then which equation is correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘+’ means ‘-’, ‘-’ means ‘×’, ‘×’ means ‘÷’ and ‘÷’ means ‘+’, then which equation is correct?', '["18 + 6 \u00d7 3 = 10", "18 - 6 \u00f7 3 = 36", "18 \u00d7 6 - 3 = 1", "18 \u00f7 6 + 3 = 21"]'::jsonb, 3, 'Given: 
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
 Now, we check each options. 
 Option (a): 18 + 6 × 3 = 10 
 New equation: 18 - 6 ÷ 3 = 10 
 18 - 2 = 10 
 16 = 10 
 Option (b): 18 - 6 ÷ 3 = 36 
 New equation: 18 × 6 + 3 = 36 
 108 + 3 = 36 
 111 = 36 
 Option (c): 18 × 6 - 3 = 1 
 New equation: 18 ÷ 6 × 3 = 1 
 3 × 3 = 1 
 9 = 1 
 Option (d): 18 ÷ 6 + 3 = 21 
 New equation: 18 + 6 - 3 = 21 
 24 - 3 = 21 
 21 = 21 
 So, 18 ÷ 6 + 3 = 21 is true. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements about the Badami Caves is correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following statements about the Badami Caves is correct?', '["They were commissioned by the Mauryan Empire.", "They represent the earliest known examples of Hindu temple architecture in the Deccan.", "The caves are exclusively dedicated to Jain Tirthankaras.", "They are located in the Aurangabad district of Maharashtra."]'::jsonb, 1, 'The correct answer is (b) They represent the earliest known examples of Hindu temple architecture in the Deccan.
 • Badami Caves are early rock-cut temples of the Deccan region. 
 • They display mature forms of Hindu temple art and architecture. 
 • Built under the Chalukyas, they mark an important architectural transition. 
 Information Booster: 
 • Built mainly in the 6th century CE. 
 • Located in Badami, Karnataka. 
 • Caves are dedicated to Shiva, Vishnu, and Jain traditions. 
 • Known for sculptures like Nataraja (Shiva). 
 Additional Knowledge: 
 • Mauryas were not associated with Deccan rock-cut temples. 
 • Aurangabad district hosts Ajanta–Ellora, not Badami. 
 **', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The National Air Quality Index (AQI) uses how many pollutants to calculate the index?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'The National Air Quality Index (AQI) uses how many pollutants to calculate the index?', '["5", "8", "10", "12"]'::jsonb, 1, 'The correct answer is (b) 8. 
 • AQI is calculated using eight major pollutants. 
 • It provides a simplified measure of air quality. 
 • Helps in public health advisories. 
 Information Booster: 
 • Pollutants include PM2.5, PM10, NO₂, SO₂, CO, O₃, NH₃, Pb. 
 • AQI launched in 2014. 
 • Categorized from Good to Severe. 
 Additional Knowledge: 
 • Managed by Central Pollution Control Board. 
 • AQI does not measure all pollutants, only key ones.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which classical dance form is associated with the ‘Sattra’ monasteries of Assam?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which classical dance form is associated with the ‘Sattra’ monasteries of Assam?', '["Kathakali", "Sattriya", "Kuchipudi", "Mohiniyattam"]'::jsonb, 1, 'The correct answer is (b) Sattriya. 
 • Sattriya originated in Vaishnavite Sattra monasteries. 
 • It was introduced as a medium of devotion. 
 • Later recognized as a classical dance form. 
 Information Booster: 
 • Introduced by Srimanta Sankardev. 
 • Recognized as classical dance in 2000. 
 • Combines music, dance, and drama. 
 Additional Knowledge: 
 • Kathakali and Mohiniyattam belong to Kerala. 
 • Kuchipudi originates from Andhra Pradesh.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The terms ‘Bull’ and ‘Bear’ are associated with:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The terms ‘Bull’ and ‘Bear’ are associated with:', '["Banking", "Stock Market", "E-commerce", "Agriculture"]'::jsonb, 1, 'The correct answer is (b) Stock Market. 
 • A bull market indicates rising prices. 
 • A bear market indicates falling prices. 
 • These terms describe market sentiment. 
 Information Booster: 
 • Bull markets reflect optimism and growth. 
 • Bear markets reflect pessimism and decline. 
 • Commonly used in equity and commodity markets. 
 Additional Knowledge: 
 • Bull attacks upward; bear attacks downward (symbolic origin). 
 • Long-term investors benefit from bull markets.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The book “The Idea of India” is authored by:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The book “The Idea of India” is authored by:', '["Shashi Tharoor", "Sunil Khilnani", "Amartya Sen", "Ramachandra Guha"]'::jsonb, 1, 'The correct answer is (b) Sunil Khilnani. 
 • The book analyzes India’s political and social evolution post-1947. 
 • It examines nationalism, democracy, and identity. 
 • Considered a key work in political studies. 
 Information Booster: 
 • Published in 1997. 
 • Widely used in political science curricula. 
 • Focuses on the idea of India as a modern nation-state. 
 Additional Knowledge: 
 • Amartya Sen wrote The Argumentative Indian. 
 • Ramachandra Guha is known for environmental history.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In Hindustani Classical music, the Thaat system was classified into 10 basic scales by:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'In Hindustani Classical music, the Thaat system was classified into 10 basic scales by:', '["Pandit Vishnu Narayan Bhatkhande", "Tansen", "Amir Khusrau", "Pandit Ravi Shankar"]'::jsonb, 0, 'The correct answer is (a) Pandit Vishnu Narayan Bhatkhande. 
 • He systematized Hindustani music into 10 Thaats. 
 • This helped in classification and teaching of ragas. 
 • Thaats are parent scales for ragas. 
 Information Booster: 
 • The system was developed in the early 20th century. 
 • Examples: Bilawal, Kalyan, Kafi, Bhairav. 
 • It is specific to Hindustani music, not Carnatic. 
 Additional Knowledge: 
 • Tansen was a Mughal-era musician. 
 • Amir Khusrau contributed to musical forms, not Thaats.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the Sex Ratio of India as per the NFHS-5 (2019–21) report?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the Sex Ratio of India as per the NFHS-5 (2019–21) report?', '["943 females per 1000 males", "1020 females per 1000 males", "933 females per 1000 males", "919 females per 1000 males"]'::jsonb, 1, 'The correct answer is (b) 1020 females per 1000 males. 
 • NFHS-5 recorded a sex ratio of 1020, indicating improvement. 
 • This reflects better survival of women and girls. 
 • It marks a reversal from earlier demographic trends. 
 Information Booster: 
 • Census 2011 sex ratio was 943 females per 1000 males. 
 • NFHS surveys are conducted by the International Institute for Population Sciences (IIPS). 
 • Improvement linked to better health and nutrition indicators. 
 Additional Knowledge: 
 • Sex ratio at birth is still lower than desired. 
 • Census and NFHS differ in methodology and coverage. 
 **', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which Indian state launched the ‘Mukhyamantri Nijut Moina’ scheme in 2024 to promote girl education?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which Indian state launched the ‘Mukhyamantri Nijut Moina’ scheme in 2024 to promote girl education?', '["Assam", "Odisha", "West Bengal", "Madhya Pradesh"]'::jsonb, 0, 'The correct answer is (a) Assam. 
 • Assam launched the scheme to support girl students’ education. 
 • Provides financial assistance to reduce dropouts. 
 • Targets secondary and higher education levels. 
 Information Booster: 
 • Launched in 2024. 
 • Focus on social inclusion and gender equity. 
 • Direct Benefit Transfer model used. 
 Additional Knowledge: 
 • Other states run similar but differently named schemes. 
 • Addresses early marriage and school discontinuation.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who was appointed as the Chief of the Army Staff of India in June 2024?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Who was appointed as the Chief of the Army Staff of India in June 2024?', '["General Manoj Pande", "General Upendra Dwivedi", "Admiral R. Hari Kumar", "Air Chief Marshal V.R. Chaudhari"]'::jsonb, 1, 'The correct answer is (b) General Upendra Dwivedi. 
 • General Upendra Dwivedi assumed office in June 2024. 
 • He succeeded General Manoj Pande. 
 • Appointment followed seniority norms. 
 Information Booster: 
 • He previously served as Vice Chief of Army Staff. 
 • Appointment approved by the Appointments Committee of the Cabinet. 
 • Army Chief has a three-year tenure.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '‘Kyoto Protocol’ is related to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', '‘Kyoto Protocol’ is related to:', '["Biodiversity", "Greenhouse gases", "Ozone depletion", "Hazardous waste"]'::jsonb, 1, 'The correct answer is (b) Greenhouse gases. 
 • Kyoto Protocol aimed to reduce GHG emissions. 
 • Set binding targets for developed countries. 
 • Part of global climate change framework. 
 Information Booster: 
 • Adopted in 1997; enforced in 2005. 
 • Linked to the UN Framework Convention on Climate Change. 
 • Introduced mechanisms like CDM. 
 Additional Knowledge: 
 • Ozone depletion is covered under Montreal Protocol. 
 • Kyoto was later complemented by the Paris Agreement.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following terms in Athletics is correctly matched?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following terms in Athletics is correctly matched?', '["Fosbury Flop \u2013 High Jump", "Steeplechase \u2013 100m Sprint", "Baton Exchange \u2013 Shot Put", "Lane Infringement \u2013 Chess"]'::jsonb, 0, 'The correct answer is (a) Fosbury Flop – High Jump. 
 • Fosbury Flop is a high jump technique. 
 • Athlete clears the bar backward head-first. 
 • It revolutionized high jump performance. 
 Information Booster: 
 • Introduced by Dick Fosbury in 1968 Olympics. 
 • Became the dominant high jump style worldwide. 
 • Allows efficient center-of-mass movement. 
 Additional Knowledge: 
 • Steeplechase is a long-distance race with barriers. 
 • Baton exchange is related to relay races.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The speed required by a satellite to remain in a circular orbit around Earth is known as:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The speed required by a satellite to remain in a circular orbit around Earth is known as:', '["Escape Velocity", "Terminal Velocity", "Critical/Orbital Velocity", "Relative Velocity"]'::jsonb, 2, 'The correct answer is (c) Critical/Orbital Velocity. 
 • Orbital velocity balances gravitational pull and forward motion. 
 • It prevents the satellite from falling back to Earth. 
 Information Booster: 
 • For Low Earth Orbit, orbital velocity ≈ 7.9 km/s. 
 • Escape velocity is higher, about 11.2 km/s. 
 • Orbital velocity depends on altitude. 
 Additional Knowledge: 
 • Terminal velocity applies to falling objects in fluids. 
 • Relative velocity compares motion between two objects.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): The Kailashnath Temple at Ellora is a monolithic structure. 
 Reason (R): It was carved out of a single rock from top to bottom.**') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Assertion (A): The Kailashnath Temple at Ellora is a monolithic structure. 
 Reason (R): It was carved out of a single rock from top to bottom.**', '["Both A and R are true, and R is the correct explanation of A.", "Both A and R are true, but R is not the correct explanation of A.", "A is true, but R is false.", "A is false, but R is true."]'::jsonb, 0, 'The correct answer is (a) Both A and R are true, and R is the correct explanation of A. 
 • Kailashnath Temple is a monolithic rock-cut temple. 
 • It was excavated from a single rock mass vertically. 
 • This technique defines it as monolithic. 
 Information Booster: 
 • Built in the 8th century CE. 
 • Commissioned by Rashtrakuta king Krishna I. 
 • Dedicated to Lord Shiva. 
 • Part of the Ellora Caves complex. 
 Additional Knowledge: 
 • It is the largest monolithic temple in India. 
 • Technique differs from structural (built) temples.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '‘SAMPADA’ scheme is related to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', '‘SAMPADA’ scheme is related to:', '["Education", "Agro-Marine Processing (Food Processing)", "Mining", "Textiles"]'::jsonb, 1, 'The correct answer is (b) Agro-Marine Processing (Food Processing). 
 • SAMPADA focuses on modernizing food processing infrastructure. 
 • Aims to reduce wastage and increase farmer income. 
 • Covers farm-to-market supply chains. 
 Information Booster: 
 • Full form: Scheme for Agro-Marine Processing and Development of Agro-Processing Clusters. 
 • Launched in 2017. 
 • Later rebranded as PM Kisan SAMPADA Yojana. 
 Additional Knowledge: 
 • Supports cold chains and food parks. 
 • Enhances value addition in agriculture.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): The PM-eBus Sewa aims to deploy 10,000 electric buses in cities. 
 Reason (R): It is designed to reduce carbon emissions and promote green mobility in public transport.**') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Assertion (A): The PM-eBus Sewa aims to deploy 10,000 electric buses in cities. 
 Reason (R): It is designed to reduce carbon emissions and promote green mobility in public transport.**', '["Both A and R are true, and R is the correct explanation of A.", "Both A and R are true, but R is not the correct explanation of A.", "A is true, but R is false.", "A is false, but R is true."]'::jsonb, 0, 'The correct answer is (a) Both A and R are true, and R is the correct explanation of A. 
 • PM-eBus Sewa targets deployment of 10,000 e-buses. 
 • Aims to cut emissions and improve urban mobility. 
 • Supports clean and affordable public transport. 
 Information Booster: 
 • Focus on cities with population 3 lakh and above. 
 • Implemented on a PPP model. 
 • Aligns with India’s net-zero goals. 
 Additional Knowledge: 
 • Electric buses reduce noise and air pollution. 
 • Scheme supports Make-in-India manufacturing.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = '‘Mission Mausam’, approved by the Cabinet in 2024, focuses on:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', '‘Mission Mausam’, approved by the Cabinet in 2024, focuses on:', '["Artificial rain and weather modification technologies", "Crop insurance for farmers", "Building cyclone shelters in Odisha", "Satellite tracking of monsoon clouds only"]'::jsonb, 0, 'The correct answer is (a) Artificial rain and weather modification technologies. 
 • Mission Mausam aims to make India weather-ready and climate-resilient. 
 • It focuses on advanced forecasting and weather modification. 
 Information Booster: 
 • Approved in 2024. 
 • Uses AI, supercomputing, and advanced physics models. 
 • Implemented through India’s meteorological institutions. 
 Additional Knowledge: 
 • Supports disaster preparedness and agriculture planning. 
 • Complements climate adaptation strategies.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Operation Flood is associated with:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Operation Flood is associated with:', '["Flood control in North India", "Milk production (White Revolution)", "Fish production", "Drinking water mission"]'::jsonb, 1, 'The correct answer is (b) Milk production (White Revolution). 
 • Operation Flood transformed India into a leading milk producer. 
 • It strengthened dairy cooperatives. 
 • Known as the White Revolution. 
 Information Booster: 
 • Launched in 1970. 
 • Led by Verghese Kurien. 
 • Created brands like Amul. 
 Additional Knowledge: 
 • Implemented in three phases. 
 • Improved rural incomes significantly.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The ‘Blue Carbon’ refers to:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The ‘Blue Carbon’ refers to:', '["Carbon captured by industrial scrubbers", "Carbon stored in coastal and marine ecosystems like mangroves", "Carbon emissions from shipping vessels", "Carbon stored in the deep Arctic permafrost"]'::jsonb, 1, 'The correct answer is (b) Carbon stored in coastal and marine ecosystems like mangroves. 
 • Blue Carbon is carbon captured by mangroves, seagrasses, and salt marshes. 
 • These ecosystems store carbon more efficiently than terrestrial forests. 
 Information Booster: 
 • Mangroves can store up to 4 times more carbon than rainforests. 
 • Blue Carbon ecosystems also protect against coastal erosion. 
 • India has major Blue Carbon potential along eastern and western coasts. 
 Additional Knowledge: 
 • Loss of mangroves releases stored carbon back into the atmosphere. 
 • Blue Carbon is important for climate mitigation and adaptation.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The Gini Coefficient is a measure of:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The Gini Coefficient is a measure of:', '["Poverty line", "Income inequality", "Unemployment rate", "Inflation"]'::jsonb, 1, 'The correct answer is (b) Income inequality. 
 • Gini Coefficient measures distribution of income or wealth. 
 • It indicates inequality within a population. 
 Information Booster: 
 • Value ranges from 0 (perfect equality) to 1 (perfect inequality). 
 • Used by World Bank and IMF. 
 • Higher value indicates greater inequality. 
 Additional Knowledge: 
 • It does not measure absolute poverty. 
 • Inequality trends influence social policy.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which instrument is used to measure atmospheric pressCuorpey?right © 2026 Adda247') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which instrument is used to measure atmospheric pressCuorpey?right © 2026 Adda247', '["Hygrometer", "Barometer", "Ammeter", "Altimeter"]'::jsonb, 1, 'The correct answer is (b) Barometer. 
 • A barometer measures atmospheric pressure. 
 • Pressure changes help in weather prediction. 
 • Lower pressure often indicates stormy weather. 
 Information Booster: 
 • Invented by Evangelista Torricelli in 1643. 
 • Mercury and aneroid barometers are common types. 
 • Standard atmospheric pressure = 1013.25 millibars. 
 Additional Knowledge: 
 • Hygrometer measures humidity. 
 • Altimeter measures altitude using pressure changes.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In the context of the Indian economy, ‘Liquidity Trap’ refers to a situation where:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In the context of the Indian economy, ‘Liquidity Trap’ refers to a situation where:', '["Interest rates are very high", "People prefer to hold cash despite low interest rates", "Banks refuse to give loans to startups", "Inflation is zero"]'::jsonb, 1, 'The correct answer is (b) People prefer to hold cash despite low interest rates. 
 • In a liquidity trap, people do not invest or spend. 
 • Monetary policy becomes ineffective. 
 • Even low interest rates fail to boost demand. 
 Information Booster: 
 • Concept associated with Keynesian economics. 
 • Common during economic recessions. 
 • Central banks struggle to stimulate growth. 
 Additional Knowledge: 
 • Fiscal policy becomes more effective in such cases. 
 • Japan experienced liquidity trap in the 1990s.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'According to the World Press Freedom Index 2024, what is India''s rank?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'According to the World Press Freedom Index 2024, what is India''s rank?', '["150", "159", "161", "142"]'::jsonb, 1, 'The correct answer is (b) 159. 
 • India ranked 159th out of 180 countries in the World Press Freedom Index 2024. 
 • The index assesses the level of freedom available to journalists. 
 • India witnessed a decline due to concerns over media independence and safety. 
 Information Booster: 
 • The index is released by Reporters Without Borders. 
 • Norway ranked 1st in 2024. 
 • The index evaluates political, legal, economic, and social indicators. 
 Additional Knowledge: 
 • India’s rank was 161 in 2023, showing marginal improvement. 
 • The index does not measure press quality, only freedom conditions.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Who won the gold medal in the Women’s 10m Air Pistol event at the ISSF World Cup 2024?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Who won the gold medal in the Women’s 10m Air Pistol event at the ISSF World Cup 2024?', '["Manu Bhaker", "Rhythm Sangwan", "Esha Singh", "Sift Kaur Samra"]'::jsonb, 1, 'The correct answer is (b) Rhythm Sangwan. 
 • Rhythm Sangwan won gold in Women’s 10m Air Pistol at ISSF World Cup 2024. 
 • She showed consistent performance across shooting events. 
 • The win boosted India’s medal tally. 
 Information Booster: 
 • ISSF World Cup is a major international shooting event. 
 • India finished among the top medal-winning nations. 
 • Rhythm Sangwan is part of India’s next-generation shooters. 
 Additional Knowledge: 
 • Manu Bhaker is known for multiple ISSF medals but not this gold. 
 • Sift Kaur Samra excels in rifle events.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The ‘Pravasi Bharatiya Divas’ is celebrated on:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The ‘Pravasi Bharatiya Divas’ is celebrated on:', '["12th January", "9th January", "15th January", "26th January"]'::jsonb, 1, 'The correct answer is (b) 9th January. 
 • It commemorates the return of Mahatma Gandhi to India. 
 • Celebrates contributions of the Indian diaspora. 
 • Strengthens India–diaspora engagement. 
 Information Booster: 
 • Gandhi returned from South Africa in 1915. 
 • Celebrated annually since 2003. 
 • Convention held every two years. 
 Additional Knowledge: 
 • Overseas Indian Affairs initiatives are highlighted. 
 • Pravasi Bharatiya Samman is awarded on this day.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following is NOT a Fundamental Duty as per the 42nd Amendment?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following is NOT a Fundamental Duty as per the 42nd Amendment?', '["To safeguard public property", "To protect the natural environment", "To pay taxes on time", "To abide by the Constitution"]'::jsonb, 2, 'The correct answer is (c) To pay taxes on time. 
 • Paying taxes is a legal obligation, not a Fundamental Duty. 
 • Fundamental Duties are listed under Article 51A. 
 Information Booster: 
 • Fundamental Duties were added by the 42nd Amendment (1976). 
 • Initially 10 duties, later increased to 11. 
 • Inspired by the USSR Constitution. 
 Additional Knowledge: 
 • Duties are non-justiciable. 
 • They promote civic responsibility and national unity.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If A : B = 3 : 4, B : C = 5 : 6, and C : D = 7 : 8, then find B : D.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If A : B = 3 : 4, B : C = 5 : 6, and C : D = 7 : 8, then find B : D.', '["35 : 48", "40 : 56", "42 : 56", "45 : 64"]'::jsonb, 0, 'Given: 
 A : B = 3 : 4 
 B : C = 5 : 6 
 C : D = 7 : 8 
 Formula Used: 
 X a Y c X a c 
 = , = => = × 
 Y b Z d Z b d 
 Solution: 
 LCM of 6 and 7 = 42 
 B : C = 5×7 : 6×7 = 35 : 42 
 C : D = 7×6 : 8×6 = 42 : 48 
 B : D = 35 : 48 
 Final Answer: 
 35 : 48 
 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What is the result of 3 ÷0.8 ? 
 5') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What is the result of 3 ÷0.8 ? 
 5', '["1.0", "1.25", "4.25", "1.75"]'::jsonb, 2, 'G iven: 
 2 
 3 ÷0.8 
 5 
 Solution: 
 2 
 3 ÷0.8 
 5 
 17 
 = ÷0.8 
 5 
 17 4 
 = ÷ 
 5 5 
 17 5 
 = × 
 5 4 
 17 
 = 
 4 
 = 4.25', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What should be subtracted from 8, 10, 11, 14 so that the remaining numbers may be proportional?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What should be subtracted from 8, 10, 11, 14 so that the remaining numbers may be proportional?', '["2", "3", "4", "5"]'::jsonb, 0, 'Given: 
 Numbers are 8,10,11,14 
 textbfFormulaUsed : 
 a c 
 = 
 b d 
 Solution: 
 8−x 11−x 
 = 
 10−x 14−x 
 (8−x)(14−x) = (10−x)(11−x) 
 112−22x+x2 = 110−21x+x2 
 112−22x = 110−21x 
 x = 2 
 Final Answer: 
 2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If 50% of a number is 1.2 more than 35% of it, what is the number?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If 50% of a number is 1.2 more than 35% of it, what is the number?', '["8", "9", "10", "11"]'::jsonb, 0, 'Given: 
 50% of a number is 1.2 more than 35% of it 
 Formula Used: 
 x 
 x% of N = ×N 
 100 
 Solution: 
 Let the number be x 
 50% of x = 0.5x 
 35% of x = 0.35x 
 0.5x = 0.35x+1.2 
 0.15x = 1.2 
 1.2 
 x = 
 0.15 
 x = 8 
 Final Answer: 
 8', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rajesh started a business with ₹1,00,000. After 4 months, Suresh joined with ₹1,20,000. After another 4 months, Rajesh withdrew ₹40,000. What is
 the ratio of their profits at the end of the year?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Rajesh started a business with ₹1,00,000. After 4 months, Suresh joined with ₹1,20,000. After another 4 months, Rajesh withdrew ₹40,000. What is
 the ratio of their profits at the end of the year?', '["11 : 12", "13 : 12", "13 : 14", "14 : 15"]'::jsonb, 1, 'Given: 
 Rajesh invested 1,00,000 initially 
 After 8 months, Rajesh withdrew 40,000 
 Suresh invested 1,20,000 after 4 months 
 Total time = 12 months 
 Concept Used: 
 Profit ∝ Capital × Time 
 Formula Used: 
 Profit ratio = C T : C T 
 1 1 2 2 
 Solution: 
 Rajesh’s investment = 1,00,000×8+60,000×4 
 = 8,00,000+2,40,000 
 = 10,40,000 
 Suresh’s investment = 1,20,000×8 = 9,60,000 
 Ratio of profits = 10,40,000 : 9,60,000 
 = 13 : 12 
 Final Answer: 
 13 : 12', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Two individuals, P and Q, rent a field together. P has 20 oxen grazed for 5 months. Q grazes 30 buffalo for 5 months and 40 sheep for 3 months.
 Relationships: 2 oxen = 5 buffalo, 3 buffalo = 6 sheep. What fraction of rent should P pay?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Two individuals, P and Q, rent a field together. P has 20 oxen grazed for 5 months. Q grazes 30 buffalo for 5 months and 40 sheep for 3 months.
 Relationships: 2 oxen = 5 buffalo, 3 buffalo = 6 sheep. What fraction of rent should P pay?', '["15/46", "25/46", "33/47", "19/23"]'::jsonb, 1, 'Given: 
 P has 20 oxen for 5 months 
 Q has 30 buffalo for 5 months and 40 sheep for 3 months 
 2 oxen = 5 buffalo 
 3 buffalo = 6 sheep 
 Concept Used: 
 Rent ∝ grazing load × time 
 Formula Used: 
 Rent share ∝ Equivalent animals×Time 
 Solution: 
 1 buffalo = 2 sheep 
 1 oxen = 5 sheep 
 P : 20 oxen = 100 sheep 
 100×5 = 500 
 Q : 30 buffalo = 60 sheep 
 60×5 = 300 
 40×3 = 120 
 Total for Q = 420 
 Total grazing = 500+420 = 920 
 500 25 
 Fraction paid by P = = 
 920 46 
 Final Answer: 
 25 
 46', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P, Q, and R started a business with capitals in ratio 1:2:4. After 4 months, R withdrew 50% of his capital. After another 2 months, Q withdrew 25% of
 his capital. The business continued for 12 months total. Total profit is ₹2,40,000. Find profit ratio P : Q : R.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'P, Q, and R started a business with capitals in ratio 1:2:4. After 4 months, R withdrew 50% of his capital. After another 2 months, Q withdrew 25% of
 his capital. The business continued for 12 months total. Total profit is ₹2,40,000. Find profit ratio P : Q : R.', '["32 : 21 : 12", "21 : 12 : 33", "12 : 21 : 32", "12 : 33 : 42"]'::jsonb, 2, 'Given: 
 P : Q : R = 1 : 2 : 4 
 Total time = 12 months 
 R withdrew 50% after 4 months 
 Q withdrew 25% after 6 months 
 Concept Used: 
 Profit ∝ Capital × Time 
 Formula Used: 
 Profit ratio = (C ×T) 
 ∑ 
 Solution: 
 Let capitals be P = x,Q = 2x,R = 4x 
 P : x×12 = 12x 
 3 
 Q : 2x×6+ x×6 = 12x+9x = 21x 
 2 
 R : 4x×4+2x×8 = 16x+16x = 32x 
 P : Q : R = 12x : 21x : 32x 
 Final Answer: 
 12 : 21 : 32', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The average age of 30 students in a class is 15 years. When a new student is admitted, the average increases by 0.5 years. What is the age of the
 new student?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The average age of 30 students in a class is 15 years. When a new student is admitted, the average increases by 0.5 years. What is the age of the
 new student?', '["30.5", "23.5", "24.5", "35.5"]'::jsonb, 0, 'Given: 
 Number of students = 30 
 Average age = 15 years 
 New average age = 15.5 years 
 Formula Used: 
 Total = Average×Number 
 Solution: 
 Initial total age = 30×15 = 450 
 New total age = 31×15.5 = 480.5 
 Age of new student = 480.5−450 = 30.5 
 Final Answer: 
 30.5 years', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The monthly average salary for 6 employees plus one manager is ₹18,000. If the manager earns ₹30,000, what is the average salary of the 6
 employees?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The monthly average salary for 6 employees plus one manager is ₹18,000. If the manager earns ₹30,000, what is the average salary of the 6
 employees?', '["\u20b916,800", "\u20b917,000", "\u20b916,000", "\u20b915,600"]'::jsonb, 2, 'Given: 
 Total persons = 7 
 Average salary = 18,000 
 Manager’s salary = 30,000 
 Formula Used: 
 Total Salary = Average×Number 
 Solution: 
 Total salary of 7 persons = 7×18,000 = 1,26,000 
 Salary of 6 employees = 1,26,000−30,000 = 96,000 
 96,000 
 Average salary of 6 employees = = 16,000 
 6 
 Final Answer: 
 16,000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A factory has 100 workers, of whom 40% are women. The average monthly salary of women is ₹50,000, while men earn ₹60,000. What is the overall
 average monthly salary (in ₹000s) of the workforce?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A factory has 100 workers, of whom 40% are women. The average monthly salary of women is ₹50,000, while men earn ₹60,000. What is the overall
 average monthly salary (in ₹000s) of the workforce?', '["56", "56.5", "57", "57.5"]'::jsonb, 0, 'Given: 
 Total workers = 100 
 Women = 40% of 100 = 40 
 Men = 60 
 Average salary of women = 50,000 
 Average salary of men = 60,000 
 Formula Used: 
 Total Salary 
 Overall Average = 
 Total Workers 
 Solution: 
 Total salary of women = 40×50,000 = 20,00,000 
 Total salary of men = 60×60,000 = 36,00,000 
 Total salary = 20,00,000+36,00,000 = 56,00,000 
 56,00,000 
 Overall average salary = = 56,000 
 100 
 In ₹000s = 56 
 Final Answer: 
 56', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'An item is marked at ₹4,000. A discount offer changes from 12% to 18%. How much extra discount does a customer get?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'An item is marked at ₹4,000. A discount offer changes from 12% to 18%. How much extra discount does a customer get?', '["\u20b9240", "\u20b9360", "\u20b9480", "\u20b9600"]'::jsonb, 0, 'Given: 
 Marked price = 4,000 
 Original discount = 12% 
 New discount = 18% 
 Formula Used: 
 Discount % 
 Discount = ×Marked Price 
 100 
 Solution: 
 12 
 12% of 4,000 = ×4,000 = 480 
 100 
 18 
 18% of 4,000 = ×4,000 = 720 
 100 
 Extra discount = 720−480 = 240 
 Final Answer: 
 ₹240', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Arun ordered 8 kg of type-A sugar and some additional kilograms of type-B sugar. Type-A costs twice as much per kg as type-B. When delivered,
 quantities were swapped, increasing the bill by 35%. Find the ratio of original type-A to type-B quantity.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Arun ordered 8 kg of type-A sugar and some additional kilograms of type-B sugar. Type-A costs twice as much per kg as type-B. When delivered,
 quantities were swapped, increasing the bill by 35%. Find the ratio of original type-A to type-B quantity.', '["1 : 2", "13 : 34", "12 : 17", "34 : 13"]'::jsonb, 1, 'Given: 
 Type-A sugar = 8 kg 
 Type-B sugar = x kg 
 Type-A costs twice Type-B 
 Bill increased by 35% 
 Concept Used: 
 Cost ∝ Quantity × Rate 
 Formula Used: 
 New Cost = 1.35×Original Cost 
 Solution: 
 Let cost of Type-B = p 
 Cost of Type-A = 2p 
 Original Cost = (16+x)p 
 New Cost = (2x+8)p 
 (2x+8)p = 1.35(16+x)p 
 2x+8 = 21.6+1.35x 
 0.65x = 13.6 
 272 
 x = 
 13 
 272 
 Ratio = 8 : 
 13 
 = 104 : 272 
 = 13 : 34 
 Final Answer: 
 13 : 34', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A certain amount grows to ₹8000 in 2 years and ₹8800 in 3 years. Determine the simple interest rate per annum.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A certain amount grows to ₹8000 in 2 years and ₹8800 in 3 years. Determine the simple interest rate per annum.', '["8.5%", "10%", "12.5%", "15%"]'::jsonb, 2, 'Given: 
 Amount after 2 years = 8,000 
 Amount after 3 years = 8,800 
 Formula Used: 
 Annual Interest = A −A 
 n+1 n 
 Annual Interest×100 
 Rate = 
 Principal 
 Solution: 
 Annual Interest = 8,800−8,000 = 800 
 Principal = 8,000−2×800 = 6,400 
 800×100 
 Rate = = 12.5 
 6,400 
 Final Answer: 
 12.5%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A shopkeeper sells 8 items for ₹240, but incurs a loss equal to the cost price of 2 items. What is the loss percent?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A shopkeeper sells 8 items for ₹240, but incurs a loss equal to the cost price of 2 items. What is the loss percent?', '["20%", "25%", "40%", "50%"]'::jsonb, 1, 'Given: 
 Selling price of 8 items = 240 
 Loss = Cost price of 2 items 
 Formula Used: 
 Loss 
 Loss % = ×100 
 Cost Price 
 Solution: 
 Let cost price of 1 item = x 
 Cost price of 8 items = 8x 
 Loss = 2x 
 Selling price = 8x−2x = 6x 
 6x = 240 
 x = 40 
 2x 
 Loss % = ×100 = 25% 
 8x 
 Final Answer: 
 25%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A vendor buys three types of apples. First at 6 for ₹15, second at 4 for ₹12, third at 3 for ₹9. Mixed in ratio 3:2:1 respectively. Sold at 5 for ₹14. Profit
 or loss percent approximately?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A vendor buys three types of apples. First at 6 for ₹15, second at 4 for ₹12, third at 3 for ₹9. Mixed in ratio 3:2:1 respectively. Sold at 5 for ₹14. Profit
 or loss percent approximately?', '["Profit 4%", "Loss 4%", "Profit 8%", "Loss 8%"]'::jsonb, 0, 'Given: 
 6 apples cost 15 
 4 apples cost 12 
 3 apples cost 9 
 Mixing ratio = 3 : 2 : 1 
 5 apples sell for 14 
 Formula Used: 
 Profit 
 Profit % = ×100 
 Cost Price 
 Solution: 
 15 12 9 
 Cost per apple = = 2.5, = 3, = 3 
 6 4 3 
 Apples taken = 18,8,3 
 Total apples = 29 
 Total cost = 45+24+9 = 78 
 14 
 Selling price per apple = = 2.8 
 5 
 Total selling price = 29×2.8 = 81.2 
 Profit = 81.2−78 = 3.2 
 3.2 
 Profit % = ×100 ≈ 4 
 78 
 Final Answer: 
 Approximately 4% profit', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A shopkeeper marks an item 25% above cost price. He gives 12% discount and makes ₹240 profit. What is the cost price?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A shopkeeper marks an item 25% above cost price. He gives 12% discount and makes ₹240 profit. What is the cost price?', '["\u20b98,00", "\u20b91,200", "\u20b92,400", "\u20b91,500"]'::jsonb, 2, 'Given: 
 Marked price is 25% above cost price 
 Discount = 12% 
 Profit = 240 
 Formula Used: 
 25 
 MP = CP 1+ 
 ( 100 ) 
 12 
 SP = MP 1− 
 ( 100 ) 
 Solution: 
 Let cost price = x 
 Marked price = 1.25x 
 Selling price = 1.25x×0.88 = 1.10x 
 Profit = 1.10x−x = 0.10x 
 0.10x = 240 
 x = 2400 
 Final Answer: 
 ₹2400', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A trader marked an article 30% above cost price. He gave two consecutive discounts of 15% and 10%. Loss was ₹220. What is the marked price?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A trader marked an article 30% above cost price. He gave two consecutive discounts of 15% and 10%. Loss was ₹220. What is the marked price?', '["\u20b952,000", "\u20b952,600", "\u20b953,000", "\u20b953,250"]'::jsonb, 0, 'Given: 
 Marked price is 30% above cost price 
 Discounts = 15% and 10% 
 Loss = 220 
 Formula Used: 
 30 
 MP = CP 1+ 
 ( 100 ) 
 15 10 
 SP = MP 1− 1− 
 ( 100 )( 100 ) 
 Loss = CP−SP 
 Solution: 
 Let cost price = x 
 Marked price = 1.30x 
 Selling price = 1.30x×0.85×0.90 = 0.9945x 
 Loss = x−0.9945x = 0.0055x 
 0.0055x = 220 
 x = 40,000 
 Marked price = 1.30×40,000 = 52,000 
 Final Answer: 
 52,000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A container has liquids X, Y, Z in ratio 4 : 6 : 5. 20 liters removed, then 10L of X and 15L of Y added. New Y is 25L more than new X. What was initial
 total quantity?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A container has liquids X, Y, Z in ratio 4 : 6 : 5. 20 liters removed, then 10L of X and 15L of Y added. New Y is 25L more than new X. What was initial
 total quantity?', '["100L", "120L", "170L", "150L"]'::jsonb, 2, 'Given: 
 X : Y : Z = 4 : 6 : 5 
 20 liters removed 
 10 L of X and 15 L of Y added 
 New Y is 25 L more than new X 
 Formula Used: 
 Total = 15k,X = 4k,Y = 6k,Z = 5k 
 Solution: 
 4 16 
 Removed from X = ×20 = 
 15 3 
 6 
 Removed from Y = ×20 = 8 
 15 
 16 
 X = 4k − +10 
 new 
 3 
 Y = 6k −8+15 
 new 
 14 
 6k +7 = 4k + +25 
 3 
 68 
 2k = 
 3 
 34 
 k = 
 3 
 Initial total quantity = 15k = 170 
 Final Answer: 
 170L', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Karan borrowed money at SI: 6% for first 4 years, 8% for next 3 years, 10% beyond 7 years. Total interest after 9 years is ₹4,760. How much did he
 borrow?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Karan borrowed money at SI: 6% for first 4 years, 8% for next 3 years, 10% beyond 7 years. Total interest after 9 years is ₹4,760. How much did he
 borrow?', '["\u20b96,000", "\u20b97,000", "\u20b98,000", "\u20b99,000"]'::jsonb, 1, 'Given: 
 Rate for first 4 years = 6% 
 Rate for next 3 years = 8% 
 Rate for last 2 years = 10% 
 Total time = 9 years 
 Total interest = 4,760 
 Concept Used: 
 Simple Interest with different rates 
 Formula Used: 
 P ×R×T 
 SI = 
 100 
 Solution: 
 P ×6×4 
 Interest for first 4 years = = 0.24P 
 100 
 P ×8×3 
 Interest for next 3 years = = 0.24P 
 100 
 P ×10×2 
 Interest for last 2 years = = 0.20P 
 100 
 Total interest = 0.24P +0.24P +0.20P = 0.68P 
 0.68P = 4,760 
 4,760 
 P = = 7,000 
 0.68 
 Final Answer: 
 ₹7,000', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A cone has base area equal to its lateral surface area. If radius = r, find slant height l.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A cone has base area equal to its lateral surface area. If radius = r, find slant height l.', '["r", "2r", "3r", "4r"]'::jsonb, 0, 'Given: 
 Radius of cone = r 
 Base area = Lateral surface area 
 Formula Used: 
 Base area of cone = πr2 
 Lateral surface area of cone = πrl 
 Solution: 
 πr2 = πrl 
 r = l 
 Final Answer: 
 l = r', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A square field of side 35 m has a circular pond. If pond area is 770 m², what is remaining area?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A square field of side 35 m has a circular pond. If pond area is 770 m², what is remaining area?', '["455 m\u00b2", "480 m\u00b2", "505 m\u00b2", "545 m\u00b2"]'::jsonb, 0, 'Given: 
 Side of square field = 35 m 
 Area of pond = 770 m2 
 Formula Used: 
 Area of square = a2 
 Solution: 
 Area of square field = 352 = 1225 
 Remaining area = 1225−770 = 455 
 Final Answer: 
 455 m2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If height of right prism increased by 60% with same base area, what is volume percentage increase?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If height of right prism increased by 60% with same base area, what is volume percentage increase?', '["50%", "60%", "75%", "80%"]'::jsonb, 1, 'Given: 
 Height increased by 60% 
 Base area remains same 
 Formula Used: 
 If a quantity increases by a%, then net increase = a% 
 Solution: 
 Volume = Base Area×Height 
 Base area is constant 
 Height increases by 60% 
 Therefore volume also increases by 60% 
 Final Answer: 
 60%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A wall clock (radius 18 cm) has a chord forming equilateral triangle with two radii at center. Smaller segment painted. What percentage of total
 area(approximate)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A wall clock (radius 18 cm) has a chord forming equilateral triangle with two radii at center. Smaller segment painted. What percentage of total
 area(approximate)?', '["2%", "3%", "7%", "9%"]'::jsonb, 1, 'Given: 
 r = 18 cm 
 Triangle formed is equilateral 
 Formula Used: 
 Area of circle = πr2 
 θ 
 Area of sector = πr2 
 360 
 3 
 Area of equilateral triangle = a2 
 4 
 Solution: 
 θ = 60∘ 
 60 
 Area of sector = ×π ×182 = 54π 
 360 
 3 
 Area of triangle = ×182 = 81 3 
 4 
 Area of smaller segment = 54π −81 3 
 Total area = 324π 
 54π −81 3 
 Percentage = ×100 
 324π 
 169.56−140.29 
 = ×100 
 1017.36 
 ≈ 3% 
 Final Answer: 
 Approximately 3%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A cylinder (r = 5cm, h = 12cm) is bored by a hole (r = 3cm, full height). Percentage of original volume removed?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A cylinder (r = 5cm, h = 12cm) is bored by a hole (r = 3cm, full height). Percentage of original volume removed?', '["20%", "36%", "48%", "64%"]'::jsonb, 1, 'Given: 
 Radius of cylinder = 5 cm 
 Height of cylinder = 12 cm 
 Radius of hole = 3 cm 
 Formula Used: 
 Volume of cylinder = πr2h 
 Solution: 
 Original volume = π ×52 ×12 = 300π 
 Volume removed = π ×32 ×12 = 108π 
 108π 
 Percentage removed = ×100 = 36% 
 300π 
 Final Answer: 
 36%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sector of circle (r = 20cm) has central angle 60°. Another sector same circle has angle π/3 radians. Ratio of areas?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A sector of circle (r = 20cm) has central angle 60°. Another sector same circle has angle π/3 radians. Ratio of areas?', '["1:1", "1:2", "2:3", "3:4"]'::jsonb, 0, 'Given: 
 r = 20 cm 
 θ = 60∘ 
 1 
 π 
 θ = radians 
 2 
 3 
 Formula Used: 
 θ 
 Sector area (degrees) = πr2 
 360 
 θ 
 Sector area (radians) = πr2 
 2π 
 Solution: 
 60 400π 
 Area = ×π ×202 = 
 1 
 360 6 
 π/3 400π 
 Area = ×π ×202 = 
 2 2π 6 
 Area = Area 
 1 2 
 Final Answer: 
 1 : 1', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 I was discussing about the matter with him.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 I was discussing about the matter with him.', '["was discussing regarding", "had a discussion about", "was discussing", "had been discussing about"]'::jsonb, 2, 'The correct option is (c). 
 Correct substitution: was discussing. 
 Explanation: The verb discuss is a transitive verb, so it directly takes an object and does not require a preposition like “about”. Therefore, “discussing
 about the matter” is incorrect. The correct form is “discussing the matter”. 
 Correct sentence: I was discussing the matter with him. 
 Grammatical rule used: Certain verbs (discuss, consider, describe, mention, explain) usually take a direct object and do not need extra prepositions in
 standard usage. 
 Example: We discussed the plan in detail. 
 Why other options are incorrect: 
 Option A: “discussing regarding” is incorrect and unidiomatic; “regarding” does not replace the correct structure here.
 Option B: “had a discussion about” changes the tense and structure; the question asks to replace the highlighted part while keeping the
 sentence meaning and tense pattern most suitably. 
 Option D: Still contains “about” with “discussing”, which keeps the same error; additionally changes the tense to past perfect continuous.
 Information booster: Use “discuss something” (no “about”), but you may say “have a discussion about something” because “discussion” is a noun
 that commonly takes “about”. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate synonym of the given word: PUERILE') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate synonym of the given word: PUERILE', '["Unseasoned", "Skilled", "Prudent", "Worldly"]'::jsonb, 0, 'The correct option is (a). 
 Given word meaning: Puerile means childish, immature, or showing a lack of adult seriousness and maturity. It is often used to describe behaviour,
 arguments, or reactions that are not sensible or mature. (Hindi meaning: बचपना / अपरपक्व) 
 Example: His puerile jokes annoyed everyone during the serious meeting. 
 Correct synonym meaning: Unseasoned means inexperienced, not mature, or not fully developed through experience. In many exam contexts,
 “unseasoned” matches the sense of immaturity or lack of maturity implied by “puerile”. (Hindi meaning: अनुभवहीन / अपरपक्व)
 Example: The unseasoned player made mistakes under pressure. 
 Synonyms: childish, immature, juvenile, foolish. 
 Antonyms: mature, sensible, prudent, experienced. 
 Meanings of all the other given options: 
 Option B: Skilled – Having ability and expertise. (Hindi meaning: कु शल) 
 Option C: Prudent – Wise and careful in decisions. (Hindi meaning: िववेकी) 
 Option D: Worldly – Experienced and practical about life. (Hindi meaning: संसार-ज्ञ / अनुभवी) 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 He said that they had finished the work before he reached.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in indirect speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding direct speech. 
 He said that they had finished the work before he reached.', '["\u201cThey have finished the work before I reached,\u201d he said.", "\u201cThey finished the work before I reached,\u201d he said.", "\u201cThey had finished the work before I reached,\u201d he said.", "\u201cThey finished the work before I had reached,\u201d he said."]'::jsonb, 2, 'The correct option is (c). 
 Given sentence (Indirect): He said that they had finished the work before he reached. 
 Key rule for Indirect to Direct (tense and pronouns): 
 In reported speech, past perfect (had + V3) often represents an earlier past action. 
 When converting back to direct speech, we keep the original relationship of actions: finishing happened before reaching, so past perfect
 remains suitable. 
 Pronoun change: “he reached” in indirect becomes “I reached” inside the quoted speech, because the speaker is “he”.
 Correct direct speech: “They had finished the work before I reached,” he said. 
 Why other options are incorrect: 
 Option A: Uses present perfect “have finished”, which breaks the past narrative sequence and does not match “said” context.
 Option B: Uses simple past “finished”, which can weaken the clear earlier-past relationship that is explicitly shown by “had finished” in the
 given indirect sentence. 
 Option D: Incorrectly changes the second clause to “had reached”, which alters the intended time relationship; the reaching is the later past
 action, so simple past “reached” is appropriate. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct meaning of the idiom: Blow hot and cold') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the correct meaning of the idiom: Blow hot and cold', '["To keep shifting one\u2019s stance repeatedly", "To speak arrogantly about oneself", "To accept both victory and defeat calmly", "To act in a steady and predictable manner"]'::jsonb, 0, 'The correct option is (a). 
 Meaning of the idiom: Blow hot and cold means to keep changing one’s opinion, attitude, or decision; to behave inconsistently—supporting
 something at one time and opposing it at another. (Hindi idiom/meaning: कभी हाँ कभी ना करना / बार-बार अपना रुख बदलना)
 Example: The manager blows hot and cold about the promotion, so nobody knows what will happen. 
 Why option (a) is correct: Option (a) correctly captures the idea of repeated shifting of stance, which is the central meaning of the idiom.
 Why other options are incorrect: 
 Option B: Speaking arrogantly refers to boasting, not inconsistency. 
 Option C: Calm acceptance of victory/defeat is “take something in stride”, not “blow hot and cold”.
 Option D: The idiom means the opposite of steady and predictable behaviour. 
 Other related idioms and their meanings: 
 Sit on the fence: To avoid making a clear decision or choice. 
 In two minds: Unable to decide because of doubt. 
 Change one’s tune: To change one’s opinion or behaviour. 
 Weathercock: A person who changes opinions frequently (figurative usage). 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The contract is said to have been altered unlawfully by the contractor using fabricated records.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Convert the sentence provided below from its passive voice structure to an active voice structure: 
 The contract is said to have been altered unlawfully by the contractor using fabricated records.', '["The contractor is said to have altered the contract unlawfully using fabricated records.", "The contractor altered the contract unlawfully, as it is said.", "People said the contractor altered the contract unlawfully using fabricated records.", "The contractor had altered the contract unlawfully through fabricated records."]'::jsonb, 0, 'The correct option is (a). 
 Given sentence (Passive with reporting structure): The contract is said to have been altered unlawfully by the contractor using fabricated records.
 Important rule (Passive to Active with “is said to”): 
 When a sentence uses the reporting passive structure “Subject + is said to + have been + V3”, the active form often becomes “Agent + is
 said to + have + V3 + object”. 
 The agent given with “by” becomes the subject in active voice. 
 The object “the contract” becomes the object again in active voice. 
 Correct conversion: The contractor is said to have altered the contract unlawfully using fabricated records.
 Why other options are incorrect: 
 Option B: The phrase “as it is said” is awkward and does not preserve the standard reporting structure.
 Option C: Changes “is said” (present reporting) into “People said” (past reporting), which changes tense and meaning.
 Option D: Removes the reporting idea “is said to” and changes the sense to a definite past action, not a reported claim.
 Structure summary: 
 Passive: Object + is said to have been + V3 + by + agent. 
 Active: Agent + is said to have + V3 + object. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 The claim that critical voices are suppressed (1) / in the abCsoepnycreig ohft f©irm 20 p2r6o cAeddduar2a4l 7checks (2) / indicate a disturbing pattern of democratic decline
 (3) / visible at several layers of administration. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 The claim that critical voices are suppressed (1) / in the abCsoepnycreig ohft f©irm 20 p2r6o cAeddduar2a4l 7checks (2) / indicate a disturbing pattern of democratic decline
 (3) / visible at several layers of administration. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 2, 'The correct option is (c). 
 Identifying the error: The main subject is “The claim”, which is singular. Therefore, the verb must also be singular.
 Error in part (3): “indicate” is a plural verb, but it is incorrectly used with the singular subject “claim”. The correct verb should be “indicates”.
 Correct sentence: The claim that critical voices are suppressed in the absence of firm procedural checks indicates a disturbing pattern of democratic
 decline visible at several layers of administration. 
 Grammatical rule used: Subject–verb agreement—singular subject takes singular verb (indicates), plural subject takes plural verb (indicate).
 Example: The report indicates a rise in unemployment. 
 Information booster: Phrases and clauses between the subject and verb do not change the number of the main subject; always match the verb with
 the head noun (here, “claim”). 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 It is essential that the agreement _____ approved prior to the deadline.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 It is essential that the agreement _____ approved prior to the deadline.', '["will be", "was", "be", "has been"]'::jsonb, 2, 'The correct option is (c). 
 Grammar concept: After expressions of demand/necessity/importance such as it is essential that, English often uses the mandative subjunctive,
 where the verb remains in its base form. 
 Correct structure: It is essential that + Subject + base verb (for passive idea: be + V3). 
 So the correct sentence becomes: It is essential that the agreement be approved prior to the deadline.
 Explanation (Hindi): “It is essential that” के बाद अक्सर base form verb आता है (subjunctive mood). इसिलए “be approved” सही बनता है।
 Example: It is necessary that every applicant be present at the interview. 
 Why other options are incorrect: 
 Option A: “will be” shows certainty in future, but the sentence requires the subjunctive form after “essential that”.
 Option B: “was” is past tense and does not match the required structure of mandative subjunctive here.
 Option D: “has been” is present perfect and does not fit the required subjunctive pattern after “essential that”.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: ADULATORY') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: ADULATORY', '["Excessive", "Costly", "Lavish", "Modest"]'::jsonb, 3, 'The correct option is (d). 
 Given word meaning: Adulatory means excessively praising someone in a flattering way, often to gain favour. It suggests over-the-top admiration
 rather than sincere appreciation. (Hindi meaning: चापलूसी भरा / अितशय प्रशंसात्मक) 
 Example: His adulatory speech made it clear that he wanted a promotion. 
 Correct antonym meaning: Modest means not showy or exaggerated; simple, humble, and not excessive in praise or display. (Hindi meaning: िवनम्र /
 सादा / संयमी) 
 Example: She gave a modest response and did not exaggerate her achievements. 
 Why option (d) is correct: “Adulatory” involves excessive flattery, while “modest” represents restraint and lack of exaggeration, making it the most
 appropriate opposite among the options. 
 Synonyms: flattering, fawning, praising, complimentary. 
 Antonyms: modest, critical, disapproving, restrained. 
 Meanings of all the other given options: 
 Option A: Excessive – Too much; more than necessary. (Hindi meaning: अत्यिधक) 
 Option B: Costly – Expensive; requiring much money. (Hindi meaning: महँगा) 
 Option C: Lavish – Rich and luxurious; very generous. (Hindi meaning: भव्य/शानदार) 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Change the following from active to passive: 
 Scholars might reasonably reassess the manuscript once fresh findings come to light.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Change the following from active to passive: 
 Scholars might reasonably reassess the manuscript once fresh findings come to light.', '["The manuscript might reasonably be reassessed by scholars once fresh findings come to light.", "The manuscript might have been reassessed by scholars once fresh findings come to light.", "The manuscript will be reassessed reasonably by scholars once fresh findings come to light.", "The manuscript could reasonably be reassessing by scholars once fresh findings come to light."]'::jsonb, 0, 'The correct option is (a). 
 Given sentence (Active): Scholars might reasonably reassess the manuscript once fresh findings come to light.
 Key rule for Active to Passive (with a modal): 
 Object of the active sentence becomes the subject of the passive sentence. 
 With a modal (might/can/could/should/would etc.), the passive structure is: Modal + be + V3. 
 The doer (agent) is introduced with by, if needed. 
 Adverbs like “reasonably” are usually placed after the modal or before the main verb phrase for natural emphasis.
 Conversion (Structure): 
 Active voice: Subject (Scholars) + Modal (might) + Verb (reassess) + Object (the manuscript). 
 Passive voice: Object (The manuscript) + Modal (might) + be + V3 (be reassessed) + by + Agent (by scholars).
 Correct passive sentence: The manuscript might reasonably be reassessed by scholars once fresh findings come to light.
 Why other options are incorrect: 
 Option B: “might have been reassessed” changes the meaning to a completed action in the past (perfect passive). The original sentence
 suggests possibility in the future/after new findings, not a past completion. 
 Option C: Uses “will be”, which changes “might” (possibility) into certainty (future definite). 
 Option D: Incorrect form “be reassessing”; passive requires past participle (V3), not present participle (V-ing).
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said to her, “Please shut the door.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'A sentence is provided in direct speech. From the four given options, choose the one that most accurately conveys the sentence in its
 corresponding indirect speech. 
 He said to her, “Please shut the door.”', '["He told her shut the door.", "He told her to shut the door.", "He told her shutting the door.", "He said her to shut the door."]'::jsonb, 1, 'The correct option is (b). 
 Given sentence (Direct): He said to her, “Please shut the door.” 
 Key rule for Direct to Indirect (Request/Command): 
 When the sentence is a request (often marked by “please”), we use reporting verbs like told/asked/requested.
 The structure becomes: told/asked + object + to + base verb. 
 Quotation marks are removed, and the imperative verb changes to an infinitive form (to shut). 
 Correct conversion: He told her to shut the door. 
 Why other options are incorrect: 
 Option A: Missing “to”. After “told”, we must use “to + verb” for an imperative conversion. 
 Option C: “told her shutting” is grammatically incorrect; “shutting” cannot follow “told her” in this structure.
 Option D: Incorrect structure: “said” is not used like “told” with an object + to-infinitive (“said her” is wrong; it should be “said to her”).
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This natural process is important for the survival of many plant species and supports biodiversity.
 2. Seed dispersal is the movement of seeds away from the parent plant to new locations. 
 3. The movement may occur through wind, water, animals, or even explosive mechanisms. 
 4. When seeds reach suitable ground, they can germinate and grow into new plants.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. This natural process is important for the survival of many plant species and supports biodiversity.
 2. Seed dispersal is the movement of seeds away from the parent plant to new locations. 
 3. The movement may occur through wind, water, animals, or even explosive mechanisms. 
 4. When seeds reach suitable ground, they can germinate and grow into new plants.', '["2, 3, 4, 1", "3, 4, 1, 2", "1, 2, 3, 4", "2, 4, 3, 1"]'::jsonb, 0, 'The correct option is (a). 
 Correct sequence: 2, 3, 4, 1. 
 Explanation of the correct sequence: 
 Sentence 2 must come first because it introduces and defines the topic “Seed dispersal”. A paragraph usually begins with a definition or
 introduction of the main idea. 
 Sentence 3 logically follows because it explains how seed dispersal happens (wind, water, animals, explosive mechanisms). This is an
 elaboration of the definition. 
 Sentence 4 comes next because it describes the result of dispersal—seeds reach suitable ground, germinate, and grow. This is the
 consequence/outcome stage. 
 Sentence 1 is best placed at the end because it gives the concluding importance of the whole process (survival of species and biodiversity),
 which works as a wrap-up statement. 
 Information booster: In coherent paragraphs, the general order is: Definition/Introduction → Method/Details → Result → Importance/Conclusion.
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the most suitable option to replace the highlighted part of the sentence: 
 You must stop your brother to do such acts.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Choose the most suitable option to replace the highlighted part of the sentence: 
 You must stop your brother to do such acts.', '["from doing such acts", "of doing such acts", "not to do such acts", "doing such acts"]'::jsonb, 0, 'The correct option is (a). 
 Correct substitution: from doing such acts. 
 Explanation: The verb stop is commonly used with the structure stop + object + from + V-ing to express prevention. In the given sentence, the
 meaning is that you must prevent your brother from performing such acts, so the gerund form “doing” is required after “from”.
 Grammatical rule used: Stop + someone + from + gerund (V-ing) is used when the sense is “prevent”. 
 Example: The guard stopped the crowd from entering the restricted area. 
 Why other options are incorrect: 
 Option B: “stop someone of doing” is not a correct grammatical pattern. 
 Option C: “stop your brother not to do” is incorrect and unnatural; prevention is expressed with “from + V-ing”.
 Option D: “stop your brother doing” is incomplete and unclear; in standard exam grammar, “stop someone from doing” is the correct and
 complete structure. 
 Information booster: “Stop doing” (without an object) means to discontinue one’s own action, while “stop someone from doing” means to prevent
 another person. 
 So the correct answer is (a)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Rearrange the following sentences to form a coherent paragraph: 
 1. This method, often called evaporation, plays a key role in the water cycle and helps regulate climate.
 2. Water bodies such as rivers, lakes, and oceans constantly release moisture into the air. 
 3. The sun’s heat provides the energy needed for water to change into vapour. 
 4. It starts when sunlight warms the surface, causing water molecules to rise into the atmosphere.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Rearrange the following sentences to form a coherent paragraph: 
 1. This method, often called evaporation, plays a key role in the water cycle and helps regulate climate.
 2. Water bodies such as rivers, lakes, and oceans constantly release moisture into the air. 
 3. The sun’s heat provides the energy needed for water to change into vapour. 
 4. It starts when sunlight warms the surface, causing water molecules to rise into the atmosphere.', '["1, 4, 3, 2", "2, 1, 4, 3", "4, 3, 2, 1", "2, 4, 3, 1"]'::jsonb, 3, 'The correct option is (d). 
 Correct sequence: 2, 4, 3, 1. 
 Explanation of the correct sequence: 
 Sentence 2 introduces the general phenomenon: water bodies release moisture into the air. This sets the topic clearly.
 Sentence 4 follows because “It starts” logically refers back to the moisture-release process introduced in sentence 2 and explains the
 beginning stage (sunlight warms the surface). 
 Sentence 3 then provides the scientific reason behind that start: the sun’s heat supplies the energy for water to turn into vapour, supporting
 sentence 4. 
 Sentence 1 is the best concluding line because it names the process as evaporation and explains its importance in the water cycle and climate
 regulation. 
 Information booster: A well-formed explanatory paragraph typically flows as: General statement → Process begins → Scientific cause/energy →
 Name and importance/conclusion. 
 So the correct answer is (d)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 ______ finalising the technical audit, the committee asked for further resources.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 ______ finalising the technical audit, the committee asked for further resources.', '["Having", "On", "Upon", "Although"]'::jsonb, 2, 'The correct option is (c). 
 Required meaning in the sentence: The blank needs a linker that shows immediate sequence—“as soon as/just after finalising the technical audit”.
 Correct usage: Upon + V-ing is used to mean “immediately after”. Therefore, “Upon finalising the technical audit, the committee asked for further
 resources” is grammatically correct and contextually appropriate. 
 Explanation (Hindi meaning): “Upon” का अथ होता है “जैसे ही / तुरंत बाद”, इसिलए यह वाक्य म ताािलक िक्रया-क्रम िदखाता है।
 Example: Upon receiving the report, the manager called an urgent meeting. 
 Why other options are incorrect: 
 Option A: “Having finalising” is incorrect because having must be followed by V3 (past participle): “Having finalised”. As written, it is
 grammatically wrong. 
 Option B: “On finalising” can be used in some contexts, but the given sentence expects a more standard, formal connector; as per the
 provided options and answer key, “Upon” is the most appropriate formal choice. 
 Option D: “Although” introduces contrast, but the sentence does not show contrast; it shows sequence. Hence it does not fit the meaning.
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the most appropriate antonym of the given word: Conciliatory') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the most appropriate antonym of the given word: Conciliatory', '["Appeasing", "Calming", "Provocative", "Peace-making"]'::jsonb, 2, 'The correct option is (c). 
 Given word meaning: Conciliatory means intended to make peace, calm anger, or reduce conflict by being friendly and accommodating. It aims at
 reconciliation. (Hindi meaning: मेल-िमलाप कराने वाला / सुलहकारी) 
 Example: He gave a conciliatory response to end the argument. 
 Correct antonym meaning: Provocative means likely to provoke anger, argument, or strong reactions; causing irritation or conflict. (Hindi meaning:
 उकसाने वाला / भड़काऊ) 
 Example: His provocative comments increased tension in the meeting. 
 Synonyms: peace-making, appeasing, soothing, placating. 
 Antonyms: provocative, irritating, inflammatory, confrontational. 
 Meanings of all the other given options: 
 Option A: Appeasing – Making someone less angry; calming. (Hindi meaning: शांत करने वाला) 
 Option B: Calming – Causing relaxation; reducing anxiety/anger. (Hindi meaning: शांत करने वाला) 
 Option D: Peace-making – Creating peace; reconciling. (Hindi meaning: सुलह कराने वाला) 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the part of the sentence that contains an error: 
 The belief that the instructions are merely advisory (1) / instead of mandatory have caused (2) / repeated lapses in adherence (3) / across multiple
 departments. (4)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Find the part of the sentence that contains an error: 
 The belief that the instructions are merely advisory (1) / instead of mandatory have caused (2) / repeated lapses in adherence (3) / across multiple
 departments. (4)', '["(1)", "(2)", "(3)", "(4)"]'::jsonb, 1, 'The correct option is (b). 
 Identifying the error: The subject of the sentence is “The belief”, which is singular. Therefore, the verb must also be singular.
 Error in part (2): “have caused” is a plural verb phrase, but it is wrongly used with the singular subject “belief”. The correct verb form should be “has
 caused”. 
 Correct sentence: The belief that the instructions are merely advisory instead of mandatory has caused repeated lapses in adherence across multiple
 departments. 
 Grammatical rule used: Subject–verb agreement—a singular subject takes a singular verb (has, does, is), while a plural subject takes a plural verb
 (have, do, are). 
 Example: The idea has created confusion among students. 
 Information booster: When a long phrase or clause comes after a singular subject, the verb still agrees with the main subject, not with the nearby
 plural nouns inside the clause. 
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the sentence containing the homonym of the highlighted word: 
 The scholar presented a detailed review of the tripos in nineteenth-century Cambridge examinations.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the sentence containing the homonym of the highlighted word: 
 The scholar presented a detailed review of the tripos in nineteenth-century Cambridge examinations.', '["The university archived the tripos papers for future reference.", "Many students prepared intensely for the tripos to secure honours.", "The photographer adjusted the tripos to steady the camera on uneven ground.", "The lecturer explained how the tripos shaped academic rankings."]'::jsonb, 2, 'The correct option is (c). 
 Meaning of the highlighted word in the question sentence: In the given context, tripos refers to the Cambridge University examination system
 (especially in the 19th century). It is connected with academic assessments and honours. 
 What is required: A sentence that uses a homonym of “tripos”, i.e., the same-sounding/identical form used with a different meaning than the
 examination-related meaning. 
 Why option (c) is correct: In option (c), “tripos” is used in the sense of a device/stand used to support a camera (a different meaning from the
 examination sense). Therefore, it represents the homonymous usage expected by the question. 
 Why other options are incorrect: 
 Option A: Still refers to examination papers, so the meaning remains academic, not a different one.
 Option B: Again uses “tripos” in the examination sense (students preparing for an exam). 
 Option D: Continues the same academic/examination meaning. 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Spot the correct spelling of a sense related to body-movement awareness.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Spot the correct spelling of a sense related to body-movement awareness.', '["Proprioseption", "Propriosepsion", "Proprioception", "Propriocepction"]'::jsonb, 2, 'The correct option is (c). 
 Correct spelling: Proprioception. 
 Meaning: Proprioception is the body’s internal sense that helps a person understand the position and movement of body parts (like arms, legs, and
 joints) without looking at them. It supports balance, coordination, posture, and controlled movement. (Hindi meaning: अंग-थित बोध / शरीर की थित
 का बोध) 
 Example: Proprioception helps a person touch their nose with eyes closed. 
 Why option (c) is correct: The correct scientific term is spelled as proprioception (proprio- + -ception). The other options contain incorrect letter
 combinations and do not match the standard spelling used in biology and physiology. 
 Meanings of all the given options: 
 Option A: Proprioseption – Incorrect spelling of proprioception. (Hindi meaning: गलत वतनी) 
 Option B: Propriosepsion – Incorrect spelling of proprioception. (Hindi meaning: गलत वतनी) 
 Option C: Proprioception – The correct term for body-movement awareness. (Hindi meaning: अंग-थित बोध)
 Option D: Propriocepction – Incorrect spelling of proprioception. (Hindi meaning: गलत वतनी) 
 Part of speech: Noun (It names a sensory ability/phenomenon). 
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Choose the correct one-word substitute for: “A remark that seems absurd or self-opposing but can contain truth.”') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Choose the correct one-word substitute for: “A remark that seems absurd or self-opposing but can contain truth.”', '["Proverb", "Doctrine", "Paradox", "Satire"]'::jsonb, 2, 'The correct option is (c). 
 Correct one-word substitute: Paradox. 
 Meaning: A paradox is a statement that appears self-contradictory or absurd at first, but it may still contain a deeper truth when examined carefully.
 Such statements often challenge common sense and make the reader think logically. (Hindi meaning: िवरोधाभास)
 Example: “Less is more” is a famous paradox that can be true in design and writing. 
 Why other options are incorrect: 
 Option A: Proverb – A short well-known saying that expresses a general truth or advice. (Hindi meaning: कहावत)
 Option B: Doctrine – A set of beliefs or principles taught by a religion or group. (Hindi meaning: िसांत/मत)
 Option D: Satire – The use of humour/irony to criticize or expose foolishness. (Hindi meaning: व्यंग्य)
 So the correct answer is (c)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the correct option: 
 Hardly had the rover activated ___ it began sending diagnostic signals.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Select the correct option: 
 Hardly had the rover activated ___ it began sending diagnostic signals.', '["than", "when", "before", "until"]'::jsonb, 1, 'The correct option is (b). 
 Grammar concept: The correlative structure Hardly/Scarcely/Barely had + subject + V3 ... when + subject + V2 is used to show that the second
 action happened immediately after the first action. 
 Correct sentence: Hardly had the rover activated when it began sending diagnostic signals. 
 Explanation (Hindi): “Hardly had” के साथ तुरंत बाद होने वाली दूसरी घटना के िलए सामान्यतः when आता है, िजससे “जैसे ही…तुरंत” वाला अथ बनता है।
 Example: Hardly had I reached home when it started raining. 
 Why other options are incorrect: 
 Option A: “than” is used with “no sooner” (No sooner had ... than ...), not with “hardly had”. 
 Option C: “before” does not fit this standard correlative structure and disturbs the immediate sequence meaning.
 Option D: “until” indicates continuation up to a point, not immediate succession after an action.
 So the correct answer is (b)', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following are identical? 
 1. Sunita Jain, H.No. 45, Green Park, Jaipur, 302017 
 2. Sunita Jain, H.No. 45, Green Park, Jaipur, 302017 
 3. Sunita Jain, H.No. 54, Green Park, Jaipur, 302017 
 4. Sunita Jaim, H.No. 45, Green Park, Jaipur, 302017') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Which of the following are identical? 
 1. Sunita Jain, H.No. 45, Green Park, Jaipur, 302017 
 2. Sunita Jain, H.No. 45, Green Park, Jaipur, 302017 
 3. Sunita Jain, H.No. 54, Green Park, Jaipur, 302017 
 4. Sunita Jaim, H.No. 45, Green Park, Jaipur, 302017', '["1 and 2", "2 and 3", "1 and 4", "3 and 4"]'::jsonb, 0, 'Given: 
 1. Sunita Jain, H.No. 45, Green Park, Jaipur, 302017 
 2. Sunita Jain, H.No. 45, Green Park, Jaipur, 302017 
 3. Sunita Jain, H.No. 54, Green Park, Jaipur, 302017 
 4. Sunita Jaim, H.No. 45, Green Park, Jaipur, 302017 
 Let’s compare each address character by character: 
 1. Sunita Jain, H.No. 45, Green Park, Jaipur, 302017 
 2. Sunita Jain, H.No. 45, Green Park, Jaipur, 302017 
 Exactly the same 
 3. Sunita Jain, H.No. 54, Green Park, Jaipur, 302017 
 House number is different (45 ≠ 54) 
 4. Sunita Jaim, H.No. 45, Green Park, Jaipur, 302017 
 Name spelling is different (Jain ≠ Jaim) 
 So, 1 and 2 address are identically same. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster that will replace the question mark. 
 BCF, GHK, LMP, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Select the letter-cluster that will replace the question mark. 
 BCF, GHK, LMP, ?', '["QSU", "QRV", "RRU", "QRU"]'::jsonb, 3, 'Given: BCF, GHK, LMP, ? 
 Logic: Letters are increasing + 5 place. 
 B + 5 = G, G + 5 = L, L + 5 = Q 
 C + 5 = H, H + 5 = M, M + 5 = R 
 F + 5 = K, K + 5 = P, P + 5 = U 
 So, the missing term is QRU. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following are identical? 
 1. Rahul Verma, Flat 21, Rose Apartments, Sector 10, Noida, 201301 
 2. Rahul Verma, Flat 21, Rose Apartments, Sector 10, Noida, 201301 
 3. Rahul Verma, Flat 12, Rose Apartments, Sector 10, Noida, 201301 
 4. Rahul Verma, Flat 21, Rose Apartment, Sector 10, Noida, 201301') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('5d82b2f0-b575-4872-a12f-ecd0ab3b98b8', 'Which of the following are identical? 
 1. Rahul Verma, Flat 21, Rose Apartments, Sector 10, Noida, 201301 
 2. Rahul Verma, Flat 21, Rose Apartments, Sector 10, Noida, 201301 
 3. Rahul Verma, Flat 12, Rose Apartments, Sector 10, Noida, 201301 
 4. Rahul Verma, Flat 21, Rose Apartment, Sector 10, Noida, 201301', '["1 and 2", "2 and 3", "1 and 4", "3 and 4"]'::jsonb, 0, 'Given: 
 1. Rahul Verma, Flat 21, Rose Apartments, Sector 10, Noida, 201301 
 2. Rahul Verma, Flat 21, Rose Apartments, Sector 10, Noida, 201301 
 3. Rahul Verma, Flat 12, Rose Apartments, Sector 10, Noida, 201301 
 4. Rahul Verma, Flat 21, Rose Apartment, Sector 10, Noida, 201301 
 Compare each address exactly (name, flat number, spelling, place, PIN): 
 1. Rahul Verma, Flat 21, Rose Apartments, Sector 10, Noida, 201301 
 2. Rahul Verma, Flat 21, Rose Apartments, Sector 10, Noida, 201301 
 Completely identical 
 3. Rahul Verma, Flat 12, Rose Apartments, Sector 10, Noida, 201301 
 Flat number is different (21 ≠ 12) 
 4. Rahul Verma, Flat 21, Rose Apartment, Sector 10, Noida, 201301 
 Spelling differs (Apartments ≠ Apartment) 
 So, 1 and 2 are identically same. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Introducing a girl, a man said, “She is the daughter of my mother’s only son.” How is the girl related to the man?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Introducing a girl, a man said, “She is the daughter of my mother’s only son.” How is the girl related to the man?', '["Sister", "Daughter", "Niece", "Cousin"]'::jsonb, 1, 'Given: 
 Introducing a girl, a man said, “She is the daughter of my mother’s only son.” 
 From the given information blood relation diagram will be. 
 So, the girl is the daughter of man. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In the following question, select the related word from the given alternatives: 
 BOOK : CPPL :: LAMP : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'In the following question, select the related word from the given alternatives: 
 BOOK : CPPL :: LAMP : ?', '["MBQO", "MBOQ", "MBQN", "MBNQ"]'::jsonb, 3, 'Given: BOOK : CPPL :: LAMP : ? 
 Logic: Letters are increasing + 1 place. 
 For, BOOK : CPPL 
 B + 1 = C, O + 1 = P, O + 1 = P, K + 1 = L 
 Similarly, 
 LAMP : ? 
 L + 1 = M, A + 1 = B, M + 1 = N, P + 1 = Q 
 So, LAMP : MBNQ 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'What comes next? 
 5, 10, 20, 40, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'What comes next? 
 5, 10, 20, 40, ?', '["60", "70", "80", "90"]'::jsonb, 2, 'Given: 5, 10, 20, 40, ? 
 Logic: Numbers are multiply by 2. 
 5 × 2 = 10 
 10 × 2 = 20 
 20 × 2 = 40 
 40 × 2 = 80 
 So, the missing term is 80. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In the following question, select the related word from the given alternatives: 
 Copper : Wire :: Iron : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'In the following question, select the related word from the given alternatives: 
 Copper : Wire :: Iron : ?', '["Rod", "Sheet", "Nail", "Tool"]'::jsonb, 2, 'Given: Copper : Wire :: Iron : ? 
 Copper is commonly used to make wire. 
 Similarly, 
 Iron : ? 
 Iron is commonly used to make nails. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Complete the series: 
 3, 9, 27, 81, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Complete the series: 
 3, 9, 27, 81, ?', '["162", "243", "324", "405"]'::jsonb, 1, 'Given: 3, 9, 27, 81, ? 
 Logic: Numbers are multiply by 3. 
 3 × 3 = 9 
 9 × 3 = 27 
 27 × 3 = 81 
 81 × 3 = 243 
 So, the missing term is 243. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster that will replace the question mark. 
 ACE, BDF, CEG, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Select the letter-cluster that will replace the question mark. 
 ACE, BDF, CEG, ?', '["BFH", "DFI", "DEH", "EGI"]'::jsonb, 2, 'Given: ACE, BDF, CEG, ? 
 Logic: Letters are increasing + 1 place. 
 A + 1 = B, B + 1 = C, C + 1 = D 
 C + 1 = D, D + 1 = E, E + 1 = F 
 E + 1 = F, F + 1 = G, G + 1 = H 
 So, the missing term is DFH. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which group does not match the pattern?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which group does not match the pattern?', '["6, 18, 54", "4, 12, 36", "5, 15, 40", "7, 21, 63"]'::jsonb, 2, 'Logic: 1st number × 3 = 2nd, 2nd × 3 = 3rd number 
 Now, we check each options. 
 Option (a): 6, 15, 54 (Follow) 
 6 × 3 = 18, 18 × 3 = 54 
 Option (b): 4, 12, 36 (Follow) 
 4 × 3 = 12, 12 × 3 = 36 
 Option (c): 5, 15, 40 (Not Follow) 
 5 × 3 = 15, 15 × 3 = 40 
 Option (d): 7, 21, 63 (Follow) 
 7 × 3 = 21, 21 × 3 = 63 
 So, 5, 15, 40 is does not match the pattern. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster that will replace the question mark. 
 RST, UVW, XYZ, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Select the letter-cluster that will replace the question mark. 
 RST, UVW, XYZ, ?', '["ABC", "BCD", "YZA", "DEF"]'::jsonb, 0, 'Given: RST, UVW, XYZ, ? 
 Logic: Letters are increasing + 3 place. 
 R + 3 = U, U + 3 = X, X + 3 = A 
 S + 3 = V, V + 3 = Y, Y + 3 = B 
 T + 3 =W, W + 3 = Z, Z + 3 = C 
 So, the missing term is ABC. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A introduces B as the daughter of the only sister of his father. How is B related to A?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A introduces B as the daughter of the only sister of his father. How is B related to A?', '["Sister", "Cousin", "Niece", "Aunt"]'::jsonb, 1, 'Given: 
 A introduces B as the daughter of the only sister of his father. 
 From the given information blood relation diagram will be. 
 So, B is the cousin of A. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Identify the group that does NOT follow the same pattern.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Identify the group that does NOT follow the same pattern.', '["A3 : C9", "B4 : D16", "C5 : E25", "D6 : F30"]'::jsonb, 3, 'Logic: Letters move + 2 and numbers are squared. 
 Now, we check each options. 
 Option (a): A3 : C9 (Follow) 
 A + 2 = C 
 32 = 9 
 Option (b): B4 : D16 (Follow) 
 B + 2 = D 
 42= 16 
 Option (c): C5 : E25 (Follow) 
 C + 2 = E 
 52= 25 
 Option (d): D6 : F30 (Not Follow) 
 D + 2 = F 
 62= 30 
 So, D6 : F30 does not follow the pattern. 
 Thus, correct option is (d).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In the following question, select the related word from the given alternatives: 
 Justice : Law :: Medicine : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'In the following question, select the related word from the given alternatives: 
 Justice : Law :: Medicine : ?', '["Doctor", "Hospital", "Treatment", "Health"]'::jsonb, 2, 'Given: Justice : Law :: Medicine : ? 
 Justice is achieved or administered through law. 
 Similarly, 
 Medicine : ? 
 Medicine is administered through treatment. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In the following question, select the related word from the given alternatives: 
 LIGHT : TGHIL :: SOUND : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'In the following question, select the related word from the given alternatives: 
 LIGHT : TGHIL :: SOUND : ?', '["DUSNO", "OUNDS", "DUNOS", "SUDNO"]'::jsonb, 2, 'Given: LIGHT : TGHIL :: SOUND : ? 
 Logic: The letters are changed their places as show in the diagram. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If (A = 1, B = 2, … Z = 26) DOG : 4×15×7 :: CAT : ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'If (A = 1, B = 2, … Z = 26) DOG : 4×15×7 :: CAT : ?', '["3\u00d71\u00d720", "3\u00d71\u00d719", "4\u00d71\u00d720", "3\u00d72\u00d720"]'::jsonb, 0, 'Given: DOG : 4×15×7 :: CAT : ? 
 Logic: Place value of letters are given. 
 For, DOG : 4×15×7 
 D = 4, O = 15, G = 7 
 Similarly, 
 CAT : ? 
 C = 3, A = 1, T = 20 
 So, CAT : 3×1×20 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster that will replace the question mark. 
 BDF, CEH, DFI, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Select the letter-cluster that will replace the question mark. 
 BDF, CEH, DFI, ?', '["EGI", "EHK", "EJL", "FGK"]'::jsonb, 0, 'Given: BDF, CEH, DFI, ? 
 Logic: Letters are increasing + 1 place. 
 B + 1 = C, C + 1 = D, D + 1 = E 
 D + 1 = E, E + 1 = F, F + 1 = G 
 F + 1 = G, G + 1 = H, H + 1 = I 
 So, the missing term is EGI. 
 Thus, correct option is (a).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A + B means A is the father of B, 
 A - B means A is the sister of B, 
 A × B means A is the husband of B. 
 What does P × Q - R mean?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'A + B means A is the father of B, 
 A - B means A is the sister of B, 
 A × B means A is the husband of B. 
 What does P × Q - R mean?', '["P is father of R", "Q is sister of R", "P is husband of Q and Q is sister of R", "P is brother of R"]'::jsonb, 2, 'Given: 
 A + B means A is the father of B, 
 What does P × Q - R mean? 
 Symbols + - × 
 RelationFatherSisterHusband 
 From the given information blood relation diagram will be. 
 So, P is husband of Q and Q is sister of R. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Select the letter-cluster that will replace the question mark. 
 JKL, MNO, PQR, ?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Select the letter-cluster that will replace the question mark. 
 JKL, MNO, PQR, ?', '["QRS", "STU", "UVW", "TUV"]'::jsonb, 1, 'Given: JKL, MNO, PQR, ? 
 Logic: Letters are increasing + 3 place. 
 J + 3 = M, M + 3 = P, P + 3 = S 
 K + 3 = N, N + 3 = Q, Q + 3 = T 
 L + 3 = O, O + 3 = R, R + 3 = U 
 So, the missing term is STU. 
 Thus, correct option is (b).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the letters of the word GARDEN are arranged alphabetically, how many letters will be between A and N?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'If the letters of the word GARDEN are arranged alphabetically, how many letters will be between A and N?', '["One", "Two", "Three", "Four"]'::jsonb, 2, 'Given: GARDEN 
 Given Letters GARDEN 
 Alphabetical OrderADEGNR 
 New word: A, D, E, G, N, R 
 Letters between A and N: 
 D, E, G → three letters 
 So, three letters will be between A and N. 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If ‘+’ means ‘−’, ‘−’ means ‘×’, ‘×’ means ‘÷’, ‘÷’ means ‘+’ Find the value of: 12 + 6 − 3 × 4 ÷ 2?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If ‘+’ means ‘−’, ‘−’ means ‘×’, ‘×’ means ‘÷’, ‘÷’ means ‘+’ Find the value of: 12 + 6 − 3 × 4 ÷ 2?', '["7", "8.5", "9.5", "10"]'::jsonb, 2, 'Given: 12 + 6 − 3 × 4 ÷ 2? 
 Given Sign+- ×÷ 
 New Sign -×÷+ 
 Using BODMAS rule. 
 Operation preference wise Symbol 
 Brackets [],,() 
 Orders, of (power),√(root),of 
 Division ÷ 
 Multiplication × 
 Addition + 
 Subtraction − 
 New equation: 12 - 6 × 3 ÷ 4 + 2 = ? 
 12 - 6 × 0.75 + 2 = ? 
 12 - 4.5 + 2 = ? 
 14 - 4.5 = ? 
 ? = 9.5 
 Thus, correct option is (c).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'One ampere of electric current is correctly defined as:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'One ampere of electric current is correctly defined as:', '["Flow of 1 coulomb charge in 1 minute", "Flow of 1 coulomb charge in 1 second", "Flow of 1 joule energy in 1 second", "Flow of 1 volt potential per second"]'::jsonb, 1, 'Correct Answer: B 
 Explanation: 
 Electric current is defined as the rate of flow of electric charge through a cross-section of a conductor. Mathematically, it is expressed asI =
 Q 
 , where I is the current, Q is the charge, and t is the time. 
 t 
 One ampere is the current that flows when one coulomb of charge passes through a point in a circuit in one second.
 Information Booster: 
 Unit Origin: The unit is named after the French scientist André-Marie Ampère, one of the main founders of the science of classical
 electromagnetism. 
 Electron Count: One coulomb of charge is equivalent to the charge contained in nearly 
 6.25×1018 
 electrons. Therefore, if one ampere of
 current is flowing, approximately 
 6.25×1018 
 electrons are passing through that point every second. 
 Ammeter: Current is measured using a device called an ammeter, which is always connected in series in a circuit to measure the total flow of
 charge.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements about Olympic track events: 
 1. The 100 m and 200 m races are conducted for both men and women. 
 2. The 3000 m steeplechase is held only for men in the Olympics. 
 Which of the above statements is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Consider the following statements about Olympic track events: 
 1. The 100 m and 200 m races are conducted for both men and women. 
 2. The 3000 m steeplechase is held only for men in the Olympics. 
 Which of the above statements is/are correct?', '["Only 1 is correct", "Only 2 is correct", "Both 1 and 2 are correct", "Neither 1 nor 2 are correct"]'::jsonb, 0, 'The correct answer is (A) Only 1 is correct 
 Explanation: 
 • Statement 1: Correct. Short-distance sprint events like the 100 m and 200 m have been part of the Olympic program for both men and women for
 decades (Women''s 100 m started in 1928, 200 m in 1948). 
 • Statement 2: Incorrect. While the 3000 m steeplechase was a male-only event for a long time (since 1920), the Women''s 3000 m steeplechase was
 officially introduced to the Olympic Games at the 2008 Beijing Olympics. 
 Information Booster: 
 • Steeplechase Components: The event involves 28 hurdles and 7 water jumps over a 3000 m distance. 
 • Legendary Athletes: Usain Bolt holds the world record for both the 100 m (9.58s) and 200 m (19.19s).
 Additional Knowledge: 
 • Most track and field events are now gender-equal in the Olympics, although some technical differences remain in events like the Decathlon (men)
 vs Heptathlon (women).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following statements is/are correct? 1. The Vice-President of India is the ex-officio Chairman of Rajya Sabha. 2. He can vote in Rajya
 Sabha only in case of a tie.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following statements is/are correct? 1. The Vice-President of India is the ex-officio Chairman of Rajya Sabha. 2. He can vote in Rajya
 Sabha only in case of a tie.', '["1 only", "2 only", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 
 Explanation: 
 • Statement 1: Under Article 64 and Article 89 of the Indian Constitution, the Vice-President of India is the ex-officio Chairman of the Council of
 States (Rajya Sabha). This means the person holding the office of VP automatically becomes the Chairman.
 • Statement 2: Like the Speaker of the Lok Sabha, the Chairman of the Rajya Sabha is not a member of the House. However, he has the power to
 cast a ''casting vote'' in the case of an equality of votes (a tie) to resolve the deadlock. 
 Information Booster: 
 • Acting President: When the Vice-President acts as the President or discharges the functions of the President, he does not perform the duties of
 the office of the Chairman of Rajya Sabha. 
 • Removal: The VP can be removed by a resolution of the Rajya Sabha passed by an effective majority and agreed to by the Lok Sabha (simple
 majority). 
 Additional Knowledge: 
 • During the period the VP acts as President, he receives the salary of the President, not the salary of the Chairman of Rajya Sabha.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'With reference to a Money Bill in the Indian Parliament, consider the following statements: 
 1. The Speaker of the Lok Sabha certifies whether a bill is a Money Bill. 
 2. A Money Bill must be passed by both Houses of Parliament to become law. 
 3. The Rajya Sabha must return a Money Bill within 14 days. 
 Which of the statements given above is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'With reference to a Money Bill in the Indian Parliament, consider the following statements: 
 1. The Speaker of the Lok Sabha certifies whether a bill is a Money Bill. 
 2. A Money Bill must be passed by both Houses of Parliament to become law. 
 3. The Rajya Sabha must return a Money Bill within 14 days. 
 Which of the statements given above is/are correct?', '["1 and 2 only", "1 and 3 only", "2 and 3 only", "1, 2 and 3"]'::jsonb, 1, 'Correct Answer: (b) 1 and 3 only 
 Explanation: 
 Statement 1 is correct: The Speaker of the Lok Sabha has the authority to certify whether a bill is a Money Bill under Article 110 of the
 Constitution. This certification is final. 
 Statement 2 is incorrect: A Money Bill does not need to be passed by both Houses of Parliament. It can become law even if the Rajya
 Sabha does not pass it. 
 Statement 3 is correct: The Rajya Sabha must return a Money Bill within 14 days, with or without recommendations.
 Information Booster: 
 A Money Bill can be introduced only in the Lok Sabha and only with the prior recommendation of the President.
 The Rajya Sabha cannot amend or reject a Money Bill; it can only make recommendations. 
 If the Rajya Sabha does not return the Money Bill within 14 days, it is deemed to have been passed by both Houses.
 These provisions highlight the financial supremacy of the Lok Sabha, which represents the directly elected House.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements: 1. India has a written Constitution. 2. India follows a parliamentary system. Which of the statements is/are
 correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Consider the following statements: 1. India has a written Constitution. 2. India follows a parliamentary system. Which of the statements is/are
 correct?', '["Only 1", "Only 2", "Both 1 and 2", "Neither 1 nor 2"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 
 Explanation: 
 • Written Constitution: India possesses the lengthiest written constitution in the world. Unlike the British Constitution, which is unwritten and
 based on conventions, the Indian Constitution is a formal, codified document that defines the political principles, procedures, powers, and duties of
 government institutions. 
 • Parliamentary System: India adopted the British (Westminster) model of parliamentary government. In this system, the executive (the Council of
 Ministers) is part of the legislature and is collectively responsible to the Lok Sabha (Lower House).
 • The President is the nominal head (de jure), while the Prime Minister is the real head (de facto) of the government.
 Information Booster: 
 • Source of Parliamentary System: Articles 74 and 75 deal with the parliamentary system at the Center, and Articles 163 and 164 deal with the
 states. 
 • Lengthiest Document: Originally, the Constitution contained 395 Articles, 22 Parts, and 8 Schedules. Currently, it has about 470 Articles, 25 Parts,
 and 12 Schedules. 
 Additional Knowledge: 
 • Statement 1: Having a written constitution is a typical feature of a Federal system, as it clarifies the division of powers between the Center and
 States. 
 • Statement 2: The parliamentary system is also known as ''Responsible Government'' or ''Cabinet Government'' because the cabinet is the core of the
 executive authority.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which gland in the human body secretes insulin?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which gland in the human body secretes insulin?', '["Thyroid", "Pancreas", "Pituitary", "Adrenal"]'::jsonb, 1, 'The correct answer is (B) Pancreas 
 Explanation: 
 • The pancreas is a composite gland that acts as both an exocrine and endocrine gland. The endocrine part consists of ''Islets of Langerhans''.
 • There are two main types of cells in the Islet of Langerhans: Alpha cells (secrete Glucagon) and Beta cells (secrete Insulin).
 • Insulin: It is a peptide hormone that plays a major role in regulating glucose homeostasis. It lowers blood sugar levels by enhancing cellular
 glucose uptake and utilization. 
 Information Booster: 
 • Diabetes Mellitus: Prolonged hyperglycemia (high blood sugar) leads to a complex disorder called diabetes mellitus, which is associated with loss
 of glucose through urine and formation of harmful compounds known as ketone bodies. 
 • Glucagon: Acts opposite to insulin; it increases blood glucose levels (hyperglycemic hormone). 
 Additional Knowledge: 
 • Thyroid (Option A): Secretes Thyroxine (T4) and Triiodothyronine (T3), which regulate the Basal Metabolic Rate (BMR).
 • Pituitary (Option C): Known as the ''Master Gland'', it secretes Growth Hormone (GH), Prolactin, TSH, and others that control other endocrine
 glands. 
 • Adrenal (Option D): Secretes Adrenaline (epinephrine) and Noradrenaline, known as the ''fight or flight'' hormones.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The naval exercise ‘Varuna’ is conducted between India and which country?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The naval exercise ‘Varuna’ is conducted between India and which country?', '["Australia", "Japan", "France", "Indonesia"]'::jsonb, 2, 'The correct answer is (C) France 
 Explanation: 
 • ''Varuna'' is a bilateral naval exercise between the Indian Navy and the French Navy. It was initiated in 1993 and was named ''Varuna'' in 2001.
 • The exercise highlights the strategic partnership between India and France and involves advanced air-defense exercises, tactical maneuvers, and
 surface firing. 
 • It is vital for enhancing interoperability and ensuring security in the Indian Ocean region. 
 Information Booster: 
 • Other India-France Exercises: 
 - Shakti: Army Exercise. 
 - Garuda: Air Force Exercise. 
 - Desert Knight: Air Exercise (involving Rafale jets). 
 Additional Knowledge: 
 • Australia (Option A): The bilateral naval exercise with Australia is known as AUSINDEX. 
 • Japan (Option B): The bilateral naval exercise with Japan is known as JIMEX. Japan also participates in the Malabar exercise with India, US, and
 Australia. 
 • Indonesia (Option D): The bilateral naval exercise with Indonesia is known as Samudra Shakti.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): The first nationwide census in independent India was conducted in 1951. 
 Reason (R): Census operations are held every ten years in India.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Assertion (A): The first nationwide census in independent India was conducted in 1951. 
 Reason (R): Census operations are held every ten years in India.', '["Both A and R are true, and R explains A", "Both A and R are true, but R does not explain A", "A is true, but R is false", "A is false, but R is true"]'::jsonb, 1, 'The correct answer is (B) Both A and R are true, but R does not explain A 
 Explanation: 
 • Assertion (A): Is correct. After independence, the first census of India was indeed conducted in 1951. It was the 9th census in the series if counting
 from 1872. 
 • Reason (R): Is correct. India has a long tradition of conducting decennial (every ten years) census operations, starting from the first synchronous
 census in 1881. 
 • Relationship: While both statements are factually true, the frequency of the census (every 10 years) is not the *reason* why the 1951 census was
 the first one for *independent* India. The reason for the 1951 census being the first in independent India is simply because India gained
 independence in 1947, making 1951 the first decennial milestone year thereafter. 
 Information Booster: 
 • Census Authority: The census is conducted by the Office of the Registrar General and Census Commissioner, India, under the Ministry of Home
 Affairs. 
 • Census Act: It is conducted under the provisions of the Census Act, 1948. 
 Additional Knowledge: 
 • First Non-Synchronous Census: 1872 (under Lord Mayo). 
 • First Synchronous Census: 1881 (under Lord Ripon). 
 • 2021 Census: Due to the COVID-19 pandemic, the 2021 census was postponed, making it the first time in Indian history that a decennial census
 was delayed.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Under the Right to Information Act, information must generally be provided within:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Under the Right to Information Act, information must generally be provided within:', '["15 days", "30 days", "45 days", "60 days"]'::jsonb, 1, 'The correct answer is (B) 30 days 
 Explanation: 
 • According to the RTI Act 2005, the Public Information Officer (PIO) is required to provide the requested information within 30 days from the date of
 receipt of the application. 
 • If the information is sought via an Assistant PIO, the time limit is 35 days. 
 • If the PIO fails to give the information within this period, it is treated as a ''deemed refusal''. 
 Information Booster: 
 • Life and Liberty: If the information sought concerns the life or liberty of a person, it must be provided within 48 hours.
 • Exemptions: Section 8 of the RTI Act lists categories of information that are exempt from disclosure (e.g., matters affecting national security, trade
 secrets). 
 Additional Knowledge: 
 • First Appeal: If information is not provided within 30 days, the applicant can file a first appeal with a senior officer within 30 days of the deadline
 expiry. 
 • Second Appeal: A second appeal can be filed with the Central or State Information Commission within 90 days if the first appeal is unsatisfactory.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which traditional percussion instrument is commonly used in folk performances of Rajasthan and resembles a pair of small drums?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which traditional percussion instrument is commonly used in folk performances of Rajasthan and resembles a pair of small drums?', '["Algoza", "Khartal", "Nagara", "Dholak"]'::jsonb, 3, 'The correct answer is (D) Dholak 
 Explanation: 
 • The Dholak is a two-headed hand-drum, extremely popular in the folk music of Rajasthan, Uttar Pradesh, and Punjab. It is hollowed out of a single
 block of wood (often Sheesham or Mango wood). 
 • In Rajasthan, it is a staple in the music of the Manganiyar and Langa communities, providing the rhythmic base for folk songs and dances like
 Ghoomar. 
 • While the Dholak is a single unit, its two sides produce dCifofepryernigt hpti t©ch 2e0s 2(t6r eAbdled aa2n4d7 bass), resembling a pair of drums in its sound range.
 Information Booster: 
 • Construction: The smaller head is made of goatskin for high-pitched sounds, while the larger head is for low-pitched sounds, often weighted with
 a paste of clay and sand (dholak masala). 
 • Rajasthan Folk Music: Other famous instruments include the Kamayacha (string) and Morchang (jew''s harp).
 Additional Knowledge: 
 • Algoza (Option A): A double flute used in Rajasthan and Punjab. It is a wind instrument, not a percussion instrument.
 • Khartal (Option B): An idiophone consisting of wooden blocks or clappers. It is used by the Manganiyars but is not a drum.
 • Nagara (Option C): A large pair of kettle drums usually played with sticks in temples or during battle announcements. While it is a "pair," the
 question''s context of common portable folk performances often points toward the Dholak or specific regional variations.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which Fundamental Right ensures equality before law?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which Fundamental Right ensures equality before law?', '["Right to Freedom", "Right to Equality", "Right to Religion", "Cultural Rights"]'::jsonb, 1, 'The correct answer is (B) Right to Equality 
 Explanation: 
 • The Right to Equality is one of the six fundamental rights provided by the Indian Constitution (Articles 14–18).
 • Article 14: Specifically provides for ''Equality before Law'' and ''Equal Protection of Laws'' within the territory of India. It means that no person is
 above the law and every person, regardless of rank or condition, is subject to the jurisdiction of ordinary courts.
 • This right applies to both citizens and foreigners (except enemy aliens). 
 Information Booster: 
 • Article 15: Prohibition of discrimination on grounds of religion, race, caste, sex, or place of birth.
 • Article 16: Equality of opportunity in matters of public employment. 
 • Article 17: Abolition of Untouchability. 
 • Article 18: Abolition of Titles. 
 Additional Knowledge: 
 • Right to Freedom (Option A): Encompassed in Articles 19–22, covering freedom of speech, assembly, movement, etc.
 • Right to Religion (Option C): Encompassed in Articles 25–28, allowing freedom of conscience and free profession of religion.
 • Cultural and Educational Rights (Option D): Encompassed in Articles 29–30, protecting the interests of minorities.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which mission is India’s first solar mission?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which mission is India’s first solar mission?', '["Chandrayaan-1", "Mangalyaan", "Aditya-L1", "Astrosat"]'::jsonb, 2, 'The correct answer is (C) Aditya-L1 
 Explanation: 
 • Aditya-L1 is the first Indian space mission to study the Sun. It was launched by ISRO using the PSLV-C57 rocket on September 2, 2023.
 • The spacecraft is placed in a halo orbit around the Lagrange point 1 (L1) of the Sun-Earth system, which is about 1.5 million km from the Earth.
 • The primary objective is to observe the solar corona, photosphere, chromosphere, and solar wind to understand solar activities and their effect on
 space weather. 
 Information Booster: 
 • Lagrange Point 1: A point in space where the gravitational forces of two large bodies (Sun and Earth) balance the centripetal force felt by a smaller
 object, allowing it to stay in a fixed position relative to them. 
 • Payloads: It carries seven payloads, including the Visible Emission Line Coronagraph (VELC) and Solar Ultraviolet Imaging Telescope (SUIT).
 Additional Knowledge: 
 • Chandrayaan-1 (Option A): India''s first mission to the Moon, launched in 2008, which confirmed the presence of water molecules on the lunar
 surface. 
 • Mangalyaan (Option B): Also known as Mars Orbiter Mission (MOM), India''s first interplanetary mission, launched in 2013.
 • Astrosat (Option D): India’s first dedicated multi-wavelength space observatory, launched in 2015 to study celestial sources.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Statement 1: Polar satellites move in low Earth orbit. Statement 2: They are useful for earth observation.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Statement 1: Polar satellites move in low Earth orbit. Statement 2: They are useful for earth observation.', '["Only Statement 1 is correct", "Only Statement 2 is correct", "Both 1 and 2 are correct", "Neither 1 nor 2 is correct"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 are correct 
 Explanation: 
 • Statement 1: Polar satellites orbit the Earth from pole to pole. They are typically placed in Low Earth Orbit (LEO) at altitudes ranging from 500 km
 to 800 km. 
 • Statement 2: Because of their low altitude and near-polar orbit, they can capture high-resolution images of the entire Earth''s surface as the planet
 rotates beneath them. This makes them ideal for mapping, environmental monitoring, and reconnaissance.
 Information Booster: 
 • Sun-Synchronous Orbit: Most polar satellites are in sun-synchronous orbits, meaning they pass over a given spot on Earth at the same local solar
 time each day. 
 • PSLV: The Polar Satellite Launch Vehicle (PSLV) is ISRO''s primary rocket used to launch these satellites.
 Additional Knowledge: 
 • Geostationary Satellites: These orbit at a much higher altitude (~35,786 km) and appear stationary over a point on the equator. They are used
 mainly for communication and weather broadcasting.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following best distinguishes a delta from an estuary?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following best distinguishes a delta from an estuary?', '["Delta forms by river deposition; estuary by tidal action", "Delta has deep channels only", "Estuary always has freshwater only", "Delta forms only in deserts"]'::jsonb, 0, 'The correct answer is (A) Delta forms by river deposition; estuary by tidal action 
 Explanation: 
 • Delta: Formed when a river reaches the sea and deposits its sediment load because the speed of the water decreases. They typically form on
 ''passive'' coasts where the sea is shallow and tidal action is weak (e.g., Ganga-Brahmaputra Delta). 
 • Estuary: Formed where a river meets the sea and the sediment is washed away by strong tides and currents. It is a partially enclosed coastal body
 of brackish water where freshwater from rivers mixes with saltwater from the ocean (e.g., Narmada and Tapi estuaries).
 Information Booster: 
 • East Flowing Rivers (India): Mostly form deltas (Godaveri, Krishna, Kaveri) because they travel long distances over flat plains and carry more silt.
 • West Flowing Rivers (India): Mostly form estuaries (Narmada, Tapi) because they flow through rift valleys and have shorter courses with less silt.
 Additional Knowledge: 
 • Option C: Incorrect because estuaries are known for ''brackish'' water (mix of fresh and salt). 
 • Option D: Incorrect as deltas form at the mouths of rivers entering large water bodies, not specifically in deserts.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements about Amrita Pritam: 
 1. She was a noted Punjabi poet. 
 2. She wrote the novel “Pinjar”. 
 3. She received the Jnanpith Award. 
 Which of the above statements is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Consider the following statements about Amrita Pritam: 
 1. She was a noted Punjabi poet. 
 2. She wrote the novel “Pinjar”. 
 3. She received the Jnanpith Award. 
 Which of the above statements is/are correct?', '["1 only", "1 and 2 only", "1 and 3 only", "1, 2 and 3"]'::jsonb, 3, 'The correct answer is (D) 1, 2 and 3 
 Explanation: 
 • Statement 1: Amrita Pritam (1919–2005) was a legendary Indian novelist, essayist, and poet who wrote in Punjabi and Hindi. She is considered the
 first prominent female Punjabi poet and novelist. 
 • Statement 2: She wrote the famous novel ''Pinjar'' (The Skeleton) in 1950, which deals with the trauma of women during the Partition of India. It was
 later adapted into an award-winning film. 
 • Statement 3: She was the first woman to win the Sahitya Akademi Award (1956) and later received India''s highest literary honor, the Jnanpith
 Award, in 1981 for her work ''Kagaz Te Kanvas''. 
 Information Booster: 
 • Famous Poem: She is most remembered for her poignant poem *Ajj aakhaan Waris Shah nu* (Today I say to Waris Shah), an elegy to the 18th-
 century Punjabi poet, expressing horror at the Partition massacres. 
 • Honors: She was awarded the Padma Shri in 1969 and the Padma Vibhushan in 2004. 
 Additional Knowledge: 
 • Her autobiography is titled *Rasidi Ticket* (Revenue Stamp).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following pairs of folk dances and the states with which they are associated: 
 1. Yakshagana — Karnataka 
 2. Chhau — Odisha 
 3. Rouf — Himachal Pradesh 
 4. Lai Haraoba — Manipur 
 Which of the pairs given above are correctly matched?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Consider the following pairs of folk dances and the states with which they are associated: 
 1. Yakshagana — Karnataka 
 2. Chhau — Odisha 
 3. Rouf — Himachal Pradesh 
 4. Lai Haraoba — Manipur 
 Which of the pairs given above are correctly matched?', '["1, 2 and 4 only", "1 and 3 only", "2, 3 and 4 only", "1, 2, 3 and 4"]'::jsonb, 0, 'Correct Answer: (a) 1, 2 and 4 only 
 Explanation: 
 The correctly matched pairs are Yakshagana (Karnataka), Chhau (Odisha), and Lai Haraoba (Manipur). 
 Yakshagana is a traditional theater form that combines dance, music, dialogue, and costumes, primarily prevalent in coastal Karnataka.
 Chhau is a semi-classical Indian dance with martial and folk traditions found in Odisha, West Bengal, and Jharkhand; the Odisha variant is
 known as Mayurbhanj Chhau. 
 Lai Haraoba is a ritualistic festival celebrated by the Meitei community in Manipur to please the traditional deities.
 Rouf is incorrectly matched; it is a famous folk dance of Jammu and Kashmir, not Himachal Pradesh.
 Information Booster: 
 Chhau Recognition: Chhau dance was inscribed in the UNESCO Representative List of the Intangible Cultural Heritage of Humanity
 in 2010. 
 Geographical Variations of Chhau: There are three distinct styles named after the locations where they are performed: Seraikella
 (Jharkhand), Purulia (West Bengal), and Mayurbhanj (Odisha). The Mayurbhanj variant is unique as it does not use masks.
 Lai Haraoba Meaning: The term literally translates to "festivity of the gods" and serves as a foundation for all Manipur classical dances.
 Additional Knowledge: 
 Rouf (Jammu and Kashmir): This dance is performed by women, especially during the festivals of Eid and Ramzan. It involves two rows of
 women facing each other, moving in sync while holding each other''s waists. 
 Himachal Pradesh Folk Dances: Popular folk dances of Himachal Pradesh include Nati, Dangi, and Chharhi. The Nati dance is one of the
 most famous and holds a Guinness World Record for the largest folk dance. 
 Cultural Diversity: Folk dances are distinct from Classical dances as they are more spontaneous, community-based, and usually performed
 to celebrate seasons, births, weddings, or local festivals without the rigid rules of Shastriya (Classical) forms.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The 2023 Asian Games were officially hosted in which city?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'The 2023 Asian Games were officially hosted in which city?', '["Beijing", "Hangzhou", "Shanghai", "Guangzhou"]'::jsonb, 1, 'The correct answer is (B) Hangzhou 
 Explanation: 
 • The 19th edition of the Asian Games (postponed from 2022 to 2023 due to COVID-19) was hosted in Hangzhou, Zhejiang Province, China.
 • It was held from September 23 to October 8, 2023. 
 • Hangzhou became the third Chinese city to host the Asian Games, after Beijing (1990) and Guangzhou (2010).
 Information Booster: 
 • India’s Performance: India finished 4th in the medal tally with a record-breaking 107 medals (28 Gold, 38 Silver, and 41 Bronze).
 • Mascots: The mascots were three robots known as the ''Memories of Jiangnan''—Congcong, Lianlian, and Chenchen.
 • Slogan: Heart to Heart, @Future. 
 Additional Knowledge: 
 • The next edition (2026) is scheduled to be held in Aichi-Nagoya, Japan.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In which year was the Sports Authority of India (SAI) established?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In which year was the Sports Authority of India (SAI) established?', '["1982", "1984", "1986", "1988"]'::jsonb, 1, 'The correct answer is (B) 1984 
 Explanation: 
 • The Sports Authority of India (SAI) was established on 25th January 1984 by the Ministry of Youth Affairs and Sports, Government of India.
 • It was created as a successor to the committees formed to organize the 1982 Asian Games held in New Delhi, specifically to manage and utilize the
 sports infrastructure created for the games. 
 • SAI is the apex national sports body of India and plays a crucial role in talent identification, training, and providing world-class infrastructure to
 athletes. 
 • It operates various schemes like the National Sports Talent Contest (NSTC), SAI Training Centres (STC), and Special Area Games (SAG).
 Information Booster: 
 • Headquarters: Jawaharlal Nehru Stadium, New Delhi. 
 • Recent Integration: In 2018, the Lakshmibai National Institute of Physical Education (LNIPE) and the Netaji Subhas National Institute of Sports
 (NSNIS) became integral parts of the SAI academic wings. 
 • TOPS Scheme: SAI manages the Target Olympic Podium Scheme (TOPS), which provides customized support to India’s top athletes for Olympic
 and Paralympic success. 
 Additional Knowledge: 
 • 1982 (Option A): This was the year India hosted the IX Asian Games, which served as the catalyst for forming a permanent sports management
 body. 
 • 1986 (Option C): During this year, the Society for National Institutes of Physical Education and Sports (SNIPES) was merged with SAI.
 • 1988 (Option D): While SAI was expanding its regional centers in the late 80s, 1988 is not its year of establishment.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A higher Human Development Index (HDI) indicates:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A higher Human Development Index (HDI) indicates:', '["Lower literacy", "Higher life expectancy and education", "High inflation", "Poor income levels"]'::jsonb, 1, 'The correct answer is (B) Higher life expectancy and education 
 Explanation: 
 • The Human Development Index (HDI) is a statistical composite index used by the United Nations Development Programme (UNDP).
 • It measures average achievement in three basic dimensions of human development: 
 1. Long and healthy life: Measured by life expectancy at birth. 
 2. Knowledge: Measured by mean years of schooling and expected years of schooling. 
 3. A decent standard of living: Measured by GNI (Gross National Income) per capita (PPP). 
 • Therefore, a higher index score indicates better performance across these metrics. 
 Information Booster: 
 • Origin: The HDI was created by Pakistani economist Mahbub ul Haq and Indian economist Amartya Sen in 1990.
 • Range: The index value ranges between 0 and 1. Values above 0.800 are considered ''Very High'' development.
 Additional Knowledge: 
 • Option A (Lower literacy): This would lead to a lower HDI score as education is a key component. 
 • Option C (High inflation): Inflation is an economic stability indicator and is not a direct component of HDI, though it can affect purchasing power
 (GNI). 
 • Option D (Poor income levels): Lower GNI per capita results in a lower HDI score.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following is a mineral-based industry?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Which of the following is a mineral-based industry?', '["Paper", "Sugar", "Iron and steel", "Cotton textiles"]'::jsonb, 2, 'The correct answer is (C) Iron and steel 
 Explanation: 
 • Mineral-based industries are those that use mineral ores as their raw materials. The iron and steel industry uses iron ore, coking coal, and limestone
 as primary raw materials. 
 • It is considered the ''backbone'' of industrial development because it provides machinery and tools for all other industries.
 Information Booster: 
 • Agro-based Industries: Industries like sugar, cotton textiles, and jute that depend on agricultural products for raw materials.
 • Forest-based Industries: Industries like paper and lac that depend on forest produce. 
 Additional Knowledge: 
 • Paper (Option A): Uses wood pulp/bamboo (Forest-based). 
 • Sugar (Option B): Uses sugarcane (Agro-based). 
 • Cotton Textiles (Option D): Uses cotton fiber (Agro-based).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Assertion (A): Digital India promotes e-governance. Reason (R): It aims to improve online infrastructure.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Assertion (A): Digital India promotes e-governance. Reason (R): It aims to improve online infrastructure.', '["Both A and R are true and R explains A", "Both A and R are true but R does not explain A", "A is true but R is false", "A is false but R is true"]'::jsonb, 0, 'The correct answer is (A) Both A and R are true and R explains A 
 Explanation: 
 • Assertion (A): The Digital India campaign was launched in 2015 with the vision to transform India into a digitally empowered society and
 knowledge economy. E-governance (making government services available electronically) is a core component of this vision.
 • Reason (R): To enable e-governance, a robust digital infrastructure (high-speed internet, digital IDs like Aadhaar, cloud storage) is mandatory.
 Therefore, improving online infrastructure is the foundational step that enables the delivery of government services online.
 • Since R provides the logical mechanism through which A is achieved, R is the correct explanation for A.
 Information Booster: 
 • Three Core Components: 
 1. Creation of digital infrastructure. 
 2. Delivering services digitally. 
 3. Digital literacy. 
 • Key Programs: BharatNet, DigiLocker, e-Hospital, and BHIM UPI. 
 Additional Knowledge: 
 • The motto of Digital India is "Power To Empower".', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following best describes the book “The Discovery of India” by Jawaharlal Nehru?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following best describes the book “The Discovery of India” by Jawaharlal Nehru?', '["Autobiography focused on prison life", "Analysis of India\u2019s history and culture", "Collection of political speeches", "Fictional account of freedom struggle"]'::jsonb, 1, 'The correct answer is (B) Analysis of India’s history and culture 
 Explanation: 
 • *The Discovery of India* was written by Jawaharlal Nehru during his imprisonment at Ahmednagar Fort (1942–1945).
 • In this book, Nehru provides a sweeping overview of Indian history, from the Indus Valley Civilization to the British Raj, and explores the cultural and
 spiritual evolution of the nation. 
 • He famously describes India as a bundle of contradictions held together by strong but invisible threads (the concept of ''Unity in Diversity'').
 Information Booster: 
 • Other Works by Nehru: *Glimpses of World History* (letters to his daughter Indira) and *An Autobiography* (also known as *Toward Freedom*).
 • TV Adaptation: The book was adapted into a famous 53-episode TV series titled *Bharat Ek Khoj* (1988), directed by Shyam Benegal.
 Additional Knowledge: 
 • Option A: While it was written in prison, it is more of a historical and philosophical analysis than a diary of prison life.
 • Option C: His most famous speech is ''Tryst with Destiny'', delivered on the eve of independence, but this book is a dedicated narrative work.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following best reflects the significance of the Wangala Festival of Meghalaya?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('c969517b-9203-4790-a06b-ce74b6885cf9', 'Which of the following best reflects the significance of the Wangala Festival of Meghalaya?', '["Celebration of the sea-faring tradition", "Post-harvest thanksgiving to the Sun God", "Rituals to welcome the spring season", "Worship of sacred rivers"]'::jsonb, 1, 'The correct answer is (B) Post-harvest thanksgiving to the Sun God 
 Explanation: 
 • The Wangala Festival is the most popular festival of the Garo tribe in Meghalaya. It is a post-harvest festival held to mark the end of the
 agricultural year. 
 • It is a thanksgiving ceremony to Misi Saljong (the Sun God and God of Fertility) for a bountiful harvest.
 • It is also known as the ''100 Drums Festival'' because 100 drums are beaten together during the grand finale.
 Information Booster: 
 • Location: Primarily celebrated in the West Garo Hills district. 
 • Dance: Men and women dress in colorful traditional attire and perform rhythmic dances to the beat of ''Kram'' (long drums).
 Additional Knowledge: 
 • Option C: Festivals like Chapchar Kut (Mizoram) or Vaisakhi (Punjab) are more closely related to the arrival of spring or harvest beginnings.
 • Meghalaya Tribes: Besides Garos, the other major tribes are Khasis (celebrate Shad Suk Mynsiem) and Jaintias (celebrate Behdienkhlam).', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Kaziranga National Park is famous for the conservation of:') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Kaziranga National Park is famous for the conservation of:', '["Asiatic Lion", "One-horned rhinoceros", "Snow leopard", "Black buck"]'::jsonb, 1, 'The correct answer is (B) One-horned rhinoceros 
 Explanation: 
 • Kaziranga National Park, located in Assam, is a UNESCO World Heritage Site. It hosts two-thirds of the world''s great one-horned rhinoceros
 population. 
 • The park is situated on the banks of the Brahmaputra river and consists of tall elephant grass, marshland, and dense tropical moist broadleaf forests.
 Information Booster: 
 • Other Fauna: It also has a high density of Tigers and is home to large breeding populations of elephants, wild water buffalo, and swamp deer
 (Barasingha). 
 • Protection Status: It was declared a Tiger Reserve in 2006. 
 Additional Knowledge: 
 • Asiatic Lion (Option A): Found exclusively in Gir National Park, Gujarat. 
 • Snow Leopard (Option C): Found in high-altitude Himalayan parks like Hemis National Park (Ladakh). 
 • Black buck (Option D): Commonly found in Velavadar Blackbuck National Park (Gujarat) and Rajasthan.', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Consider the following statements about Mathura school of art beyond sculptures: 
 1. A terracotta female figurines with elaborate ornaments were widely produced. 
 2. Decorated railings with narrative panels were found at ancient shrines. 
 Which of the above statements is/are correct?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('09a446a1-dc37-4f48-9fa3-0fb6633abdbc', 'Consider the following statements about Mathura school of art beyond sculptures: 
 1. A terracotta female figurines with elaborate ornaments were widely produced. 
 2. Decorated railings with narrative panels were found at ancient shrines. 
 Which of the above statements is/are correct?', '["Only 1 is correct", "Only 2 is correct", "Both 1 and 2 are correct", "Neither 1 nor 2 is correct"]'::jsonb, 2, 'The correct answer is (C) Both 1 and 2 are correct 
 Explanation: 
 • Statement 1: Mathura was a major center for terracotta production along with stone sculpture. Excavations have revealed a large number of
 terracotta female figurines (Mother Goddesses) with intricate hairstyles, jewelry, and elaborate ornaments dating from the Mauryan and Kushan
 periods. 
 • Statement 2: The Mathura school is famous for its architectural fragments. Stupa railings (Vedikas) often featured narrative panels, Yakshinis, and
 decorative motifs. Shrines at sites like Kankali Tila (Jain) and various Buddhist sites in Mathura showcase these decorated railings.
 Information Booster: 
 • Material: While Gandhara used grey schist, the Mathura school predominantly used spotted red sandstone.
 • Secular Themes: Besides religious figures (Buddha, Tirthankaras), Mathura art frequently depicted secular themes like women playing with birds or
 looking in mirrors. 
 Additional Knowledge: 
 • Mathura art reached its peak during the Kushan period (1st–3rd century CE). 
 • It influenced the development of the Gupta school of art, known as the ''Golden Age'' of Indian art. 
 4 3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Simplify: 5.6−2 + 1 ÷0.55 
 ( 5 ) ( 8 )') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Simplify: 5.6−2 + 1 ÷0.55 
 ( 5 ) ( 8 )', '["5.3", "6.2", "7.8", "5.8"]'::jsonb, 0, 'Given: 
 4 3 
 5.6−2 + 1 ÷0.55 
 ( 5 ) ( 8 ) 
 Solution: 
 ( ) ( ) 
 4 3 
 5.6−2 + 1 ÷0.55 
 ( 5 ) ( 8 ) 
 56 14 11 55 
 = − + ÷ 
 (10 5 ) ( 8 100 ) 
 28 14 11 100 
 = − + × 
 ( 5 5 ) ( 8 55 ) 
 14 11 20 
 = + × 
 5 ( 8 11 ) 
 14 20 
 = + 
 5 8 
 14 5 
 = + 
 5 2 
 28+25 
 = 
 10 
 53 
 = 
 10 
 = 5.3', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A ₹54,000 grant is distributed among Research, Teaching, and Administration in a 6:8:4 ratio. Teaching department uses ₹5,000 for equipment and
 ₹3,000 for books, then distributes the rest to four faculty members in a 4:3:2:1 ratio. How much does the faculty member with the smallest share
 receive?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A ₹54,000 grant is distributed among Research, Teaching, and Administration in a 6:8:4 ratio. Teaching department uses ₹5,000 for equipment and
 ₹3,000 for books, then distributes the rest to four faculty members in a 4:3:2:1 ratio. How much does the faculty member with the smallest share
 receive?', '["\u20b91,600", "\u20b91,800", "\u20b92,000", "\u20b92,200"]'::jsonb, 0, 'Given: 
 Total Grant = ₹54,000 
 Ratio (R:T:A) = 6 : 8 : 4 
 Teaching Expenses = 5,000+3,000 = 8,000 
 Faculty Ratio = 4 : 3 : 2 : 1 
 Solution: 
 Calculate Teaching Department’s share: 
 Total parts = 6+8+4 = 18 
 8 4 
 Teaching Share = ×54,000 = ×54,000 = 24,000 
 18 9 
 Calculate remaining amount after expenses: 
 Remaining = 24,000−8,000 = 16,000 
 Distribute among faculty: 
 Ratio sum = 4+3+2+1 = 10 
 1 
 Smallest share (1 part) = ×16,000 = 1,600 
 10 
 Final Answer 
 ₹1,600', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Which of the following represents the correct simplified value of the continued fraction: 
 1 
 z = 3+ 
 4+ 1 
 4+1 
 4') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Which of the following represents the correct simplified value of the continued fraction: 
 1 
 z = 3+ 
 4+ 1 
 4+1 
 4', '["233/72", "167/21", "61/20", "59/19"]'::jsonb, 0, 'G iven: 
 1 
 z = 3+ 
 4+ 1 
 4+1 
 4 
 Solution: 
 1 
 z = 3+ 
 4+ 1 
 4+1 
 4 
 1 
 = 3+ 
 4+ 1 
 17 
 4 
 1 
 = 3+ 
 4+ 4 
 17 
 1 
 = 3+ 
 72 
 17 
 17 
 = 3+ 
 72 
 216 17 
 = + 
 72 72 
 233 
 = 
 72', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Amit invested ₹1,50,000 in a business. After 5 months, Rajesh joined with ₹1,20,000. After 2 more months, Amit withdrew ₹60,000. Find their profit
 ratio at the end of the year.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Amit invested ₹1,50,000 in a business. After 5 months, Rajesh joined with ₹1,20,000. After 2 more months, Amit withdrew ₹60,000. Find their profit
 ratio at the end of the year.', '["6:5", "25 : 14", "8:5", "19:17"]'::jsonb, 1, 'Given: 
 Amit Initial Inv. = 1,50,000 
 Rajesh Inv. = 1,20,000 (joined after 5 months) 
 Amit withdraws 60,000 after 5+2 = 7 months. 
 Solution: 
 Calculate Amit’s equivalent capital: 
 For first 7 months: 1,50,000×7 
 Remaining capital: 1,50,000−60,000 = 90,000 
 For remaining 5 months: 90,000×5 
 Total Amit = (1,50,000×7)+(90,000×5) = 1,050,000+450,000 = 1,500,000 
 Calculate Rajesh’s equivalent capital: 
 Invested for 12−5 = 7 months. 
 Total Rajesh = 1,20,000×7 = 840,000 
 Ratio = 1,500,000 : 840,000 = 150 : 84 
 Divide by 6: 
 25 : 14 
 Final Answer 
 25 : 14', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'X invests ₹85,000 while Y invests ₹1,10,000, with X''s investment lasting for 14 months and Y''s for 11 months. The total profit amounts to ₹65,000.
 What is X''s share?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'X invests ₹85,000 while Y invests ₹1,10,000, with X''s investment lasting for 14 months and Y''s for 11 months. The total profit amounts to ₹65,000.
 What is X''s share?', '["\u20b932,229.17", "\u20b931,000", "\u20b932,500", "\u20b933,416.67"]'::jsonb, 0, 'Given: 
 I = 85,000, T = 14 
 x x 
 I = 1,10,000, T = 11 
 y y 
 Total Profit = 65,000 
 Concept Used: 
 Profit Ratio = (Investment×Time) : (Investment×Time) 
 x y 
 Solution: 
 Calculate ratios: 
 P : P = (85,000×14) : (1,10,000×11) 
 x y 
 = (85×14) : (110×11) 
 = 1190 : 1210 
 = 119 : 121 
 Total parts = 119+121 = 240 
 119 
 X’s share = ×65,000 
 240 
 = 119×270.833 ≈ 32,229.17 
 Final Answer 
 ₹32,229.17', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The overall average marks for all students in a school is 72. Science stream students have an average of 85, while Arts stream students have an
 average of 65. If there are 25 Science students, determine the number of Arts students.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The overall average marks for all students in a school is 72. Science stream students have an average of 85, while Arts stream students have an
 average of 65. If there are 25 Science students, determine the number of Arts students.', '["35.5", "40", "46.4", "50"]'::jsonb, 2, 'Given: 
 A = 72 
 total 
 A = 85, N = 25 
 sci sci 
 A = 65, N = x 
 arts arts 
 Concept Used: 
 Rule of Allegation 
 Solution: 
 N A −A 
 sci total arts 
 = 
 N A −A 
 arts sci total 
 25 72−65 
 = 
 x 85−72 
 25 7 
 = 
 x 13 
 25×13 325 
 x = = ≈ 46.4 
 7 7', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Three numbers are such that when the sum of any two of them is added to one-fourth of the third, the results are 156, 148, and 140 respectively.
 What is the average of the three numbers?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Three numbers are such that when the sum of any two of them is added to one-fourth of the third, the results are 156, 148, and 140 respectively.
 What is the average of the three numbers?', '["56.88", "60", "65.77", "68"]'::jsonb, 2, 'Given: 
 x+y +z/4 = 156 
 x+z +y/4 = 148 
 y +z +x/4 = 140 
 Solution: 
 Sum the three equations: 
 1 
 (2x+2y +2z)+ (x+y +z) = 156+148+140 
 4 
 2.25(x+y +z) = 444 
 9 
 (x+y +z) = 444 
 4 
 4 
 (x+y +z) = 444× = 197.33 
 9 
 x+y +z 197.33 
 Average = = = 65.77 
 3 3 
 Final Answer 
 65.77', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'In an entrance test with 180 questions, there are three sections: Physics (40 questions), Chemistry (70 questions), and Biology (70 questions). A
 student answered 75% of Physics, 55% of Chemistry, and 45% of Biology questions correctly. If the minimum passing score is 62%, how many more
 questions did the student need to answer correctly to pass?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'In an entrance test with 180 questions, there are three sections: Physics (40 questions), Chemistry (70 questions), and Biology (70 questions). A
 student answered 75% of Physics, 55% of Chemistry, and 45% of Biology questions correctly. If the minimum passing score is 62%, how many more
 questions did the student need to answer correctly to pass?', '["9.6", "10", "11.6", "12"]'::jsonb, 2, 'Given: 
 Total Qs = 180 
 Physics (40): 75% correct = 30 
 Chemistry (70): 55% correct = 38.5 
 Biology (70): 45% correct = 31.5 
 Passing = 62% of 180 
 Solution: 
 Total correct answers = 30+38.5+31.5 = 100 
 Required passing marks = 0.62×180 = 111.6 
 Shortfall = 111.6−100 = 11.6 
 Final Answer 
 11.6', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'Find the compound interest on ₹9,500 at 11% p.a. for 2 years 6 months, compounded annually.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'Find the compound interest on ₹9,500 at 11% p.a. for 2 years 6 months, compounded annually.', '["\u20b92,848.72", "\u20b92,798.25", "\u20b92,850", "\u20b92,950.50"]'::jsonb, 0, 'Given: 
 P = 9500, R = 11%, T = 2.5 years. 
 Formula Used: 
 R R/2 
 A = P(1+ )2(1+ ) 
 100 100 
 Solution: 
 Amount for first 2 years: 
 A = 9500(1.11)2 = 9500×1.2321 = 11,704.95 
 2 
 Interest for next 6 months (Rate = 5.5%): 
 A = 11,704.95×1.055 = 12,348.72 
 final 
 Compound Interest = A −P 
 final 
 CI = 12,348.72−9,500 = 2,848.72 
 Final Answer 
 ₹2,848.72', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'If the amount at the end of the 4th year and 5th year on a certain principal at compound interest is ₹24,000 and ₹26,400 respectively, find the rate
 of interest per annum.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'If the amount at the end of the 4th year and 5th year on a certain principal at compound interest is ₹24,000 and ₹26,400 respectively, find the rate
 of interest per annum.', '["8%", "9%", "10%", "11%"]'::jsonb, 2, 'Given: 
 A = 24,000 
 4 
 A = 26,400 
 5 
 Solution: 
 Interest for the 5th year = A −A = 26,400−24,000 = 2,400 
 5 4 
 Interest 
 Rate = ×100 
 A 
 4 
 2,400 
 R = ×100 = 10% 
 24,000 
 Final Answer 
 10%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A shopkeeper buys three types of pens. The first type costs him 6 pens for ₹35, the second 4 pens for ₹24, and the third 12 pens for ₹75. He mixes
 them in the ratio 4:3:5. If he sells all the pens at 5 for ₹32, what is his approximate gain or loss percentage?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A shopkeeper buys three types of pens. The first type costs him 6 pens for ₹35, the second 4 pens for ₹24, and the third 12 pens for ₹75. He mixes
 them in the ratio 4:3:5. If he sells all the pens at 5 for ₹32, what is his approximate gain or loss percentage?', '["Loss of 6.5%", "Profit of 5.8%", "Profit of 10.5%", "Loss of 8.2%"]'::jsonb, 1, 'Given: 
 CP = 35/6, CP = 24/4 = 6, CP = 75/12 = 6.25 
 1 2 3 
 Mix Ratio = 4 : 3 : 5 
 Selling Price = 32/5 = 6.4 per pen 
 Solution: 
 Weighted Average CP: 
 4(35)+3(6)+5(6.25) 
 CP = 6 
 avg 
 4+3+5 
 70 
 Total Cost = +18+31.25 = 23.33+18+31.25 = 72.58 
 3 
 Cost per 12 pens = 72.58 => CP = 6.048 
 unit 
 Profit per unit = 6.4−6.048 = 0.352 
 0.352 
 Profit % = ×100 ≈ 5.8% 
 6.048 
 Final Answer 
 5.8%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A retailer bought three different types of bags, B1, B2, and B3. The ratio of their cost prices was 4:5:6. He made a profit of 35% on B1, 18% on B2,
 but incurred a loss of 15% on B3. What was his approximate percent gain or loss in the entire transaction?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A retailer bought three different types of bags, B1, B2, and B3. The ratio of their cost prices was 4:5:6. He made a profit of 35% on B1, 18% on B2,
 but incurred a loss of 15% on B3. What was his approximate percent gain or loss in the entire transaction?', '["Profit of 12.6%", "Loss of 4.8%", "Profit of 9.3%", "Loss of 6.4%"]'::jsonb, 2, 'Given: 
 Ratio CP = 400 : 500 : 600 
 Profits:B1 = +35%, B2 = +18%, B3 = −15% 
 Solution: 
 Calculate individual profit/loss: 
 P = 400×0.35 = 140 
 1 
 P = 500×0.18 = 90 
 2 
 L = 600×0.15 = 90 
 3 
 Net Profit = 140+90−90 = 140 
 Total CP = 400+500+600 = 1500 
 140 14 
 Profit % = ×100 = = 9.33% 
 1500 1.5 
 Final Answer 
 9.33%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A luxury smartphone is initially marked up by 70% above its cost price. During a clearance sale, it is offered at a discount of 30% on its marked
 price. However, a corporate buyer receives an additional discount of w% on the discounted price, bringing the final selling price to ₹56,700. If the
 shopkeeper still makes a profit of 15.5% on the cost price after all discounts, what was the original cost price of the smartphone and the value of
 w?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A luxury smartphone is initially marked up by 70% above its cost price. During a clearance sale, it is offered at a discount of 30% on its marked
 price. However, a corporate buyer receives an additional discount of w% on the discounted price, bringing the final selling price to ₹56,700. If the
 shopkeeper still makes a profit of 15.5% on the cost price after all discounts, what was the original cost price of the smartphone and the value of
 w?', '["CP = \u20b949,000, w = 3%", "CP = \u20b951,000, w = 5%", "CP = \u20b948,000, w = 2.5%", "CP = \u20b950,000, w = 4%"]'::jsonb, 0, 'Given: 
 SP = 56,700 
 final 
 Profit = 15.5% 
 MP = 1.7CP 
 D = 30% 
 1 
 Solution: 
 Find CP: 
 SP = 1.155CP => 56,700 = 1.155CP 
 56,700 
 CP = ≈ 49,090 
 1.155 
 Find w: 
 SP = MP ×(1−0.30)×(1−w/100) 
 1.155CP = 1.7CP ×0.7×(1−w/100) 
 1.155 = 1.19(1−w/100) 
 w 1.155 
 1− = = 0.97 
 100 1.19 
 w 
 = 0.03 => w = 3 
 100 
 Final Answer 
 CP ≈ 49,000, w = 3%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'P and Q can complete a work in 16 days and 24 days, respectively. They begin the work together, but Q leaves after 6 days. How many more days
 will P take to finish the remaining work? 
 1') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'P and Q can complete a work in 16 days and 24 days, respectively. They begin the work together, but Q leaves after 6 days. How many more days
 will P take to finish the remaining work? 
 1', '["7 days \n 4 \n 1", "8 days \n 2", "6 days \n 1", "10 days \n 3"]'::jsonb, 2, 'Given: 
 P = 16 days, Q = 24 days. 
 Solution: 
 Total Work = LCM(16,24) = 48 units. 
 Efficiency: P = 3, Q = 2. 
 Work in first 6 days (P+Q): 
 (3+2)×6 = 30 units. 
 Remaining Work = 48−30 = 18 units. 
 Time for P to finish: 
 18 
 = 6 days. 
 3 
 Final Answer 
 6 days', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A trader mixes two qualities of coffee. The first quality costs ₹240 per kg and is mixed with the second quality in the ratio 5:7. If the mixture is sold
 at ₹200 per kg (at no profit, no loss), what is the cost per kg of the second quality of coffee(to the nearest integer)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A trader mixes two qualities of coffee. The first quality costs ₹240 per kg and is mixed with the second quality in the ratio 5:7. If the mixture is sold
 at ₹200 per kg (at no profit, no loss), what is the cost per kg of the second quality of coffee(to the nearest integer)?', '["\u20b9168", "\u20b9171", "\u20b9175", "\u20b9180"]'::jsonb, 1, 'Given: 
 CP = 240, CP = 200 
 1 mix 
 Ratio = 5 : 7 
 Solution: 
 Let CP = x 
 2 
 5(240)+7(x) 
 = 200 
 5+7 
 1200+7x = 200×12 
 1200+7x = 2400 
 7x = 1200 
 x = 171.42 ≈ 171 
 Final Answer 
 ₹171', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'M and N can complete a certain project together in 36 days. After M works for 20 days, N is left to finish the remaining work by himself in 52 days.
 How many days would it take for N to complete the entire project on his own?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'M and N can complete a certain project together in 36 days. After M works for 20 days, N is left to finish the remaining work by himself in 52 days.
 How many days would it take for N to complete the entire project on his own?', '["78 days", "84 days", "72 days", "96 days"]'::jsonb, 2, 'Given: 
 M +N = 36 days 
 Solution: 
 Let work = 1. m+n = 1/36 => m = 1/36−n 
 M works 20 days, N works 52 days: 
 20m+52n = 1 
 1 
 20( −n)+52n = 1 
 36 
 20 
 −20n+52n = 1 
 36 
 5 4 
 32n = 1− = 
 9 9 
 4 1 
 n = = 
 9×32 72 
 Time for N = 72 days. 
 Final Answer 
 72 days', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A tank holds a mixture of Strawberry, Blueberry, and Raspberry juices in the ratio of 6:9:5 respectively. 40 litres of this mixture is taken out, and
 then 15 litres of strawberry juice and 10 litres of raspberry juice are added to the tank. If the resultant quantity of blueberry juice is 22 litres more
 than the resultant quantity of strawberry juice, what was the initial quantity of mixture(approximate) in the tank (in litres)?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A tank holds a mixture of Strawberry, Blueberry, and Raspberry juices in the ratio of 6:9:5 respectively. 40 litres of this mixture is taken out, and
 then 15 litres of strawberry juice and 10 litres of raspberry juice are added to the tank. If the resultant quantity of blueberry juice is 22 litres more
 than the resultant quantity of strawberry juice, what was the initial quantity of mixture(approximate) in the tank (in litres)?', '["287", "300", "320", "340"]'::jsonb, 0, 'Given: 
 Initial Ratio S:B:R = 6 : 9 : 5 
 Total parts = 20 
 Solution: 
 Let initial volume = M. 
 After removing 40L, remaining volume = M −40. 
 6 9 
 S = (M −40), B = (M −40) 
 rem rem 
 20 20 
 New quantities: 
 S = S +15, B = B 
 new rem new rem 
 Condition: B −S = 22 
 new new 
 B −(S +15) = 22 
 rem rem 
 9−6 
 (M −40)−15 = 22 
 20 
 3 
 (M −40) = 37 
 20 
 740 
 M −40 = = 246.67 
 3 
 M = 286.67 
 Final Answer 
 Approx 287', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A taxi travels at a constant speed of 75 km/h to cover a certain distance in 3 hours and 12 minutes. If road construction increases the time taken by
 24 minutes, by what percentage must the taxi''s average speed decrease to complete the journey?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A taxi travels at a constant speed of 75 km/h to cover a certain distance in 3 hours and 12 minutes. If road construction increases the time taken by
 24 minutes, by what percentage must the taxi''s average speed decrease to complete the journey?', '["10%", "11.11%", "12.5%", "13.33%"]'::jsonb, 1, 'Given: 
 S = 75 km/h, T = 3h 12m = 3.2h 
 1 1 
 T = T +24m = 3.6h 
 2 1 
 Solution: 
 Distance = 75×3.2 = 240 km 
 240 
 S = = 66.66 km/h 
 2 
 3.6 
 Decrease = 75−66.66 = 8.33 
 8.33 
 Percentage = = 11.11% 
 75 
 Final Answer 
 11.11%', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A person cycles from home to work at a speed of 8 km/h and reaches 18 minutes late. If he increases his speed to 12 km/h, he reaches 6 minutes
 early. What is the distance (in km) from home to work?') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A person cycles from home to work at a speed of 8 km/h and reaches 18 minutes late. If he increases his speed to 12 km/h, he reaches 6 minutes
 early. What is the distance (in km) from home to work?', '["8 km", "9.6 km", "10 km", "12 km"]'::jsonb, 1, 'Given: 
 Speed = 8 
 1 
 Late time = 18 minutes 
 Speed = 12 
 2 
 Early time = 6 minutes 
 Concept Used: 
 Distance 
 Time = 
 Speed 
 Formula Used: 
 D D 
 − = Time difference 
 v v 
 1 2 
 Solution: 
 Total time difference = 18+6 = 24 minutes 
 2 
 24 minutes = hours 
 5 
 D D 2 
 − = 
 8 12 5 
 3D−2D 2 
 = 
 24 5 
 D 2 
 = 
 24 5 
 48 
 D = 
 5 
 D = 9.6 
 Final Answer: 
 9.6km', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'The cost of fencing a circular garden at ₹180/m is ₹6,786. Find the radius of the garden.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'The cost of fencing a circular garden at ₹180/m is ₹6,786. Find the radius of the garden.', '["6 m", "7 m", "8 m", "9 m"]'::jsonb, 0, 'Given: 
 Cost of fencing per meter = 180 
 Total cost of fencing = 6786 
 Concept Used: 
 Cost of fencing = Circumference of the circle 
 Formula Used: 
 Circumference = 2πr 
 Solution: 
 6786 
 Circumference = 
 180 
 Circumference = 37.7 
 22 
 2× ×r = 37.7 
 7 
 44 
 r = 37.7 
 7 
 37.7×7 
 r = 
 44 
 r ≈ 6 
 Final Answer: 
 6m', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A circular medallion of radius 28 cm is fitted perfectly inside a square box. Find the area of unused square space around the circle.') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A circular medallion of radius 28 cm is fitted perfectly inside a square box. Find the area of unused square space around the circle.', '["672 cm\u00b2", "698.67 cm\u00b2", "625.33 cm\u00b2", "710 cm\u00b2"]'::jsonb, 0, 'Given: 
 Radius of circle r = 28 cm 
 Formula Used: 
 Area of square = a2, 
 Area of circle = πr2 
 Solution: 
 Side of square = 2r 
 = 2×28 
 = 56 cm 
 Area of square = 562 
 = 3136 
 22 
 Area of circle = ×282 
 7 
 22 
 = ×784 
 7 
 = 2464 
 Unused area = 3136−2464 
 = 672 
 Exam Hall Method: 
 672 cm2', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM questions WHERE question_text = 'A circular wall clock has a radius of 28 cm. Calculate the distance covered by the tip of the hour hand in 9 hours, assuming it is positioned at the
 edge of the clock face? (Use π = 22/7)') THEN
        INSERT INTO questions (topic_id, question_text, options, correct_option, explanation, difficulty, tags)
        VALUES ('ebcf0f4f-1a02-496c-b379-351a3a7b9715', 'A circular wall clock has a radius of 28 cm. Calculate the distance covered by the tip of the hour hand in 9 hours, assuming it is positioned at the
 edge of the clock face? (Use π = 22/7)', '["132 cm", "135 cm", "138 cm", "140 cm"]'::jsonb, 0, 'Given: 
 Radius of clock r = 28 
 Time = 9 hours 
 22 
 π = 
 7 
 Concept Used: 
 Hour hand completes one revolution in 12 hours 
 Formula Used: 
 Circumference = 2πr 
 Time 
 Distance covered = ×Circumference 
 12 
 Solution: 
 22 
 Circumference = 2× ×28 
 7 
 = 176 
 9 3 
 Fraction of circle covered = = 
 12 4 
 3 
 Distance covered = ×176 
 4 
 = 132 
 Final Answer: 
 132cm', 2, ARRAY['SSC CGL 2025', 'PYQ']);
    END IF;

END $$;

COMMIT;
