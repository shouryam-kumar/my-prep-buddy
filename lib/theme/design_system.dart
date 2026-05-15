import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
export 'package:exam_prep_os/widgets/content_cards.dart';

class DesignSystem {
  // Colors
  static const Color primary = Color(0xFF5B8CFF);
  static const Color background = Color(0xFF0B1220);
  static const Color surface = Color(0xFF172235);
  static const Color innerBlock = Color(0xFF1D2B44);
  static const Color border = Color(0xFF2B3B57);
  static const Color accent = Color(0xFF22C55E); // Success Green
  static const Color warning = Color(0xFFF59E0B); // Warning Amber
  static const Color error = Color(0xFFF87171);
  static const Color onSurface = Color(0xFFEAF0F8);
  static const Color onSurfaceVariant = Color(0xFFAAB7CC);

  // Spacing
  static const double padding = 20.0;
  static const double gap = 12.0;
  static const double radius = 16.0;

  // Typography
  static TextStyle get interFont => GoogleFonts.inter();
}

