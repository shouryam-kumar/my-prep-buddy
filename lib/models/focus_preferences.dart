/// Data model for per-user focus preferences.
///
/// Maps to the `focus_preferences` Supabase table.
class FocusPreferences {
  final int preferredDurationMinutes;
  final String preferredSound;
  final bool strictMode;
  final bool notificationsEnabled;
  final List<String> blockedApps;

  const FocusPreferences({
    this.preferredDurationMinutes = 25,
    this.preferredSound = 'none',
    this.strictMode = false,
    this.notificationsEnabled = true,
    this.blockedApps = const [],
  });

  factory FocusPreferences.fromJson(Map<String, dynamic> json) {
    return FocusPreferences(
      preferredDurationMinutes: json['preferred_duration_minutes'] ?? 25,
      preferredSound: json['preferred_sound'] ?? 'none',
      strictMode: json['strict_mode'] ?? false,
      notificationsEnabled: json['notifications_enabled'] ?? true,
      blockedApps: List<String>.from(json['blocked_apps'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'preferred_duration_minutes': preferredDurationMinutes,
      'preferred_sound': preferredSound,
      'strict_mode': strictMode,
      'notifications_enabled': notificationsEnabled,
      'blocked_apps': blockedApps,
    };
  }

  FocusPreferences copyWith({
    int? preferredDurationMinutes,
    String? preferredSound,
    bool? strictMode,
    bool? notificationsEnabled,
    List<String>? blockedApps,
  }) {
    return FocusPreferences(
      preferredDurationMinutes: preferredDurationMinutes ?? this.preferredDurationMinutes,
      preferredSound: preferredSound ?? this.preferredSound,
      strictMode: strictMode ?? this.strictMode,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      blockedApps: blockedApps ?? this.blockedApps,
    );
  }
}

/// Available background sound options during focus sessions.
class FocusSounds {
  static const List<FocusSoundOption> all = [
    FocusSoundOption(id: 'none', label: 'None', icon: '🔇'),
    FocusSoundOption(id: 'rain', label: 'Rain', icon: '🌧️'),
    FocusSoundOption(id: 'brown_noise', label: 'Brown Noise', icon: '🟤'),
    FocusSoundOption(id: 'white_noise', label: 'White Noise', icon: '⚪'),
    FocusSoundOption(id: 'forest', label: 'Forest', icon: '🌲'),
    FocusSoundOption(id: 'library', label: 'Library', icon: '📚'),
  ];
}

class FocusSoundOption {
  final String id;
  final String label;
  final String icon;

  const FocusSoundOption({
    required this.id,
    required this.label,
    required this.icon,
  });
}

/// Focus level definitions based on consistency metrics.
class FocusLevel {
  final int level;
  final String title;
  final String emoji;
  final int minXp;

  const FocusLevel({
    required this.level,
    required this.title,
    required this.emoji,
    required this.minXp,
  });

  static const List<FocusLevel> levels = [
    FocusLevel(level: 1, title: 'Explorer', emoji: '🔍', minXp: 0),
    FocusLevel(level: 2, title: 'Learner', emoji: '📖', minXp: 200),
    FocusLevel(level: 3, title: 'Focused', emoji: '🎯', minXp: 600),
    FocusLevel(level: 4, title: 'Deep Worker', emoji: '⚡', minXp: 1500),
    FocusLevel(level: 5, title: 'Master', emoji: '👑', minXp: 3500),
  ];

  /// Returns the focus level for a given total focus XP.
  static FocusLevel forXp(int totalXp) {
    for (int i = levels.length - 1; i >= 0; i--) {
      if (totalXp >= levels[i].minXp) return levels[i];
    }
    return levels[0];
  }

  /// Returns XP needed for the next level, or null if at max.
  static int? xpToNextLevel(int totalXp) {
    final current = forXp(totalXp);
    if (current.level >= levels.length) return null;
    return levels[current.level].minXp - totalXp;
  }

  /// Returns XP progress within current level as 0.0-1.0.
  static double progressInLevel(int totalXp) {
    final current = forXp(totalXp);
    if (current.level >= levels.length) return 1.0;
    final next = levels[current.level];
    final range = next.minXp - current.minXp;
    if (range <= 0) return 1.0;
    return ((totalXp - current.minXp) / range).clamp(0.0, 1.0);
  }
}
