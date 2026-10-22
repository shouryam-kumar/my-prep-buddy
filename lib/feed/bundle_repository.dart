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
  final LearnRepository _learn;
  final SupabaseClient _client;

  BundleRepository({LearnRepository? learn, SupabaseClient? client})
      : _learn = learn ?? LearnRepository(),
        _client = client ?? Supabase.instance.client;

  /// Each subject's topics in curriculum order (subjects in their order too).
  /// Retired topics (`is_active = false`) are left out.
  Future<List<List<FeedTopic>>> subjects({bool cachedOnly = false}) async {
    final courses = await _learn.courses(cachedOnly: cachedOnly);
    final retired = await _retiredTopics(cachedOnly: cachedOnly);
    final out = <List<FeedTopic>>[];
    for (final c in courses) {
      try {
        final course = await _learn.loadCourse(c, cachedOnly: cachedOnly);
        final topics = [
          for (final u in course.units)
            if (!retired.contains(u.topicId))
              FeedTopic(id: u.topicId, name: u.name, subject: c.name, section: u.sectionName),
        ];
        if (topics.isNotEmpty) out.add(topics);
      } catch (e) {
        debugPrint('Feed: subject ${c.name} not available ($e)');
      }
    }
    return out;
  }

  /// Ids of retired topics, kept on the device for offline starts.
  Future<Set<String>> _retiredTopics({bool cachedOnly = false}) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'feed_retired_topics';
    if (!cachedOnly) {
      try {
        final rows = await _client.from('topics').select('id').eq('is_active', false).timeout(const Duration(seconds: 8));
        final ids = [for (final r in rows as List) r['id'] as String];
        await prefs.setStringList(key, ids);
        return ids.toSet();
      } catch (e) {
        debugPrint('Feed: retired topics not refreshed ($e)');
      }
    }
    return (prefs.getStringList(key) ?? const []).toSet();
  }

  /// A topic's bundles in teaching order (level, then position). Uses the
  /// copy on the device straight away when there is one, and refreshes it
  /// quietly.
  Future<List<Bundle>> bundles(FeedTopic topic) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'feed_bundles_${topic.id}';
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
    final res = await _client
        .from('card_bundles')
        .select('id, level, position, title, presentation, '
            'knowledge_capsules(id, title, subtitle, glossary_term, glossary_definition, tip_text, image_url, '
            'kind, content, content_status, position_in_bundle)')
        .eq('topic_id', topic.id)
        .eq('status', 'live')
        .order('level', ascending: true)
        .order('position', ascending: true)
        .timeout(const Duration(seconds: 8));
    return List<Map<String, dynamic>>.from(res);
  }

  Future<List<Bundle>> _toBundles(FeedTopic topic, List<Map<String, dynamic>> rows) async {
    final live = [for (final r in rows) ?bundleFromRow(topic, r)];
    if (live.isNotEmpty) return live;
    return Bundle.fallback(topic, await _learn.unitCards(topic.id));
  }
}

/// A `card_bundles` row with its cards; null when it has no cards.
@visibleForTesting
Bundle? bundleFromRow(FeedTopic topic, Map<String, dynamic> row) {
  final cards = List<Map<String, dynamic>>.from((row['knowledge_capsules'] as List?) ?? const [])
    ..sort((a, b) => ((a['position_in_bundle'] as int?) ?? 0).compareTo((b['position_in_bundle'] as int?) ?? 0));
  if (cards.isEmpty) return null;
  final bundleCards = [
    for (final c in cards)
      BundleCard(
        LessonCard.fromCapsule(c),
        // Draft text never shows; the card stays basic until it is live.
        content: c['content_status'] == 'live' ? CardContent.tryParse(c['kind'] as String?, c['content']) : null,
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
