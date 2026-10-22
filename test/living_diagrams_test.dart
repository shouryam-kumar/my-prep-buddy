import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:exam_prep_os/feed/card_content.dart';
import 'package:exam_prep_os/screens/feed/living_diagrams.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

const _flow = LivingData('flow', {
  'steps': [
    {'label': 'Iron ore + coke', 'note': 'fed into the blast furnace'},
    {'label': 'Pig iron', 'note': 'molten iron with carbon'},
    {'label': 'Steel', 'note': 'carbon cut down, alloys added'},
  ],
});
const _versus = LivingData('versus', {
  'left': {'label': 'Cyclone'},
  'right': {'label': 'Anticyclone'},
  'rows': [
    {'k': 'Pressure', 'left': 'Low', 'right': 'High'},
    {'k': 'Weather', 'left': 'Clouds, rain', 'right': 'Clear, calm'},
  ],
});
const _cycle = LivingData('cycle', {
  'center': 'Prices keep rising',
  'steps': [
    {'label': 'Prices rise'},
    {'label': 'Workers ask for more'},
    {'label': 'Costs rise'},
    {'label': 'Firms raise prices'},
    {'label': 'Expectations'},
  ],
});

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  test('bad or unknown data falls back (null)', () {
    Widget? w(LivingData d) => livingDiagram(d, accent: Colors.orange, animate: false);
    expect(w(_flow), isNotNull);
    expect(w(const LivingData('map', {})), isNull);
    expect(w(const LivingData('flow', {'steps': [{'label': 'Only one'}]})), isNull);
    expect(w(const LivingData('versus', {'left': {'label': 'A'}, 'rows': []})), isNull);
    expect(w(const LivingData('cycle', {'steps': [{'label': 'a'}, {'label': 'b'}]})), isNull);
  });

  for (final size in const [Size(300, 380), Size(380, 560)]) {
    for (final (name, data) in const [('flow', _flow), ('versus', _versus), ('cycle', _cycle)]) {
      testWidgets('$name lays out at ${size.width.toInt()}x${size.height.toInt()}', (tester) async {
        await tester.pumpWidget(MaterialApp(
          theme: ThemeData(extensions: const [PrepColors.dark]),
          home: Scaffold(
            body: Center(
              child: SizedBox.fromSize(
                size: size,
                child: livingDiagram(data, accent: Colors.orange, animate: true),
              ),
            ),
          ),
        ));
        await tester.pump(const Duration(milliseconds: 600));
        expect(tester.takeException(), isNull);
      });
    }
  }
}
