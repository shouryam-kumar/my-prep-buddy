import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:exam_prep_os/learn/course_style.dart';
import 'package:exam_prep_os/learn/feed_builder.dart';
import 'package:exam_prep_os/learn/feed_repository.dart';
import 'package:exam_prep_os/learn/learn_repository.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';
import 'package:exam_prep_os/learn/revision_store.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/screens/learn_screen.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// Every post shares this header (E5): subject avatar, topic, a tag.
class _PostHeader extends StatelessWidget {
  final FeedCard card;
  final String tag;
  final PillTone tone;
  const _PostHeader({required this.card, required this.tag, this.tone = PillTone.neutral});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final course = card.course.isEmpty ? card.topicName : card.course;
    final color = courseColor(c, course);
    return Row(children: [
      Container(
        width: 34,
        height: 34,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(11),
          gradient: LinearGradient(colors: [color, Color.lerp(color, Colors.white, 0.35)!]),
        ),
        child: Text(courseInitial(course), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(card.topicName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 14)),
          if (card.course.isNotEmpty)
            Text(card.course, style: TextStyle(color: c.ink3, fontSize: 12, fontWeight: FontWeight.w600)),
        ]),
      ),
      Pill(label: tag, tone: tone),
    ]);
  }
}

class _PostShell extends StatelessWidget {
  final Widget child;
  const _PostShell({required this.child});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(Gap.pad, 0, Gap.pad, 14),
        child: SoftCard(padding: const EdgeInsets.all(14), child: child),
      );
}

/// A card to read: double-tap the picture (or tap Got it) when you know it.
class CardPostView extends StatefulWidget {
  final CardPost post;
  final bool saved;
  const CardPostView({super.key, required this.post, required this.saved});

  @override
  State<CardPostView> createState() => _CardPostViewState();
}

class _CardPostViewState extends State<CardPostView> {
  bool _gotIt = false;
  late bool _saved = widget.saved;
  int _burst = 0;

  Future<void> _markKnown() async {
    if (_gotIt) return;
    HapticFeedback.lightImpact();
    setState(() {
      _gotIt = true;
      _burst++;
    });
    await RevisionStore.instance.knew(widget.post.card.card.id);
  }

  Future<void> _toggleSave() async {
    setState(() => _saved = !_saved);
    await RevisionStore.instance.toggleSaved(widget.post.card.card.id);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final fc = widget.post.card;
    final card = fc.card;
    return _PostShell(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _PostHeader(
          card: fc,
          tag: widget.post.due ? 'Revise' : 'Card',
          tone: widget.post.due ? PillTone.accent : PillTone.neutral,
        ),
        const SizedBox(height: 12),
        if (card.imageUrl != null && card.imageUrl!.isNotEmpty) ...[
          GestureDetector(
            onDoubleTap: _markKnown,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                height: 200,
                width: double.infinity,
                color: c.surface2,
                child: Stack(fit: StackFit.expand, children: [
                  CachedNetworkImage(
                    imageUrl: capsuleImageUrl(card.imageUrl!),
                    fit: BoxFit.contain,
                    errorWidget: (_, _, _) => const SizedBox.shrink(),
                  ),
                  if (_burst > 0) _Burst(key: ValueKey(_burst)),
                ]),
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
        Text(card.title, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 18, height: 1.25)),
        const SizedBox(height: 6),
        Text(card.subtitle, style: TextStyle(color: c.ink2, fontSize: 14.5, height: 1.45)),
        if (card.tip.isNotEmpty) ...[
          const SizedBox(height: 10),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.lightbulb_outline_rounded, size: 18, color: c.accent),
            const SizedBox(width: 6),
            Expanded(child: Text(card.tip, style: TextStyle(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w600))),
          ]),
        ],
        const SizedBox(height: 10),
        Divider(height: 1, color: c.line),
        const SizedBox(height: 4),
        Row(children: [
          _Action(
            icon: _gotIt ? Icons.check_circle_rounded : Icons.check_circle_outline_rounded,
            label: 'Got it',
            color: _gotIt ? c.good : c.ink2,
            onTap: _markKnown,
          ),
          _Action(
            icon: _saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
            label: _saved ? 'Saved' : 'Save',
            color: _saved ? c.accent : c.ink2,
            onTap: _toggleSave,
          ),
          const Spacer(),
          _Action(
            icon: Icons.style_outlined,
            label: 'Open deck',
            color: c.ink2,
            onTap: () => context.push('/practice/concepts', extra: {
              'topic': Topic(id: fc.topicId, name: fc.topicName),
              'capsuleId': card.id,
            }),
          ),
        ]),
      ]),
    );
  }
}

class _Action extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _Action({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) => TextButton.icon(
        onPressed: onTap,
        style: TextButton.styleFrom(foregroundColor: color, padding: const EdgeInsets.symmetric(horizontal: 8)),
        icon: Icon(icon, size: 20, color: color),
        label: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 13.5)),
      );
}

class _Burst extends StatelessWidget {
  const _Burst({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    if (Motion.reduced(context)) return const SizedBox.shrink();
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 800),
      builder: (context, t, _) {
        final scale = t < 0.25 ? t / 0.25 * 1.15 : 1.15 - (t - 0.25) * 0.2;
        return Center(
          child: Opacity(
            opacity: t < 0.7 ? 1 : (1 - (t - 0.7) / 0.3),
            child: Transform.scale(
              scale: scale,
              child: Container(
                width: 92,
                height: 92,
                decoration: BoxDecoration(color: c.good, shape: BoxShape.circle),
                child: const Icon(Icons.check_rounded, color: Colors.white, size: 52),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A one-question poll from a card: tap an answer to see if you're right.
class QuizPostView extends StatefulWidget {
  final QuizPost post;
  const QuizPostView({super.key, required this.post});

  @override
  State<QuizPostView> createState() => _QuizPostViewState();
}

class _QuizPostViewState extends State<QuizPostView> {
  int? _picked;

  Future<void> _pick(int i) async {
    if (_picked != null) return;
    final right = i == widget.post.quiz.answerIndex;
    HapticFeedback.selectionClick();
    setState(() => _picked = i);
    final id = widget.post.card.card.id;
    right ? await RevisionStore.instance.knew(id) : await RevisionStore.instance.again(id);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final q = widget.post.quiz;
    final answered = _picked != null;
    final right = _picked == q.answerIndex;
    return _PostShell(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _PostHeader(card: widget.post.card, tag: 'Quick check', tone: PillTone.xp),
        const SizedBox(height: 12),
        Text(q.kind == ChoiceKind.fillBlank ? q.prompt : 'Which term fits: "${q.prompt}"',
            style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, fontSize: 16, height: 1.4)),
        const SizedBox(height: 12),
        for (var i = 0; i < q.options.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: !answered
                  ? c.surface2
                  : i == q.answerIndex
                      ? c.goodWeak
                      : (i == _picked ? c.badWeak : c.surface2),
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: answered ? null : () => _pick(i),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: !answered
                          ? c.line
                          : i == q.answerIndex
                              ? c.good
                              : (i == _picked ? c.bad : c.line),
                      width: 1.5,
                    ),
                  ),
                  child: Text(q.options[i], style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
                ),
              ),
            ),
          ),
        if (answered)
          Text(
            right ? 'Right. ${widget.post.card.card.definition}' : 'It was ${q.options[q.answerIndex]}. It comes back tomorrow.',
            style: TextStyle(color: right ? c.good : c.ink2, fontWeight: FontWeight.w600, fontSize: 13.5),
          ),
      ]),
    );
  }
}

/// "You're #n in Bronze" with a link to the league (once per feed).
class LeagueNudgeView extends StatelessWidget {
  const LeagueNudgeView({super.key});

  Future<Map<String, dynamic>?> _mine() async {
    try {
      final rows = await Supabase.instance.client.rpc('get_my_league').timeout(const Duration(seconds: 8));
      final list = List<Map<String, dynamic>>.from(rows as List);
      if (list.isEmpty) return null;
      final me = list.firstWhere((r) => r['is_me'] == true);
      final idx = list.indexOf(me);
      return {...me, 'ahead': idx > 0 ? list[idx - 1] : null};
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return FutureBuilder<Map<String, dynamic>?>(
      future: _mine(),
      builder: (context, snap) {
        final me = snap.data;
        if (me == null) return const SizedBox.shrink();
        final ahead = me['ahead'] as Map<String, dynamic>?;
        final gap = ahead == null ? 0 : (ahead['weekly_xp'] as int) - (me['weekly_xp'] as int);
        return Padding(
          padding: const EdgeInsets.fromLTRB(Gap.pad, 0, Gap.pad, 14),
          child: SoftCard(
            onTap: () => context.push('/home/league'),
            child: Row(children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(color: c.xp.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(14)),
                child: Icon(Icons.shield_rounded, color: c.xpInk),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text("You're #${me['rank']} in ${me['tier_name']} League",
                      style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 15)),
                  Text(
                    ahead == null
                        ? '${me['weekly_xp']} XP this week. Stay on top.'
                        : '$gap XP behind ${ahead['name']}. A lesson closes most of it.',
                    style: TextStyle(color: c.ink2, fontSize: 13),
                  ),
                ]),
              ),
              Icon(Icons.chevron_right_rounded, color: c.ink3),
            ]),
          ),
        );
      },
    );
  }
}

/// The soft stop at the end of the feed.
class CaughtUpView extends StatelessWidget {
  final PinnedLesson? pinned;
  const CaughtUpView({super.key, this.pinned});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Gap.pad, 6, Gap.pad, 24),
      child: Column(children: [
        Icon(Icons.check_circle_rounded, size: 44, color: c.good),
        const SizedBox(height: 8),
        Text("You're all caught up", style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 18)),
        const SizedBox(height: 4),
        Text("You've seen today's cards. Start your next lesson, or come back tomorrow.",
            textAlign: TextAlign.center, style: TextStyle(color: c.ink2, fontSize: 14)),
        if (pinned != null) ...[
          const SizedBox(height: 14),
          PressableButton(
            label: 'Start your next lesson',
            onPressed: () => context.push('/learn/lesson',
                extra: LessonArgs(unit: pinned!.unit, lessonIndex: pinned!.lessonIndex, courseName: pinned!.courseName)),
          ),
        ],
      ]),
    );
  }
}

/// Today's lesson, pinned at the top of the feed.
class TodayLessonCard extends StatelessWidget {
  final PinnedLesson lesson;
  final VoidCallback onStart;
  const TodayLessonCard({super.key, required this.lesson, required this.onStart});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final first = lesson.cards.firstWhere((x) => x.imageUrl != null && x.imageUrl!.isNotEmpty,
        orElse: () => lesson.cards.first);
    final image = first.imageUrl;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Gap.pad, 0, Gap.pad, 16),
      child: SoftCard(
        padding: EdgeInsets.zero,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(R.card)),
            child: Container(
              height: 150,
              width: double.infinity,
              color: c.surface2,
              child: Stack(fit: StackFit.expand, children: [
                if (image != null && image.isNotEmpty)
                  CachedNetworkImage(
                    imageUrl: capsuleImageUrl(image),
                    fit: BoxFit.cover,
                    errorWidget: (_, _, _) => const SizedBox.shrink(),
                  ),
                Positioned(
                  left: 12,
                  top: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(color: c.accent, borderRadius: BorderRadius.circular(R.pill)),
                    child: Text("TODAY'S LESSON",
                        style: TextStyle(color: c.onAccent, fontWeight: FontWeight.w800, fontSize: 11, letterSpacing: 0.6)),
                  ),
                ),
              ]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${lesson.courseName} · Lesson ${lesson.lessonIndex + 1} · ${lesson.cards.length} cards',
                  style: TextStyle(color: c.ink3, fontSize: 12.5, fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(lesson.unit.name, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 19, height: 1.2)),
              const SizedBox(height: 4),
              Text(lesson.cards.map((x) => x.title).take(3).join(', '),
                  maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.ink2, fontSize: 13.5)),
              const SizedBox(height: 12),
              PressableButton(label: 'Start lesson', icon: Icons.play_arrow_rounded, onPressed: onStart),
            ]),
          ),
        ]),
      ),
    );
  }
}
