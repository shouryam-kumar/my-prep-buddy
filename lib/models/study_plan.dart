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

  StudyPlan({
    required this.id,
    required this.userId,
    this.topicId,
    required this.title,
    required this.description,
    required this.scheduledDate,
    this.status = PlanStatus.pending,
    this.topicName,
  });

  factory StudyPlan.fromJson(Map<String, dynamic> json) {
    return StudyPlan(
      id: json['id'],
      userId: json['user_id'],
      topicId: json['topic_id'],
      title: json['title'],
      description: json['description'] ?? '',
      scheduledDate: DateTime.parse(json['scheduled_date']),
      status: _parseStatus(json['status']),
      topicName: json['topics']?['name'],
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
