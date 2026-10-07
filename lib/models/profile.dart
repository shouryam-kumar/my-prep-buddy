class Profile {
  final String id;
  final String? targetExam;
  final int studyHoursDaily;
  final int streakCount;
  final int totalXp;
  final bool onboardingCompleted;
  final String? fullName;
  final DateTime? examDate;
  final Map<String, double>? subjectVelocity;

  Profile({
    required this.id,
    this.targetExam,
    this.studyHoursDaily = 2,
    this.streakCount = 0,
    this.totalXp = 0,
    this.onboardingCompleted = false,
    this.fullName,
    this.examDate,
    this.subjectVelocity,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    Map<String, double>? velocity;
    if (json['subject_velocity'] != null) {
      velocity = (json['subject_velocity'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(key, (value as num).toDouble()),
      );
    }

    return Profile(
      id: json['id'],
      targetExam: json['target_exam'],
      studyHoursDaily: json['study_hours_daily'] ?? 2,
      streakCount: json['streak_count'] ?? 0,
      totalXp: json['total_xp'] ?? 0,
      onboardingCompleted: json['onboarding_completed'] ?? false,
      fullName: json['full_name'],
      examDate: json['exam_date'] != null ? DateTime.parse(json['exam_date']) : null,
      subjectVelocity: velocity,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'target_exam': targetExam,
      'study_hours_daily': studyHoursDaily,
      'streak_count': streakCount,
      'total_xp': totalXp,
      'onboarding_completed': onboardingCompleted,
      'full_name': fullName,
      'exam_date': examDate?.toIso8601String(),
      'subject_velocity': subjectVelocity,
    };
  }
}
