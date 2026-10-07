import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
export 'package:exam_prep_os/widgets/content_cards.dart';

class DesignSystem {
  // Colors bridged to the new design handoff tokens
  static const Color primary = kAccent;
  static const Color background = Color(0xFF1E1B18); // Dark bg (warm charcoal)
  static const Color surface = Color(0xFF272320); // Dark surface
  static const Color innerBlock = Color(0xFF2E2926); // Dark surface2
  static const Color border = Color(0xFF38322D); // Dark line
  static const Color accent = kGood; // Success Green (old 'accent' was correct green)
  static const Color warning = kWarn; // Warning Amber
  static const Color error = Color(0xFFEF4444);
  static const Color onSurface = Color(0xFFF6F3EF);
  static const Color onSurfaceVariant = Color(0xFFB6ADA3);

  // Spacing bridged to new tokens
  static const double padding = Gap.pad; // 20.0
  static const double gap = Gap.gap; // 16.0
  static const double radius = R.card; // 22.0

  // Typography - unified to Plus Jakarta Sans
  static TextStyle get interFont => GoogleFonts.plusJakartaSans();
}
