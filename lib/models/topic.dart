class Topic {
  final String id;
  final String? parentId;
  final String? subject;
  final String name;
  final double weightage;
  final bool isActive;
  final bool hasChildren;

  Topic({
    required this.id,
    this.parentId,
    this.subject,
    required this.name,
    this.weightage = 1.0,
    this.isActive = true,
    this.description,
    this.hasChildren = false,
  });

  final String? description;

  factory Topic.fromJson(Map<String, dynamic> json) {
    return Topic(
      id: json['id'],
      parentId: json['parent_id'],
      subject: json['subject'],
      name: json['name'],
      weightage: (json['weightage'] as num?)?.toDouble() ?? 1.0,
      isActive: json['is_active'] ?? true,
      description: json['description'],
      hasChildren: json['has_children'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parent_id': parentId,
      'subject': subject,
      'name': name,
      'weightage': weightage,
      'is_active': isActive,
      'description': description,
      'has_children': hasChildren,
    };
  }
}
