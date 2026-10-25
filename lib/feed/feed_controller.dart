import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:exam_prep_os/feed/bundle_repository.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/feed/interests.dart';
import 'package:exam_prep_os/feed/run_chooser.dart';
import 'package:exam_prep_os/feed/topic_state.dart';
import 'package:exam_prep_os/learn/feed_repository.dart';
import 'package:exam_prep_os/learn/revision_store.dart';

/// Picks the topic for the next run of a subject or topic feed: subjects take
/// turns, and each continues its first unfinished topic in order. ("For
/// you" uses RunChooser instead.)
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
      // The topic as the list has it (with its subject), first.
      TopicFeed(:final topic) => [
          for (final s in all)
            if (s.any((t) => t.id == topic.id)) [s.firstWhere((t) => t.id == topic.id), ...s.where((t) => t.id != topic.id)],
        ],
    };

/// The feed's pages. It never ends: when the reader nears the end, the next
/// run is added. A run is one bundle of a topic at the reader's level in it,
/// with a bridge card when coming back to a topic and a quiz question after
/// the bundle; when a level is read, its 3-question check. Progress is the
/// set of bundles done (their last card read, see ReadTracker) and the
/// levels in TopicState.
class FeedController extends ChangeNotifier {
  final BundleRepository _repo;
  final TopicState topics;
  final List<FeedPage> pages = [];
  bool loading = true;
  bool _adding = false;
  RunPlanner? _planner;
  RunChooser? _chooser;
  final _rnd = Random();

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
  /// Topics with at least one bundle read (so For you doesn't count them as
  /// new, and coming back to them gets a bridge card).
  final Set<String> _started = {};
  /// Topics whose bundles have all been shown.
  final Set<String> _finished = {};
  /// Bundles already added to [pages] (so a run never repeats one).
  final Set<String> _queued = {};
  /// Topics that couldn't load this session (offline and never saved).
  final Set<String> _unavailable = {};
  /// Topics that got their bridge card this session.
  final Set<String> _bridged = {};
  /// Topics with a level check waiting in [pages].
  final Set<String> _checkQueued = {};
  /// Each loaded topic's bundles (for "Too easy" and failed checks).
  final Map<String, List<Bundle>> _bundlesOf = {};

  /// The interest list and the reader's picks (they weight For you).
  List<Interest> interests = const [];
  Set<String> myInterests = {};
  Map<String, Set<String>> _topicInterests = const {};
  /// Ask with the interests card this session (not asked before, no picks).
  bool _askInterests = false;
  int _runsThisSession = 0;

  /// Bundles finished this session, most recent last (the dash's questions).
  final List<Bundle> _doneThisSession = [];
  bool _dashOffered = false;

  /// Fixed bundles to show instead of the endless feed (the card samples on
  /// the hidden design page).
  final List<Bundle>? samples;

  /// The owner's draft preview: every level shows, and nothing is saved
  /// (progress, the chooser, levels, interests, the dash).
  final bool preview;

  FeedController({BundleRepository? repo, TopicState? topics, InterestsRepository? interestsRepo, this.samples, this.preview = false})
      : _repo = repo ?? BundleRepository(drafts: preview),
        topics = topics ?? TopicState(offline: samples != null || preview),
        _interestsRepo = preview ? null : interestsRepo;

  final InterestsRepository? _interestsRepo;

  /// A For you feed started ahead, during onboarding, for the feed screen to
  /// take over, so the first card is there when it opens.
  static FeedController? _prepared;

  /// The start already running (a prepared feed), for the screen to wait on
  /// instead of starting again.
  Future<void>? started;

  /// Starts the For you feed in the background (onboarding, once the
  /// interests are saved, so the first run can follow them). Calling it
  /// again replaces the earlier one (the picks changed).
  static FeedController prepare() {
    final c = FeedController(interestsRepo: InterestsRepository());
    c.started = c.start();
    return _prepared = c;
  }

  /// The prepared feed, handed over once; null when there is none.
  static FeedController? takePrepared() {
    final c = _prepared;
    _prepared = null;
    return c;
  }

  /// The pictures on the first [count] pages, to fetch ahead.
  List<String> firstImages({int count = 4}) => [
        for (final p in pages.take(count))
          ...switch (p) {
            CardPage x => [?x.card.imageUrl],
            BundlePage x => [for (final c in x.bundle.cards) ?c.imageUrl],
            _ => const <String>[],
          },
      ];

  static const _progressKey = 'feed_progress_v1';
  static const _startedKey = 'feed_started_v1';
  static const _chooserKey = 'feed_chooser_v1';
  static const _askedKey = 'feed_interests_asked';
  static const _dashKey = 'feed_dash_day';
  /// The dash comes after this many bundles finished in a session, at most
  /// once a session and [dashPerDay] times a day.
  static const dashAfterBundles = 2;
  static const dashPerDay = 2;
  /// Ads are off until the owner picks a network; the slot comes every
  /// [adEveryRuns] runs of For you once they're on.
  static const adsEnabled = false;
  static const adEveryRuns = 6;
  /// The interests card comes after this many runs.
  static const askAfterRuns = 3;

  Future<void> start() async {
    if (samples != null) {
      pages
        ..clear()
        ..addAll(_samplePages(samples!));
      loading = false;
      notifyListeners();
      return;
    }
    loading = true;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!preview) {
        _done.addAll(List<String>.from(jsonDecode(prefs.getString(_progressKey) ?? '[]') as List));
        _started.addAll(prefs.getStringList(_startedKey) ?? const []);
      }
      final clock = Stopwatch()..start();
      // Levels, interests and topics load together (first launch speed).
      final loads = await Future.wait<Object?>([
        topics.load(),
        _loadInterests(prefs),
        // The saved topic list first (fast, and works offline).
        _repo.subjects(cachedOnly: true).catchError((_) => <List<FeedTopic>>[]),
      ]);
      subjects = loads[2] as List<List<FeedTopic>>;
      if (subjects.isEmpty) {
        // Nothing saved yet (first launch): the network.
        subjects = await _repo.subjects();
      } else {
        // Topics change as content is reworked (renames, merges): refresh
        // quietly for the picker and next time.
        unawaited(_refreshSubjects());
      }
      _setPlanner(prefs);
      await addRuns(3);
      debugPrint('Feed: first pages ready in ${clock.elapsedMilliseconds} ms');
    } catch (e) {
      debugPrint('Feed: could not start ($e)');
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> _loadInterests(SharedPreferences prefs) async {
    final repo = _interestsRepo;
    if (repo == null) return;
    try {
      final (all, tags, mine) = await (repo.all(), repo.topicInterests(), repo.mine()).wait;
      interests = all;
      _topicInterests = tags;
      myInterests = mine;
    } catch (e) {
      debugPrint('Feed: interests not loaded ($e)');
    }
    _askInterests = interests.isNotEmpty && myInterests.isEmpty && !(prefs.getBool(_askedKey) ?? false);
  }

  /// Whether a topic matches the reader's interests; null when they have none.
  bool Function(String)? get _likes {
    if (myInterests.isEmpty) return null;
    return InterestMatcher(all: interests, topicInterests: _topicInterests, picks: myInterests).matches;
  }

  /// The interests card was answered: save the picks (none when skipped)
  /// and use them from the next new topic.
  Future<void> setInterests(Set<String> picks, {required bool skipped}) async {
    _askInterests = false;
    await (await SharedPreferences.getInstance()).setBool(_askedKey, true);
    if (skipped) return;
    myInterests = {...picks};
    _chooser?.likes = _likes;
    try {
      await _interestsRepo?.save(picks);
    } catch (e) {
      debugPrint('Feed: interests not saved ($e)');
    }
  }

  void _setPlanner(SharedPreferences prefs) {
    if (selection is ForYou) {
      final saved = Map<String, dynamic>.from(jsonDecode(prefs.getString(_chooserKey) ?? '{}') as Map);
      _chooser = RunChooser(subjects,
          active: preview ? const [] : List<String>.from(saved['active'] as List? ?? const []),
          runs: preview ? 0 : (saved['runs'] as num?)?.toInt() ?? 0,
          likes: _likes);
      _planner = null;
    } else {
      _chooser = null;
      _planner = RunPlanner(subjectsFor(selection, subjects));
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
    _bridged.clear();
    _checkQueued.clear();
    _again = false;
    _replayTopic = next is TopicFeed ? next.topic.id : null;
    loading = true;
    notifyListeners();
    try {
      if (next is SavedCards) {
        _planner = null;
        _chooser = null;
        pages.addAll(await _savedPages());
      } else {
        _setPlanner(await SharedPreferences.getInstance());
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

  /// The next run's topic, from the chooser (For you) or the planner.
  FeedTopic? _nextTopic() {
    final skip = {..._finished, ..._unavailable, ...topics.hidden};
    final chooser = _chooser;
    if (chooser != null) {
      final t = chooser.next(skip: skip, started: _started);
      if (!preview) {
        unawaited(SharedPreferences.getInstance().then((p) =>
            p.setString(_chooserKey, jsonEncode({'active': chooser.active, 'runs': chooser.runs}))));
      }
      return t;
    }
    // A topic picked on purpose still shows when hidden.
    return _planner?.next({..._finished, ..._unavailable});
  }

  /// Adds [count] runs to the end of the feed.
  Future<void> addRuns(int count) async {
    if ((_planner == null && _chooser == null) || _adding) return;
    _adding = true;
    try {
      var restarted = false;
      for (var added = 0; added < count;) {
        final topic = _nextTopic();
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
          _bundlesOf[topic.id] = bundles;
        } catch (e) {
          debugPrint('Feed: ${topic.name} not available ($e)');
          _unavailable.add(topic.id);
          continue;
        }
        final run = _runFor(topic, bundles);
        if (run == null) {
          _finished.add(topic.id);
          continue;
        }
        pages.addAll(run);
        added++;
        _runsThisSession++;
        final dash = await _maybeDash();
        if (dash != null) pages.add(dash);
        if (adsEnabled && !preview && selection is ForYou && _runsThisSession % adEveryRuns == 0) pages.add(const AdPage());
        if (_askInterests && selection is ForYou && _runsThisSession == askAfterRuns) {
          pages.add(const InterestsPage());
        }
      }
    } finally {
      _adding = false;
    }
    notifyListeners();
  }

  /// The pages of one run of [topic], or null when the topic has nothing
  /// left at the reader's level (and no level check to take).
  List<FeedPage>? _runFor(FeedTopic topic, List<Bundle> bundles) {
    // The preview shows every level, so Level 2 and 3 can be reviewed too.
    final level = preview ? 99 : topics.levelOf(topic.id);
    final showRead = _again || topic.id == _replayTopic;
    final open = [
      for (final b in bundles)
        if (b.level <= level && (showRead || !_done.contains(b.id)) && !_queued.contains(b.id)) b,
    ];
    if (open.isEmpty) {
      // This level is read. If there's more above it: the level-up check.
      if (!bundles.any((b) => b.level > level) || _checkQueued.contains(topic.id)) return null;
      final check = _checkFor(topic, level);
      if (check == null) return null;
      _checkQueued.add(topic.id);
      return [
        BridgePage(topic, headline: '${topic.name} · Level $level done', line: 'Three quick questions to open Level ${level + 1}.'),
        check,
      ];
    }
    final b = open.first;
    _queued.add(b.id);
    final out = <FeedPage>[];
    // Coming back to a topic read before: a one-line bridge.
    final before = [for (final x in bundles) if (x.level <= level && _done.contains(x.id)) x];
    if (!showRead && !_bridged.contains(topic.id) && before.isNotEmpty) {
      // Fallback bundles (topics not yet bundled) are just "part 2, part 3":
      // say where the reader is instead.
      final line = b.id.startsWith('fallback:')
          ? 'Picking up where you left off.'
          : 'Last time: ${before.last.title}. Next: ${b.title}.';
      out.add(BridgePage(topic, headline: topic.name, line: line));
    }
    _bridged.add(topic.id);
    out.addAll(pagesFor(b));
    // One quiz question from the bundle just read.
    final quizzable = [for (final c in b.cards) if (c.content?.quiz.isNotEmpty ?? false) c];
    if (quizzable.isNotEmpty) out.add(QuizPage(b, quizzable[_rnd.nextInt(quizzable.length)], 0));
    return out;
  }

  /// A level check for [topic] at [level]: 3 cards from that level with quiz
  /// questions, or null when there aren't 3.
  CheckPage? _checkFor(FeedTopic topic, int level) {
    final pool = [
      for (final b in _bundlesOf[topic.id] ?? const <Bundle>[])
        if (b.level == level)
          for (final c in b.cards)
            if (c.content?.quiz.isNotEmpty ?? false) c,
    ]..shuffle(_rnd);
    if (pool.length < 3) return null;
    return CheckPage(topic, level, pool.take(3).toList());
  }

  /// The topic a page belongs to.
  FeedTopic? topicOf(FeedPage p) => switch (p) {
        CardPage x => x.bundle.topic,
        BundlePage x => x.bundle.topic,
        QuizPage x => x.bundle.topic,
        CheckPage x => x.topic,
        BridgePage x => x.topic,
        InterestsPage _ => null,
        DashPage _ => null,
        AdPage _ => null,
      };

  /// "Too easy": the level check for this page's topic, right after it.
  /// False when the topic has no check to take yet.
  bool checkNow(int index) {
    final topic = topicOf(pages[index]);
    if (topic == null || _checkQueued.contains(topic.id)) return false;
    final check = _checkFor(topic, topics.levelOf(topic.id));
    if (check == null) return false;
    _checkQueued.add(topic.id);
    pages.insert(index + 1, check);
    notifyListeners();
    return true;
  }

  /// "Not interested": the topic stops coming up; its later pages go. Returns
  /// the page to move to (past the rest of this bundle).
  Future<int> hideTopic(int index) async {
    final topic = topicOf(pages[index]);
    final to = skipTarget(index);
    if (topic == null) return to;
    await topics.hide(topic.id);
    _chooser?.active.remove(topic.id);
    for (var i = pages.length - 1; i >= to; i--) {
      if (topicOf(pages[i])?.id == topic.id) pages.removeAt(i);
    }
    notifyListeners();
    if (to >= pages.length - 4) unawaited(addRuns(2));
    return to;
  }

  /// The level check on page [index] is answered: [rightHere] of 3 right on
  /// the device. Passing opens the next level (a bridge says so); failing
  /// puts the bundles of the missed cards back in line, then the check again.
  Future<(bool, int)> finishCheck(int index, CheckPage check, List<bool> right) async {
    final result = await topics.completeCheck(check.topic, check.cards, rightHere: right.where((r) => r).length);
    _checkQueued.remove(check.topic.id);
    if (result.$1) {
      if (samples == null) topics.levels[check.topic.id] = result.$2;
      pages.insert(index + 1,
          BridgePage(check.topic, headline: '${check.topic.name} · Level ${result.$2} open', line: 'Harder cards on this topic from here on.'));
    } else {
      final missed = {for (var i = 0; i < check.cards.length; i++) if (!right[i]) check.cards[i].id};
      for (final b in _bundlesOf[check.topic.id] ?? const <Bundle>[]) {
        if (b.cards.any((c) => missed.contains(c.id))) {
          _done.remove(b.id);
          _queued.remove(b.id);
        }
      }
      await _saveProgress();
    }
    notifyListeners();
    return result;
  }

  /// Called when a page comes on screen: near the end, more runs are added.
  Future<void> onPageShown(int index) async {
    if (samples != null || selection is SavedCards) return;
    if (index >= pages.length - 4) await addRuns(2);
  }

  /// The cards read on page [index], in reading order (a deck or story page
  /// has all of its bundle's cards; quiz, check and bridge pages have none).
  List<String> cardIdsOn(int index) => switch (pages[index]) {
        CardPage p => [p.card.id],
        BundlePage p => [for (final c in p.bundle.cards) c.id],
        _ => const [],
      };

  /// A card on page [index] counted as read: its bundle is done once its
  /// last card is read.
  Future<void> cardRead(int index, String cardId) async {
    if (samples != null || selection is SavedCards || index >= pages.length) return;
    final bundle = switch (pages[index]) {
      CardPage p => p.bundle,
      BundlePage p => p.bundle,
      _ => null,
    };
    if (bundle != null && bundle.cards.last.id == cardId) await _markDone(bundle);
  }

  /// "Skip this topic": jump past the rest of this bundle.
  int skipTarget(int index) {
    final page = pages[index];
    if (page is! CardPage) return index + 1;
    return index + (page.bundle.cards.length - page.index);
  }

  /// The dash, when it's due: 2 bundles finished this session, not offered
  /// yet this session, under twice today and not skipped today.
  Future<DashPage?> _maybeDash() async {
    if (preview || _dashOffered || selection is! ForYou || _doneThisSession.length < dashAfterBundles) return null;
    final prefs = await SharedPreferences.getInstance();
    final day = jsonDecode(prefs.getString(_dashKey) ?? '{}') as Map;
    if (day['date'] == _today() && ((day['shown'] as num? ?? 0) >= dashPerDay || day['skipped'] == true)) return null;
    // Recent reads first, then up to 10 from bundles finished earlier.
    final recent = [for (final b in _doneThisSession.reversed) for (final c in b.cards) (c, b.topic)];
    final earlier = [
      for (final bundles in _bundlesOf.values)
        for (final b in bundles)
          if (_done.contains(b.id) && !_doneThisSession.contains(b))
            for (final c in b.cards) (c, b.topic),
    ]..shuffle(_rnd);
    final cards = [...recent, ...earlier.take(10)];
    if (cards.length < 4) return null;
    _dashOffered = true;
    return DashPage(cards);
  }

  /// The dash was started (counts towards twice a day) or skipped for today.
  Future<void> dashUsed({bool skippedToday = false}) async {
    final prefs = await SharedPreferences.getInstance();
    final day = Map<String, dynamic>.from(jsonDecode(prefs.getString(_dashKey) ?? '{}') as Map);
    final today = _today();
    final shown = day['date'] == today ? (day['shown'] as num? ?? 0).toInt() : 0;
    await prefs.setString(_dashKey, jsonEncode({
      'date': today,
      'shown': skippedToday ? shown : shown + 1,
      'skipped': skippedToday || (day['date'] == today && day['skipped'] == true),
    }));
  }

  static String _today() => DateTime.now().toIso8601String().substring(0, 10);

  Future<void> _markDone(Bundle b) async {
    if (!_done.add(b.id)) return;
    _doneThisSession.add(b);
    _started.add(b.topic.id);
    await _saveProgress();
  }

  Future<void> _saveProgress() async {
    if (preview) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_progressKey, jsonEncode(_done.toList()));
    await prefs.setStringList(_startedKey, _started.toList());
  }

  /// The samples, with a quiz question, a bridge and a level check, so every
  /// page kind can be seen on a phone.
  List<FeedPage> _samplePages(List<Bundle> bundles) {
    final out = <FeedPage>[];
    for (final b in bundles) {
      out.addAll(pagesFor(b));
    }
    final first = bundles.first;
    final quizzable = [for (final c in first.cards) if (c.content?.quiz.isNotEmpty ?? false) c];
    if (quizzable.length >= 3) {
      out
        ..add(QuizPage(first, quizzable.first, 0))
        ..add(BridgePage(first.topic, headline: first.topic.name, line: 'Last time: ${first.title}. Next: steel and the railways.'))
        ..add(BridgePage(first.topic, headline: '${first.topic.name} · Level 1 done', line: 'Three quick questions to open Level 2.'))
        ..add(CheckPage(first.topic, 1, quizzable.skip(1).take(3).toList()));
    }
    out.add(const AdPage());
    return out;
  }
}
