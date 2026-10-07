import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/focus_service.dart';
import 'package:exam_prep_os/models/focus_event.dart';

class FocusUrgeOverlay extends StatefulWidget {
  final UrgeIntervention interventionType;
  final FocusService focusService;

  const FocusUrgeOverlay({
    super.key,
    required this.interventionType,
    required this.focusService,
  });

  @override
  State<FocusUrgeOverlay> createState() => _FocusUrgeOverlayState();
}

class _FocusUrgeOverlayState extends State<FocusUrgeOverlay> with SingleTickerProviderStateMixin {
  late AnimationController _breathingController;
  late Animation<double> _breathingAnimation;
  Timer? _twoMinuteTimer;
  int _secondsLeft = 120;
  bool _interventionComplete = false;
  String _breathingText = "Inhale...";

  @override
  void initState() {
    super.initState();
    _setupIntervention();
  }

  void _setupIntervention() {
    if (widget.interventionType == UrgeIntervention.guidedBreathing) {
      _breathingController = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 16),
      );

      _breathingAnimation = TweenSequence<double>([
        TweenSequenceItem(tween: Tween<double>(begin: 0.5, end: 1.0).chain(CurveTween(curve: Curves.easeInOut)), weight: 4),
        TweenSequenceItem(tween: ConstantTween<double>(1.0), weight: 4),
        TweenSequenceItem(tween: Tween<double>(begin: 1.0, end: 0.5).chain(CurveTween(curve: Curves.easeInOut)), weight: 4),
        TweenSequenceItem(tween: ConstantTween<double>(0.5), weight: 4),
      ]).animate(_breathingController);

      _breathingController.addListener(() {
        final val = _breathingController.value;
        String text;
        if (val < 0.25) text = "Inhale...";
        else if (val < 0.5) text = "Hold...";
        else if (val < 0.75) text = "Exhale...";
        else text = "Hold...";
        if (_breathingText != text && mounted) setState(() => _breathingText = text);
      });

      _breathingController.forward().then((_) {
        if (mounted) setState(() => _interventionComplete = true);
      });
    } else if (widget.interventionType == UrgeIntervention.twoMinuteChallenge) {
      widget.focusService.startTwoMinuteChallenge();
      _twoMinuteTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_secondsLeft > 0) {
          if (mounted) setState(() => _secondsLeft--);
        } else {
          timer.cancel();
          widget.focusService.completeTwoMinuteChallenge();
          if (mounted) setState(() => _interventionComplete = true);
        }
      });
    } else {
      _interventionComplete = true;
    }
  }

  @override
  void dispose() {
    if (widget.interventionType == UrgeIntervention.guidedBreathing) {
      _breathingController.dispose();
    }
    _twoMinuteTimer?.cancel();
    super.dispose();
  }

  Widget _buildGuidedBreathing() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("Breathe with me", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: context.prep.ink)),
        const SizedBox(height: 32),
        SizedBox(
          height: 120,
          width: 120,
          child: AnimatedBuilder(
            animation: _breathingAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _breathingAnimation.value,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.prep.accent.withOpacity(0.2),
                    border: Border.all(color: context.prep.accent, width: 2),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 32),
        Text(_breathingText, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: context.prep.ink2)),
      ],
    );
  }

  Widget _buildTwoMinuteChallenge() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("Just 2 more minutes", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: context.prep.ink)),
        const SizedBox(height: 16),
        Text(
          _interventionComplete 
              ? "You did it! The urge has passed."
              : "Can you stay focused for just 2 more minutes? Most urges pass naturally.",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: context.prep.ink2),
        ),
        const SizedBox(height: 24),
        if (!_interventionComplete) ...[
          Text("${_secondsLeft ~/ 60}:${(_secondsLeft % 60).toString().padLeft(2, '0')}", style: Theme.of(context).textTheme.displaySmall?.copyWith(color: context.prep.accent, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: 1 - (_secondsLeft / 120),
            backgroundColor: context.prep.line,
            color: context.prep.accent,
            borderRadius: BorderRadius.circular(R.pill),
          ),
        ],
      ],
    );
  }

  Widget _buildProgressReminder() {
    final progress = widget.focusService.progress;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("Look how far you've come", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: context.prep.ink)),
        const SizedBox(height: 24),
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              height: 100,
              width: 100,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 8,
                backgroundColor: context.prep.line,
                color: context.prep.accent,
              ),
            ),
            Text("${(progress * 100).toInt()}%", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: context.prep.ink)),
          ],
        ),
        const SizedBox(height: 24),
        Text(widget.focusService.getProgressNudge(), textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: context.prep.ink2)),
      ],
    );
  }

  Widget _buildMotivationalNudge() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("Stay with it", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: context.prep.ink)),
        const SizedBox(height: 16),
        Text(widget.focusService.getMotivationalNudge(), textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: context.prep.ink2)),
      ],
    );
  }

  Widget _buildStreakProtector() {
    // Mocking current streak retrieval
    const int mockStreak = 5;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("Protect your streak", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: context.prep.ink)),
        const SizedBox(height: 16),
        const Text("🔥", style: TextStyle(fontSize: 48)),
        const SizedBox(height: 8),
        Text("$mockStreak Day Streak", style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: context.prep.ink)),
        const SizedBox(height: 16),
        Text(widget.focusService.getStreakNudge(mockStreak), textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: context.prep.ink2)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Stack(
        fit: StackFit.expand,
        children: [
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(color: Colors.black.withOpacity(0.5)),
          ),
          Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 340),
              padding: const EdgeInsets.all(Gap.pad),
              decoration: prepCard(context),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.interventionType == UrgeIntervention.guidedBreathing) _buildGuidedBreathing(),
                  if (widget.interventionType == UrgeIntervention.twoMinuteChallenge) _buildTwoMinuteChallenge(),
                  if (widget.interventionType == UrgeIntervention.progressReminder) _buildProgressReminder(),
                  if (widget.interventionType == UrgeIntervention.motivationalNudge) _buildMotivationalNudge(),
                  if (widget.interventionType == UrgeIntervention.streakProtector) _buildStreakProtector(),
                  
                  if (_interventionComplete || widget.interventionType != UrgeIntervention.twoMinuteChallenge) ...[
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: context.prep.accent,
                          foregroundColor: context.prep.surface,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        onPressed: () {
                          widget.focusService.resistUrge();
                          Navigator.pop(context, true);
                        },
                        child: const Text("Continue Focus"),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: context.prep.ink2,
                          side: BorderSide(color: context.prep.line),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        onPressed: () {
                          widget.focusService.succumbToUrge();
                          Navigator.pop(context, false);
                        },
                        child: const Text("End Session"),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
