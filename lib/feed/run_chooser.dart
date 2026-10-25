import 'package:exam_prep_os/feed/feed_models.dart';

/// Picks the topic for each "For you" run (M6.6b, the feed logic decided
/// 22 Oct):
///   * up to 3 active topics; most runs continue one of them,
///   * about 1 run in 4 starts a new topic (the next in its subject's
///     starter order), and a new topic starts whenever fewer than 3 are
///     active; when a 4th starts, the one used longest ago is paused,
///   * subjects take turns: a run avoids the previous run's subject when it
///     can,
///   * hidden and finished topics never come up,
///   * a new topic prefers one matching the reader's interests among the
///     next few in starter order (so it stays easy-first and in rotation);
///     the very first run looks in every subject, so a reader who picked
///     space doesn't start on History.
class RunChooser {
  final List<List<FeedTopic>> subjects;
  static const maxActive = 3;
  static const newEvery = 4;

  /// How far ahead in a subject's starter order a new topic may be picked to
  /// match the reader's interests.
  static const interestLookahead = 5;

  /// Active topic ids, least recently used first.
  final List<String> active;

  /// Whether a topic matches the reader's interests (null: no picks yet).
  bool Function(String topicId)? likes;
  int _runs;
  String? _lastSubject;
  int _subjectTurn = 0;

  RunChooser(this.subjects, {List<String> active = const [], int runs = 0, this.likes})
      : active = [...active],
        _runs = runs;

  int get runs => _runs;

  late final Map<String, FeedTopic> _byId = {for (final s in subjects) for (final t in s) t.id: t};

  /// The next run's topic, or null when nothing is left. [skip] holds topics
  /// that can't come up (hidden, finished, unavailable); [started] holds
  /// topics the reader has begun before (so they aren't "new").
  FeedTopic? next({Set<String> skip = const {}, Set<String> started = const {}}) {
    _runs++;
    active.removeWhere((id) => skip.contains(id) || !_byId.containsKey(id));
    final wantNew = active.length < maxActive || _runs % newEvery == 0;
    FeedTopic? pick;
    if (wantNew) pick = _newTopic(skip, started);
    pick ??= _continueActive();
    pick ??= _newTopic(skip, const {}); // nothing active: anything not skipped
    if (pick == null) return null;
    active
      ..remove(pick.id)
      ..add(pick.id);
    while (active.length > maxActive) {
      active.removeAt(0);
    }
    _lastSubject = pick.subject;
    return pick;
  }

  /// The active topic used longest ago, preferring a different subject from
  /// the last run.
  FeedTopic? _continueActive() {
    if (active.isEmpty) return null;
    for (final id in active) {
      if (_byId[id]!.subject != _lastSubject) return _byId[id];
    }
    return _byId[active.first];
  }

  /// The first topic not active, skipped or started, in the next subject's
  /// order (subjects take turns, starting from one other than the last run's).
  FeedTopic? _newTopic(Set<String> skip, Set<String> started) {
    final likes = this.likes;
    if (_runs == 1 && likes != null) {
      for (var i = 0; i < subjects.length; i++) {
        final s = (_subjectTurn + i) % subjects.length;
        final open = [
          for (final t in subjects[s])
            if (!skip.contains(t.id) && !active.contains(t.id) && !started.contains(t.id)) t,
        ];
        for (final t in open.take(interestLookahead)) {
          if (likes(t.id)) {
            // Rotation carries on from the next subject.
            _subjectTurn = s + 1;
            return t;
          }
        }
      }
    }
    for (var tries = 0; tries < subjects.length; tries++) {
      final topics = subjects[_subjectTurn++ % subjects.length];
      if (topics.isEmpty) continue;
      if (subjects.length > 1 && topics.first.subject == _lastSubject) continue;
      final open = [
        for (final t in topics)
          if (!skip.contains(t.id) && !active.contains(t.id) && !started.contains(t.id)) t,
      ];
      if (open.isEmpty) continue;
      if (likes != null) {
        for (final t in open.take(interestLookahead)) {
          if (likes(t.id)) return t;
        }
      }
      return open.first;
    }
    // Only the last run's subject has something left.
    for (final topics in subjects) {
      for (final t in topics) {
        if (!skip.contains(t.id) && !active.contains(t.id) && !started.contains(t.id)) return t;
      }
    }
    return null;
  }
}
