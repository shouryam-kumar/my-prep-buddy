import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/learn/feed_builder.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';
import 'package:exam_prep_os/services/feedback_service.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// The 90-sec dash (E5): fast true/false from your own recent cards, with a
/// combo meter. A right answer is 10 points, plus 5 while the combo is 3+.
class DashScreen extends StatefulWidget {
  final List<FeedCard> cards;
  const DashScreen({super.key, required this.cards});

  @override
  State<DashScreen> createState() => _DashScreenState();
}

enum _Phase { ready, playing, done }

class _DashScreenState extends State<DashScreen> {
  static const _seconds = 90;
  final _rnd = Random();
  _Phase _phase = _Phase.ready;
  Timer? _timer;
  int _left = _seconds;
  int _points = 0;
  int _answered = 0;
  int _correct = 0;
  int _combo = 0;
  int _bestCombo = 0;
  int? _xp;
  TrueFalseExercise? _current;
  bool? _flash; // last answer right/wrong, for a brief colour
  final List<TrueFalseExercise> _deck = [];

  List<LessonCard> get _pool => widget.cards.map((c) => c.card).toList();

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _start() {
    _deck
      ..clear()
      ..addAll([
        for (final c in List.of(widget.cards)..shuffle(_rnd)) ?LessonEngine.trueFalseFor(c.card, _pool, _rnd),
      ]);
    setState(() {
      _phase = _Phase.playing;
      _left = _seconds;
      _points = _answered = _correct = _combo = _bestCombo = 0;
      _next();
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_left <= 1) {
        t.cancel();
        _finish();
      } else {
        setState(() => _left--);
      }
    });
  }

  void _next() {
    if (_deck.isEmpty) {
      // Out of cards: build a new round from the same pool.
      _deck.addAll([
        for (final c in widget.cards) ?LessonEngine.trueFalseFor(c.card, _pool, _rnd),
      ]..shuffle(_rnd));
    }
    _current = _deck.isEmpty ? null : _deck.removeLast();
  }

  void _answer(bool saysTrue) {
    final q = _current;
    if (q == null || _phase != _Phase.playing) return;
    final right = saysTrue == q.isTrue;
    // The combo sound when the combo meter reaches 3, 6, 9…
    FeedbackService.instance.play(!right ? Cue.wrong : ((_combo + 1) % 3 == 0 ? Cue.combo : Cue.right));
    setState(() {
      _answered++;
      if (right) {
        _correct++;
        _combo++;
        _bestCombo = max(_bestCombo, _combo);
        _points += 10 + (_combo >= 3 ? 5 : 0);
      } else {
        _combo = 0;
      }
      _flash = right;
      _next();
    });
    final answered = _answered;
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted && _answered == answered) setState(() => _flash = null);
    });
  }

  /// A random id for this game (the server pays the dash once a day).
  String _randomUuid() {
    final r = Random.secure();
    final b = List<int>.generate(16, (_) => r.nextInt(256));
    b[6] = (b[6] & 0x0f) | 0x40;
    b[8] = (b[8] & 0x3f) | 0x80;
    final h = b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
    return '${h.substring(0, 8)}-${h.substring(8, 12)}-${h.substring(12, 16)}-${h.substring(16, 20)}-${h.substring(20)}';
  }

  Future<void> _finish() async {
    setState(() => _phase = _Phase.done);
    if (_answered >= 5) {
      final xp = await context.read<SupabaseService>().claimActivityXp('dash', _randomUuid());
      if (mounted) setState(() => _xp = xp);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Scaffold(
      backgroundColor: c.bg,
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, Gap.pad, 0),
            child: Row(children: [
              IconButton(icon: Icon(Icons.close_rounded, color: c.ink2), onPressed: () => context.pop()),
              Expanded(
                child: Text('90-sec dash',
                    textAlign: TextAlign.center, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 17)),
              ),
              SizedBox(
                width: 64,
                child: Text('$_points',
                    textAlign: TextAlign.right, style: TextStyle(color: c.xpInk, fontWeight: FontWeight.w800, fontSize: 22)),
              ),
            ]),
          ),
          Expanded(
            child: switch (_phase) {
              _Phase.ready => _ready(c),
              _Phase.playing => _playing(c),
              _Phase.done => _done(c),
            },
          ),
        ]),
      ),
    );
  }

  Widget _ready(PrepColors c) => Padding(
        padding: const EdgeInsets.all(Gap.pad),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.bolt_rounded, size: 64, color: c.xp),
          const SizedBox(height: 12),
          Text('True or false, fast', style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 22)),
          const SizedBox(height: 8),
          Text(
            widget.cards.length < 4
                ? 'Finish a lesson or two first: the dash uses your own cards.'
                : '90 seconds of quick facts from your recent cards. Three in a row starts a combo.',
            textAlign: TextAlign.center,
            style: TextStyle(color: c.ink2, fontSize: 15),
          ),
          const SizedBox(height: 28),
          PressableButton(label: 'Start', icon: Icons.play_arrow_rounded, onPressed: widget.cards.length < 4 ? null : _start),
        ]),
      );

  Widget _playing(PrepColors c) {
    final q = _current;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Gap.pad, 12, Gap.pad, 16),
      child: Column(children: [
        Row(children: [
          SizedBox(
            width: 52,
            height: 52,
            child: Stack(alignment: Alignment.center, children: [
              CircularProgressIndicator(value: _left / _seconds, strokeWidth: 5, color: c.accent, backgroundColor: c.line),
              Text('$_left', style: TextStyle(color: c.ink, fontWeight: FontWeight.w800)),
            ]),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Combo ×${max(1, _combo)}',
                  style: TextStyle(color: _combo >= 3 ? c.flame : c.ink2, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Row(children: [
                for (var i = 0; i < 5; i++) ...[
                  if (i > 0) const SizedBox(width: 4),
                  Expanded(
                    child: Container(
                      height: 6,
                      decoration: BoxDecoration(
                        color: i < _combo ? c.flame : c.line,
                        borderRadius: BorderRadius.circular(R.pill),
                      ),
                    ),
                  ),
                ],
              ]),
            ]),
          ),
        ]),
        const SizedBox(height: 20),
        Expanded(
          child: AnimatedContainer(
            duration: Motion.reduced(context) ? Duration.zero : Motion.fast,
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: _flash == null ? c.surface : (_flash! ? c.goodWeak : c.badWeak),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: c.line),
            ),
            child: q == null
                ? const SizedBox.shrink()
                : Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text(q.card.term,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 22)),
                    const SizedBox(height: 12),
                    Text(q.statement,
                        textAlign: TextAlign.center, style: TextStyle(color: c.ink2, fontSize: 17, height: 1.4)),
                  ]),
          ),
        ),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(child: PressableButton(label: 'False', tone: PressableTone.bad, onPressed: () => _answer(false))),
          const SizedBox(width: 12),
          Expanded(child: PressableButton(label: 'True', tone: PressableTone.good, onPressed: () => _answer(true))),
        ]),
      ]),
    );
  }

  Widget _done(PrepColors c) {
    final accuracy = _answered == 0 ? 0 : (100 * _correct / _answered).round();
    return Padding(
      padding: const EdgeInsets.all(Gap.pad),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.bolt_rounded, size: 72, color: c.xp),
        const SizedBox(height: 8),
        Text('Dash complete', style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 24)),
        const SizedBox(height: 4),
        Text('$_points points', style: TextStyle(color: c.xpInk, fontWeight: FontWeight.w800, fontSize: 18)),
        const SizedBox(height: 20),
        Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, children: [
          Pill(label: '$_correct of $_answered right · $accuracy%', tone: PillTone.good),
          Pill(label: 'Best combo $_bestCombo', tone: PillTone.flame, icon: Icons.local_fire_department_rounded),
          if (_xp != null && _xp! > 0) Pill(label: '+$_xp XP', tone: PillTone.xp, icon: Icons.bolt_rounded),
        ]),
        if (_answered < 5) ...[
          const SizedBox(height: 10),
          Text('Answer at least 5 to earn XP.', style: TextStyle(color: c.ink3, fontSize: 13)),
        ],
        const SizedBox(height: 28),
        PressableButton(label: 'Play again', onPressed: _start),
        const SizedBox(height: 12),
        PressableButton(label: 'Back to the feed', tone: PressableTone.secondary, onPressed: () => context.pop()),
      ]),
    );
  }
}
