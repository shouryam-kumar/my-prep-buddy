import 'package:flutter_test/flutter_test.dart';

import 'package:exam_prep_os/feed/bundle_repository.dart';
import 'package:exam_prep_os/feed/card_content.dart';
import 'package:exam_prep_os/feed/feed_controller.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';

const _topic = FeedTopic(id: 't1', name: 'Iron and steel', subject: 'Geography');

Map<String, dynamic> _content(Map<String, dynamic> data) => {
      'v': 1,
      'hook': 'Why is steel a basic industry?',
      'answer': 'Other industries are built on it.',
      'remember': 'Basic industry: its output is the input of many others.',
      'quiz': [
        {'q': 'Why basic?', 'options': ['Inputs for others', 'Cheap'], 'answer': 0, 'why': 'Steel goes everywhere.'},
        {'q': 'Broken', 'options': ['Only one']},
      ],
      'data': data,
    };

Map<String, dynamic> _card(String id, int pos, {String? kind, Map<String, dynamic>? data, String status = 'live'}) => {
      'id': id,
      'title': 'Title $id',
      'subtitle': 'Subtitle $id',
      'tip_text': 'Tip $id',
      'image_url': null,
      'position_in_bundle': pos,
      'kind': kind,
      'content': data == null ? null : _content(data),
      'content_status': status,
    };

void main() {
  group('CardContent', () {
    test('parses a poster and keeps only valid quiz questions', () {
      final c = CardContent.tryParse('poster', _content({'hero': '1907', 'hero_type': 'date', 'line': 'Jamshedpur'}))!;
      expect(c.kind, CardKind.poster);
      expect((c.data as PosterData).hero, '1907');
      expect(c.quiz, hasLength(1));
    });

    test('a myth poster needs its claim', () {
      expect(CardContent.tryParse('poster', _content({'hero': 'MYTH', 'hero_type': 'myth'})), isNull);
      expect(CardContent.tryParse('poster', _content({'hero': 'MYTH', 'hero_type': 'myth', 'claim': 'Earth is closest in summer'})),
          isNotNull);
    });

    test('missing hook or unknown kind gives null (shown as basic)', () {
      expect(CardContent.tryParse('poster', {'answer': 'a', 'remember': 'r', 'data': {}}), isNull);
      expect(CardContent.tryParse('video', _content({})), isNull);
    });

    test('cloze splits gaps and needs decoys', () {
      final c = CardContent.tryParse('cloze', _content({
        'text': 'Needs iron ore, {{coking coal}} and {{limestone}}.',
        'decoys': ['bauxite'],
      }))!;
      expect((c.data as ClozeData).answers, ['coking coal', 'limestone']);
      expect(parseCloze('{{a}} b').first.isGap, isTrue);
      expect(CardContent.tryParse('cloze', _content({'text': 'No gaps', 'decoys': ['x']})), isNull);
    });

    test('order needs 3-6 different items, kept in the given order', () {
      final c = CardContent.tryParse('order', _content({
        'prompt': 'Oldest first',
        'items': [
          {'label': 'Harappa', 'note': '2600 BCE'},
          {'label': 'Maurya'},
          {'label': 'Mughal'},
        ],
      }))!;
      final d = c.data as OrderData;
      expect(d.items.map((i) => i.label), ['Harappa', 'Maurya', 'Mughal']);
      expect(d.items.first.note, '2600 BCE');
      expect(CardContent.tryParse('order', _content({'items': [{'label': 'a'}, {'label': 'b'}]})), isNull);
      expect(CardContent.tryParse('order', _content({'items': [{'label': 'a'}, {'label': 'b'}, {'label': 'A'}]})), isNull);
    });

    test('locate needs 2-5 places in India, far enough apart to tap', () {
      Map<String, dynamic> pin(String l, num lat, num lon) => {'label': l, 'lat': lat, 'lon': lon};
      final c = CardContent.tryParse('locate', _content({'pins': [pin('Delhi', 28.6, 77.2), pin('Chennai', 13.1, 80.3)]}))!;
      expect((c.data as LocateData).pins.first, ('Delhi', 28.6, 77.2));
      expect(CardContent.tryParse('locate', _content({'pins': [pin('Delhi', 28.6, 77.2)]})), isNull);
      expect(CardContent.tryParse('locate', _content({'pins': [pin('Delhi', 28.6, 77.2), pin('Paris', 48.9, 2.35)]})), isNull);
      expect(CardContent.tryParse('locate', _content({'pins': [pin('Delhi', 28.6, 77.2), pin('Noida', 28.5, 77.4)]})), isNull);
    });

    test('reveal needs 2-3 layers; chat needs 2+ messages', () {
      expect(CardContent.tryParse('reveal', _content({'layers': [{'type': 'text', 'text': 'a'}]})), isNull);
      expect(
          CardContent.tryParse('reveal', _content({'layers': [{'type': 'text', 'text': 'a'}, {'type': 'image'}]})), isNotNull);
      expect(
          CardContent.tryParse('chat', _content({
            'messages': [
              {'from': 'user', 'text': 'Why?'},
              {'from': 'medha', 'text': 'Because.'},
            ],
          })),
          isNotNull);
    });
  });

  group('Bundles', () {
    test('fallback cuts a topic into lesson-sized level 1 bundles', () {
      final cards = List.generate(12, (i) => LessonCard(id: 'c$i', title: 'T$i', subtitle: 'S$i', tip: 'Tip$i'));
      final bundles = Bundle.fallback(_topic, cards);
      expect(bundles.length, 2);
      expect(bundles.expand((b) => b.cards).map((c) => c.id), [for (var i = 0; i < 12; i++) 'c$i']);
      expect(bundles.every((b) => b.level == 1 && b.presentation == BundlePresentation.feed), isTrue);
      expect(bundles.first.cards.first.hook, 'T0');
      expect(bundles.first.cards.first.remember, 'Tip0');
    });

    test('live row: cards in order, draft text ignored', () {
      final b = bundleFromRow(_topic, {
        'id': 'b1',
        'level': 2,
        'position': 1,
        'title': 'Why steel is basic',
        'presentation': 'feed',
        'knowledge_capsules': [
          _card('c2', 2, kind: 'poster', data: {'hero': '1907', 'hero_type': 'date', 'line': 'x'}),
          _card('c1', 1, kind: 'poster', data: {'hero': '1907', 'hero_type': 'date', 'line': 'x'}, status: 'draft'),
        ],
      })!;
      expect(b.cards.map((c) => c.id), ['c1', 'c2']);
      expect(b.cards[0].kind, CardKind.basic);
      expect(b.cards[0].hook, 'Title c1');
      expect(b.cards[1].kind, CardKind.poster);
    });

    test('draft text shows only in the owner\'s preview', () {
      final row = {
        'id': 'b9',
        'knowledge_capsules': [
          _card('c1', 1, kind: 'poster', data: {'hero': '1907', 'hero_type': 'date', 'line': 'x'}, status: 'draft'),
        ],
      };
      expect(bundleFromRow(_topic, row)!.cards.single.kind, CardKind.basic);
      expect(bundleFromRow(_topic, row, drafts: true)!.cards.single.kind, CardKind.poster);
    });

    test('a deck bundle with a card not yet live shows as ordinary cards', () {
      Map<String, dynamic> row(String status) => {
            'id': 'b2',
            'presentation': 'deck',
            'knowledge_capsules': [
              _card('c1', 1, kind: 'deck', data: {'front': 'F', 'back': 'B'}),
              _card('c2', 2, kind: 'deck', data: {'front': 'F', 'back': 'B'}, status: status),
            ],
          };
      expect(bundleFromRow(_topic, row('draft'))!.presentation, BundlePresentation.feed);
      expect(bundleFromRow(_topic, row('live'))!.presentation, BundlePresentation.deck);
      expect(pagesFor(bundleFromRow(_topic, row('live'))!), hasLength(1));
    });
  });

  group('subjectsFor', () {
    const h1 = FeedTopic(id: 'h1', name: 'H1', subject: 'History');
    const h2 = FeedTopic(id: 'h2', name: 'H2', subject: 'History');
    const h3 = FeedTopic(id: 'h3', name: 'H3', subject: 'History');
    const g1 = FeedTopic(id: 'g1', name: 'G1', subject: 'Geography');
    final all = [
      [h1, h2, h3],
      [g1],
    ];

    test('For you uses every subject; Saved none', () {
      expect(subjectsFor(const ForYou(), all), all);
      expect(subjectsFor(const SavedCards(), all), isEmpty);
    });

    test('a subject keeps only that subject', () {
      expect(subjectsFor(const SubjectFeed('Geography'), all), [
        [g1],
      ]);
    });

    test('a topic comes first, then the rest of its subject in order', () {
      expect(subjectsFor(const TopicFeed(h2), all).single.map((t) => t.id), ['h2', 'h1', 'h3']);
    });
  });

  group('RunPlanner', () {
    const h1 = FeedTopic(id: 'h1', name: 'H1', subject: 'History');
    const h2 = FeedTopic(id: 'h2', name: 'H2', subject: 'History');
    const g1 = FeedTopic(id: 'g1', name: 'G1', subject: 'Geography');

    test('subjects take turns; each continues its first unfinished topic', () {
      final p = RunPlanner([
        [h1, h2],
        [g1],
      ]);
      expect(p.next({}), h1);
      expect(p.next({}), g1);
      expect(p.next({'h1'}), h2);
      expect(p.next({'h1', 'g1'}), h2);
      expect(p.next({'h1', 'h2', 'g1'}), isNull);
    });
  });
}
