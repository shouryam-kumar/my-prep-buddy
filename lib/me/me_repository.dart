import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// What the Me tab shows besides the streak and total XP (which come from
/// StreakService): who you are, what you read most, and when you studied.
@immutable
class MeSnapshot {
  final String name;
  final String? username;
  final DateTime? joined;
  final int posts;
  final int mocks;

  /// XP earned per day (India's date, yyyy-mm-dd), last 45 days.
  final Map<String, int> xpByDay;

  /// Days with any study (XP from studying, or a card read), last 45 days.
  final Set<String> activeDays;

  /// Broad interest name → cards read, last 30 days (largest first).
  final List<(String, int)> readByInterest;
  final String? topTopic;

  const MeSnapshot({
    this.name = '',
    this.username,
    this.joined,
    this.posts = 0,
    this.mocks = 0,
    this.xpByDay = const {},
    this.activeDays = const {},
    this.readByInterest = const [],
    this.topTopic,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'username': username,
        'joined': joined?.toIso8601String(),
        'posts': posts,
        'mocks': mocks,
        'xpByDay': xpByDay,
        'activeDays': activeDays.toList(),
        'readByInterest': [for (final (n, c) in readByInterest) [n, c]],
        'topTopic': topTopic,
      };

  factory MeSnapshot.fromJson(Map<String, dynamic> j) => MeSnapshot(
        name: j['name'] as String? ?? '',
        username: j['username'] as String?,
        joined: DateTime.tryParse(j['joined'] as String? ?? ''),
        posts: (j['posts'] as num?)?.toInt() ?? 0,
        mocks: (j['mocks'] as num?)?.toInt() ?? 0,
        xpByDay: {for (final e in Map<String, dynamic>.from(j['xpByDay'] as Map? ?? {}).entries) e.key: (e.value as num).toInt()},
        activeDays: {...List<String>.from(j['activeDays'] as List? ?? const [])},
        readByInterest: [for (final x in (j['readByInterest'] as List? ?? const [])) (x[0] as String, (x[1] as num).toInt())],
        topTopic: j['topTopic'] as String?,
      );
}

/// India's date (the server counts days in Asia/Kolkata) as yyyy-mm-dd.
String indiaDay(DateTime t) {
  final d = t.toUtc().add(const Duration(hours: 5, minutes: 30));
  return '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}

/// Counts reads per broad interest. [readTopics] has one topic id per card
/// read; [topicInterests] maps a topic to its interests as (name, parent
/// name or null). A topic tagged with several broad interests counts once
/// for each.
@visibleForTesting
List<(String, int)> countByInterest(List<String> readTopics, Map<String, List<(String, String?)>> topicInterests) {
  final counts = <String, int>{};
  for (final t in readTopics) {
    final broad = {for (final (name, parent) in topicInterests[t] ?? const <(String, String?)>[]) parent ?? name};
    for (final b in broad) {
      counts.update(b, (n) => n + 1, ifAbsent: () => 1);
    }
  }
  return counts.entries.map((e) => (e.key, e.value)).toList()..sort((a, b) => b.$2.compareTo(a.$2));
}

/// Loads the Me tab's data for the signed-in user; the last copy is kept on
/// the device so the tab opens offline.
class MeRepository {
  final SupabaseClient _client;
  MeRepository([SupabaseClient? client]) : _client = client ?? Supabase.instance.client;

  String? get _user => _client.auth.currentUser?.id;
  String get _key => 'me_snapshot_${_user ?? 'anon'}';

  Future<MeSnapshot?> cached() async {
    final saved = (await SharedPreferences.getInstance()).getString(_key);
    return saved == null ? null : MeSnapshot.fromJson(Map<String, dynamic>.from(jsonDecode(saved) as Map));
  }

  Future<MeSnapshot> load() async {
    final user = _user;
    if (user == null) return const MeSnapshot();
    final since45 = DateTime.now().toUtc().subtract(const Duration(days: 45)).toIso8601String();
    final since30 = DateTime.now().toUtc().subtract(const Duration(days: 30));

    final results = await Future.wait(<Future<dynamic>>[
      _client.from('profiles').select('full_name, username, created_at').eq('id', user).maybeSingle(),
      _client.from('forum_posts').select('id').eq('user_id', user),
      _client.from('tests').select('id').eq('user_id', user).gt('time_taken_seconds', 0),
      _client.from('xp_events').select('amount, source, created_at').eq('user_id', user).gte('created_at', since45),
      _client
          .from('card_reads')
          .select('first_read_at, last_read_at, reads, knowledge_capsules(topic_id, topics(name))')
          .eq('user_id', user)
          .gte('last_read_at', since45),
    ]).timeout(const Duration(seconds: 10));

    final profile = results[0] as Map<String, dynamic>?;
    final xpRows = List<Map<String, dynamic>>.from(results[3] as List);
    final readRows = List<Map<String, dynamic>>.from(results[4] as List);

    final xpByDay = <String, int>{};
    final active = <String>{};
    for (final r in xpRows) {
      final at = DateTime.parse(r['created_at'] as String);
      final amount = (r['amount'] as num).toInt();
      // Spending (a streak freeze) isn't earning.
      if (amount > 0) xpByDay.update(indiaDay(at), (n) => n + amount, ifAbsent: () => amount);
      // Opening the app (the old daily bonus) or buying a freeze isn't studying.
      if (!const {'daily_open', 'streak_freeze'}.contains(r['source'])) active.add(indiaDay(at));
    }

    final readTopics = <String>[];
    final topicName = <String, String>{};
    final perTopic = <String, int>{};
    for (final r in readRows) {
      active.add(indiaDay(DateTime.parse(r['first_read_at'] as String)));
      final last = DateTime.parse(r['last_read_at'] as String);
      active.add(indiaDay(last));
      final card = r['knowledge_capsules'] as Map?;
      final topic = card?['topic_id'] as String?;
      if (topic == null || last.isBefore(since30)) continue;
      readTopics.add(topic);
      topicName[topic] = ((card?['topics'] as Map?)?['name'] as String?) ?? '';
      perTopic.update(topic, (n) => n + 1, ifAbsent: () => 1);
    }

    var byInterest = const <(String, int)>[];
    if (readTopics.isNotEmpty) {
      final tags = await _client
          .from('topic_interests')
          .select('topic_id, interests(name, parent:parent_id(name))')
          .inFilter('topic_id', readTopics.toSet().toList());
      final map = <String, List<(String, String?)>>{};
      for (final t in tags as List) {
        final i = t['interests'] as Map?;
        if (i == null) continue;
        map.putIfAbsent(t['topic_id'] as String, () => []).add((i['name'] as String, (i['parent'] as Map?)?['name'] as String?));
      }
      byInterest = countByInterest(readTopics, map);
    }
    final top = perTopic.entries.isEmpty ? null : (perTopic.entries.toList()..sort((a, b) => b.value.compareTo(a.value))).first;

    final snap = MeSnapshot(
      name: (profile?['full_name'] as String?)?.trim() ?? '',
      username: profile?['username'] as String?,
      joined: DateTime.tryParse(profile?['created_at'] as String? ?? ''),
      posts: (results[1] as List).length,
      mocks: (results[2] as List).length,
      xpByDay: xpByDay,
      activeDays: active,
      readByInterest: byInterest,
      topTopic: top == null ? null : topicName[top.key],
    );
    try {
      await (await SharedPreferences.getInstance()).setString(_key, jsonEncode(snap.toJson()));
    } catch (e) {
      debugPrint('Me: not saved ($e)');
    }
    return snap;
  }
}
