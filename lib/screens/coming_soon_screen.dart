import 'package:flutter/material.dart';

import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// The third tab while its new feature is being made (the mock tests that
/// were here were removed 25 Oct). Static: nothing to tap.
class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Scaffold(
      backgroundColor: c.bg,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const KolamMark(size: 72),
              const SizedBox(height: 24),
              Text('Coming soon',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: c.ink, fontSize: 26, fontWeight: FontWeight.w700, letterSpacing: -0.5)),
              const SizedBox(height: 8),
              Text("Something new is on its way here. Until then, there's plenty to read in your feed.",
                  textAlign: TextAlign.center, style: TextStyle(color: c.ink2, fontSize: 15, height: 1.45)),
            ]),
          ),
        ),
      ),
    );
  }
}
