import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:exam_prep_os/feed/bundle_repository.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/learn/feed_repository.dart';
import 'package:exam_prep_os/learn/revision_store.dart';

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

/// The subjects (each a list of topics in order) a selection draws from: all
/// of them for For you; one subject; or a picked topic first, then the rest
/// of its subject.
List<List<FeedTopic>> subjectsFor(FeedSelection selection, List<List<FeedTopic>> all) => switch (selection) {
      ForYou() => all,
      SavedCards() => const [],
      SubjectFeed(:final subject) => [for (final s in all) if (s.isNotEmpty && s.first.subject == subject) s],
      TopicFeed(:final topic) => [
          for (final s in all)
            if (s.any((t) => t.id == topic.id)) [topic, ...s.where((t) => t.id != topic.id)],
        ],
    };

/// The feed's pages. It never ends: when the reader nears the end, the next
/// run (1 bundle of the next topic) is added. Progress is the set of bundles
/// done (their last card read, see ReadTracker), kept on the device.
class FeedController extends ChangeNotifier {
  final BundleRepository _repo;
  final List<FeedPage> pages = [];
  bool loading = true;
  bool _adding = false;
  RunPlanner? _planner;

  /// Every subject's topics, for the picker.
  List<List<FeedTopic>> subjects = const [];
  FeedSelection selection = const ForYou();
  /// A topic picked on purpose shows all its bundles, read or not.
  String? _replayTopic;
  /// Set once everything in the selection has been read: start again from
  /// the top, showing read bundles too (the record of what's read is kept).
  bool _again = false;

  /// Bundles read to the end.
  final Set<String> _done = {};
  /// Topics whose bundles have all been shown.
  final Set<String> _finished = {};
  /// Bundles already added to [pages] (so a run never repeats one).
  final Set<String> _queued = {};
  /// Topics that couldn't load this session (offline and never saved).
  final Set<String> _unavailable = {};

  /// Fixed bundles to show instead of the endless feed (the card samples on
  /// the hidden design page).
  final List<Bundle>? samples;

  FeedController({BundleRepository? repo, this.samples}) : _repo = repo ?? BundleRepository();

  static const _progressKey = 'feed_progress_v1';

  Future<void> start() async {
    if (samples != null) {
      pages
        ..clear()
        ..addAll(samples!.expand(pagesFor));
      loading = false;
      notifyListeners();
      return;
    }
    loading = true;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_progressKey);
      if (saved != null) {
        _done.addAll(List<String>.from(jsonDecode(saved) as List));
      }
      // The saved topic list first (fast, and works offline); the network
      // only when nothing is saved yet.
      subjects = await _repo.subjects(cachedOnly: true).catchError((_) => <List<FeedTopic>>[]);
      if (subjects.isEmpty) {
        subjects = await _repo.subjects();
      } else {
        // Topics change as content is reworked (renames, merges): refresh
        // quietly for the picker and next time.
        unawaited(_refreshSubjects());
      }
      _planner = RunPlanner(subjectsFor(selection, subjects));
      await addRuns(3);
    } catch (e) {
      debugPrint('Feed: could not start ($e)');
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> _refreshSubjects() async {
    try {
      final fresh = await _repo.subjects();
      if (fresh.isNotEmpty) subjects = fresh;
    } catch (e) {
      debugPrint('Feed: topics not refreshed ($e)');
    }
  }

  /// Shows [next] instead: the feed starts again from its first page.
  Future<void> select(FeedSelection next) async {
    // Let a run that is still loading finish first, so it can't land in the
    // new selection's pages.
    while (_adding) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
    selection = next;
    pages.clear();
    _queued.clear();
    _finished.clear();
    _again = false;
    _replayTopic = next is TopicFeed ? next.topic.id : null;
    loading = true;
    notifyListeners();
    try {
      if (next is SavedCards) {
        _planner = null;
        pages.addAll(await _savedPages());
      } else {
        _planner = RunPlanner(subjectsFor(next, subjects));
        await addRuns(3);
      }
    } catch (e) {
      debugPrint('Feed: could not load ${next.label} ($e)');
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  /// Saved cards, newest first, each shown on its own with its topic.
  Future<List<FeedPage>> _savedPages() async {
    final all = await RevisionStore.instance.all();
    final ids = [for (final e in all.entries) if (e.value.saved) e.key].reversed.toList();
    final subjectOf = {for (final s in subjects) for (final t in s) t.id: t.subject};
    final cards = await FeedRepository().cardsByIds(ids);
    return [
      for (final c in cards)
        CardPage(
          Bundle(
            id: 'saved:${c.card.id}',
            topic: FeedTopic(id: c.topicId, name: c.topicName, subject: subjectOf[c.topicId] ?? ''),
            level: 1,
            position: 1,
            title: c.topicName,
            presentation: BundlePresentation.feed,
            cards: [BundleCard(c.card)],
          ),
          0,
        ),
    ];
  }

  /// Adds [count] runs to the end of the feed.
  Future<void> addRuns(int count) async {
    final planner = _planner;
    if (planner == null || _adding) return;
    _adding = true;
    try {
      var restarted = false;
      for (var added = 0; added < count;) {
        final topic = planner.next({..._finished, ..._unavailable});
        if (topic == null) {
          // Everything has been read: start again from the top (once per call,
          // so a feed with nothing loadable stops instead of spinning).
          if (restarted || _finished.isEmpty) break;
          restarted = true;
          _finished.clear();
          _queued.clear();
          _again = true;
          continue;
        }
        List<Bundle> bundles;
        try {
          bundles = await _repo.bundles(topic);
        } catch (e) {
          debugPrint('Feed: ${topic.name} not available ($e)');
          _unavailable.add(topic.id);
          continue;
        }
        final showRead = _again || topic.id == _replayTopic;
        final next = [
          for (final b in bundles)
            if ((showRead || !_done.contains(b.id)) && !_queued.contains(b.id)) b,
        ];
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

  /// Called when a page comes on screen: near the end, more runs are added.
  Future<void> onPageShown(int index) async {
    if (samples != null || selection is SavedCards) return;
    if (index >= pages.length - 4) await addRuns(2);
  }

  /// The cards on page [index], in reading order (a deck or story page has
  /// all of its bundle's cards).
  List<String> cardIdsOn(int index) => switch (pages[index]) {
        CardPage p => [p.card.id],
        BundlePage p => [for (final c in p.bundle.cards) c.id],
      };

  /// A card on page [index] counted as read: its bundle is done once its
  /// last card is read.
  Future<void> cardRead(int index, String cardId) async {
    if (samples != null || selection is SavedCards || index >= pages.length) return;
    final bundle = switch (pages[index]) {
      CardPage p => p.bundle,
      BundlePage p => p.bundle,
    };
    if (bundle.cards.last.id == cardId) await _markDone(bundle);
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
