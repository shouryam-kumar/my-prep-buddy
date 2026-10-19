import 'dart:math';

import 'package:exam_prep_os/learn/lesson_engine.dart';

/// A card with where it comes from, for the feed and stories.
class FeedCard {
  final LessonCard card;
  final String topicId;
  final String topicName;
  final String course;
  const FeedCard({required this.card, required this.topicId, required this.topicName, required this.course});
}

sealed class FeedItem {
  const FeedItem();
}

/// A card to read, with Got it / Save / Practise.
class CardPost extends FeedItem {
  final FeedCard card;
  /// Due for revision (shows a "Revise" tag).
  final bool due;
  const CardPost(this.card, {this.due = false});
}

/// A one-question poll built from a card.
class QuizPost extends FeedItem {
  final FeedCard card;
  final ChoiceExercise quiz;
  const QuizPost(this.card, this.quiz);
}

/// "You're N XP behind the next person" (shown once).
class LeagueNudgePost extends FeedItem {
  const LeagueNudgePost();
}

/// The soft stop at the end of the feed.
class CaughtUpPost extends FeedItem {
  const CaughtUpPost();
}

/// Turns the learner's cards into a feed with a fixed rhythm, so the eye learns
/// the layout once: card, card, quiz, repeated, with one league nudge, and a
/// clear end instead of endless scrolling.
class FeedBuilder {
  static const maxPosts = 20;
  static const _rhythm = ['card', 'card', 'quiz'];
  static const _nudgeAt = 6;

  /// [due] cards come first (revision), then [learned] (from finished
  /// lessons), then [fresh] (from the unit up next and others). Each card
  /// appears at most once. Quiz posts use cards already shown in the feed,
  /// or the next card when none can be quizzed fairly.
  static List<FeedItem> build({
    required List<FeedCard> due,
    required List<FeedCard> learned,
    required List<FeedCard> fresh,
    required Random rnd,
    bool leagueNudge = true,
  }) {
    final seen = <String>{};
    final queue = <(FeedCard, bool)>[];
    void take(List<FeedCard> cards, bool isDue, {bool shuffle = false}) {
      final list = shuffle ? (List.of(cards)..shuffle(rnd)) : cards;
      for (final c in list) {
        if (seen.add(c.card.id)) queue.add((c, isDue));
      }
    }

    take(due, true);
    take(learned, false, shuffle: true);
    take(fresh, false);

    final pool = [...due, ...learned, ...fresh].map((c) => c.card).toList();
    final items = <FeedItem>[];
    final shownCards = <FeedCard>[];
    var step = 0;
    var nudged = !leagueNudge;
    while (items.length < maxPosts && queue.isNotEmpty) {
      if (!nudged && items.length == _nudgeAt) {
        items.add(const LeagueNudgePost());
        nudged = true;
        continue;
      }
      final kind = _rhythm[step % _rhythm.length];
      step++;
      if (kind == 'quiz') {
        final quiz = _quizFrom(shownCards, pool, rnd);
        if (quiz != null) {
          items.add(quiz);
          continue;
        }
      }
      final (card, isDue) = queue.removeAt(0);
      items.add(CardPost(card, due: isDue));
      shownCards.add(card);
    }
    if (items.isNotEmpty) items.add(const CaughtUpPost());
    return items;
  }

  static QuizPost? _quizFrom(List<FeedCard> shown, List<LessonCard> pool, Random rnd) {
    for (final candidate in shown.reversed) {
      final quiz = LessonEngine.quizFor(candidate.card, pool, rnd);
      if (quiz != null) {
        shown.remove(candidate); // quiz each card at most once
        return QuizPost(candidate, quiz);
      }
    }
    return null;
  }
}
