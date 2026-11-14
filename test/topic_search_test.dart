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
  });

  test('a failed call gives null, so the picker keeps its name matches', () async {
    final s = TopicSearch(call: (_) async => throw Exception('offline'));
    expect(await s.search('stoicism'), isNull);
    expect(await s.search(' a '), isNull); // too short to search
  });

  testWidgets('no exact topic: the closest ones are shown and labelled', (tester) async {
    await _open(tester, (_) => {
          'strength': 'closest',
          'results': [
            {'topic_id': 'rome'},
            {'topic_id': 'unknown-to-the-app'},
          ],
        });
    await _type(tester, 'Roman emperors');
    expect(find.textContaining('We don\'t have "Roman emperors" yet'), findsOneWidget);
    expect(find.text('The Roman Republic'), findsOneWidget);
    expect(find.text('The Monsoon'), findsNothing);
  });

  testWidgets('nothing close: the search is noted, no topics shown', (tester) async {
    await _open(tester, (_) => {'strength': 'none', 'results': <Object>[]});
    await _type(tester, 'quantum chromodynamics');
    expect(find.textContaining('Nothing on "quantum chromodynamics" yet'), findsOneWidget);
    expect(find.byType(ListTile), findsNothing);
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
            {'topic_id': 'maurya'},
            {'topic_id': 'rome'},
          ],
        });
    await _type(tester, 'Mauryan');
    final tiles = tester.widgetList<ListTile>(find.byType(ListTile)).map((t) => (t.title as Text).data).toList();
    expect(tiles, ['Mauryan Administration', 'The Roman Republic']);
  });
}
