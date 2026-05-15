class Question {
  final String id;
  final String topicId;
  final String questionText;
  final List<String> options;
  final int correctOption;
  final String? explanation;
  final int difficulty;
  final List<String> tags;

  Question({
    required this.id,
    required this.topicId,
    required this.questionText,
    required this.options,
    required this.correctOption,
    this.explanation,
    required this.difficulty,
    this.tags = const [],
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      topicId: json['topic_id'],
      questionText: json['question_text'],
      options: List<String>.from(json['options']),
      correctOption: json['correct_option'],
      explanation: json['explanation'],
      difficulty: json['difficulty'],
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'topic_id': topicId,
      'question_text': questionText,
      'options': options,
      'correct_option': correctOption,
      'explanation': explanation,
      'difficulty': difficulty,
      'tags': tags,
    };
  }
}
