import 'package:flutter_test/flutter_test.dart';
import 'package:exam_prep_os/learn/levels.dart';

void main() {
  test('levels start at 25·(n-1)² XP', () {
    expect(Level.fromXp(0).level, 1);
    expect(Level.fromXp(24).level, 1);
    expect(Level.fromXp(25).level, 2);
    expect(Level.fromXp(99).level, 2);
    expect(Level.fromXp(100).level, 3);
    expect(Level.fromXp(654).level, 6);
  });

  test('progress runs from 0 to 1 within a level', () {
    expect(Level.fromXp(25).progress, 0);
    expect(Level.fromXp(62).progress, closeTo(0.493, 0.001)); // level 2: 25..100
    expect(Level.fromXp(-5).level, 1);
  });

  test('titles and label', () {
    expect(Level.fromXp(654).label, 'LVL 6 • Dedicated Scholar');
    expect(Level.fromXp(0).title, 'Novice Aspirant');
  });
}
