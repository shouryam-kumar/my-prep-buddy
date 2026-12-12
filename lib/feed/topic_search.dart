import 'package:supabase_flutter/supabase_flutter.dart';

/// How well a search matched (M9).
enum SearchStrength {
  /// The best topic is clearly what the reader asked for.
  match,

  /// No such topic; the results are the closeby topics we do have.
  closest,
}

class TopicSearchResult {
  final SearchStrength strength;

  /// Topic ids, best first.
  final List<String> topicIds;

  /// How many of [topicIds] (from the start) are real matches; the rest are
  /// closeby topics.
  final int matches;

  /// What was searched for instead, when the query had a misspelt word.
  final String? corrected;

  const TopicSearchResult(this.strength, this.topicIds, {this.matches = 0, this.corrected});
}

/// Search by meaning through the search-topics server function. Returns null
/// when the search can't run (offline, signed out, server error): the picker
/// then shows its plain name matches only.
/// The server's match line (_shared/search.ts, STRONG).
const strongScore = 0.70;

class TopicSearch {
  final Future<Map<String, dynamic>?> Function(String query) _call;

  TopicSearch({Future<Map<String, dynamic>?> Function(String query)? call}) : _call = call ?? _server;

  static Future<Map<String, dynamic>?> _server(String query) async {
    final res = await Supabase.instance.client.functions.invoke('search-topics', body: {'q': query});
    final data = res.data;
    return data is Map ? Map<String, dynamic>.from(data) : null;
  }

  Future<TopicSearchResult?> search(String query) async {
    final q = query.trim();
    if (q.length < 2) return null;
    try {
      final data = await _call(q);
      if (data == null) return null;
      final strength = data['strength'] == 'match' ? SearchStrength.match : SearchStrength.closest;
      final ids = <String>[];
      var matches = 0;
      for (final r in (data['results'] as List? ?? const [])) {
        if (r is! Map || r['topic_id'] is! String) continue;
        final score = r['score'];
        if (strength == SearchStrength.match && score is num && score >= strongScore && matches == ids.length) {
          matches++;
        }
        ids.add(r['topic_id'] as String);
      }
      final corrected = data['corrected'];
      return TopicSearchResult(
        strength,
        ids,
        matches: strength == SearchStrength.match && matches == 0 ? 1 : matches,
        corrected: corrected is String && corrected.trim().isNotEmpty ? corrected.trim() : null,
      );
    } catch (_) {
      return null;
    }
  }
}
