import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:exam_prep_os/learn/feed_builder.dart';
import 'package:exam_prep_os/learn/learn_repository.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';
import 'package:exam_prep_os/learn/revision_store.dart';

/// The lesson pinned at the top of the feed.
class PinnedLesson {
  final LearnUnit unit;
  final int lessonIndex;
  final String courseName;
  final List<LessonCard> cards;
  const PinnedLesson({required this.unit, required this.lessonIndex, required this.courseName, required this.cards});
}

class FeedData {
  final PinnedLesson? pinned;
  final List<FeedItem> items;
  final int dueCount;
  final List<FeedCard> dueCards;
  const FeedData({this.pinned, this.items = const [], this.dueCount = 0, this.dueCards = const []});
}

/// Collects the cards for the Home feed and stories from the Learn path
/// (cached, so it works offline once loaded) and the revision store.
class FeedRepository {
  final LearnRepository _learn;
  final SupabaseClient _client;

  FeedRepository({LearnRepository? learn, SupabaseClient? client})
      : _learn = learn ?? LearnRepository(),
        _client = client ?? Supabase.instance.client;

  Future<FeedData> load({bool cachedOnly = false}) async {
    final courses = await _learn.courses(cachedOnly: cachedOnly);
    if (courses.isEmpty) return const FeedData();
    final wanted = await _learn.selectedCourseId();
    final summary = courses.firstWhere((c) => c.id == wanted, orElse: () => courses.first);
    final course = await _learn.loadCourse(summary, cachedOnly: cachedOnly);
    if (course.units.isEmpty) return const FeedData();

    FeedCard toFeed(LessonCard card, LearnUnit unit) =>
        FeedCard(card: card, topicId: unit.topicId, topicName: unit.name, course: course.name);

    // Learned: cards from lessons already finished (most recent units first).
    final started = course.units.where((u) => u.lessonsDone > 0).toList()
      ..sort((a, b) => (b.lastStudied ?? DateTime(0)).compareTo(a.lastStudied ?? DateTime(0)));
    final learned = <FeedCard>[];
    for (final unit in started.take(4)) {
      final lessons = LessonEngine.splitIntoLessons(await _cards(unit.topicId));
      for (final i in unit.stars.keys.where((i) => i < lessons.length)) {
        learned.addAll(lessons[i].map((c) => toFeed(c, unit)));
      }
    }

    // Fresh: the suggested unit, then the next few units in the path.
    final suggested = course.suggestedUnit;
    final fresh = <FeedCard>[];
    PinnedLesson? pinned;
    for (var i = suggested; i < min(course.units.length, suggested + 4); i++) {
      final unit = course.units[i];
      final cards = await _cards(unit.topicId);
      if (i == suggested) {
        final lessons = LessonEngine.splitIntoLessons(cards);
        final next = unit.isDone ? 0 : unit.nextLesson;
        if (lessons.isNotEmpty) {
          pinned = PinnedLesson(unit: unit, lessonIndex: next, courseName: course.name, cards: lessons[next]);
        }
      }
      fresh.addAll(cards.map((c) => toFeed(c, unit)));
    }

    final due = await _dueCards(cachedOnly: cachedOnly);
    final items = FeedBuilder.build(due: due, learned: learned, fresh: fresh, rnd: Random());
    return FeedData(pinned: pinned, items: items, dueCount: due.length, dueCards: due);
  }

  Future<List<LessonCard>> _cards(String topicId) async {
    try {
      return await _learn.unitCards(topicId);
    } catch (_) {
      return const [];
    }
  }

  /// Cards due for revision, with their topic names. Cached for offline use.
  Future<List<FeedCard>> _dueCards({bool cachedOnly = false}) async {
    final ids = await RevisionStore.instance.dueIds();
    return cardsByIds(ids, cachedOnly: cachedOnly);
  }

  /// Cards by id, in the order given, with their topic names. Each card is
  /// kept on the device once fetched; ones never fetched are skipped offline.
  Future<List<FeedCard>> cardsByIds(List<String> ids, {bool cachedOnly = false}) async {
    if (ids.isEmpty) return const [];
    final prefs = await SharedPreferences.getInstance();
    const key = 'feed_due_cards';
    final saved = Map<String, dynamic>.from(jsonDecode(prefs.getString(key) ?? '{}') as Map);
    final missing = ids.where((id) => !saved.containsKey(id)).toList();
    if (missing.isNotEmpty && !cachedOnly) {
      try {
        for (var i = 0; i < missing.length; i += 60) {
          final res = await _client
              .from('knowledge_capsules')
              .select('id, title, subtitle, glossary_term, glossary_definition, tip_text, image_url, topic_id, topics(name)')
              .inFilter('id', missing.skip(i).take(60).toList())
              .timeout(const Duration(seconds: 8));
          for (final r in res as List) {
            saved[r['id'] as String] = r;
          }
        }
        await prefs.setString(key, jsonEncode(saved));
      } catch (e) {
        debugPrint('Feed: cards offline ($e)');
      }
    }
    final rows = [for (final id in ids) if (saved[id] != null) Map<String, dynamic>.from(saved[id] as Map)];
    return [
      for (final r in rows)
        FeedCard(
          card: LessonCard.fromCapsule(r),
          topicId: r['topic_id'] as String,
          topicName: (r['topics'] as Map?)?['name'] as String? ?? '',
          course: '',
        ),
    ];
  }
}
