import 'package:flutter/material.dart';

import 'package:exam_prep_os/widgets/medha/kolam_mark.dart';

/// The app's one loader: the kolam with a bright stretch running round its
/// line (no tile). Use it wherever a spinner would go.
class MedhaLoader extends StatelessWidget {
  final double size;

  /// Line colour; the accent (ink) by default. Use onAccent on a filled button.
  final Color? color;
  const MedhaLoader({super.key, this.size = 40, this.color});

  @override
  Widget build(BuildContext context) =>
      Center(child: KolamMark(size: size, motion: KolamMotion.loading, tile: false, lineColor: color));
}
