import 'dart:math';

/// The one level formula (it was computed differently on Profile and in
/// Community). Level n starts at 25·(n-1)² XP: 0, 25, 100, 225, 400, 625…
class Level {
  final int level;
  /// 0..1 progress towards the next level.
  final double progress;

  const Level._(this.level, this.progress);

  factory Level.fromXp(int xp) {
    final safe = max(0, xp);
    final level = (sqrt(safe) / 5).floor() + 1;
    final start = 25 * (level - 1) * (level - 1);
    final next = 25 * level * level;
    return Level._(level, (safe - start) / (next - start));
  }

  String get title {
    if (level < 5) return 'Novice Aspirant';
    if (level < 10) return 'Dedicated Scholar';
    if (level < 20) return 'Tactical Expert';
    if (level < 30) return 'Master Strategist';
    return 'Medha Legend';
  }

  /// "LVL 6 • Dedicated Scholar"
  String get label => 'LVL $level • $title';
}
