import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:exam_prep_os/feed/read_tracker.dart';

const _a = '11111111-1111-1111-1111-111111111111';
const _b = '22222222-2222-2222-2222-222222222222';
const _c = '33333333-3333-3333-3333-333333333333';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('a card counts after about 2 seconds on screen', () {
    fakeAsync((time) {
      final read = <String>[];
      ReadTracker.instance.pageShown([_a], onRead: read.add);
      time.elapse(const Duration(milliseconds: 1900));
      expect(read, isEmpty);
      time.elapse(const Duration(milliseconds: 200));
      expect(read, [_a]);
    });
  });

  test('flicking past a card does not count it', () {
    fakeAsync((time) {
      final read = <String>[];
      ReadTracker.instance.pageShown([_a], onRead: read.add);
      time.elapse(const Duration(milliseconds: 600));
      ReadTracker.instance.pageShown([_b], onRead: read.add);
      time.elapse(const Duration(seconds: 3));
      expect(read, [_b]);
    });
  });

  test('a deck or story counts its cards one by one', () {
    fakeAsync((time) {
      final read = <String>[];
      ReadTracker.instance.pageShown([_a, _b, _c], onRead: read.add);
      time.elapse(const Duration(seconds: 4, milliseconds: 100));
      expect(read, [_a, _b]);
      time.elapse(const Duration(seconds: 2));
      expect(read, [_a, _b, _c]);
    });
  });

  test('sample cards (not database ids) never count', () {
    fakeAsync((time) {
      final read = <String>[];
      ReadTracker.instance.pageShown(['s-basic'], onRead: read.add);
      time.elapse(const Duration(seconds: 5));
      expect(read, isEmpty);
    });
  });
}
