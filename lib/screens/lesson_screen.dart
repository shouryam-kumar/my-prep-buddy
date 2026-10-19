import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/learn/learn_repository.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';
import 'package:exam_prep_os/screens/learn_screen.dart';
import 'package:exam_prep_os/services/notification_service.dart';
import 'package:exam_prep_os/services/streak_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// Plays one lesson: read cards, answer checks, mistakes come back at the
/// end, then the lesson-complete screen.
class LessonScreen extends StatefulWidget {
  final LessonArgs args;
  const LessonScreen({super.key, required this.args});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  final _repo = LearnRepository();
  final _started = DateTime.now();
  LessonSession? _session;
  List<List<LessonCard>> _lessons = const [];
  String? _error;

  // Per-exercise answer state.
  int? _selected;
  bool? _lastCorrect;
  final Set<int> _matchedTerms = {};
  int? _pickedTerm;
  int? _wrongFlash;

  // Completion.
  bool _finished = false;
  LessonResult? _result;
  bool _savedOffline = false;
  final Set<String> _mistakeCards = {};
  int _confetti = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final cards = await _repo.unitCards(widget.args.unit.topicId);
      final lessons = LessonEngine.splitIntoLessons(cards);
      if (widget.args.lessonIndex >= lessons.length) throw 'Lesson not found';
      final exercises = LessonEngine.buildLesson(lessons[widget.args.lessonIndex], cards, Random());
      if (!mounted) return;
      setState(() {
        _lessons = lessons;
        _session = LessonSession(exercises);
      });
    } catch (e) {
      debugPrint('Lesson failed to load: $e');
      if (mounted) setState(() => _error = "Couldn't load this lesson. Check your connection and try again.");
    }
  }

  void _grade(bool correct) {
    final session = _session!;
    HapticFeedback.mediumImpact();
    if (!correct) _mistakeCards.add(session.current.card.id);
    setState(() {
      session.answer(correct);
      _lastCorrect = correct;
    });
  }

  Future<void> _continue() async {
    final session = _session!;
    setState(() {
      session.next();
      _selected = null;
      _lastCorrect = null;
      _matchedTerms.clear();
      _pickedTerm = null;
      _wrongFlash = null;
    });
    if (session.isFinished) await _complete();
  }

  Future<void> _complete() async {
    final session = _session!;
    setState(() => _finished = true);
    await _repo.addMistakes(_mistakeCards);
    final result = await _repo.completeLesson(
      topicId: widget.args.unit.topicId,
      lessonIndex: widget.args.lessonIndex,
      correct: session.correct,
      attempts: max(1, session.answers),
    );
    StreakService.instance?.sync(); // streak and XP changed on the server
    _askNotificationsOnce();
    if (!mounted) return;
    setState(() {
      _result = result;
      _savedOffline = result == null;
      _confetti++;
    });
  }

  /// After the first finished lesson (not at launch), ask once whether the
  /// app may send the evening streak reminder.
  Future<void> _askNotificationsOnce() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('asked_notifications') == true) return;
    await prefs.setBool('asked_notifications', true);
    await NotificationService().requestPermission();
    await StreakService.instance?.setReminder(); // schedule with the new permission
  }

  Future<bool> _confirmQuit() async {
    if (_finished || _session == null || _session!.position == 0) return true;
    final c = context.prep;
    final quit = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: c.surface,
        title: Text('Leave this lesson?', style: TextStyle(color: c.ink, fontWeight: FontWeight.w800)),
        content: Text("You'll lose this lesson's progress. Lessons take about 5 minutes.",
            style: TextStyle(color: c.ink2)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text('Leave', style: TextStyle(color: c.bad, fontWeight: FontWeight.w800)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text('Keep learning', style: TextStyle(color: c.accent, fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
    return quit ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final session = _session;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await _confirmQuit() && context.mounted) context.pop();
      },
      child: Scaffold(
        backgroundColor: c.bg,
        body: SafeArea(
          child: _error != null
              ? _buildError(c)
              : session == null
                  ? Center(child: CircularProgressIndicator(color: c.accent))
                  : _finished
                      ? _buildComplete(c, session)
                      : _buildExercise(c, session),
        ),
      ),
    );
  }

  Widget _buildError(PrepColors c) => Padding(
        padding: const EdgeInsets.all(Gap.pad),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.wifi_off_rounded, size: 44, color: c.ink3),
          const SizedBox(height: 12),
          Text(_error!, textAlign: TextAlign.center, style: TextStyle(color: c.ink2, fontSize: 15)),
          const SizedBox(height: 20),
          PressableButton(label: 'Back to the path', tone: PressableTone.secondary, onPressed: () => context.pop()),
        ]),
      );

  Widget _buildExercise(PrepColors c, LessonSession session) {
    final exercise = session.current;
    final answered = _lastCorrect != null;
    return Stack(
      children: [
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, Gap.pad, 4),
              child: Row(children: [
                IconButton(
                  icon: Icon(Icons.close_rounded, color: c.ink2),
                  onPressed: () async {
                    if (await _confirmQuit() && mounted) context.pop();
                  },
                ),
                Expanded(child: ProgressSegments(total: session.total, done: session.position)),
                SizedBox(
                  width: 74,
                  child: session.combo >= 2
                      ? Text('${session.combo} in a row',
                          textAlign: TextAlign.right,
                          style: TextStyle(color: c.flame, fontWeight: FontWeight.w800, fontSize: 12.5))
                      : null,
                ),
              ]),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(Gap.pad, 8, Gap.pad, 200),
                child: switch (exercise) {
                  ConceptExercise e => _concept(c, e),
                  ChoiceExercise e => _choice(c, e, answered),
                  TrueFalseExercise e => _trueFalse(c, e, answered),
                  MatchExercise e => _match(c, e, answered),
                },
              ),
            ),
          ],
        ),
        Positioned(left: 0, right: 0, bottom: 0, child: _bottomBar(c, exercise, answered)),
      ],
    );
  }

  Widget _kind(PrepColors c, String text, {bool retry = false}) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(children: [
          if (retry) ...[
            Icon(Icons.replay_rounded, size: 16, color: c.bad),
            const SizedBox(width: 6),
          ],
          Text(retry ? 'MISTAKE · TRY AGAIN' : text,
              style: TextStyle(
                  color: retry ? c.bad : c.accent, fontWeight: FontWeight.w800, fontSize: 12, letterSpacing: 1)),
        ]),
      );

  Widget _concept(PrepColors c, ConceptExercise e) {
    final card = e.card;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _kind(c, 'NEW CARD'),
      if (card.imageUrl != null && card.imageUrl!.isNotEmpty) ...[
        // Infographics have text baked in, so show them whole.
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Container(
            color: c.surface2,
            height: 210,
            width: double.infinity,
            child: CachedNetworkImage(
              imageUrl: capsuleImageUrl(card.imageUrl!),
              fit: BoxFit.contain,
              errorWidget: (_, _, _) => Icon(Icons.image_not_supported_outlined, color: c.ink3),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
      Text(card.title,
          style: TextStyle(color: c.ink, fontSize: 24, fontWeight: FontWeight.w800, height: 1.2, letterSpacing: -0.4)),
      const SizedBox(height: 10),
      Text(card.subtitle, style: TextStyle(color: c.ink2, fontSize: 16, height: 1.5)),
      if (card.tip.isNotEmpty) ...[
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: c.accentWeak, borderRadius: BorderRadius.circular(14)),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.lightbulb_outline_rounded, color: c.accent, size: 20),
            const SizedBox(width: 10),
            Expanded(child: Text(card.tip, style: TextStyle(color: c.ink, fontSize: 14.5, height: 1.4))),
          ]),
        ),
      ],
    ]);
  }

  Widget _choice(PrepColors c, ChoiceExercise e, bool answered) {
    final isBlank = e.kind == ChoiceKind.fillBlank;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _kind(c, isBlank ? 'FILL THE BLANK' : 'WHICH TERM FITS?', retry: e.isRetry),
      Text(isBlank ? e.prompt : '"${e.prompt}"',
          style: TextStyle(color: c.ink, fontSize: 20, fontWeight: FontWeight.w700, height: 1.35)),
      const SizedBox(height: 20),
      for (var i = 0; i < e.options.length; i++)
        _OptionTile(
          label: e.options[i],
          selected: _selected == i,
          state: !answered
              ? null
              : i == e.answerIndex
                  ? true
                  : (i == _selected ? false : null),
          onTap: answered ? null : () => setState(() => _selected = i),
        ),
    ]);
  }

  Widget _trueFalse(PrepColors c, TrueFalseExercise e, bool answered) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _kind(c, 'TRUE OR FALSE?', retry: e.isRetry),
      SoftCard(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(e.card.term, style: TextStyle(color: c.ink, fontSize: 19, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(e.statement, style: TextStyle(color: c.ink2, fontSize: 16.5, height: 1.45)),
        ]),
      ),
    ]);
  }

  Widget _match(PrepColors c, MatchExercise e, bool answered) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _kind(c, 'MATCH THE PAIRS', retry: e.isRetry),
      Text('Tap a term, then its meaning.', style: TextStyle(color: c.ink2, fontSize: 14)),
      const SizedBox(height: 14),
      for (var i = 0; i < e.pairs.length; i++)
        _OptionTile(
          label: e.pairs[i].term,
          selected: _pickedTerm == i,
          state: _matchedTerms.contains(i) ? true : null,
          onTap: answered || _matchedTerms.contains(i) ? null : () => setState(() => _pickedTerm = i),
        ),
      const SizedBox(height: 10),
      for (final d in e.definitionOrder)
        _OptionTile(
          label: e.pairs[d].definition,
          small: true,
          state: _matchedTerms.contains(d) ? true : (_wrongFlash == d ? false : null),
          onTap: answered || _matchedTerms.contains(d) || _pickedTerm == null
              ? null
              : () {
                  if (_pickedTerm == d) {
                    HapticFeedback.selectionClick();
                    setState(() {
                      _matchedTerms.add(d);
                      _pickedTerm = null;
                    });
                    // All matched: a match round always counts as passed
                    // (slips only cost time), as in the E4 prototype.
                    if (_matchedTerms.length == e.pairs.length) _grade(true);
                  } else {
                    HapticFeedback.lightImpact();
                    setState(() => _wrongFlash = d);
                    Future.delayed(const Duration(milliseconds: 450), () {
                      if (mounted) setState(() => _wrongFlash = null);
                    });
                  }
                },
        ),
    ]);
  }

  Widget _bottomBar(PrepColors c, Exercise exercise, bool answered) {
    if (answered) {
      final (title, message) = _feedbackText(exercise, _lastCorrect!);
      return FeedbackSheet(
        visible: true,
        correct: _lastCorrect!,
        title: title,
        message: message,
        onContinue: _continue,
      );
    }
    final Widget action = switch (exercise) {
      ConceptExercise _ => PressableButton(label: 'Got it', onPressed: _continue),
      ChoiceExercise e => PressableButton(
          label: 'Check',
          onPressed: _selected == null ? null : () => _grade(_selected == e.answerIndex),
        ),
      TrueFalseExercise e => Row(children: [
          Expanded(
            child: PressableButton(label: 'False', tone: PressableTone.secondary, onPressed: () => _grade(!e.isTrue)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: PressableButton(label: 'True', tone: PressableTone.secondary, onPressed: () => _grade(e.isTrue)),
          ),
        ]),
      MatchExercise _ => const SizedBox.shrink(),
    };
    return Container(
      color: c.bg,
      padding: EdgeInsets.fromLTRB(Gap.pad, 12, Gap.pad, 16 + MediaQuery.paddingOf(context).bottom),
      child: action,
    );
  }

  (String, String?) _feedbackText(Exercise e, bool correct) {
    final combo = _session!.combo;
    final praise = combo >= 3 ? 'Nice! $combo in a row' : 'Nice!';
    final card = e.card;
    return switch (e) {
      ChoiceExercise ex => correct
          ? (praise, '${card.term}: ${card.definition}')
          : ('Not quite', 'Correct answer: ${ex.options[ex.answerIndex]}. ${card.definition}'),
      TrueFalseExercise ex => correct
          ? (praise, ex.isTrue ? null : '${card.term}: ${card.definition}')
          : ('Not quite', ex.isTrue
              ? 'It was true. ${card.term}: ${card.definition}'
              : 'It was false. ${card.term}: ${card.definition}'),
      MatchExercise _ => (praise, 'All pairs matched.'),
      ConceptExercise _ => (praise, null),
    };
  }

  Widget _buildComplete(PrepColors c, LessonSession session) {
    final elapsed = DateTime.now().difference(_started);
    final time = '${elapsed.inMinutes}:${(elapsed.inSeconds % 60).toString().padLeft(2, '0')}';
    final accuracy = (session.accuracy * 100).round();
    final hasNext = widget.args.lessonIndex + 1 < _lessons.length;
    final saving = _result == null && !_savedOffline;
    return Stack(children: [
      ListView(
        padding: const EdgeInsets.fromLTRB(Gap.pad, 40, Gap.pad, 24),
        children: [
          const Center(child: TrophyLand()),
          const SizedBox(height: 24),
          Text(accuracy == 100 ? 'Perfect lesson!' : 'Lesson complete!',
              textAlign: TextAlign.center,
              style: TextStyle(color: c.ink, fontSize: 26, fontWeight: FontWeight.w800, letterSpacing: -0.5)),
          const SizedBox(height: 6),
          Text(
            session.mistakes == 0
                ? '${widget.args.unit.name} · lesson ${widget.args.lessonIndex + 1}'
                : '${session.mistakes} ${session.mistakes == 1 ? 'mistake' : 'mistakes'} fixed along the way',
            textAlign: TextAlign.center,
            style: TextStyle(color: c.ink2, fontSize: 14.5),
          ),
          const SizedBox(height: 22),
          Row(children: [
            Expanded(child: _Stat(label: 'XP', value: saving ? '…' : (_result == null ? '—' : '+${_result!.xpAwarded}'), color: c.xpInk)),
            const SizedBox(width: 10),
            Expanded(child: _Stat(label: 'ACCURACY', value: '$accuracy%', color: c.good)),
            const SizedBox(width: 10),
            Expanded(child: _Stat(label: 'TIME', value: time, color: c.accent)),
          ]),
          const SizedBox(height: 16),
          if (_result != null)
            _InfoRow(
              icon: Icons.local_fire_department_rounded,
              color: c.flame,
              background: c.flameWeak,
              title: _result!.streak > 0
                  ? '${_result!.streak}-day streak!'
                  : (_result!.firstTime ? 'Lesson done' : 'Practised again'),
              subtitle: '${_result!.xpAwarded == 0 ? 'Already practised today · ' : ''}'
                  '${'★' * _result!.stars}${'☆' * (3 - _result!.stars)}',
            ),
          if (_savedOffline)
            _InfoRow(
              icon: Icons.cloud_off_rounded,
              color: c.ink2,
              background: c.bg2,
              title: "You're offline",
              subtitle: "Your result is saved on this phone and will sync when you're back online.",
            ),
          if (_mistakeCards.isNotEmpty) ...[
            const SizedBox(height: 10),
            _InfoRow(
              icon: Icons.replay_rounded,
              color: c.accent,
              background: c.accentWeak,
              title: '${_mistakeCards.length} ${_mistakeCards.length == 1 ? 'card' : 'cards'} added to revision',
              subtitle: 'They come back tomorrow so they stick.',
            ),
          ],
          const SizedBox(height: 28),
          if (hasNext) ...[
            PressableButton(
              label: 'Next lesson',
              onPressed: saving
                  ? null
                  : () => context.pushReplacement('/learn/lesson',
                      extra: LessonArgs(
                        unit: widget.args.unit,
                        lessonIndex: widget.args.lessonIndex + 1,
                        courseName: widget.args.courseName,
                      )),
            ),
            const SizedBox(height: 12),
          ],
          PressableButton(
            label: 'Back to the path',
            tone: hasNext ? PressableTone.secondary : PressableTone.primary,
            onPressed: saving ? null : () => context.pop(),
          ),
        ],
      ),
      Positioned.fill(child: ConfettiBurst(trigger: _confetti)),
    ]);
  }
}

class _OptionTile extends StatelessWidget {
  final String label;
  final bool selected;
  /// true = right, false = wrong, null = not revealed.
  final bool? state;
  final bool small;
  final VoidCallback? onTap;

  const _OptionTile({required this.label, this.selected = false, this.state, this.small = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final border = state == true
        ? c.good
        : state == false
            ? c.bad
            : selected
                ? c.accent
                : c.line;
    final fill = state == true
        ? c.goodWeak
        : state == false
            ? c.badWeak
            : selected
                ? c.accentWeak
                : c.surface;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: fill,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: AnimatedContainer(
            duration: Motion.reduced(context) ? Duration.zero : Motion.fast,
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: small ? 12 : 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: border, width: selected || state != null ? 2 : 1.5),
            ),
            child: Text(label,
                style: TextStyle(
                    color: c.ink, fontSize: small ? 14 : 16, fontWeight: small ? FontWeight.w600 : FontWeight.w700, height: 1.35)),
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _Stat({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.5), width: 1.5),
      ),
      child: Column(children: [
        Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w800, fontSize: 11, letterSpacing: 1)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(color: color, fontWeight: FontWeight.w800, fontSize: 22)),
      ]),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color background;
  final String title;
  final String subtitle;
  const _InfoRow({required this.icon, required this.color, required this.background, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(16)),
      child: Row(children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 15)),
            Text(subtitle, style: TextStyle(color: c.ink2, fontSize: 13)),
          ]),
        ),
      ]),
    );
  }
}
