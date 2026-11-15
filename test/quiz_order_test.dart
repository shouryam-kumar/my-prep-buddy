import 'package:flutter_test/flutter_test.dart';

import 'package:exam_prep_os/screens/feed/quiz_views.dart';

void main() {
  test('shuffledOrder is a permutation and stable per key', () {
    final a = shuffledOrder(4, 'card-1#0');
    expect(a.toSet(), {0, 1, 2, 3});
    expect(shuffledOrder(4, 'card-1#0'), a);
  });

  test('the right answer (index 0) is not always shown first', () {
    var first = 0;
    for (var i = 0; i < 200; i++) {
      if (shuffledOrder(4, 'card-$i#0').first == 0) first++;
    }
    // About a quarter expected; well clear of "always".
    expect(first, lessThan(100));
    expect(first, greaterThan(20));
  });
}
