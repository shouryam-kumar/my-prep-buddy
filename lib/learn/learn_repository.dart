import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:exam_prep_os/learn/lesson_engine.dart';

/// Card images are stored as paths in the `capsule_graphics` bucket (some
/// rows hold a full URL instead); this returns a loadable URL either way.
String capsuleImageUrl(String path) {
  var p = path.trim();
  if (p.contains('/capsule_graphics/')) p = p.split('/capsule_graphics/').last;
  return p.startsWith('http') ? p : Supabase.instance.client.storage.from('capsule_graphics').getPublicUrl(p);
}

/// A unit on the path: one leaf topic, cut into lessons.
class LearnUnit {
  final String topicId;
  final String name;
  final String? sectionName;
  final int cardCount;
  /// Best stars per finished lesson index.
  final Map<int, int> stars;
  final DateTime? lastStudied;

  const LearnUnit({
    required this.topicId,
    required this.name,
    required this.sectionName,
    required this.cardCount,
    required this.stars,
    this.lastStudied,
  });

  int get lessonCount => cardCount == 0
      ? 0
      : LessonEngine.splitIntoLessons(List.generate(cardCount, (i) => LessonCard(id: '$i', title: ''))).length;
  int get lessonsDone => stars.keys.where((i) => i < lessonCount).length;
  bool get isDone => lessonCount > 0 && lessonsDone >= lessonCount;
  /// Lessons inside a unit go in order: the first one not yet finished.
  int get nextLesson => List.generate(lessonCount, (i) => i).firstWhere((i) => !stars.containsKey(i), orElse: () => 0);
}

class LearnCourse {
  final String id;
  final String name;
  final List<LearnUnit> units;

  const LearnCourse({required this.id, required this.name, required this.units});

  int get lessonCount => units.fold(0, (n, u) => n + u.lessonCount);
  int get lessonsDone => units.fold(0, (n, u) => n + u.lessonsDone);
  double get progress => lessonCount == 0 ? 0 : lessonsDone / lessonCount;

  /// The suggested unit: where the learner last left off if it isn't finished,
  /// else the first unfinished unit after it, else the first unfinished one.
  int get suggestedUnit {
    if (units.isEmpty) return 0;
    var last = -1;
    DateTime? lastAt;
    for (var i = 0; i < units.length; i++) {
      final at = units[i].lastStudied;
      if (at != null && (lastAt == null || at.isAfter(lastAt))) {
        lastAt = at;
        last = i;
      }
    }
    if (last >= 0 && !units[last].isDone) return last;
    for (var i = last + 1; i < units.length; i++) {
      if (!units[i].isDone) return i;
    }
    final firstOpen = units.indexWhere((u) => !u.isDone);
    return firstOpen < 0 ? 0 : firstOpen;
  }
}

class CourseSummary {
  final String id;
  final String name;
  const CourseSummary(this.id, this.name);
}

class LessonResult {
  final int xpAwarded;
  final int stars;
  final bool firstTime;
  final int streak;
  const LessonResult({required this.xpAwarded, required this.stars, required this.firstTime, this.streak = 0});
}

/// Loads the Learn path from Supabase and keeps a copy on the device so the
/// path and already-opened units work offline.
class LearnRepository {
  static const _gaGsName = 'GA & GS';
  final SupabaseClient _client;

  LearnRepository([SupabaseClient? client]) : _client = client ?? Supabase.instance.client;

  String get _userId => _client.auth.currentUser?.id ?? 'anon';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  Future<String?> selectedCourseId() async => (await _prefs).getString('learn_course_$_userId');

  Future<void> selectCourse(String id) async => (await _prefs).setString('learn_course_$_userId', id);

  /// GA & GS subjects that have cards, in curriculum order.
  Future<List<CourseSummary>> courses({bool cachedOnly = false}) async {
    return _cached('learn_courses', cachedOnly: cachedOnly, (json) => (json as List).map((c) => CourseSummary(c['id'], c['name'])).toList(),
        () async {
      final root = await _client.from('topics').select('id').eq('name', _gaGsName).isFilter('parent_id', null).single();
      final rows = await _client
          .from('topics')
          .select('id, name, sort_order')
          .eq('parent_id', root['id'])
          .order('sort_order', ascending: true, nullsFirst: false)
          .order('name', ascending: true);
      final withCards = <Map<String, dynamic>>[];
      for (final row in rows) {
        if (await _hasCards(row['id'] as String)) withCards.add({'id': row['id'], 'name': row['name']});
      }
      return withCards;
    });
  }

  Future<bool> _hasCards(String courseId) async {
    final ids = await _descendantLeafIds(courseId);
    if (ids.isEmpty) return false;
    final res = await _client.from('knowledge_capsules').select('id').inFilter('topic_id', ids).limit(1);
    return (res as List).isNotEmpty;
  }

  Future<List<String>> _descendantLeafIds(String courseId) async {
    final children = await _client.from('topics').select('id').eq('parent_id', courseId);
    final ids = (children as List).map((c) => c['id'] as String).toList();
    if (ids.isEmpty) return const [];
    final grandchildren = await _client.from('topics').select('id, parent_id').inFilter('parent_id', ids);
    final parents = (grandchildren as List).map((g) => g['parent_id'] as String).toSet();
    return [
      ...ids.where((id) => !parents.contains(id)),
      ...grandchildren.map((g) => g['id'] as String),
    ];
  }

  /// A course's units in curriculum order with the learner's progress.
  Future<LearnCourse> loadCourse(CourseSummary course, {bool cachedOnly = false}) async {
    if (!cachedOnly) await flushPending();
    final structure = await _cached('learn_course_${course.id}', cachedOnly: cachedOnly, (json) => List<Map<String, dynamic>>.from(json as List),
        () async {
      final children = List<Map<String, dynamic>>.from(await _client
          .from('topics')
          .select('id, name, sort_order')
          .eq('parent_id', course.id)
          .order('sort_order', ascending: true, nullsFirst: false)
          .order('name', ascending: true));
      final grandchildren = children.isEmpty
          ? <Map<String, dynamic>>[]
          : List<Map<String, dynamic>>.from(await _client
              .from('topics')
              .select('id, name, parent_id, sort_order')
              .inFilter('parent_id', children.map((c) => c['id']).toList())
              .order('sort_order', ascending: true, nullsFirst: false)
              .order('name', ascending: true));

      // Units in order: a section's leaves, or the child itself if it is a leaf.
      final units = <Map<String, dynamic>>[];
      for (final child in children) {
        final leaves = grandchildren.where((g) => g['parent_id'] == child['id']).toList();
        if (leaves.isEmpty) {
          units.add({'id': child['id'], 'name': child['name'], 'section': null});
        } else {
          for (final leaf in leaves) {
            units.add({'id': leaf['id'], 'name': leaf['name'], 'section': child['name']});
          }
        }
      }
      final counts = <String, int>{};
      final cards = await _client
          .from('knowledge_capsules')
          .select('topic_id')
          .inFilter('topic_id', units.map((u) => u['id']).toList());
      for (final c in cards as List) {
        counts.update(c['topic_id'] as String, (n) => n + 1, ifAbsent: () => 1);
      }
      return [
        for (final u in units)
          if ((counts[u['id']] ?? 0) > 0) {...u, 'cards': counts[u['id']]},
      ];
    });

    final progress = await _progress(structure.map((u) => u['id'] as String).toList(), cachedOnly: cachedOnly);
    return LearnCourse(
      id: course.id,
      name: course.name,
      units: [
        for (final u in structure)
          LearnUnit(
            topicId: u['id'] as String,
            name: u['name'] as String,
            sectionName: u['section'] as String?,
            cardCount: u['cards'] as int,
            stars: {
              for (final p in progress.where((p) => p['topic_id'] == u['id']))
                p['lesson_index'] as int: p['stars'] as int,
            },
            lastStudied: progress
                .where((p) => p['topic_id'] == u['id'] && p['last_completed_at'] != null)
                .map((p) => DateTime.parse(p['last_completed_at'] as String))
                .fold<DateTime?>(null, (a, b) => a == null || b.isAfter(a) ? b : a),
          ),
      ],
    );
  }

  Future<List<Map<String, dynamic>>> _progress(List<String> topicIds, {bool cachedOnly = false}) async {
    if (topicIds.isEmpty) return const [];
    return _cached('learn_progress_${_userId}_${topicIds.first}', cachedOnly: cachedOnly, (json) => List<Map<String, dynamic>>.from(json as List),
        () async {
      final rows = await _client
          .from('lesson_progress')
          .select('topic_id, lesson_index, stars, last_completed_at')
          .eq('user_id', _userId)
          .inFilter('topic_id', topicIds);
      return List<Map<String, dynamic>>.from(rows);
    });
  }

  /// A unit's cards in order (cached, so a started unit works offline).
  /// Cards rarely change, so a saved copy is used straight away (and quietly
  /// refreshed); the network is only awaited the first time.
  Future<List<LessonCard>> unitCards(String topicId) async {
    try {
      final saved = await _cached('learn_cards_$topicId', (json) => List<Map<String, dynamic>>.from(json as List),
          () async => null, cachedOnly: true);
      unawaited(_fetchUnitCards(topicId).catchError((_) => const <LessonCard>[]));
      return saved.map(LessonCard.fromCapsule).toList();
    } catch (_) {
      return _fetchUnitCards(topicId);
    }
  }

  Future<List<LessonCard>> _fetchUnitCards(String topicId) async {
    final rows = await _cached('learn_cards_$topicId', (json) => List<Map<String, dynamic>>.from(json as List), () async {
      final res = await _client
          .from('knowledge_capsules')
          .select('id, title, subtitle, glossary_term, glossary_definition, tip_text, image_url')
          .eq('topic_id', topicId)
          .order('sort_order', ascending: true);
      return List<Map<String, dynamic>>.from(res);
    });
    return rows.map(LessonCard.fromCapsule).toList();
  }

  /// Saves a finished lesson. Offline, the result is queued on the device and
  /// sent by [flushPending] later; this then returns null.
  Future<LessonResult?> completeLesson({
    required String topicId,
    required int lessonIndex,
    required int correct,
    required int attempts,
  }) async {
    final params = {
      'p_topic_id': topicId,
      'p_lesson_index': lessonIndex,
      'p_correct': correct,
      'p_attempts': attempts,
    };
    try {
      return await _sendCompletion(params);
    } catch (e) {
      debugPrint('Learn: queueing lesson result offline ($e)');
      final prefs = await _prefs;
      final pending = prefs.getStringList(_pendingKey) ?? [];
      await prefs.setStringList(_pendingKey, [...pending, jsonEncode(params)]);
      return null;
    }
  }

  String get _pendingKey => 'learn_pending_$_userId';

  Future<LessonResult> _sendCompletion(Map<String, dynamic> params) async {
    final rows = await _client.rpc('complete_lesson', params: params).timeout(const Duration(seconds: 10));
    final row = (rows as List).first as Map<String, dynamic>;
    return LessonResult(
      xpAwarded: row['xp_awarded'] as int,
      stars: row['stars'] as int,
      firstTime: row['first_time'] as bool,
      streak: (row['streak'] as num?)?.toInt() ?? 0,
    );
  }

  /// Sends lesson results saved while offline. Stops at the first failure.
  Future<void> flushPending() async {
    final prefs = await _prefs;
    final pending = prefs.getStringList(_pendingKey) ?? [];
    while (pending.isNotEmpty) {
      try {
        await _sendCompletion(Map<String, dynamic>.from(jsonDecode(pending.first) as Map));
      } catch (e) {
        debugPrint('Learn: pending results still queued ($e)');
        break;
      }
      pending.removeAt(0);
      await prefs.setStringList(_pendingKey, pending);
    }
  }

  /// Cards the learner got wrong, to come back in revision (used by the feed
  /// in M4). Due the next day.
  Future<void> addMistakes(Iterable<String> cardIds) async {
    if (cardIds.isEmpty) return;
    final prefs = await _prefs;
    final key = 'learn_mistakes_$_userId';
    final due = DateTime.now().add(const Duration(days: 1)).toIso8601String().split('T').first;
    final saved = Map<String, dynamic>.from(jsonDecode(prefs.getString(key) ?? '{}') as Map);
    for (final id in cardIds) {
      saved[id] = due;
    }
    await prefs.setString(key, jsonEncode(saved));
  }

  /// Network first; on failure fall back to the last copy saved on the device.
  Future<T> _cached<T>(String key, T Function(dynamic json) decode, Future<Object?> Function() fetch,
      {bool cachedOnly = false}) async {
    final prefs = await _prefs;
    if (cachedOnly) {
      final saved = prefs.getString(key);
      if (saved == null) throw StateError('Nothing saved for $key');
      return decode(jsonDecode(saved));
    }
    try {
      final fresh = await fetch().timeout(const Duration(seconds: 8));
      await prefs.setString(key, jsonEncode(fresh));
      return decode(jsonDecode(jsonEncode(fresh)));
    } catch (e) {
      final saved = prefs.getString(key);
      if (saved == null) rethrow;
      debugPrint('Learn: using cached $key ($e)');
      return decode(jsonDecode(saved));
    }
  }
}
