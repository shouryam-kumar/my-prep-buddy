/// Event types logged during a focus session.
///
/// Maps to the `event_type` text column in `focus_events`.
enum FocusEventType {
  sessionStarted('SESSION_STARTED'),
  sessionPaused('SESSION_PAUSED'),
  sessionResumed('SESSION_RESUMED'),
  urgeTriggered('URGE_TRIGGERED'),
  urgeResisted('URGE_RESISTED'),
  urgeSuccumbed('URGE_SUCCUMBED'),
  twoMinuteChallengeStarted('TWO_MINUTE_CHALLENGE_STARTED'),
  twoMinuteChallengeCompleted('TWO_MINUTE_CHALLENGE_COMPLETED'),
  recoveryModeEntered('RECOVERY_MODE_ENTERED'),
  recoverySuccessful('RECOVERY_SUCCESSFUL'),
  recoveryFailed('RECOVERY_FAILED'),
  sessionCompleted('SESSION_COMPLETED'),
  sessionInterrupted('SESSION_INTERRUPTED'),
  sessionEndedEarly('SESSION_ENDED_EARLY');

  final String value;
  const FocusEventType(this.value);

  static FocusEventType fromString(String s) {
    return FocusEventType.values.firstWhere(
      (e) => e.value == s,
      orElse: () => FocusEventType.sessionStarted,
    );
  }
}

/// Data model for a focus event record.
///
/// Maps to the `focus_events` Supabase table.
class FocusEvent {
  final String id;
  final String sessionId;
  final FocusEventType eventType;
  final DateTime timestamp;
  final Map<String, dynamic>? metadata;

  FocusEvent({
    required this.id,
    required this.sessionId,
    required this.eventType,
    required this.timestamp,
    this.metadata,
  });

  factory FocusEvent.fromJson(Map<String, dynamic> json) {
    return FocusEvent(
      id: json['id'],
      sessionId: json['session_id'],
      eventType: FocusEventType.fromString(json['event_type'] ?? ''),
      timestamp: DateTime.parse(json['timestamp']),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'session_id': sessionId,
      'event_type': eventType.value,
      'timestamp': timestamp.toIso8601String(),
      'metadata': metadata,
    };
  }
}

/// Reasons a user might end a focus session early.
/// Used in the exit survey to personalize future sessions.
enum FocusExitReason {
  phoneAddiction('Phone addiction', '📱'),
  bored('Bored', '😴'),
  tooDifficult('Too difficult', '🤯'),
  tooEasy('Too easy', '😐'),
  tired('Tired', '😩'),
  hungry('Hungry', '🍔'),
  someoneCalledMe('Someone called me', '📞'),
  urgentWork('Urgent work', '🚨'),
  other('Other', '❓');

  final String label;
  final String emoji;
  const FocusExitReason(this.label, this.emoji);
}

/// Types of urge-mode interventions shown to users.
enum UrgeIntervention {
  guidedBreathing,
  twoMinuteChallenge,
  progressReminder,
  motivationalNudge,
  streakProtector,
}
