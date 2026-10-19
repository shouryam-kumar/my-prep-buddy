import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

/// The subject colour for a course or topic name (subject tags only, never
/// buttons; see PrepColors).
Color courseColor(PrepColors c, String name) {
  final n = name.toLowerCase();
  if (n.contains('geograph')) return c.geo;
  if (n.contains('polity')) return c.pol;
  if (n.contains('histor')) return c.his;
  if (n.contains('econom')) return c.eco;
  return c.accent;
}

/// "History" -> "H", "Indian Polity" -> "P".
String courseInitial(String name) {
  final trimmed = name.replaceFirst('Indian ', '').trim();
  return trimmed.isEmpty ? '?' : trimmed[0].toUpperCase();
}
