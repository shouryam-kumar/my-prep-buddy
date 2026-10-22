import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:exam_prep_os/feed/bundle_repository.dart';
import 'package:exam_prep_os/feed/feed_models.dart';

/// Picks the topic for the next run. First version (M6.6): subjects take
/// turns, and each subject continues its first unfinished topic in
/// curriculum order. The full "For you" chooser (3 active topics, a new topic
/// about 1 run in 4, interests) replaces this in M6.6b.
class RunPlanner {
  final List<List<FeedTopic>> subjects;
  int _turn = 0;

  RunPlanner(this.subjects);

  /// The next topic not in [finished], rotating subjects; null when every
  /// topic is finished.
  FeedTopic? next(Set<String> finished) {
    for (var tries = 0; tries < subjects.length; tries++) {
      final topics = subjects[_turn % subjects.length];
      _turn++;
      for (final t in topics) {
        if (!finished.contains(t.id)) return t;
      }
    }
    return null;
  }
}

/// The feed's pages. It never ends: when the reader nears the end, the next
/// run (1 bundle of the next topic) is added. Progress is the set of bundles
/// done, kept on the device (M6.6a adds the 2-second rule and syncing).
class FeedController extends ChangeNotifier {
  final BundleRepository _repo;
  final List<FeedPage> pages = [];
  bool loading = true;
  bool _adding = false;
  RunPlanner? _planner;

  /// Bundles read to the end.
  final Set<String> _done = {};
  /// Topics whose bundles have all been shown.
  final Set<String> _finished = {};
  /// Bundles already added to [pages] (so a run never repeats one).
  final Set<String> _queued = {};

  FeedController({BundleRepository? repo}) : _repo = repo ?? BundleRepository();

  static const _progressKey = 'feed_progress_v1';

  Future<void> start() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_progressKey);
    if (saved != null) {
      _done.addAll(List<String>.from(jsonDecode(saved) as List));
    }
    List<List<FeedTopic>> subjects;
    try {
      subjects = await _repo.subjects();
    } catch (e) {
      debugPrint('Feed: offline, using saved topics ($e)');
      subjects = await _repo.subjects(cachedOnly: true).catchError((_) => <List<FeedTopic>>[]);
    }
    _planner = RunPlanner(subjects);
    await addRuns(3);
    loading = false;
    notifyListeners();
  }

  /// Adds [count] runs to the end of the feed.
  Future<void> addRuns(int count) async {
    final planner = _planner;
    if (planner == null || _adding) return;
    _adding = true;
    try {
      for (var added = 0; added < count;) {
        final topic = planner.next(_finished);
        if (topic == null) {
          // Everything has been read: start again from the top.
          if (_finished.isEmpty) break;
          _finished.clear();
          _done.clear();
          _queued.clear();
          continue;
        }
        final bundles = await _repo.bundles(topic);
        final next = [for (final b in bundles) if (!_done.contains(b.id) && !_queued.contains(b.id)) b];
        if (next.isEmpty) {
          _finished.add(topic.id);
          continue;
        }
        _queued.add(next.first.id);
        pages.addAll(pagesFor(next.first));
        added++;
      }
    } finally {
      _adding = false;
    }
    notifyListeners();
  }

  /// Called when a page comes on screen: the last page of a bundle marks the
  /// bundle done; near the end, more runs are added.
  Future<void> onPageShown(int index) async {
    final page = pages[index];
    final bundle = switch (page) {
      CardPage p when p.isLast => p.bundle,
      BundlePage p => p.bundle,
      _ => null,
    };
    if (bundle != null) await _markDone(bundle);
    if (index >= pages.length - 4) await addRuns(2);
  }

  /// "Skip this topic": jump past the rest of this bundle.
  int skipTarget(int index) {
    final page = pages[index];
    if (page is! CardPage) return index + 1;
    return index + (page.bundle.cards.length - page.index);
  }

  Future<void> _markDone(Bundle b) async {
    if (!_done.add(b.id)) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_progressKey, jsonEncode(_done.toList()));
  }
}
