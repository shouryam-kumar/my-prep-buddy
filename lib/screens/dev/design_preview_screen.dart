import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// Hidden page (long-press the Settings title) that shows every E5 widget,
/// so the kit can be checked on a phone in light, dark and large text.
class DesignPreviewScreen extends StatefulWidget {
  const DesignPreviewScreen({super.key});

  @override
  State<DesignPreviewScreen> createState() => _DesignPreviewScreenState();
}

class _DesignPreviewScreenState extends State<DesignPreviewScreen> {
  int _done = 2;
  int _xp = 340;
  int _confetti = 0;
  int _trophyKey = 0;
  int _kolamKey = 0;
  bool _sheetVisible = false;
  bool _sheetCorrect = true;

  void _showSheet(bool correct) => setState(() {
        _sheetCorrect = correct;
        _sheetVisible = true;
      });

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: c.ink, size: 20),
          onPressed: () => context.pop(),
        ),
        title: Text('Design system', style: TextStyle(color: c.ink, fontWeight: FontWeight.w800)),
        actions: [
          Padding(padding: const EdgeInsets.only(right: 8), child: StreakFlame(days: 14)),
          Padding(padding: const EdgeInsets.only(right: 16), child: XpPill(xp: _xp)),
        ],
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(Gap.pad, 8, Gap.pad, 200),
            children: [
              _label(c, 'NEW FEED (M6)'),
              FilledButton(onPressed: () => context.push('/feed'), child: const Text('Open the new feed')),
              const SizedBox(height: 8),
              OutlinedButton(onPressed: () => context.push('/feed/samples'), child: const Text('Card samples (every kind)')),
              const SizedBox(height: 8),
              OutlinedButton(onPressed: () => context.push('/me-new'), child: const Text('The new Me tab')),
              const SizedBox(height: 8),
              OutlinedButton(onPressed: () => context.push('/community'), child: const Text('The new Community tab')),
              _label(c, 'COLOUR ROLES'),
              Wrap(spacing: 8, runSpacing: 8, children: const [
                Pill(label: 'Action', tone: PillTone.accent, icon: Icons.touch_app_rounded),
                Pill(label: '14-day streak', tone: PillTone.flame, icon: Icons.local_fire_department_rounded),
                Pill(label: '+20 XP', tone: PillTone.xp, icon: Icons.bolt_rounded),
                Pill(label: 'Correct', tone: PillTone.good),
                Pill(label: 'Wrong', tone: PillTone.bad),
                Pill(label: 'Freeze', tone: PillTone.ice, icon: Icons.ac_unit_rounded),
                Pill(label: 'PYQ 2023'),
              ]),
              _label(c, 'LOGO'),
              Row(children: [
                KolamMark(key: ValueKey(_kolamKey), size: 72, motion: KolamMotion.drawOn, showName: true),
                const SizedBox(width: 20),
                const KolamMark(size: 72, motion: KolamMotion.loading, tile: false),
                const SizedBox(width: 20),
                const KolamMark(size: 40),
                const Spacer(),
                IconButton(
                  icon: Icon(Icons.replay_rounded, color: c.ink2),
                  onPressed: () => setState(() => _kolamKey++),
                ),
              ]),
              _label(c, 'BUTTONS'),
              PressableButton(label: 'Start lesson', icon: Icons.play_arrow_rounded, onPressed: () {}),
              const SizedBox(height: 12),
              PressableButton(label: 'Revise in the feed', tone: PressableTone.secondary, onPressed: () {}),
              const SizedBox(height: 12),
              const PressableButton(label: 'Check (disabled)', onPressed: null),
              _label(c, 'LESSON PROGRESS'),
              ProgressSegments(total: 7, done: _done),
              const SizedBox(height: 10),
              Row(children: [
                Expanded(
                  child: PressableButton(
                    label: 'Back',
                    tone: PressableTone.secondary,
                    onPressed: _done > 0 ? () => setState(() => _done--) : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: PressableButton(
                    label: 'Next',
                    onPressed: _done < 7 ? () => setState(() => _done++) : null,
                  ),
                ),
              ]),
              _label(c, 'CARD'),
              SoftCard(
                onTap: () {},
                child: Row(children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(color: c.geo, borderRadius: BorderRadius.circular(12)),
                    child: const Center(
                      child: Text('G', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Dams on eastern rivers',
                          style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 16)),
                      Text('Geography · 7 exercises · 5 min', style: TextStyle(color: c.ink2, fontSize: 13)),
                    ]),
                  ),
                ]),
              ),
              _label(c, 'FEEDBACK'),
              Row(children: [
                Expanded(child: PressableButton(label: 'Right', tone: PressableTone.good, onPressed: () => _showSheet(true))),
                const SizedBox(width: 12),
                Expanded(child: PressableButton(label: 'Wrong', tone: PressableTone.bad, onPressed: () => _showSheet(false))),
              ]),
              _label(c, 'REWARDS'),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                TrophyLand(key: ValueKey(_trophyKey), size: 88),
                Column(children: [
                  PressableButton(
                    label: '+20 XP',
                    expand: false,
                    onPressed: () => setState(() => _xp += 20),
                  ),
                  const SizedBox(height: 12),
                  PressableButton(
                    label: 'Celebrate',
                    expand: false,
                    tone: PressableTone.secondary,
                    onPressed: () => setState(() {
                      _confetti++;
                      _trophyKey++;
                    }),
                  ),
                ]),
              ]),
            ],
          ),
          Positioned.fill(child: ConfettiBurst(trigger: _confetti)),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: FeedbackSheet(
              visible: _sheetVisible,
              correct: _sheetCorrect,
              title: _sheetCorrect ? 'Nice! 3 in a row' : 'Not quite',
              message: _sheetCorrect
                  ? 'Hirakud is on the Mahanadi in Odisha.'
                  : 'Correct answer: Damodar. It was called the Sorrow of Bengal.',
              onContinue: () => setState(() => _sheetVisible = false),
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(PrepColors c, String text) => Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 10),
        child: Text(text,
            style: TextStyle(color: c.ink3, fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 1.2)),
      );
}
