import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:exam_prep_os/feed/card_content.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';
import 'package:exam_prep_os/screens/feed/exercise_views.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

// The longest order card the format allows: 24-character labels and
// 16-character notes, placed in full on a narrow phone.
const _items = [
  ('Konkan coast north stret', 'Maharashtra, Goa'),
  ('Kanara coast and its bay', 'Karnataka (most)'),
  ('Malabar coast, far south', 'Kerala and Mahe.'),
];

CardPage _page() {
  final content = CardContent.tryParse('order', {
    'hook': 'Which coast comes first, going south?',
    'answer': 'Konkan, then Kanara, then Malabar.',
    'remember': 'Konkan, Kanara, Malabar: north to south.',
    'data': {
      'prompt': 'North to south',
      'items': [for (final (l, n) in _items) {'label': l, 'note': n}],
    },
  })!;
  final bundle = Bundle(
    id: 'b',
    topic: const FeedTopic(id: 't', name: 'Coastal plains', subject: 'Geography'),
    level: 1,
    position: 1,
    title: 'Western coast',
    presentation: BundlePresentation.feed,
    cards: [BundleCard(const LessonCard(id: 'c', title: 'Western coast'), content: content)],
  );
  return CardPage(bundle, 0);
}

void main() {
  for (final width in const [320.0, 412.0]) {
    testWidgets('order card with long labels and notes fits at ${width.toInt()} wide', (tester) async {
      tester.view.physicalSize = Size(width, 760);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final page = _page();
      await tester.pumpWidget(MaterialApp(
        theme: ThemeData(extensions: const [PrepColors.dark]),
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 64, 8),
            child: OrderView(page: page, data: page.card.content!.data as OrderData),
          ),
        ),
      ));
      for (final (label, _) in _items) {
        await tester.tap(find.widgetWithText(OutlinedButton, label));
        await tester.pump(const Duration(milliseconds: 400));
      }
      expect(tester.takeException(), isNull);
      for (final (label, note) in _items) {
        expect(find.text(label), findsOneWidget);
        expect(find.text(note), findsOneWidget);
      }
    });
  }
}
