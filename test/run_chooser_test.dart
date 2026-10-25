import 'package:flutter_test/flutter_test.dart';

import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/feed/run_chooser.dart';

FeedTopic _t(String id, String subject) => FeedTopic(id: id, name: id, subject: subject);

void main() {
  final his = [_t('h1', 'History'), _t('h2', 'History'), _t('h3', 'History'), _t('h4', 'History')];
  final geo = [_t('g1', 'Geography'), _t('g2', 'Geography'), _t('g3', 'Geography')];
  final eco = [_t('e1', 'Economy'), _t('e2', 'Economy')];

  test('starts 3 topics from different subjects, in starter order', () {
    final c = RunChooser([his, geo, eco]);
    final first3 = [for (var i = 0; i < 3; i++) c.next()!.id];
    expect(first3, ['h1', 'g1', 'e1']);
    expect(c.active, ['h1', 'g1', 'e1']);
  });

  test('then mostly continues active topics, rotating subjects', () {
    final c = RunChooser([his, geo, eco]);
    for (var i = 0; i < 3; i++) {
      c.next();
    }
    final picks = [for (var i = 0; i < 3; i++) c.next()!];
    // Never the same subject twice in a row.
    for (var i = 1; i < picks.length; i++) {
      expect(picks[i].subject, isNot(picks[i - 1].subject));
    }
    // Run 4 starts a new topic; runs 5 and 6 continue active ones.
    expect(picks.first.id, 'h2');
    expect(c.active.length, 3);
  });

  test('a new topic starts about 1 run in 4; the oldest active is paused', () {
    final c = RunChooser([his, geo, eco]);
    final ids = [for (var i = 0; i < 12; i++) c.next()!.id];
    final firstSeen = <String>{};
    final newRuns = [for (var i = 0; i < ids.length; i++) if (firstSeen.add(ids[i])) i + 1];
    expect(newRuns, [1, 2, 3, 4, 8, 12]);
    expect(c.active.length, RunChooser.maxActive);
  });

  test('hidden or finished topics never come up; started topics are not new', () {
    final c = RunChooser([his, geo]);
    final skip = {'h1', 'g1'};
    expect(c.next(skip: skip, started: {'h2'})!.id, 'h3');
    expect(c.next(skip: skip)!.id, 'g2');
  });

  test('a new topic prefers an interest match among the next few', () {
    final c = RunChooser([his, geo], likes: (id) => id == 'h3' || id == 'g2');
    expect(c.next()!.id, 'h3'); // h1 and h2 don't match; h3 is within reach
    expect(c.next()!.id, 'g2');
    // No match within reach: starter order as usual.
    final d = RunChooser([his], likes: (id) => false);
    expect(d.next()!.id, 'h1');
  });

  test('the first run looks for an interest match in every subject', () {
    final c = RunChooser([his, geo, eco], likes: (id) => id == 'g2');
    expect(c.next()!.id, 'g2');
    // Then the rotation carries on from the next subject.
    expect(c.next()!.id, 'e1');
    expect(c.next()!.id, 'h1');
    // Later runs only look within the turn's subject.
    final d = RunChooser([his, geo, eco], runs: 5, likes: (id) => id == 'g2');
    expect(d.next()!.id, 'h1');
  });

  test('null when nothing is left', () {
    final c = RunChooser([
      [_t('a', 'S')],
    ]);
    expect(c.next(skip: {'a'}), isNull);
  });
}
