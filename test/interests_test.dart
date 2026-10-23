import 'package:flutter_test/flutter_test.dart';

import 'package:exam_prep_os/feed/interests.dart';

const _all = [
  Interest(id: 'places_nature', name: 'Places & nature'),
  Interest(id: 'mountains', name: 'Mountains', parentId: 'places_nature'),
  Interest(id: 'rivers', name: 'Rivers', parentId: 'places_nature'),
  Interest(id: 'money', name: 'Money & the economy'),
];
const _tags = {
  'himalaya': {'mountains'},
  'ganga': {'rivers'},
  'geo_basics': {'places_nature'},
  'inflation': {'money'},
};

void main() {
  test('a broad pick matches its specifics and topics tagged broad', () {
    final m = InterestMatcher(all: _all, topicInterests: _tags, picks: {'places_nature'});
    expect(['himalaya', 'ganga', 'geo_basics', 'inflation'].where(m.matches), ['himalaya', 'ganga', 'geo_basics']);
  });

  test('a specific pick matches only topics tagged with it', () {
    final m = InterestMatcher(all: _all, topicInterests: _tags, picks: {'mountains'});
    expect(m.matches('himalaya'), isTrue);
    expect(m.matches('ganga'), isFalse);
    expect(m.matches('geo_basics'), isFalse);
    expect(m.matches('untagged'), isFalse);
  });
}
