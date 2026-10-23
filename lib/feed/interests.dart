import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// One interest: broad (no parent) or specific (under a broad one).
@immutable
class Interest {
  final String id;
  final String name;
  final String? parentId;
  final int order;
  const Interest({required this.id, required this.name, this.parentId, this.order = 0});
}

/// Which topics match the reader's interests. A pick matches topics tagged
/// with it; a broad pick also matches its specifics, and a topic tagged only
/// with a specific interest also counts under its broad one.
class InterestMatcher {
  /// Topic → its tags plus their broad parents.
  final Map<String, Set<String>> _topicTags;
  /// The picks plus the specifics under each broad pick.
  final Set<String> _liked;

  InterestMatcher({
    required List<Interest> all,
    required Map<String, Set<String>> topicInterests,
    required Set<String> picks,
  })  : _topicTags = {
          for (final e in topicInterests.entries)
            e.key: {...e.value, for (final id in e.value) ?_parentOf(all, id)},
        },
        _liked = {...picks, for (final i in all) if (i.parentId != null && picks.contains(i.parentId)) i.id};

  static String? _parentOf(List<Interest> all, String id) {
    for (final i in all) {
      if (i.id == id) return i.parentId;
    }
    return null;
  }

  bool get isEmpty => _liked.isEmpty;

  bool matches(String topicId) => _topicTags[topicId]?.any(_liked.contains) ?? false;
}

/// The interest list, the topics' tags and the reader's picks; all kept on
/// the device so the feed can use them offline.
class InterestsRepository {
  final SupabaseClient? _clientArg;
  late final SupabaseClient _client = _clientArg ?? Supabase.instance.client;
  InterestsRepository([SupabaseClient? client]) : _clientArg = client;

  String get _user => _client.auth.currentUser?.id ?? 'anon';

  Future<List<Interest>> all() async {
    final rows = await _cached('interests_all', () async => List<Map<String, dynamic>>.from(
        await _client.from('interests').select('id, name, parent_id, sort_order').order('sort_order', ascending: true)));
    return [
      for (final r in rows)
        Interest(
          id: r['id'] as String,
          name: r['name'] as String,
          parentId: r['parent_id'] as String?,
          order: (r['sort_order'] as num?)?.toInt() ?? 0,
        ),
    ];
  }

  Future<Map<String, Set<String>>> topicInterests() async {
    final rows = await _cached('interests_topics',
        () async => List<Map<String, dynamic>>.from(await _client.from('topic_interests').select('topic_id, interest_id')));
    final out = <String, Set<String>>{};
    for (final r in rows) {
      out.putIfAbsent(r['topic_id'] as String, () => {}).add(r['interest_id'] as String);
    }
    return out;
  }

  Future<Set<String>> mine() async {
    final rows = await _cached('interests_mine_$_user',
        () async => List<Map<String, dynamic>>.from(await _client.from('user_interests').select('interest_id').eq('user_id', _user)));
    return {for (final r in rows) r['interest_id'] as String};
  }

  /// Replaces the reader's picks.
  Future<void> save(Set<String> picks) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('interests_mine_$_user', jsonEncode([for (final id in picks) {'interest_id': id}]));
    final old = await _client.from('user_interests').select('interest_id').eq('user_id', _user);
    final had = {for (final r in old as List) r['interest_id'] as String};
    final gone = had.difference(picks).toList();
    final added = picks.difference(had).toList();
    if (gone.isNotEmpty) await _client.from('user_interests').delete().eq('user_id', _user).inFilter('interest_id', gone);
    if (added.isNotEmpty) await _client.from('user_interests').insert([for (final id in added) {'interest_id': id}]);
  }

  /// The saved copy straight away when there is one (refreshed quietly for
  /// next time), so an offline start doesn't wait on the network; else the
  /// network.
  Future<List<Map<String, dynamic>>> _cached(String key, Future<List<Map<String, dynamic>>> Function() fetch) async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(key);
    if (saved != null) {
      unawaited(fetch()
          .timeout(const Duration(seconds: 8))
          .then((rows) => prefs.setString(key, jsonEncode(rows)))
          .catchError((Object e) {
        debugPrint('Interests: $key not refreshed ($e)');
        return false;
      }));
      return List<Map<String, dynamic>>.from(jsonDecode(saved) as List);
    }
    try {
      final rows = await fetch().timeout(const Duration(seconds: 8));
      await prefs.setString(key, jsonEncode(rows));
      return rows;
    } catch (e) {
      debugPrint('Interests: saved copy of $key ($e)');
      return List<Map<String, dynamic>>.from(jsonDecode(prefs.getString(key) ?? '[]') as List);
    }
  }
}
