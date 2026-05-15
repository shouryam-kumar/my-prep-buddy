import '../models/question.dart';

class MockQuestions {
  /// Returns a rich list of 10 mock questions based on the topic ID or name
  static List<Question> getQuestionsForTopic(String topicId, String topicName) {
    // 1. Number System (Quant)
    if (topicId == '11111111-1111-1111-1111-000000000001' || topicName.contains('Number System')) {
      return [
        Question(
          id: 'ns_1',
          topicId: topicId,
          questionText: 'How many prime numbers are there between 1 and 50?',
          options: ['12', '15', '17', '20'],
          correctOption: 1,
          explanation: 'The 15 prime numbers are: 2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47.',
          difficulty: 2,
        ),
        Question(
          id: 'ns_2',
          topicId: topicId,
          questionText: 'What is the unit digit of 2⁵⁰?',
          options: ['2', '4', '6', '8'],
          correctOption: 1,
          explanation: 'Powers of 2 follow a cyclicity of 4: 2, 4, 8, 6. Since 50 ÷ 4 leaves a remainder of 2, the unit digit is 2² = 4.',
          difficulty: 2,
        ),
        Question(
          id: 'ns_3',
          topicId: topicId,
          questionText: 'The product of two numbers is 2028 and their HCF is 13. The number of such pairs is?',
          options: ['1', '2', '3', '4'],
          correctOption: 1,
          explanation: 'Let numbers be 13x and 13y. 169xy = 2028 => xy = 12. Coprime pairs for 12 are (1,12) and (3,4). Thus, 2 pairs.',
          difficulty: 3,
        ),
        Question(
          id: 'ns_4',
          topicId: topicId,
          questionText: 'What is the remainder when 17²⁰⁰ is divided by 18?',
          options: ['1', '2', '16', '17'],
          correctOption: 0,
          explanation: 'Using remainder theorem, (18 - 1)²⁰⁰ ÷ 18 leaves (-1)²⁰⁰ = 1.',
          difficulty: 2,
        ),
        Question(
          id: 'ns_5',
          topicId: topicId,
          questionText: 'What is the sum of the first 20 natural numbers?',
          options: ['190', '200', '210', '220'],
          correctOption: 2,
          explanation: 'Sum = n(n + 1) / 2 = 20 × 21 / 2 = 210.',
          difficulty: 1,
        ),
        Question(
          id: 'ns_6',
          topicId: topicId,
          questionText: 'What is the least perfect square which is divisible by each of 21, 36 and 66?',
          options: ['213444', '214344', '214434', '231444'],
          correctOption: 0,
          explanation: 'LCM of 21, 36, 66 is 2772 = 2² × 3² × 7 × 11. To make it a perfect square, multiply by 7 × 11. 2772 × 77 = 213444.',
          difficulty: 3,
        ),
        Question(
          id: 'ns_7',
          topicId: topicId,
          questionText: 'Which of the following fractions is the largest?',
          options: ['7/8', '5/6', '8/9', '10/11'],
          correctOption: 3,
          explanation: 'When the difference between numerator and denominator is the same (1 here), the fraction with the largest terms is the greatest. Thus, 10/11.',
          difficulty: 1,
        ),
        Question(
          id: 'ns_8',
          topicId: topicId,
          questionText: 'If a number is divisible by both 3 and 8, then it must be divisible by?',
          options: ['11', '24', '32', '64'],
          correctOption: 1,
          explanation: 'Since 3 and 8 are coprime, the number must be divisible by their product, 24.',
          difficulty: 1,
        ),
        Question(
          id: 'ns_9',
          topicId: topicId,
          questionText: 'The difference between the place value and face value of 7 in 32675149 is?',
          options: ['69993', '699993', '700000', '699930'],
          correctOption: 1,
          explanation: 'Place value = 700000. Face value = 7. Difference = 700000 - 7 = 699993.',
          difficulty: 1,
        ),
        Question(
          id: 'ns_10',
          topicId: topicId,
          questionText: 'A number when divided by 899 gives a remainder 63. If the same number is divided by 29, the remainder will be?',
          options: ['2', '3', '4', '5'],
          correctOption: 3,
          explanation: 'Since 899 is perfectly divisible by 29, the required remainder is simply the remainder of 63 ÷ 29, which is 5.',
          difficulty: 2,
        ),
      ];
    }

    // 2. Geometry (Quant)
    if (topicId == '11111111-1111-1111-1111-000000000002' || topicName.contains('Geometry')) {
      return [
        Question(
          id: 'geo_1',
          topicId: topicId,
          questionText: 'What is the sum of the interior angles of a regular octagon?',
          options: ['900°', '1080°', '1260°', '1440°'],
          correctOption: 1,
          explanation: 'Sum = (n - 2) × 180° = (8 - 2) × 180° = 6 × 180° = 1080°.',
          difficulty: 2,
        ),
        Question(
          id: 'geo_2',
          topicId: topicId,
          questionText: 'What is the area of an equilateral triangle with side 6 cm?',
          options: ['9√3 sq.cm', '12√3 sq.cm', '18√3 sq.cm', '36√3 sq.cm'],
          correctOption: 0,
          explanation: 'Area = (√3 / 4) × side² = (√3 / 4) × 36 = 9√3 sq.cm.',
          difficulty: 1,
        ),
        Question(
          id: 'geo_3',
          topicId: topicId,
          questionText: 'What is the length of the hypotenuse of a right triangle with legs 5 cm and 12 cm?',
          options: ['13 cm', '14 cm', '15 cm', '17 cm'],
          correctOption: 0,
          explanation: 'By Pythagoras theorem, √(5² + 12²) = √(25 + 144) = √169 = 13 cm.',
          difficulty: 1,
        ),
        Question(
          id: 'geo_4',
          topicId: topicId,
          questionText: 'What is the circumference of a circle with radius 14 cm? (Take π = 22/7)',
          options: ['44 cm', '66 cm', '88 cm', '154 cm'],
          correctOption: 2,
          explanation: 'Circumference = 2πr = 2 × (22/7) × 14 = 88 cm.',
          difficulty: 1,
        ),
        Question(
          id: 'geo_5',
          topicId: topicId,
          questionText: 'How many diagonals does a regular decagon have?',
          options: ['25', '30', '35', '40'],
          correctOption: 2,
          explanation: 'Diagonals = n(n - 3) / 2 = 10 × 7 / 2 = 35.',
          difficulty: 2,
        ),
        Question(
          id: 'geo_6',
          topicId: topicId,
          questionText: 'The angle subtended by a diameter at any point on the circumference of a circle is?',
          options: ['45°', '60°', '90°', '180°'],
          correctOption: 2,
          explanation: 'By circle theorems, the angle in a semicircle is always a right angle (90°).',
          difficulty: 1,
        ),
        Question(
          id: 'geo_7',
          topicId: topicId,
          questionText: 'The ratio of the areas of two similar triangles is equal to?',
          options: ['Ratio of their sides', 'Ratio of their perimeters', 'Square of the ratio of their corresponding sides', 'Cube of the ratio of their sides'],
          correctOption: 2,
          explanation: 'Area scale factor is always the square of the linear scale factor.',
          difficulty: 2,
        ),
        Question(
          id: 'geo_8',
          topicId: topicId,
          questionText: 'What is the total surface area of a cube of side 5 cm?',
          options: ['100 sq.cm', '125 sq.cm', '150 sq.cm', '250 sq.cm'],
          correctOption: 2,
          explanation: 'Total Surface Area = 6 × side² = 6 × 25 = 150 sq.cm.',
          difficulty: 1,
        ),
        Question(
          id: 'geo_9',
          topicId: topicId,
          questionText: 'What are the coordinates of the midpoint of the line segment joining (2, 4) and (6, 8)?',
          options: ['(3, 5)', '(4, 6)', '(5, 7)', '(8, 12)'],
          correctOption: 1,
          explanation: 'Midpoint = ((x₁ + x₂) / 2, (y₁ + y₂) / 2) = ((2+6)/2, (4+8)/2) = (4, 6).',
          difficulty: 1,
        ),
        Question(
          id: 'geo_10',
          topicId: topicId,
          questionText: 'If the height of a cylinder is doubled while keeping its radius constant, its volume increases by?',
          options: ['50%', '100%', '200%', '400%'],
          correctOption: 1,
          explanation: 'Volume = πr²h. Since h is doubled, volume doubles, representing a 100% increase.',
          difficulty: 2,
        ),
      ];
    }

    // 3. Syllogisms (Reasoning)
    if (topicId == '22222222-2222-2222-2222-000000000001' || topicName.contains('Syllogism')) {
      return [
        Question(
          id: 'syl_1',
          topicId: topicId,
          questionText: 'Statements: All pens are books. Some books are tables.\nConclusion: Some tables are pens.',
          options: ['Definitely True', 'Definitely False', 'Cannot be determined'],
          correctOption: 2,
          explanation: 'There is no direct overlapping intersection guaranteed between tables and pens in the Venn diagram.',
          difficulty: 2,
        ),
        Question(
          id: 'syl_2',
          topicId: topicId,
          questionText: 'Statements: No cat is a dog. All dogs are animals.\nConclusion: No cat is an animal.',
          options: ['Definitely True', 'Definitely False', 'Cannot be determined'],
          correctOption: 2,
          explanation: 'Cats are excluded from dogs, but they can still lie entirely within the broader "animals" circle.',
          difficulty: 3,
        ),
        Question(
          id: 'syl_3',
          topicId: topicId,
          questionText: 'Statements: Some trees are papers. All papers are inks.\nConclusion: Some inks are trees.',
          options: ['Definitely True', 'Definitely False', 'Cannot be determined'],
          correctOption: 0,
          explanation: 'Since all papers are inks, the intersection of trees and papers must also be part of inks.',
          difficulty: 1,
        ),
        Question(
          id: 'syl_4',
          topicId: topicId,
          questionText: 'Statements: All rains are waters. All waters are blues.\nConclusion: All rains are blues.',
          options: ['Definitely True', 'Definitely False', 'Cannot be determined'],
          correctOption: 0,
          explanation: 'Classic deductive chain: A ⊂ B and B ⊂ C implies A ⊂ C.',
          difficulty: 1,
        ),
        Question(
          id: 'syl_5',
          topicId: topicId,
          questionText: 'Statements: Some apples are fruits. No fruit is a vegetable.\nConclusion: Some apples are not vegetables.',
          options: ['Definitely True', 'Definitely False', 'Cannot be determined'],
          correctOption: 0,
          explanation: 'The portion of apples that are fruits cannot overlap with vegetables.',
          difficulty: 2,
        ),
        Question(
          id: 'syl_6',
          topicId: topicId,
          questionText: 'Statements: All squares are rectangles. All rectangles are polygons.\nConclusion: Some polygons are squares.',
          options: ['Definitely True', 'Definitely False', 'Cannot be determined'],
          correctOption: 0,
          explanation: 'If all squares are inside polygons, then naturally some part of polygons contains squares.',
          difficulty: 1,
        ),
        Question(
          id: 'syl_7',
          topicId: topicId,
          questionText: 'Statements: Some doctors are artists. All artists are smart.\nConclusion: All doctors are smart.',
          options: ['Definitely True', 'Definitely False', 'Cannot be determined'],
          correctOption: 2,
          explanation: 'Only the doctors who are artists are guaranteed to be smart. Other doctors might not be.',
          difficulty: 2,
        ),
        Question(
          id: 'syl_8',
          topicId: topicId,
          questionText: 'Statements: No sun is a star. No star is a planet.\nConclusion: No sun is a planet.',
          options: ['Definitely True', 'Definitely False', 'Cannot be determined'],
          correctOption: 2,
          explanation: 'Negative premises do not establish direct relationships between the distinct excluded items.',
          difficulty: 3,
        ),
        Question(
          id: 'syl_9',
          topicId: topicId,
          questionText: 'Statements: All cups are plates. No plate is a spoon.\nConclusion: No cup is a spoon.',
          options: ['Definitely True', 'Definitely False', 'Cannot be determined'],
          correctOption: 0,
          explanation: 'Since spoons are fully separated from plates, and cups are entirely inside plates, cups cannot touch spoons.',
          difficulty: 2,
        ),
        Question(
          id: 'syl_10',
          topicId: topicId,
          questionText: 'Statements: Some files are folders. Some folders are boxes.\nConclusion: Some files are boxes.',
          options: ['Definitely True', 'Definitely False', 'Cannot be determined'],
          correctOption: 2,
          explanation: 'Two consecutive "Some" statements never yield a guaranteed definite positive conclusion between outer variables.',
          difficulty: 2,
        ),
      ];
    }

    // 4. Grid Puzzles (Reasoning)
    if (topicId == '22222222-2222-2222-2222-000000000002' || topicName.contains('Puzzles')) {
      return [
        Question(
          id: 'puz_1',
          topicId: topicId,
          questionText: 'Five friends A, B, C, D, E sit in a row. C is in the middle. A is at an extreme end. If B sits next to A, who sits between B and C?',
          options: ['D', 'E', 'No one', 'Cannot be determined'],
          correctOption: 2,
          explanation: 'Positions are 1-2-3-4-5. C is at 3. A is at 1 (or 5). B is at 2 (or 4). Thus B and C are adjacent (positions 2 and 3). No one sits between them.',
          difficulty: 2,
        ),
        Question(
          id: 'puz_2',
          topicId: topicId,
          questionText: 'P, Q, R, S live on 4 floors of a building (1 to 4). P lives above R but below Q. S lives on the bottom floor. Who lives on the top floor?',
          options: ['P', 'Q', 'R', 'S'],
          correctOption: 1,
          explanation: 'S is on Floor 1. Remaining floors 2, 3, 4 are occupied by R, P, Q in vertical order. Thus Q is on Floor 4.',
          difficulty: 1,
        ),
        Question(
          id: 'puz_3',
          topicId: topicId,
          questionText: 'Four houses are colored Red, Blue, Green, Yellow. Blue is next to Green. Yellow is not at either end. Red is House 1. What color is House 2?',
          options: ['Blue', 'Green', 'Yellow', 'Cannot be determined'],
          correctOption: 2,
          explanation: 'Since Yellow is not at ends (1 or 4), it must be at 2 or 3. If Yellow is at 3, Blue and Green cannot be adjacent. Thus Yellow must be at House 2.',
          difficulty: 2,
        ),
        Question(
          id: 'puz_4',
          topicId: topicId,
          questionText: 'A project task X must follow Task Y immediately. Task Z is scheduled for Wednesday. If all 5 tasks (M-F) take 1 day each, on which days can Y and X be scheduled?',
          options: ['Mon-Tue only', 'Thu-Fri only', 'Either Mon-Tue or Thu-Fri', 'Tue-Wed'],
          correctOption: 2,
          explanation: 'Z takes Wednesday. Y and X need two consecutive days, leaving slots Mon-Tue or Thu-Fri completely open.',
          difficulty: 2,
        ),
        Question(
          id: 'puz_5',
          topicId: topicId,
          questionText: 'Six people sit around a circular table facing center. A sits opposite B. C sits immediately right of A. Who sits opposite C if D sits immediately left of B?',
          options: ['D', 'E', 'F', 'Cannot be determined'],
          correctOption: 0,
          explanation: 'Drawing the circle shows D directly across from C based on the mirrored left/right relative positioning.',
          difficulty: 3,
        ),
        Question(
          id: 'puz_6',
          topicId: topicId,
          questionText: 'Seven students take exams from Monday to Sunday. M takes it on Tuesday. Only two people take exams between M and N. On which day does N take the exam?',
          options: ['Thursday', 'Friday', 'Saturday', 'Sunday'],
          correctOption: 1,
          explanation: 'Tuesday + 3 days (skipping Wed, Thu) places N exactly on Friday.',
          difficulty: 1,
        ),
        Question(
          id: 'puz_7',
          topicId: topicId,
          questionText: 'Box 1 is heavier than Box 2 but lighter than Box 3. Box 4 is heavier than Box 3. Which box is the heaviest?',
          options: ['Box 1', 'Box 2', 'Box 3', 'Box 4'],
          correctOption: 3,
          explanation: 'Weight hierarchy: Box 4 > Box 3 > Box 1 > Box 2.',
          difficulty: 1,
        ),
        Question(
          id: 'puz_8',
          topicId: topicId,
          questionText: 'Three tasks T1, T2, T3 are assigned to W1, W2, W3. W1 cannot do T3. W2 only does T1. Who is assigned T3?',
          options: ['W1', 'W2', 'W3', 'None'],
          correctOption: 2,
          explanation: 'W2 takes T1. Remaining tasks T2, T3 go to W1, W3. Since W1 refuses T3, W3 must execute T3.',
          difficulty: 2,
        ),
        Question(
          id: 'puz_9',
          topicId: topicId,
          questionText: 'Five runners finish a race. R1 finishes before R2 but after R3. R4 finishes right after R2. R5 finishes last. Who came second?',
          options: ['R1', 'R2', 'R3', 'R4'],
          correctOption: 0,
          explanation: 'Order sequence: R3, R1, R2, R4, R5. Second place belongs to R1.',
          difficulty: 1,
        ),
        Question(
          id: 'puz_10',
          topicId: topicId,
          questionText: 'In a 3x3 grid puzzle, if the center value is 5 and opposite ends always sum to 10, what is the sum of all 9 grid squares?',
          options: ['35', '40', '45', '50'],
          correctOption: 2,
          explanation: 'Four pairs of opposite squares sum to 4 × 10 = 40. Adding the center square (5) gives 45.',
          difficulty: 2,
        ),
      ];
    }

    // 5. Reading Comprehension & Verbal (English)
    if (topicId == '33333333-3333-3333-3333-000000000001' || topicName.contains('Reading') || topicName.contains('English')) {
      return [
        Question(
          id: 'ver_1',
          topicId: topicId,
          questionText: 'What is the most accurate synonym for the word "Meticulous"?',
          options: ['Careless', 'Fastidious and precise', 'Lethargic', 'Spontaneous'],
          correctOption: 1,
          explanation: 'Meticulous means showing great attention to detail; very careful and precise.',
          difficulty: 1,
        ),
        Question(
          id: 'ver_2',
          topicId: topicId,
          questionText: 'Choose the correct antonym for "Cacophony":',
          options: ['Noise', 'Discord', 'Harmony', 'Chatter'],
          correctOption: 2,
          explanation: 'Cacophony is a harsh, discordant mixture of sounds. Harmony is its exact opposite.',
          difficulty: 1,
        ),
        Question(
          id: 'ver_3',
          topicId: topicId,
          questionText: 'Identify the tone of the sentence: "The endless wait at the terminal was a delightful exercise in patience."',
          options: ['Enthusiastic', 'Sarcastic', 'Sorrowful', 'Objective'],
          correctOption: 1,
          explanation: 'Describing an endless wait as "delightful" relies on irony/sarcasm to convey frustration.',
          difficulty: 2,
        ),
        Question(
          id: 'ver_4',
          topicId: topicId,
          questionText: 'What does the idiom "Bite the bullet" mean?',
          options: ['To get angry', 'To face a difficult situation with courage', 'To eat fast', 'To surrender immediately'],
          correctOption: 1,
          explanation: 'Originating from historical field surgery, it means facing an inevitable painful situation bravely.',
          difficulty: 1,
        ),
        Question(
          id: 'ver_5',
          topicId: topicId,
          questionText: 'Identify the grammatical correction needed: "Neither the manager nor his employees was present at the meeting."',
          options: ['Change "nor" to "or"', 'Change "was" to "were"', 'Remove "his"', 'No correction needed'],
          correctOption: 1,
          explanation: 'When compound subjects are joined by "neither/nor", the verb agrees with the subject closest to it ("employees" -> plural "were").',
          difficulty: 2,
        ),
        Question(
          id: 'ver_6',
          topicId: topicId,
          questionText: 'Select the correct one-word substitution for: "A person who knows everything."',
          options: ['Omnipresent', 'Omnipotent', 'Omniscient', 'Optimist'],
          correctOption: 2,
          explanation: 'Omniscient derives from Latin "omni" (all) + "sciens" (knowing).',
          difficulty: 1,
        ),
        Question(
          id: 'ver_7',
          topicId: topicId,
          questionText: 'Fill in the blank with the correct verb: "The committee ___ reached a unanimous decision."',
          options: ['have', 'has', 'is', 'are'],
          correctOption: 1,
          explanation: 'A collective noun acting as a single undivided unit takes a singular verb ("has").',
          difficulty: 2,
        ),
        Question(
          id: 'ver_8',
          topicId: topicId,
          questionText: 'Which of the following words is spelled correctly?',
          options: ['Accommodate', 'Acomodate', 'Accomodate', 'Acommodate'],
          correctOption: 0,
          explanation: 'Accommodate requires double "c" and double "m".',
          difficulty: 2,
        ),
        Question(
          id: 'ver_9',
          topicId: topicId,
          questionText: 'Inference Check: If an author writes, "Global sea levels have risen steadily alongside industrial carbon output," what can be logically inferred?',
          options: ['Industrial output is decreasing', 'Sea levels will drop tomorrow', 'There is a documented correlation between industrial emissions and rising sea levels', 'Carbon output has no effect on water'],
          correctOption: 2,
          explanation: 'An inference extracts underlying logical correlations directly supported by the text statements.',
          difficulty: 2,
        ),
        Question(
          id: 'ver_10',
          topicId: topicId,
          questionText: 'Select the correct preposition: "She is highly proficient ___ speaking three languages."',
          options: ['at', 'in', 'on', 'with'],
          correctOption: 1,
          explanation: 'The standard preposition following "proficient" when describing skills or fields is "in".',
          difficulty: 1,
        ),
      ];
    }

    // Default Fallback generic pool
    return [
      Question(
        id: 'gen_1',
        topicId: topicId,
        questionText: '[$topicName Training] Which core layer manages state transitions in Exam Prep OS?',
        options: ['UI Engine', 'Stitch Content Engine', 'Supabase Proxy', 'Native Shell'],
        correctOption: 1,
        explanation: 'The Stitch Content Engine coordinates gamified choice states and feedback overlays.',
        difficulty: 2,
      ),
      Question(
        id: 'gen_2',
        topicId: topicId,
        questionText: '[$topicName Drill] What sets a solid baseline for customized study plans?',
        options: ['Skipping classes', 'Diagnostic Assessment', 'Guessing randomly', 'Changing themes'],
        correctOption: 1,
        explanation: 'A Diagnostic Assessment benchmarks strengths and gaps to build adaptive training loops.',
        difficulty: 1,
      ),
    ];
  }

  /// Returns a pooled and shuffled list for Mixed Drills spanning a full subject
  static List<Question> getMixedSubjectQuestions(String subjectId) {
    List<Question> pool = [];
    if (subjectId == '11111111-1111-1111-1111-111111111111') {
      pool.addAll(getQuestionsForTopic('11111111-1111-1111-1111-000000000001', 'Number System'));
      pool.addAll(getQuestionsForTopic('11111111-1111-1111-1111-000000000002', 'Geometry'));
    } else if (subjectId == '22222222-2222-2222-2222-222222222222') {
      pool.addAll(getQuestionsForTopic('22222222-2222-2222-2222-000000000001', 'Syllogism'));
      pool.addAll(getQuestionsForTopic('22222222-2222-2222-2222-000000000002', 'Puzzles'));
    } else {
      pool.addAll(getQuestionsForTopic('33333333-3333-3333-3333-000000000001', 'English'));
    }
    pool.shuffle();
    return pool;
  }
}
