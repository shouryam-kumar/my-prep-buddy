import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/feed/topic_search.dart';
import 'package:exam_prep_os/screens/feed/feed_picker.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

const _subjects = [
  [
    FeedTopic(id: 'rome', name: 'The Roman Republic', subject: 'History'),
    FeedTopic(id: 'maurya', name: 'Mauryan Administration', subject: 'History'),
  ],
  [FeedTopic(id: 'monsoon', name: 'The Monsoon', subject: 'Geography')],
];

Future<void> _open(WidgetTester tester, Map<String, dynamic>? Function(String q) reply) async {
  await tester.pumpWidget(MaterialApp(
    theme: ThemeData(extensions: const [PrepColors.dark]),
    home: Builder(
      builder: (context) => Scaffold(
        body: TextButton(
          onPressed: () => showFeedPicker(context,
              subjects: _subjects, current: const ForYou(), search: TopicSearch(call: (q) async => reply(q))),
          child: const Text('open'),
        ),
      ),
    ),
  ));
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

Future<void> _type(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pump();
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('the server reply is read into a strength and topic ids', () async {
    final s = TopicSearch(call: (_) async => {
          'strength': 'closest',
          'results': [
            {'topic_id': 'rome', 'name': 'The Roman Republic', 'score': 0.82},
            {'name': 'no id'},
          ],
        });
    final r = await s.search('roman emperors');
    expect(r!.strength, SearchStrength.closest);
    expect(r.topicIds, ['rome']);
    expect(r.matches, 0);
    expect(r.corrected, isNull);
  });

  test('a failed call gives null, so the picker keeps its name matches', () async {
    final s = TopicSearch(call: (_) async => throw Exception('offline'));
    expect(await s.search('stoicism'), isNull);
    expect(await s.search(' a '), isNull); // too short to search
  });

  testWidgets('no exact topic: the closeby topics are shown under a heading', (tester) async {
    await _open(tester, (_) => {
          'strength': 'closest',
          'results': [
            {'topic_id': 'maurya', 'score': 0.61},
            {'topic_id': 'unknown-to-the-app', 'score': 0.6},
            {'topic_id': 'rome', 'score': 0.59},
          ],
        });
    await _type(tester, 'Gupta emperors');
    expect(find.textContaining('No topic called "Gupta emperors" yet'), findsOneWidget);
    expect(find.text('CLOSEBY TOPICS'), findsOneWidget);
    final tiles = tester.widgetList<ListTile>(find.byType(ListTile)).map((t) => (t.title as Text).data).toList();
    expect(tiles, ['Mauryan Administration', 'The Roman Republic']);
  });

  testWidgets('far-off search: still shows the closeby topics we have', (tester) async {
    await _open(tester, (_) => {
          'strength': 'closest',
          'results': [
            {'topic_id': 'monsoon', 'score': 0.57},
          ],
        });
    await _type(tester, 'learn guitar');
    expect(find.textContaining('No topic called "learn guitar" yet'), findsOneWidget);
    expect(find.text('CLOSEBY TOPICS'), findsOneWidget);
    expect(find.text('The Monsoon'), findsOneWidget);
  });

  testWidgets('a corrected typo says what was searched for', (tester) async {
    await _open(tester, (_) => {
          'strength': 'match',
          'corrected': 'monsoon',
          'results': [
            {'topic_id': 'monsoon', 'score': 0.85},
            {'topic_id': 'rome', 'score': 0.62},
          ],
        });
    await _type(tester, 'monsoom');
    expect(find.text('Showing results for "monsoon"'), findsOneWidget);
    expect(find.textContaining('No topic called'), findsNothing);
    expect(find.text('RELATED TOPICS'), findsOneWidget);
    final tiles = tester.widgetList<ListTile>(find.byType(ListTile)).map((t) => (t.title as Text).data).toList();
    expect(tiles, ['The Monsoon', 'The Roman Republic']);
  });

  testWidgets('a name match shows at once and stays when the server is unreachable', (tester) async {
    await _open(tester, (_) => null);
    await tester.enterText(find.byType(TextField), 'monsoon');
    await tester.pump();
    expect(find.text('The Monsoon'), findsOneWidget); // before the pause
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();
    expect(find.text('The Monsoon'), findsOneWidget);
  });

  testWidgets('a match lists name matches first, then related topics', (tester) async {
    await _open(tester, (_) => {
          'strength': 'match',
          'results': [
            {'topic_id': 'maurya', 'score': 0.85},
            {'topic_id': 'rome', 'score': 0.6},
          ],
        });
    await _type(tester, 'Mauryan');
    expect(find.text('RELATED TOPICS'), findsOneWidget);
    final tiles = tester.widgetList<ListTile>(find.byType(ListTile)).map((t) => (t.title as Text).data).toList();
    expect(tiles, ['Mauryan Administration', 'The Roman Republic']);
  });
}
