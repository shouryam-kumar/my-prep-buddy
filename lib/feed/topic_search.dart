import 'package:supabase_flutter/supabase_flutter.dart';

/// How well a search matched (M9).
enum SearchStrength {
  /// A topic that is clearly what the reader asked for.
  match,

  /// We don't have it; these are the nearest topics we do have.
  closest,

  /// Nothing close.
  none,
}

class TopicSearchResult {
  final SearchStrength strength;

  /// Topic ids, best first.
  final List<String> topicIds;
  const TopicSearchResult(this.strength, this.topicIds);
}

/// Search by meaning through the search-topics server function. Returns null
/// when the search can't run (offline, signed out, server error): the picker
/// then shows its plain name matches only.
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
      final strength = switch (data['strength']) {
        'match' => SearchStrength.match,
        'closest' => SearchStrength.closest,
        _ => SearchStrength.none,
      };
      final ids = [
        for (final r in (data['results'] as List? ?? const []))
          if (r is Map && r['topic_id'] is String) r['topic_id'] as String,
      ];
      return TopicSearchResult(strength, ids);
    } catch (_) {
      return null;
    }
  }
}
