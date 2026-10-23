import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:exam_prep_os/feed/card_content.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/learn/learn_repository.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';

/// Loads subjects, topics and bundles for the feed. Live bundles come from
/// `card_bundles`; a topic without any yet is cut into fallback bundles from
/// its cards in order. Both are kept on the device, so a topic once seen
/// works offline.
class BundleRepository {
  final LearnRepository? _learnArg;
  final SupabaseClient? _clientArg;
  // Made on first use, so a test can subclass this without Supabase.
  late final LearnRepository _learn = _learnArg ?? LearnRepository();
  late final SupabaseClient _client = _clientArg ?? Supabase.instance.client;

  /// Include draft bundles and draft card text (the owner's preview on the
  /// hidden design page); readers only ever get live ones.
  final bool drafts;

  BundleRepository({LearnRepository? learn, SupabaseClient? client, this.drafts = false})
      : _learnArg = learn,
        _clientArg = client;

  /// Each subject's topics: first those with a starter order (the order new
  /// topics start in For you, set by the content work), then the rest in
  /// curriculum order. Retired topics (`is_active = false`) are left out.
  Future<List<List<FeedTopic>>> subjects({bool cachedOnly = false}) async {
    final courses = await _learn.courses(cachedOnly: cachedOnly);
    final (retired, starter) = await _topicFlags(cachedOnly: cachedOnly);
    final out = <List<FeedTopic>>[];
    // The subjects load together, not one after another (first launch speed).
    final loaded = await Future.wait([
      for (final c in courses)
        _learn.loadCourse(c, cachedOnly: cachedOnly).then<LearnCourse?>((course) => course).catchError((Object e) {
          debugPrint('Feed: subject ${c.name} not available ($e)');
          return null;
        }),
    ]);
    for (var i = 0; i < courses.length; i++) {
      final course = loaded[i];
      if (course == null) continue;
      final topics = [
        for (final u in course.units)
          if (!retired.contains(u.topicId))
            FeedTopic(id: u.topicId, name: u.name, subject: courses[i].name, section: u.sectionName),
      ];
      if (topics.isNotEmpty) out.add(sortByStarter(topics, starter));
    }
    return out;
  }

  /// Retired topic ids and each topic's starter order, kept on the device
  /// for offline starts.
  Future<(Set<String>, Map<String, int>)> _topicFlags({bool cachedOnly = false}) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'feed_topic_flags';
    var rows = <Map<String, dynamic>>[];
    if (!cachedOnly) {
      try {
        rows = List<Map<String, dynamic>>.from(await _client
            .from('topics')
            .select('id, is_active, starter_order')
            .or('is_active.eq.false,starter_order.not.is.null')
            .timeout(const Duration(seconds: 8)));
        await prefs.setString(key, jsonEncode(rows));
      } catch (e) {
        debugPrint('Feed: topic flags not refreshed ($e)');
        rows = [];
      }
    }
    if (rows.isEmpty) rows = List<Map<String, dynamic>>.from(jsonDecode(prefs.getString(key) ?? '[]') as List);
    return (
      {for (final r in rows) if (r['is_active'] == false) r['id'] as String},
      {for (final r in rows) if (r['starter_order'] != null) r['id'] as String: (r['starter_order'] as num).toInt()},
    );
  }

  /// A topic's bundles in teaching order (level, then position). Uses the
  /// copy on the device straight away when there is one, and refreshes it
  /// quietly.
  Future<List<Bundle>> bundles(FeedTopic topic) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'feed_bundles_${drafts ? 'draft_' : ''}${topic.id}';
    final saved = prefs.getString(key);
    if (saved != null) {
      unawaited(_fetchLive(topic).then((rows) => prefs.setString(key, jsonEncode(rows))).catchError((_) => false));
      return _toBundles(topic, List<Map<String, dynamic>>.from(jsonDecode(saved) as List));
    }
    try {
      final rows = await _fetchLive(topic);
      await prefs.setString(key, jsonEncode(rows));
      return _toBundles(topic, rows);
    } catch (e) {
      debugPrint('Feed: live bundles for ${topic.name} not loaded ($e)');
      return _toBundles(topic, const []);
    }
  }

  Future<List<Map<String, dynamic>>> _fetchLive(FeedTopic topic) async {
    var query = _client
        .from('card_bundles')
        .select('id, level, position, title, presentation, '
            'knowledge_capsules(id, title, subtitle, glossary_term, glossary_definition, tip_text, image_url, '
            'kind, content, content_status, position_in_bundle)')
        .eq('topic_id', topic.id);
    if (!drafts) query = query.eq('status', 'live');
    final res = await query
        .order('level', ascending: true)
        .order('position', ascending: true)
        .timeout(const Duration(seconds: 8));
    return List<Map<String, dynamic>>.from(res);
  }

  Future<List<Bundle>> _toBundles(FeedTopic topic, List<Map<String, dynamic>> rows) async {
    final live = [for (final r in rows) ?bundleFromRow(topic, r, drafts: drafts)];
    if (live.isNotEmpty) return live;
    return Bundle.fallback(topic, await _learn.unitCards(topic.id));
  }
}

/// Topics with a starter order first (in that order), then the rest as they
/// were.
@visibleForTesting
List<FeedTopic> sortByStarter(List<FeedTopic> topics, Map<String, int> starter) {
  final ranked = [for (final t in topics) if (starter.containsKey(t.id)) t]..sort((a, b) => starter[a.id]!.compareTo(starter[b.id]!));
  return [...ranked, for (final t in topics) if (!starter.containsKey(t.id)) t];
}

/// A `card_bundles` row with its cards; null when it has no cards.
@visibleForTesting
Bundle? bundleFromRow(FeedTopic topic, Map<String, dynamic> row, {bool drafts = false}) {
  final cards = List<Map<String, dynamic>>.from((row['knowledge_capsules'] as List?) ?? const [])
    ..sort((a, b) => ((a['position_in_bundle'] as int?) ?? 0).compareTo((b['position_in_bundle'] as int?) ?? 0));
  if (cards.isEmpty) return null;
  final bundleCards = [
    for (final c in cards)
      BundleCard(
        LessonCard.fromCapsule(c),
        // Draft text never shows to readers; the card stays basic until it
        // is live (the owner's preview shows drafts).
        content: drafts || c['content_status'] == 'live' ? CardContent.tryParse(c['kind'] as String?, c['content']) : null,
      ),
  ];
  var presentation = switch (row['presentation']) {
    'deck' => BundlePresentation.deck,
    'story' => BundlePresentation.story,
    _ => BundlePresentation.feed,
  };
  // A deck or story needs every card's deck/story text; until then the
  // bundle shows as ordinary cards.
  final needs = presentation == BundlePresentation.deck ? CardKind.deck : CardKind.story;
  if (presentation != BundlePresentation.feed && bundleCards.any((c) => c.kind != needs)) {
    presentation = BundlePresentation.feed;
  }
  return Bundle(
    id: row['id'] as String,
    topic: topic,
    level: (row['level'] as int?) ?? 1,
    position: (row['position'] as int?) ?? 1,
    title: (row['title'] as String?) ?? topic.name,
    presentation: presentation,
    cards: bundleCards,
  );
}
