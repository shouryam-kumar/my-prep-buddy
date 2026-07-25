/// Data model for a focus session record.
///
/// Maps to the `focus_sessions` Supabase table.
class FocusSession {
  final String id;
  final String userId;
  final DateTime startTime;
  final DateTime? endTime;
  final int plannedDurationMinutes;
  final int actualDurationSeconds;
  final bool completed;
  final bool interrupted;
  final int distractionAttempts;
  final int distractionsResisted;
  final bool recovered;
  final int focusScore;
  final int xpEarned;
  final String backgroundSound;
  final String? exitReason;
  final DateTime createdAt;

  FocusSession({
    required this.id,
    required this.userId,
    required this.startTime,
    this.endTime,
    required this.plannedDurationMinutes,
    this.actualDurationSeconds = 0,
    this.completed = false,
    this.interrupted = false,
    this.distractionAttempts = 0,
    this.distractionsResisted = 0,
    this.recovered = false,
    this.focusScore = 0,
    this.xpEarned = 0,
    this.backgroundSound = 'none',
    this.exitReason,
    required this.createdAt,
  });

  factory FocusSession.fromJson(Map<String, dynamic> json) {
    return FocusSession(
      id: json['id'],
      userId: json['user_id'],
      startTime: DateTime.parse(json['start_time']),
      endTime: json['end_time'] != null ? DateTime.parse(json['end_time']) : null,
      plannedDurationMinutes: json['planned_duration_minutes'] ?? 25,
      actualDurationSeconds: json['actual_duration_seconds'] ?? 0,
      completed: json['completed'] ?? false,
      interrupted: json['interrupted'] ?? false,
      distractionAttempts: json['distraction_attempts'] ?? 0,
      distractionsResisted: json['distractions_resisted'] ?? 0,
      recovered: json['recovered'] ?? false,
      focusScore: json['focus_score'] ?? 0,
      xpEarned: json['xp_earned'] ?? 0,
      backgroundSound: json['background_sound'] ?? 'none',
      exitReason: json['exit_reason'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'start_time': startTime.toIso8601String(),
      'end_time': endTime?.toIso8601String(),
      'planned_duration_minutes': plannedDurationMinutes,
      'actual_duration_seconds': actualDurationSeconds,
      'completed': completed,
      'interrupted': interrupted,
      'distraction_attempts': distractionAttempts,
      'distractions_resisted': distractionsResisted,
      'recovered': recovered,
      'focus_score': focusScore,
      'xp_earned': xpEarned,
      'background_sound': backgroundSound,
      'exit_reason': exitReason,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// Create a copy with updated fields
  FocusSession copyWith({
    DateTime? endTime,
    int? actualDurationSeconds,
    bool? completed,
    bool? interrupted,
    int? distractionAttempts,
    int? distractionsResisted,
    bool? recovered,
    int? focusScore,
    int? xpEarned,
    String? exitReason,
  }) {
    return FocusSession(
      id: id,
      userId: userId,
      startTime: startTime,
      endTime: endTime ?? this.endTime,
      plannedDurationMinutes: plannedDurationMinutes,
      actualDurationSeconds: actualDurationSeconds ?? this.actualDurationSeconds,
      completed: completed ?? this.completed,
      interrupted: interrupted ?? this.interrupted,
      distractionAttempts: distractionAttempts ?? this.distractionAttempts,
      distractionsResisted: distractionsResisted ?? this.distractionsResisted,
      recovered: recovered ?? this.recovered,
      focusScore: focusScore ?? this.focusScore,
      xpEarned: xpEarned ?? this.xpEarned,
      backgroundSound: backgroundSound,
      exitReason: exitReason ?? this.exitReason,
      createdAt: createdAt,
    );
  }
}
