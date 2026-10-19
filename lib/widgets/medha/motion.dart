import 'package:flutter/widgets.dart';

/// Shared motion values for the Medha widgets.
class Motion {
  static const fast = Duration(milliseconds: 120);
  static const medium = Duration(milliseconds: 240);
  static const slow = Duration(milliseconds: 600);

  /// Overshoot used for "landing" moments (trophy, burst, bump).
  static const Curve pop = Cubic(0.3, 1.5, 0.5, 1);

  /// True when the user asked the OS to reduce motion; decorative animation
  /// should then be skipped (state changes still happen, just instantly).
  static bool reduced(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;
}
