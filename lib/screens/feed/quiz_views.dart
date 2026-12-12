import 'dart:math';

import 'package:flutter/material.dart';

import 'package:exam_prep_os/feed/card_content.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/feed/topic_state.dart';
import 'package:exam_prep_os/learn/course_style.dart';
import 'package:exam_prep_os/learn/feed_builder.dart';
import 'package:exam_prep_os/screens/feed/dash_screen.dart';
import 'package:exam_prep_os/screens/feed/feed_widgets.dart';
import 'package:exam_prep_os/services/feedback_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// Marks an answer (TopicState.answer).
typedef AnswerFn = Future<QuizResult> Function(BundleCard card, int question, int option);

/// One question: tap an option; the right one turns green, a wrong pick red,
/// then the "why" line. [onDone] gets whether it was right.
///
/// Options are shown in a shuffled order. Content stores the right answer
/// first, so without this it would always be the top button. The order is
/// fixed per card and question, so it doesn't jump on rebuild. Answers are
/// still sent and marked by their original index.
class QuestionBlock extends StatefulWidget {
  final BundleCard card;
  final int question;
  final AnswerFn answer;
  final void Function(bool right)? onDone;
  const QuestionBlock({super.key, required this.card, required this.question, required this.answer, this.onDone});

  @override
  State<QuestionBlock> createState() => _QuestionBlockState();
}

class _QuestionBlockState extends State<QuestionBlock> {
  int? _picked; // original option index
  QuizResult? _result;
  late final List<int> _order = shuffledOrder(_quiz.options.length, '${widget.card.id}#${widget.question}');

  CardQuiz get _quiz => widget.card.content!.quiz[widget.question];

  Future<void> _pick(int i) async {
    if (_picked != null) return;
    setState(() => _picked = i);
    final r = await widget.answer(widget.card, widget.question, i);
    if (!mounted) return;
    setState(() => _result = r);
    FeedbackService.instance.answered(r.correct);
    if (r.xp > 0) Future.delayed(const Duration(milliseconds: 260), () => FeedbackService.instance.play(Cue.xp, haptic: false));
    widget.onDone?.call(r.correct);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final r = _result;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(_quiz.question, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, height: 1.2, color: c.ink)),
        const SizedBox(height: 16),
        for (final i in _order) ...[
          _option(context, i, r),
          const SizedBox(height: 8),
        ],
        if (r != null) ...[
          const SizedBox(height: 6),
          Row(children: [
            Icon(r.correct ? Icons.check_circle_rounded : Icons.cancel_rounded, color: r.correct ? c.good : c.bad, size: 20),
            const SizedBox(width: 6),
            Text(r.correct ? 'Right' : 'Not quite',
                style: TextStyle(fontWeight: FontWeight.w800, color: r.correct ? c.good : c.bad)),
            if (r.xp > 0) ...[
              const SizedBox(width: 8),
              Text('+${r.xp} XP', style: TextStyle(fontWeight: FontWeight.w800, color: c.xpInk)),
            ],
          ]),
          if (_quiz.why.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(_quiz.why, style: TextStyle(fontSize: 14.5, height: 1.4, color: c.ink2)),
          ],
        ],
      ],
    );
  }

  Widget _option(BuildContext context, int i, QuizResult? r) {
    final c = context.prep;
    final isAnswer = r != null && i == r.answer;
    final isWrongPick = r != null && i == _picked && !r.correct;
    final border = isAnswer ? c.good : (isWrongPick ? c.bad : (i == _picked ? c.ink : c.line));
    final fill = isAnswer ? c.goodWeak : (isWrongPick ? c.badWeak : c.surface);
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: _picked == null ? () => _pick(i) : null,
        style: OutlinedButton.styleFrom(
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          minimumSize: const Size(0, 48),
          backgroundColor: fill,
          disabledBackgroundColor: fill,
          side: BorderSide(color: border, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 15.5, fontWeight: FontWeight.w600),
          foregroundColor: c.ink,
          disabledForegroundColor: c.ink,
        ),
        child: Text(_quiz.options[i]),
      ),
    );
  }
}

/// The display order for [n] options: a shuffle seeded by [key], so the same
/// card always shows the same order.
List<int> shuffledOrder(int n, String key) {
  var seed = 0;
  for (final u in key.codeUnits) {
    seed = (seed * 31 + u) & 0x7fffffff;
  }
  return List<int>.generate(n, (i) => i)..shuffle(Random(seed));
}

/// A quiz question after a bundle.
class QuizView extends StatelessWidget {
  final QuizPage page;
  final AnswerFn answer;
  const QuizView({super.key, required this.page, required this.answer});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return FitPage(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FeedKicker(bundle: page.bundle),
        const SizedBox(height: 6),
        Text('QUICK QUESTION', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 1, color: c.ink2)),
        const SizedBox(height: 12),
        QuestionBlock(card: page.card, question: page.question, answer: answer),
      ],
    );
  }
}

/// The 3-question level check: one question at a time, then the result.
class CheckView extends StatefulWidget {
  final CheckPage page;
  final AnswerFn answer;
  /// Called with each question's right/wrong once all 3 are answered;
  /// returns (passed, level).
  final Future<(bool, int)> Function(List<bool> right) finish;
  const CheckView({super.key, required this.page, required this.answer, required this.finish});

  @override
  State<CheckView> createState() => _CheckViewState();
}

class _CheckViewState extends State<CheckView> {
  final List<bool> _right = [];
  int _at = 0;
  (bool, int)? _result;
  bool _waiting = false;

  Future<void> _done(bool right) async {
    _right.add(right);
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    if (!mounted) return;
    if (_right.length < widget.page.cards.length) {
      setState(() => _at++);
      return;
    }
    setState(() => _waiting = true);
    final r = await widget.finish(_right);
    if (r.$1) FeedbackService.instance.play(Cue.streak);
    if (mounted) setState(() => _result = r);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final page = widget.page;
    final accent = courseColor(c, page.topic.subject);
    final r = _result;
    final head = Text('${page.topic.subject} · ${page.topic.name}'.toUpperCase(),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, letterSpacing: 1, color: c.ink2));
    if (r != null) {
      final right = _right.where((x) => x).length;
      return FitPage(mainAxisAlignment: MainAxisAlignment.center, children: [
        head,
        const SizedBox(height: 14),
        Icon(r.$1 ? Icons.lock_open_rounded : Icons.replay_rounded, size: 44, color: r.$1 ? accent : c.ink2),
        const SizedBox(height: 12),
        Text(r.$1 ? 'Level ${r.$2} open' : 'Not yet: $right of 3',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: c.ink)),
        const SizedBox(height: 8),
        Text(
          r.$1
              ? 'You got $right of 3. Harder cards on ${page.topic.name} from here on.'
              : 'The cards you missed come back first, then three new questions.',
          style: TextStyle(fontSize: 16, height: 1.4, color: c.ink2),
        ),
      ]);
    }
    return FitPage(mainAxisAlignment: MainAxisAlignment.center, children: [
      head,
      const SizedBox(height: 6),
      Text('LEVEL ${page.level} CHECK · ${_at + 1} OF ${page.cards.length}',
          style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 1, color: accent)),
      const SizedBox(height: 12),
      if (_waiting)
        const MedhaLoader()
      else
        QuestionBlock(
          key: ValueKey(_at),
          card: page.cards[_at],
          question: 0,
          answer: widget.answer,
          onDone: _done,
        ),
    ]);
  }
}

/// "Last time: … Next: …" or a level done / opened.
class BridgeView extends StatelessWidget {
  final BridgePage page;
  const BridgeView({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final accent = courseColor(c, page.topic.subject);
    return FitPage(mainAxisAlignment: MainAxisAlignment.center, children: [
      Container(width: 44, height: 4, decoration: BoxDecoration(color: accent, borderRadius: BorderRadius.circular(2))),
      const SizedBox(height: 14),
      Text(page.headline, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, height: 1.15, color: c.ink)),
      const SizedBox(height: 10),
      Text(page.line, style: TextStyle(fontSize: 18, height: 1.4, color: c.ink2)),
      const SizedBox(height: 24),
      Text('Swipe up', style: TextStyle(fontSize: 13, color: c.ink3)),
    ]);
  }
}

/// The 90-sec dash offered in the feed: Start opens the dash with these
/// cards; Skip asks whether to stop it for today.
class DashOffer extends StatefulWidget {
  final DashPage page;
  final Future<void> Function({bool skippedToday}) used;
  const DashOffer({super.key, required this.page, required this.used});

  @override
  State<DashOffer> createState() => _DashOfferState();
}

class _DashOfferState extends State<DashOffer> {
  String? _note;

  Future<void> _start() async {
    await widget.used();
    if (!mounted) return;
    final cards = [
      for (final (c, t) in widget.page.cards) FeedCard(card: c.legacy, topicId: t.id, topicName: t.name, course: t.subject),
    ];
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => DashScreen(cards: cards)));
    if (mounted) setState(() => _note = 'Nice. Swipe up to keep reading.');
  }

  Future<void> _skip() async {
    final c = context.prep;
    final today = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: c.surface,
        title: Text('Skip the dash for today?', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
        content: Text("It won't come up again until tomorrow.", style: TextStyle(color: c.ink2)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text('Just this once', style: TextStyle(color: c.ink2))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Yes, for today')),
        ],
      ),
    );
    if (today == null || !mounted) return;
    if (today) await widget.used(skippedToday: true);
    if (mounted) setState(() => _note = 'Skipped. Swipe up to keep reading.');
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return FitPage(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(Icons.bolt_rounded, size: 44, color: c.xp),
      const SizedBox(height: 10),
      Text('90-second dash', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: c.ink)),
      const SizedBox(height: 8),
      Text('True or false, mostly from what you just read. How many can you get right?',
          style: TextStyle(fontSize: 16, height: 1.4, color: c.ink2)),
      const SizedBox(height: 22),
      if (_note != null)
        Text(_note!, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: c.ink))
      else
        Row(children: [
          TextButton(onPressed: _skip, child: Text('Skip', style: TextStyle(color: c.ink2))),
          const Spacer(),
          FilledButton.icon(onPressed: _start, icon: const Icon(Icons.play_arrow_rounded), label: const Text('Start')),
        ]),
    ]);
  }
}

/// The ad slot (placeholder until ads are chosen).
class AdSlotView extends StatelessWidget {
  const AdSlotView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return FitPage(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text('SPONSORED', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 1, color: c.ink3)),
      const SizedBox(height: 10),
      AspectRatio(
        aspectRatio: 4 / 5,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: c.line),
          ),
          child: Text('Ad space', style: TextStyle(fontSize: 16, color: c.ink3)),
        ),
      ),
      const SizedBox(height: 12),
      Text('Ads keep Medha free. Premium will remove them.', style: TextStyle(fontSize: 13.5, color: c.ink2)),
    ]);
  }
}
