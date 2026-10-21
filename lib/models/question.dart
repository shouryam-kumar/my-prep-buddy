class Question {
  final String id;
  final String topicId;
  final String questionText;
  final List<String> options;
  /// The answer key is not sent to the app: these are null until the server
  /// has graded an answer (see [revealed]).
  final int? correctOption;
  final String? explanation;
  final int difficulty;
  final List<String> tags;

  Question({
    required this.id,
    required this.topicId,
    required this.questionText,
    required this.options,
    this.correctOption,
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
      correctOption: json['correct_option'] as int?,
      explanation: json['explanation'],
      difficulty: json['difficulty'],
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  /// This question with the key the server returned after grading.
  Question revealed(AnswerCheck check) => Question(
        id: id,
        topicId: topicId,
        questionText: questionText,
        options: options,
        correctOption: check.correctOption,
        explanation: check.explanation ?? explanation,
        difficulty: difficulty,
        tags: tags,
      );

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

/// The server's verdict on one answer (`check_answer`).
class AnswerCheck {
  final bool correct;
  final int correctOption;
  final String? explanation;

  const AnswerCheck({required this.correct, required this.correctOption, this.explanation});

  factory AnswerCheck.fromJson(Map<String, dynamic> json) => AnswerCheck(
        correct: json['correct'] == true,
        correctOption: (json['correct_option'] as num).toInt(),
        explanation: json['explanation'] as String?,
      );
}

/// A graded mock (`submit_mock`): the score and, per question in the order
/// shown, the answer given and the key.
class MockResult {
  final int score;
  final int total;
  final List<MockReviewItem> review;

  const MockResult({required this.score, required this.total, required this.review});

  factory MockResult.fromJson(Map<String, dynamic> json) => MockResult(
        score: (json['score'] as num).toInt(),
        total: (json['total'] as num).toInt(),
        review: [
          for (final r in (json['review'] as List? ?? const []))
            MockReviewItem(
              questionId: r['question_id'] as String,
              selectedOption: (r['selected_option'] as num?)?.toInt(),
              correct: r['correct'] == true,
              correctOption: (r['correct_option'] as num).toInt(),
              explanation: r['explanation'] as String?,
            ),
        ],
      );
}

class MockReviewItem {
  final String questionId;
  final int? selectedOption;
  final bool correct;
  final int correctOption;
  final String? explanation;

  const MockReviewItem({
    required this.questionId,
    required this.selectedOption,
    required this.correct,
    required this.correctOption,
    this.explanation,
  });
}
