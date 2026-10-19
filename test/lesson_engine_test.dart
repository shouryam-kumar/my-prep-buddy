import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';

LessonCard card(String id, String term, String definition, {String? subtitle}) => LessonCard(
      id: id,
      title: term,
      term: term,
      definition: definition,
      subtitle: subtitle ?? '$term is a sample card about $id.',
    );

final dams = [
  card('1', 'Bhakra Nangal Project', 'A major multipurpose river valley project on the Sutlej River.',
      subtitle: 'The Bhakra Nangal Project is built on the Sutlej River.'),
  card('2', 'Hirakud Dam', 'A major dam on the Mahanadi River in Odisha.',
      subtitle: 'Hirakud Dam is built across the Mahanadi River in Odisha.'),
  card('3', 'Damodar Valley Project', 'A flood-control scheme in eastern India modelled on the TVA.'),
  card('4', 'Tungabhadra Project', 'A project on a tributary of the Krishna serving Karnataka.'),
  card('5', 'Nagarjuna Sagar Dam', 'A masonry dam in Telangana used for irrigation and power.'),
  card('6', 'Sardar Sarovar Project', 'A major multipurpose project on the Narmada River.'),
  card('7', 'Tehri Dam', 'A high dam built on the Bhagirathi River in Uttarakhand.'),
  card('8', 'Farakka Barrage', 'A barrage that diverts Ganga water to the Hooghly.'),
];

void main() {
  group('splitIntoLessons', () {
    test('sizes stay within one of each other and cover every card in order', () {
      for (var n = 1; n <= 40; n++) {
        final cards = List.generate(n, (i) => card('$i', 'T$i', 'D$i'));
        final lessons = LessonEngine.splitIntoLessons(cards);
        expect(lessons.expand((l) => l).map((c) => c.id), cards.map((c) => c.id), reason: 'n=$n');
        final sizes = lessons.map((l) => l.length);
        expect(sizes.reduce(max) - sizes.reduce(min), lessThanOrEqualTo(1), reason: 'n=$n');
        if (n >= 4) expect(sizes.reduce(min), greaterThanOrEqualTo(3), reason: 'n=$n');
      }
    });

    test('16 cards make 3 lessons', () {
      final cards = List.generate(16, (i) => card('$i', 'T$i', 'D$i'));
      expect(LessonEngine.splitIntoLessons(cards).map((l) => l.length), [6, 5, 5]);
    });

    test('no cards, no lessons', () {
      expect(LessonEngine.splitIntoLessons(const []), isEmpty);
    });
  });

  group('buildLesson', () {
    test('every card is read before it is checked, and every card is checked', () {
      for (var seed = 0; seed < 50; seed++) {
        final lesson = dams.sublist(0, 5);
        final exercises = LessonEngine.buildLesson(lesson, dams, Random(seed));
        final readAt = <String, int>{};
        for (var i = 0; i < exercises.length; i++) {
          final e = exercises[i];
          if (e is ConceptExercise) {
            readAt.putIfAbsent(e.card.id, () => i);
          } else if (e is! MatchExercise) {
            expect(readAt[e.card.id], isNotNull, reason: 'seed $seed: ${e.card.term} checked before read');
          }
        }
        final checked = exercises.where((e) => e.graded && e is! MatchExercise).map((e) => e.card.id).toSet();
        expect(checked, lesson.map((c) => c.id).toSet(), reason: 'seed $seed');
      }
    });

    test('choice questions have 4 distinct options and one right answer', () {
      for (var seed = 0; seed < 50; seed++) {
        for (final e in LessonEngine.buildLesson(dams.sublist(0, 5), dams, Random(seed))) {
          if (e is ChoiceExercise) {
            expect(e.options.toSet().length, 4);
            expect(e.options[e.answerIndex], e.card.term);
            if (e.kind == ChoiceKind.fillBlank) {
              expect(e.prompt, contains('_____'));
              expect(e.prompt.toLowerCase(), isNot(contains(e.card.term.toLowerCase())));
            }
          }
        }
      }
    });

    test('a false statement is never the card\'s own definition', () {
      for (var seed = 0; seed < 50; seed++) {
        for (final e in LessonEngine.buildLesson(dams.sublist(0, 5), dams, Random(seed))) {
          if (e is TrueFalseExercise) {
            expect(e.statement == e.card.definition, e.isTrue);
          }
        }
      }
    });

    test('near-identical definitions are never used as wrong answers', () {
      final twins = [
        card('a', 'Nagarjuna Sagar', 'A major dam on the Krishna River.'),
        card('b', 'Srisailam Dam', 'A major dam on the Krishna River in Andhra.'),
        ...dams,
      ];
      for (var seed = 0; seed < 50; seed++) {
        for (final e in LessonEngine.buildLesson(twins.sublist(0, 4), twins, Random(seed))) {
          if (e is ChoiceExercise && e.card.id == 'a') expect(e.options, isNot(contains('Srisailam Dam')));
          if (e is TrueFalseExercise && e.card.id == 'a' && !e.isTrue) {
            expect(e.statement, isNot(twins[1].definition));
          }
        }
      }
    });

    test('a match round never shows definitions already in order', () {
      for (var seed = 0; seed < 50; seed++) {
        final match = LessonEngine.buildLesson(dams.sublist(0, 5), dams, Random(seed)).whereType<MatchExercise>();
        for (final m in match) {
          expect(List.generate(m.definitionOrder.length, (i) => m.definitionOrder[i] == i).every((x) => x), isFalse);
        }
      }
    });
  });

  group('LessonSession', () {
    List<Exercise> sample() => LessonEngine.buildLesson(dams.sublist(0, 4), dams, Random(1));

    test('a mistake comes back once at the end', () {
      final session = LessonSession(sample());
      final startTotal = session.total;
      while (!session.current.graded) {
        session.next();
      }
      final missed = session.current;
      session.answer(false);
      expect(session.total, startTotal + 1);
      expect(session.mistakes, 1);
      session.next();
      while (!session.isFinished) {
        if (session.current.graded) {
          final isRetryOfMissed = session.current.isRetry && session.current.card.id == missed.card.id;
          session.answer(!isRetryOfMissed); // get the retry wrong too
        }
        session.next();
      }
      expect(session.total, startTotal + 1, reason: 'a retry is not re-queued again');
      expect(session.correct, session.answers - 2);
    });

    test('combo counts consecutive right answers and resets on a miss', () {
      final session = LessonSession(sample());
      final graded = <bool>[true, true, false, true];
      var i = 0;
      while (!session.isFinished && i < graded.length) {
        if (session.current.graded) session.answer(graded[i++]);
        session.next();
      }
      expect(session.bestCombo, 2);
      expect(session.combo, 1);
    });
  });
}
