import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

Widget _app(bool busy) => MaterialApp(
      theme: buildPrepTheme(brightness: Brightness.dark),
      home: MedhaBusy(busy: busy, builder: (_) => const Text('done')),
    );

void main() {
  testWidgets('a load quicker than the delay shows no loader', (t) async {
    await t.pumpWidget(_app(true));
    await t.pump(const Duration(milliseconds: 100));
    expect(find.byType(KolamMark), findsNothing);
    await t.pumpWidget(_app(false));
    expect(find.text('done'), findsOneWidget);
  });

  testWidgets('once shown, the loader finishes a whole lap', (t) async {
    await t.pumpWidget(_app(true));
    await t.pump(const Duration(milliseconds: 500)); // shown for 300 ms
    expect(find.byType(KolamMark), findsOneWidget);
    await t.pumpWidget(_app(false));
    await t.pump(const Duration(milliseconds: 700)); // 1000 ms of a 1100 ms lap
    expect(find.text('done'), findsNothing);
    await t.pump(const Duration(milliseconds: 150));
    expect(find.text('done'), findsOneWidget);
  });

  testWidgets('a longer load stops at the end of its lap', (t) async {
    await t.pumpWidget(_app(true));
    await t.pump(const Duration(milliseconds: 1500)); // shown for 1300 ms
    await t.pumpWidget(_app(false));
    await t.pump(const Duration(milliseconds: 850)); // 2150 of 2200 ms
    expect(find.text('done'), findsNothing);
    await t.pump(const Duration(milliseconds: 100));
    expect(find.text('done'), findsOneWidget);
  });
}
