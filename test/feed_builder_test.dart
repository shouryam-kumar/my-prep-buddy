import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:exam_prep_os/learn/feed_builder.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';
import 'package:exam_prep_os/learn/revision_store.dart';

FeedCard fc(String id, String term, String def) => FeedCard(
      card: LessonCard(id: id, title: term, term: term, definition: def, subtitle: '$term is about $id.'),
      topicId: 't',
      topicName: 'Topic',
      course: 'History',
    );

// Distinct definitions (no shared words), so fair wrong options exist.
final cards = [
  for (var i = 0; i < 40; i++) fc('c$i', 'Term $i', 'w${i}a w${i}b w${i}c'),
];

void main() {
  group('FeedBuilder', () {
    test('due cards come first, each card once, and the feed ends with caught up', () {
      final items = FeedBuilder.build(
        due: [cards[30], cards[31]],
        learned: cards.sublist(0, 10),
        fresh: [...cards.sublist(10, 30), cards[0]],
        rnd: Random(1),
      );
      final posts = items.whereType<CardPost>().toList();
      expect(posts.first.card.card.id, 'c30');
      expect(posts[1].card.card.id, 'c31');
      expect(posts.first.due, isTrue);
      final ids = posts.map((p) => p.card.card.id);
      expect(ids.toSet().length, ids.length);
      expect(items.last, isA<CaughtUpPost>());
      expect(items.length, FeedBuilder.maxPosts + 1);
    });

    test('rhythm: two cards then a quiz, one league nudge', () {
      final items = FeedBuilder.build(due: const [], learned: const [], fresh: cards, rnd: Random(2));
      expect(items[0], isA<CardPost>());
      expect(items[1], isA<CardPost>());
      expect(items[2], isA<QuizPost>());
      expect(items.whereType<LeagueNudgePost>().length, 1);
      for (final q in items.whereType<QuizPost>()) {
        expect(q.quiz.options[q.quiz.answerIndex], q.card.card.term);
      }
    });

    test('a quiz is about a card already shown above it', () {
      final items = FeedBuilder.build(due: const [], learned: const [], fresh: cards, rnd: Random(3));
      final shown = <String>{};
      for (final item in items) {
        if (item is CardPost) shown.add(item.card.card.id);
        if (item is QuizPost) expect(shown, contains(item.card.card.id));
      }
    });

    test('few cards: a short feed, still with an end', () {
      final items = FeedBuilder.build(due: const [], learned: const [], fresh: cards.sublist(0, 2), rnd: Random(4));
      expect(items.whereType<CardPost>().length, 2);
      expect(items.last, isA<CaughtUpPost>());
      expect(FeedBuilder.build(due: const [], learned: const [], fresh: const [], rnd: Random(5)), isEmpty);
    });
  });

  group('CardMemory', () {
    final today = DateTime(2026, 10, 20);
    test('knew spaces reviews out: 1, 3, 7, 16 days', () {
      var m = CardMemory(cardId: 'x', due: today);
      final gaps = <int>[];
      for (var i = 0; i < 4; i++) {
        m = m.knew(today);
        gaps.add(m.intervalDays);
      }
      expect(gaps, [1, 3, 7, 16]);
      expect(m.due, today.add(const Duration(days: 16)));
      expect(m.mastered, isFalse);
      expect(m.knew(today).mastered, isTrue);
    });

    test('again brings it back tomorrow and resets the gap', () {
      final m = CardMemory(cardId: 'x', due: today, intervalDays: 16).again(today);
      expect(m.intervalDays, 1);
      expect(m.due, today.add(const Duration(days: 1)));
      expect(m.isDue(today), isFalse);
      expect(m.isDue(today.add(const Duration(days: 1))), isTrue);
    });

    test('a miss counts as a mistake until the card is mastered', () {
      var m = CardMemory(cardId: 'x', due: today).knew(today);
      expect(m.isMistake, isFalse);
      m = m.again(today);
      expect(m.isMistake, isTrue);
      expect(CardMemory.fromJson('x', m.toJson()).lapses, 1);
      for (var i = 0; i < 5; i++) {
        m = m.knew(today);
      }
      expect(m.mastered, isTrue);
      expect(m.isMistake, isFalse);
    });
  });
}
