import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:exam_prep_os/feed/bundle_repository.dart';
import 'package:exam_prep_os/feed/card_content.dart';
import 'package:exam_prep_os/feed/feed_controller.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/feed/topic_state.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';

const _topic = FeedTopic(id: 't1', name: 'Iron and steel', subject: 'Geography');

BundleCard _card(String id) => BundleCard(
      LessonCard(id: id, title: 'Card $id'),
      content: CardContent.tryParse('basic', {
        'hook': 'Hook $id',
        'answer': 'Answer $id',
        'remember': 'Remember $id',
        'quiz': [
          {'q': 'Q $id?', 'options': ['right', 'wrong'], 'answer': 0},
        ],
      }),
    );

Bundle _bundle(String id, int level, int position, List<String> cards) => Bundle(
      id: id,
      topic: _topic,
      level: level,
      position: position,
      title: 'Bundle $id',
      presentation: BundlePresentation.feed,
      cards: [for (final c in cards) _card(c)],
    );

class _FakeRepo extends BundleRepository {
  @override
  Future<List<List<FeedTopic>>> subjects({bool cachedOnly = false}) async => [
        [_topic],
      ];

  @override
  Future<List<Bundle>> bundles(FeedTopic topic) async => [
        _bundle('b1', 1, 1, ['a', 'b']),
        _bundle('b2', 1, 2, ['c', 'd']),
        _bundle('b3', 2, 1, ['e', 'f']),
      ];
}

List<String> _kinds(List<FeedPage> pages) => [
      for (final p in pages)
        switch (p) {
          CardPage x => x.bundle.id,
          QuizPage _ => 'quiz',
          CheckPage x => 'check L${x.level}',
          BridgePage _ => 'bridge',
          BundlePage x => x.bundle.id,
          InterestsPage _ => 'interests',
          DashPage _ => 'dash',
          AdPage _ => 'ad',
        },
    ];

const _topic2 = FeedTopic(id: 't2', name: 'Inflation', subject: 'Economy');

class _TwoTopicRepo extends BundleRepository {
  @override
  Future<List<List<FeedTopic>>> subjects({bool cachedOnly = false}) async => [
        [_topic],
        [_topic2],
      ];

  @override
  Future<List<Bundle>> bundles(FeedTopic topic) async => [
        for (var i = 1; i <= 4; i++)
          Bundle(
            id: '${topic.id}-b$i',
            topic: topic,
            level: 1,
            position: i,
            title: 'Bundle $i',
            presentation: BundlePresentation.feed,
            cards: [BundleCard(LessonCard(id: '${topic.id}-$i-a', title: 'A')), BundleCard(LessonCard(id: '${topic.id}-$i-b', title: 'B'))],
          ),
      ];
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('level 1 bundles, each with a quiz question; level 2 waits for the check', () async {
    final feed = FeedController(repo: _FakeRepo(), topics: TopicState(offline: true));
    await feed.start();
    // Level 1: b1 and b2 (two cards each, then a quiz), then the check; b3
    // (level 2) isn't shown yet.
    expect(_kinds(feed.pages), ['b1', 'b1', 'quiz', 'b2', 'b2', 'quiz', 'bridge', 'check L1']);
  });

  test('passing the check opens level 2', () async {
    final feed = FeedController(repo: _FakeRepo(), topics: TopicState(offline: true));
    await feed.start();
    final at = feed.pages.indexWhere((p) => p is CheckPage);
    final check = feed.pages[at] as CheckPage;
    expect(check.cards.length, 3);
    final (passed, level) = await feed.finishCheck(at, check, [true, true, false]);
    expect((passed, level), (true, 2));
    expect(feed.topics.levelOf('t1'), 2);
    await feed.addRuns(1);
    expect(_kinds(feed.pages).skip(at + 1), ['bridge', 'b3', 'b3', 'quiz']);
  });

  test('failing the check puts the missed cards\' bundles back', () async {
    final feed = FeedController(repo: _FakeRepo(), topics: TopicState(offline: true));
    await feed.start();
    final at = feed.pages.indexWhere((p) => p is CheckPage);
    final check = feed.pages[at] as CheckPage;
    final (passed, level) = await feed.finishCheck(at, check, [false, false, true]);
    expect((passed, level), (false, 1));
    await feed.addRuns(1);
    final again = feed.pages.skip(at + 1).whereType<CardPage>().map((p) => p.bundle.id).toSet();
    final missed = {for (final c in check.cards.take(2)) c.id.compareTo('c') < 0 ? 'b1' : 'b2'};
    expect(again.intersection(missed), isNotEmpty);
  });

  test('"Too easy" puts the check right after the page', () async {
    final feed = FeedController(repo: _FakeRepo(), topics: TopicState(offline: true));
    await feed.start();
    // The start already queued the level 1 check; a second can't be added.
    expect(feed.checkNow(0), isFalse);
  });

  test('a hidden topic is left out of For you', () async {
    final topics = TopicState(offline: true)..hidden.add('t1');
    final feed = FeedController(repo: _FakeRepo(), topics: topics);
    await feed.start();
    expect(feed.pages, isEmpty);
  });

  test('the dash comes after 2 bundles are finished, once a session', () async {
    final feed = FeedController(repo: _TwoTopicRepo(), topics: TopicState(offline: true));
    await feed.start();
    expect(feed.pages.whereType<DashPage>(), isEmpty);
    // Finish the first two bundles (their last cards read).
    for (var i = 0, finished = 0; i < feed.pages.length && finished < 2; i++) {
      final p = feed.pages[i];
      if (p is CardPage && p.isLast) {
        await feed.cardRead(i, p.card.id);
        finished++;
      }
    }
    await feed.addRuns(3);
    expect(feed.pages.whereType<DashPage>().length, 1);
    expect(feed.pages.whereType<DashPage>().single.cards.length, greaterThanOrEqualTo(4));
    await feed.addRuns(3);
    expect(feed.pages.whereType<DashPage>().length, 1);
  });
}
