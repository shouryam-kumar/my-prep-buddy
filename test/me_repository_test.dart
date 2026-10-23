import 'package:flutter_test/flutter_test.dart';

import 'package:exam_prep_os/me/me_repository.dart';

void main() {
  test('indiaDay uses India time (UTC+5:30)', () {
    expect(indiaDay(DateTime.utc(2026, 10, 22, 18, 29)), '2026-10-22');
    expect(indiaDay(DateTime.utc(2026, 10, 22, 18, 31)), '2026-10-23');
  });

  test('reads count under the broad interest, largest first', () {
    final tags = {
      'mughals': [('Kingdoms & empires', 'Ancient & medieval worlds')],
      'monsoon': [('Weather & climate', 'Places & nature'), ('Places & nature', null)],
      'inflation': [('Prices & inflation', 'Money & the economy')],
    };
    final out = countByInterest(['monsoon', 'monsoon', 'mughals', 'inflation', 'monsoon', 'untagged'], tags);
    expect(out.first, ('Places & nature', 3)); // a broad tag and its own specific count once
    expect(out.map((e) => e.$1), containsAll(['Ancient & medieval worlds', 'Money & the economy']));
    expect(out.length, 3);
  });
}
