import 'package:exam_prep_os/feed/card_content.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';

/// Where a topic sits: its subject (History, Geography, …), the section
/// within it (e.g. "Ancient History"), and its name.
class FeedTopic {
  final String id;
  final String name;
  final String subject;
  final String? section;
  const FeedTopic({required this.id, required this.name, required this.subject, this.section});
}

/// What the feed shows, picked from "For you ▾".
sealed class FeedSelection {
  const FeedSelection();
  String get label;
}

/// The mixed, endless feed.
class ForYou extends FeedSelection {
  const ForYou();
  @override
  String get label => 'For you';
}

/// The reader's saved cards.
class SavedCards extends FeedSelection {
  const SavedCards();
  @override
  String get label => 'Saved';
}

/// One subject's topics.
class SubjectFeed extends FeedSelection {
  final String subject;
  const SubjectFeed(this.subject);
  @override
  String get label => subject;
}

/// One topic from its first bundle, then the rest of its subject.
class TopicFeed extends FeedSelection {
  final FeedTopic topic;
  const TopicFeed(this.topic);
  @override
  String get label => topic.name;
}

/// One card in a bundle. [content] is the new text when it is live and
/// parses; otherwise the card shows as `basic` from its old fields.
class BundleCard {
  final LessonCard legacy;
  final CardContent? content;
  const BundleCard(this.legacy, {this.content});

  String get id => legacy.id;
  String? get imageUrl => legacy.imageUrl;
  CardKind get kind => content?.kind ?? CardKind.basic;

  // The basic layout: hook, answer, remember. Old cards use title, subtitle
  // and tip until their new text is live.
  String get hook => content?.hook ?? legacy.title;
  String get answer => content?.answer ?? legacy.subtitle;
  String get remember => content?.remember ?? legacy.tip;
}

/// How a bundle is shown: one post per card, or the whole bundle as one
/// deck or story post.
enum BundlePresentation { feed, deck, story }

/// 3–5 cards on one idea, always shown together and in order.
class Bundle {
  final String id;
  final FeedTopic topic;
  final int level;
  final int position;
  final String title;
  final BundlePresentation presentation;
  final List<BundleCard> cards;

  const Bundle({
    required this.id,
    required this.topic,
    required this.level,
    required this.position,
    required this.title,
    required this.presentation,
    required this.cards,
  });

  /// Bundles for a topic that has none from the content work yet: its cards
  /// in order, cut like the old lessons (about 5 cards each), all Level 1.
  static List<Bundle> fallback(FeedTopic topic, List<LessonCard> cards) {
    final parts = LessonEngine.splitIntoLessons(cards);
    return [
      for (var i = 0; i < parts.length; i++)
        Bundle(
          id: 'fallback:${topic.id}:$i',
          topic: topic,
          level: 1,
          position: i + 1,
          title: parts.length == 1 ? topic.name : '${topic.name} · part ${i + 1}',
          presentation: BundlePresentation.feed,
          cards: [for (final c in parts[i]) BundleCard(c)],
        ),
    ];
  }
}

/// A page in the feed.
sealed class FeedPage {
  const FeedPage();
}

/// One card of a feed bundle, with its place in the bundle ("2 of 4").
class CardPage extends FeedPage {
  final Bundle bundle;
  final int index;
  const CardPage(this.bundle, this.index);
  BundleCard get card => bundle.cards[index];
  bool get isLast => index == bundle.cards.length - 1;
}

/// A whole deck or story bundle as one post.
class BundlePage extends FeedPage {
  final Bundle bundle;
  const BundlePage(this.bundle);
}

/// One quiz question from a card just read (+5 XP when right).
class QuizPage extends FeedPage {
  final Bundle bundle;
  final BundleCard card;
  final int question;
  const QuizPage(this.bundle, this.card, this.question);
  CardQuiz get quiz => card.content!.quiz[question];
}

/// The 3-question level-up check for [topic] at [level] (end of a level, or
/// "Too easy"). [cards] each give their first quiz question.
class CheckPage extends FeedPage {
  final FeedTopic topic;
  final int level;
  final List<BundleCard> cards;
  const CheckPage(this.topic, this.level, this.cards);
}

/// A one-line link back into a topic ("Last time: … Next: …"), or a level
/// unlocked.
class BridgePage extends FeedPage {
  final FeedTopic topic;
  final String headline;
  final String line;
  const BridgePage(this.topic, {required this.headline, required this.line});
}

/// The 90-sec dash, offered after 2 bundles are finished in a session.
/// [cards] (each with its topic) are recent reads first, then a few from
/// earlier.
class DashPage extends FeedPage {
  final List<(BundleCard, FeedTopic)> cards;
  const DashPage(this.cards);
}

/// An ad slot between runs (placeholder until ads are chosen; Premium will
/// remove it).
class AdPage extends FeedPage {
  const AdPage();
}

/// "What pulls you in?": the interests card, once, after the first runs.
class InterestsPage extends FeedPage {
  const InterestsPage();
}

/// The pages for a bundle, in order.
List<FeedPage> pagesFor(Bundle b) => b.presentation == BundlePresentation.feed
    ? [for (var i = 0; i < b.cards.length; i++) CardPage(b, i)]
    : [BundlePage(b)];
