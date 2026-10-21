import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

Widget _host(Widget child, {bool reduceMotion = false}) => MaterialApp(
      theme: buildPrepTheme(brightness: Brightness.light),
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: reduceMotion),
        child: Center(child: child),
      ),
    );

void main() {
  testWidgets('draw-on settles after the intro', (tester) async {
    await tester.pumpWidget(_host(const KolamMark(motion: KolamMotion.drawOn)));
    await tester.pump(const Duration(milliseconds: 600));
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('loading keeps going until removed', (tester) async {
    await tester.pumpWidget(_host(const KolamMark(motion: KolamMotion.loading, tile: false)));
    await tester.pump(const Duration(seconds: 3));
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pumpWidget(_host(const SizedBox()));
    expect(tester.takeException(), isNull);
  });

  testWidgets('reduced motion shows the finished mark at once', (tester) async {
    await tester.pumpWidget(_host(const KolamMark(motion: KolamMotion.loading), reduceMotion: true));
    await tester.pump();
    expect(tester.hasRunningAnimations, isFalse);
  });
}
