import 'dart:math';

/// One knowledge card, as far as lessons are concerned.
class LessonCard {
  final String id;
  final String title;
  final String subtitle;
  final String term;
  final String definition;
  final String tip;
  final String? imageUrl;

  const LessonCard({
    required this.id,
    required this.title,
    this.subtitle = '',
    this.term = '',
    this.definition = '',
    this.tip = '',
    this.imageUrl,
  });

  factory LessonCard.fromCapsule(Map<String, dynamic> row) => LessonCard(
        id: row['id'] as String,
        title: (row['title'] as String?)?.trim() ?? '',
        subtitle: (row['subtitle'] as String?)?.trim() ?? '',
        term: (row['glossary_term'] as String?)?.trim() ?? '',
        definition: (row['glossary_definition'] as String?)?.trim() ?? '',
        tip: (row['tip_text'] as String?)?.trim() ?? '',
        imageUrl: row['image_url'] as String?,
      );

  bool get hasPair => term.isNotEmpty && definition.isNotEmpty;
}

/// Something the learner does in a lesson. Everything except [ConceptExercise]
/// is graded.
sealed class Exercise {
  final LessonCard card;
  /// True for a mistake being asked again at the end of the lesson.
  final bool isRetry;
  const Exercise(this.card, {this.isRetry = false});

  bool get graded => this is! ConceptExercise;
  Exercise asRetry();
}

/// Read a new card.
class ConceptExercise extends Exercise {
  const ConceptExercise(super.card);
  @override
  Exercise asRetry() => this;
}

/// "Which of these fits: `definition`?" — or, for fill-the-blank, the card's
/// sentence with the term blanked out.
class ChoiceExercise extends Exercise {
  final ChoiceKind kind;
  final String prompt;
  final List<String> options;
  final int answerIndex;

  const ChoiceExercise(super.card,
      {required this.kind, required this.prompt, required this.options, required this.answerIndex, super.isRetry});

  @override
  Exercise asRetry() =>
      ChoiceExercise(card, kind: kind, prompt: prompt, options: options, answerIndex: answerIndex, isRetry: true);
}

enum ChoiceKind { termForDefinition, fillBlank }

/// "`term`: `definition`. True or false?"
class TrueFalseExercise extends Exercise {
  final String statement;
  final bool isTrue;

  const TrueFalseExercise(super.card, {required this.statement, required this.isTrue, super.isRetry});

  @override
  Exercise asRetry() => TrueFalseExercise(card, statement: statement, isTrue: isTrue, isRetry: true);
}

/// Match each term with its definition.
class MatchExercise extends Exercise {
  final List<LessonCard> pairs;
  /// Definitions in display order (a permutation of [pairs]).
  final List<int> definitionOrder;

  const MatchExercise(super.card, {required this.pairs, required this.definitionOrder, super.isRetry});

  @override
  Exercise asRetry() => MatchExercise(card, pairs: pairs, definitionOrder: definitionOrder, isRetry: true);
}

/// Builds lessons from a topic's cards and the exercises inside a lesson.
class LessonEngine {
  /// Target cards per lesson. Lessons get 4–6 cards so none is a stub.
  static const int cardsPerLesson = 5;

  static const _stopwords = {
    'a', 'an', 'the', 'of', 'in', 'on', 'at', 'to', 'for', 'and', 'or', 'by', 'with', 'is', 'are', 'was',
    'were', 'be', 'as', 'its', 'it', 'that', 'this', 'from', 'which', 'who', 'into', 'their', 'his', 'her',
  };

  /// Splits a topic's cards (already in sort_order) into lessons of about
  /// [cardsPerLesson], spreading the remainder so sizes differ by at most one.
  static List<List<LessonCard>> splitIntoLessons(List<LessonCard> cards) {
    if (cards.isEmpty) return const [];
    final count = max(1, (cards.length / cardsPerLesson).round());
    final base = cards.length ~/ count;
    final extra = cards.length % count;
    final lessons = <List<LessonCard>>[];
    var start = 0;
    for (var i = 0; i < count; i++) {
      final size = base + (i < extra ? 1 : 0);
      lessons.add(cards.sublist(start, start + size));
      start += size;
    }
    return lessons;
  }

  /// The exercises for one lesson. [topicCards] (the whole topic) supplies
  /// wrong options. Order: read a card, then check an earlier one, so every
  /// check comes after its card; a match round and the last checks close it.
  static List<Exercise> buildLesson(List<LessonCard> lessonCards, List<LessonCard> topicCards, Random rnd) {
    final exercises = <Exercise>[];
    final pending = <LessonCard>[];
    var kindTurn = rnd.nextInt(3);

    Exercise checkFor(LessonCard card) {
      // Rotate exercise kinds; fall back when a kind can't be built fairly.
      for (var attempt = 0; attempt < 3; attempt++) {
        final kind = (kindTurn + attempt) % 3;
        final built = switch (kind) {
          0 => _termForDefinition(card, topicCards, rnd),
          1 => _fillBlank(card, topicCards, rnd),
          _ => _trueFalse(card, topicCards, rnd),
        };
        if (built != null) {
          kindTurn = (kind + 1) % 3;
          return built;
        }
      }
      return ConceptExercise(card); // nothing gradable: show the card again
    }

    for (final card in lessonCards) {
      exercises.add(ConceptExercise(card));
      if (pending.isNotEmpty) exercises.add(checkFor(pending.removeAt(0)));
      pending.add(card);
    }

    final matchable = lessonCards.where((c) => c.hasPair).toList();
    final match = matchable.length >= 3 ? _match(matchable.take(4).toList(), rnd) : null;
    if (match != null && _pairsAreDistinct(match.pairs)) exercises.add(match);

    for (final card in pending) {
      exercises.add(checkFor(card));
    }
    return exercises;
  }

  /// A single fair multiple-choice question about [card] (for the feed's
  /// quiz posts), or null when the topic can't supply fair wrong options.
  static ChoiceExercise? quizFor(LessonCard card, List<LessonCard> pool, Random rnd) =>
      _termForDefinition(card, pool, rnd) ?? _fillBlank(card, pool, rnd);

  /// A true/false statement about [card] (for the 90-sec dash).
  static TrueFalseExercise? trueFalseFor(LessonCard card, List<LessonCard> pool, Random rnd) =>
      _trueFalse(card, pool, rnd);

  static ChoiceExercise? _termForDefinition(LessonCard card, List<LessonCard> pool, Random rnd) {
    if (!card.hasPair || _contains(card.definition, card.term)) return null; // definition gives it away
    final distractors = _distractors(card, pool, rnd);
    if (distractors == null) return null;
    final options = [card.term, ...distractors.map((c) => c.term)]..shuffle(rnd);
    return ChoiceExercise(card,
        kind: ChoiceKind.termForDefinition,
        prompt: card.definition,
        options: options,
        answerIndex: options.indexOf(card.term));
  }

  static ChoiceExercise? _fillBlank(LessonCard card, List<LessonCard> pool, Random rnd) {
    if (card.term.isEmpty || card.subtitle.isEmpty) return null;
    final match = RegExp(RegExp.escape(card.term), caseSensitive: false).firstMatch(card.subtitle);
    if (match == null) return null;
    final sentence = card.subtitle.replaceRange(match.start, match.end, '_____');
    final distractors = _distractors(card, pool, rnd);
    if (distractors == null) return null;
    final options = [card.term, ...distractors.map((c) => c.term)]..shuffle(rnd);
    return ChoiceExercise(card,
        kind: ChoiceKind.fillBlank, prompt: sentence, options: options, answerIndex: options.indexOf(card.term));
  }

  static TrueFalseExercise? _trueFalse(LessonCard card, List<LessonCard> pool, Random rnd) {
    if (!card.hasPair) return null;
    if (rnd.nextBool()) {
      return TrueFalseExercise(card, statement: card.definition, isTrue: true);
    }
    final others = pool.where((o) => _fairDistractor(card, o)).toList()..shuffle(rnd);
    if (others.isEmpty) return TrueFalseExercise(card, statement: card.definition, isTrue: true);
    return TrueFalseExercise(card, statement: others.first.definition, isTrue: false);
  }

  static MatchExercise? _match(List<LessonCard> cards, Random rnd) {
    final order = List<int>.generate(cards.length, (i) => i)..shuffle(rnd);
    // Never show the definitions already lined up with their terms.
    if (order.length > 1 && List.generate(order.length, (i) => order[i] == i).every((x) => x)) {
      order.add(order.removeAt(0));
    }
    return MatchExercise(cards.first, pairs: cards, definitionOrder: order);
  }

  /// Three other cards whose terms make fair wrong answers, or null.
  static List<LessonCard>? _distractors(LessonCard card, List<LessonCard> pool, Random rnd) {
    final seen = <String>{card.term.toLowerCase()};
    final candidates = <LessonCard>[];
    for (final other in pool.toList()..shuffle(rnd)) {
      if (!_fairDistractor(card, other) || !seen.add(other.term.toLowerCase())) continue;
      candidates.add(other);
      if (candidates.length == 3) return candidates;
    }
    return null;
  }

  /// [other] is a fair wrong answer for [card] when it is a different idea:
  /// different term, neither term appears in the other's definition, and the
  /// two definitions don't say nearly the same thing.
  static bool _fairDistractor(LessonCard card, LessonCard other) {
    if (other.id == card.id || !other.hasPair) return false;
    if (other.term.toLowerCase() == card.term.toLowerCase()) return false;
    if (_contains(card.definition, other.term) || _contains(other.definition, card.term)) return false;
    return similarity(card.definition, other.definition) < 0.5;
  }

  static bool _pairsAreDistinct(List<LessonCard> pairs) {
    for (var i = 0; i < pairs.length; i++) {
      for (var j = i + 1; j < pairs.length; j++) {
        if (!_fairDistractor(pairs[i], pairs[j])) return false;
      }
    }
    return true;
  }

  static bool _contains(String text, String phrase) =>
      phrase.isNotEmpty && text.toLowerCase().contains(phrase.toLowerCase());

  /// Word-overlap (Jaccard) of two texts, ignoring short common words.
  static double similarity(String a, String b) {
    Set<String> words(String s) => s
        .toLowerCase()
        .split(RegExp(r'[^a-z0-9]+'))
        .where((w) => w.length > 1 && !_stopwords.contains(w))
        .toSet();
    final wa = words(a), wb = words(b);
    if (wa.isEmpty || wb.isEmpty) return 0;
    return wa.intersection(wb).length / wa.union(wb).length;
  }
}

/// The state of a lesson being played: the queue, re-queued mistakes, combo
/// and the numbers sent to complete_lesson().
class LessonSession {
  final List<Exercise> _queue;
  final Set<Exercise> _retried = {};
  int _index = 0;
  int answers = 0;
  int correct = 0;
  int combo = 0;
  int bestCombo = 0;
  int mistakes = 0;

  LessonSession(List<Exercise> exercises) : _queue = List.of(exercises);

  Exercise get current => _queue[_index];
  bool get isFinished => _index >= _queue.length;
  int get total => _queue.length;
  int get position => _index;

  /// Records an answer to the current graded exercise. A first mistake on an
  /// exercise puts it back at the end of the lesson.
  void answer(bool isCorrect) {
    final exercise = current;
    assert(exercise.graded);
    answers++;
    if (isCorrect) {
      correct++;
      combo++;
      bestCombo = max(bestCombo, combo);
    } else {
      combo = 0;
      if (!exercise.isRetry && _retried.add(exercise)) {
        mistakes++;
        _queue.add(exercise.asRetry());
      }
    }
  }

  void next() {
    if (!isFinished) _index++;
  }

  double get accuracy => answers == 0 ? 1 : correct / answers;
}
