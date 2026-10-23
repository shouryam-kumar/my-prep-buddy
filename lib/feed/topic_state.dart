import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/services/streak_service.dart';

/// The result of answering a quiz question.
class QuizResult {
  final bool correct;
  final int answer;
  final int xp;
  /// Marked on the device (offline, or a sample card): no XP, not recorded.
  final bool local;
  const QuizResult({required this.correct, required this.answer, this.xp = 0, this.local = false});
}

/// The reader's level in each topic and the topics they've hidden, from
/// user_topic_state (migration m6_levels), kept on the device. Answers and
/// level checks are marked by the server; offline (or for the card samples)
/// they're marked here and earn nothing.
class TopicState {
  final SupabaseClient? _client;
  final Map<String, int> levels = {};
  final Set<String> hidden = {};

  TopicState({SupabaseClient? client, bool offline = false}) : _client = offline ? null : (client ?? Supabase.instance.client);

  String get _key => 'feed_topic_state_${_client?.auth.currentUser?.id ?? 'anon'}';

  int levelOf(String topicId) => levels[topicId] ?? 1;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key);
    if (saved != null) _apply(List<Map<String, dynamic>>.from(jsonDecode(saved) as List));
    final client = _client;
    if (client == null || client.auth.currentUser == null) return;
    final refresh = _refresh(client, prefs);
    // With a saved copy, start from it and let the refresh land when it can
    // (offline starts don't wait on the network).
    if (saved == null) await refresh;
  }

  Future<void> _refresh(SupabaseClient client, SharedPreferences prefs) async {
    try {
      final rows = List<Map<String, dynamic>>.from(await client
          .from('user_topic_state')
          .select('topic_id, level, status')
          .eq('user_id', client.auth.currentUser!.id)
          .timeout(const Duration(seconds: 8)));
      _apply(rows);
      await prefs.setString(_key, jsonEncode(rows));
    } catch (e) {
      debugPrint('Topics: levels from the saved copy ($e)');
    }
  }

  /// Keeps the saved copy in step with changes made here (a level passed, a
  /// topic hidden), since the next start reads it first.
  Future<void> _save() async {
    final rows = [
      for (final id in {...levels.keys, ...hidden})
        {'topic_id': id, 'level': levelOf(id), 'status': hidden.contains(id) ? 'hidden' : 'active'},
    ];
    await (await SharedPreferences.getInstance()).setString(_key, jsonEncode(rows));
  }

  void _apply(List<Map<String, dynamic>> rows) {
    levels.clear();
    hidden.clear();
    for (final r in rows) {
      levels[r['topic_id'] as String] = (r['level'] as num?)?.toInt() ?? 1;
      if (r['status'] == 'hidden') hidden.add(r['topic_id'] as String);
    }
  }

  /// "Not interested": the topic stops coming up in For you.
  Future<void> hide(String topicId) async {
    hidden.add(topicId);
    await _save();
    try {
      await _client?.rpc('set_topic_status', params: {'p_topic_id': topicId, 'p_status': 'hidden'});
    } catch (e) {
      debugPrint('Topics: hide not saved ($e)');
    }
  }

  /// Marks an answer. The server records it and pays +5 XP for a first
  /// right answer; offline or for sample cards it's marked here.
  Future<QuizResult> answer(BundleCard card, int question, int option) async {
    final local = QuizResult(correct: option == card.content!.quiz[question].answer, answer: card.content!.quiz[question].answer, local: true);
    final client = _client;
    if (client == null || !_isCardId(card.id)) return local;
    try {
      final rows = await client
          .rpc('record_quiz_answer', params: {'p_card_id': card.id, 'p_question': question, 'p_option': option})
          .timeout(const Duration(seconds: 8));
      final row = (rows as List).first as Map<String, dynamic>;
      StreakService.instance?.setTotalXp((row['total_xp'] as num).toInt());
      return QuizResult(correct: row['correct'] == true, answer: (row['answer'] as num).toInt(), xp: (row['xp'] as num).toInt());
    } catch (e) {
      debugPrint('Topics: answer marked on the device ($e)');
      return local;
    }
  }

  /// After the 3 questions of a level check: the server moves the topic up a
  /// level when at least 2 were right. Returns (passed, level).
  Future<(bool, int)> completeCheck(FeedTopic topic, List<BundleCard> cards, {required int rightHere}) async {
    final level = levelOf(topic.id);
    final client = _client;
    if (client == null || cards.any((c) => !_isCardId(c.id))) {
      // Samples or offline: decided here, not saved.
      return (rightHere >= 2, rightHere >= 2 ? level + 1 : level);
    }
    try {
      final rows = await client.rpc('complete_level_check',
          params: {'p_topic_id': topic.id, 'p_card_ids': [for (final c in cards) c.id]}).timeout(const Duration(seconds: 8));
      final row = (rows as List).first as Map<String, dynamic>;
      final passed = row['passed'] == true;
      final next = (row['level'] as num).toInt();
      levels[topic.id] = next;
      await _save();
      return (passed, next);
    } catch (e) {
      debugPrint('Topics: level check not saved ($e)');
      return (false, level);
    }
  }

  static bool _isCardId(String id) =>
      RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$').hasMatch(id);
}
