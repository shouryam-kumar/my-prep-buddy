import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:exam_prep_os/feed/card_content.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';
import 'package:exam_prep_os/screens/feed/feed_kinds.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

Future<void> _pump(WidgetTester tester, String text, {bool anyOrder = false}) async {
  final data = ClozeData(parseCloze(text), const ['Ganga', 'Indus'], anyOrder: anyOrder);
  final content = CardContent(kind: CardKind.cloze, hook: 'h', answer: 'a', remember: 'Both drain it.', data: data);
  final bundle = Bundle(
    id: 'b',
    topic: const FeedTopic(id: 't', name: 'Topic', subject: 'Geography'),
    level: 1,
    position: 1,
    title: 'Rivers',
    presentation: BundlePresentation.feed,
    cards: [BundleCard(const LessonCard(id: 'c1', title: 'Rivers'), content: content)],
  );
  await tester.pumpWidget(MaterialApp(
    theme: ThemeData(extensions: const [PrepColors.dark]),
    home: Scaffold(body: ClozeView(page: CardPage(bundle, 0), data: data)),
  ));
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('a list-like cloze takes its words in either order', (tester) async {
    await _pump(tester, 'Rivers such as the {{Chambal}} and {{Son}} drain it.', anyOrder: true);
    // The second gap's word first.
    await tester.tap(find.widgetWithText(OutlinedButton, 'Son'));
    await tester.pump();
    await tester.tap(find.widgetWithText(OutlinedButton, 'Chambal'));
    await tester.pump(const Duration(milliseconds: 400));
    // Both words now show in the sentence (as well as on their used chips).
    expect(find.text('Son'), findsNWidgets(2));
    expect(find.text('Chambal'), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('by default the gaps fill in order', (tester) async {
    await _pump(tester, 'Rishabhanatha has the {{bull}} and Mahavira the {{lion}}.');
    await tester.tap(find.widgetWithText(OutlinedButton, 'lion'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('lion'), findsOneWidget); // only the chip: not accepted first
    await tester.tap(find.widgetWithText(OutlinedButton, 'bull'));
    await tester.pump();
    await tester.tap(find.widgetWithText(OutlinedButton, 'lion'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('lion'), findsNWidgets(2));
  });

  testWidgets('a decoy is still wrong', (tester) async {
    await _pump(tester, 'Rivers such as the {{Chambal}} and {{Son}} drain it.');
    await tester.tap(find.widgetWithText(OutlinedButton, 'Ganga'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Ganga'), findsOneWidget); // only the chip, no gap filled
  });
}
