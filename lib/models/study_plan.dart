enum PlanStatus { pending, completed, missed }

class StudyPlan {
  final String id;
  final String userId;
  final String? topicId;
  final String title;
  final String description;
  final DateTime scheduledDate;
  final PlanStatus status;
  final String? topicName; // Join field
  final int estimatedTimeMinutes;

  StudyPlan({
    required this.id,
    required this.userId,
    this.topicId,
    required this.title,
    required this.description,
    required this.scheduledDate,
    this.status = PlanStatus.pending,
    this.topicName,
    this.estimatedTimeMinutes = 30,
  });

  factory StudyPlan.fromJson(Map<String, dynamic> json) {
    final topicName = json['topics']?['name'] ?? 'Core Session';
    final rawTitle = json['title'] as String?;
    final rawDesc = json['description'] as String?;
    final aiReason = json['ai_reason'] as String?;

    String title = json['execution_order'] == 1 ? 'Theory: $topicName' : 'Practice: $topicName';
    String description = 'Complete this daily milestone to build mastery.';

    if (rawTitle != null && rawTitle.isNotEmpty) {
      title = rawTitle;
    }
    if (rawDesc != null && rawDesc.isNotEmpty) {
      description = rawDesc;
    }

    if (aiReason != null && aiReason.isNotEmpty) {
      if (aiReason.startsWith('Title: ') && aiReason.contains(' | Description: ')) {
        final parts = aiReason.split(' | Description: ');
        if (parts.length >= 2) {
          title = parts[0].substring(7);
          description = parts.sublist(1).join(' | Description: ');
        }
      } else {
        description = aiReason;
      }
    }

    return StudyPlan(
      id: json['id'],
      userId: json['user_id'],
      topicId: json['topic_id'],
      title: title,
      description: description,
      scheduledDate: DateTime.parse(json['scheduled_date']),
      status: _parseStatus(json['status']),
      topicName: json['topics']?['name'],
      estimatedTimeMinutes: json['estimated_time_minutes'] ?? 30,
    );
  }

  static PlanStatus _parseStatus(String? status) {
    switch (status) {
      case 'completed':
        return PlanStatus.completed;
      case 'missed':
        return PlanStatus.missed;
      default:
        return PlanStatus.pending;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'topic_id': topicId,
      'title': title,
      'description': description,
      'scheduled_date': scheduledDate.toIso8601String(),
      'status': status.name,
    };
  }
}
