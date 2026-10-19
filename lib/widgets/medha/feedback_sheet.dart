import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/motion.dart';
import 'package:exam_prep_os/widgets/medha/pressable_button.dart';

/// The answer panel that slides up after checking an answer: green with a
/// short "why" when right, rose with the correct answer when wrong.
/// Place it at the bottom of a Stack; it animates in when [visible] turns on.
class FeedbackSheet extends StatelessWidget {
  final bool visible;
  final bool correct;
  final String title;
  final String? message;
  final String buttonLabel;
  final VoidCallback onContinue;

  const FeedbackSheet({
    super.key,
    required this.visible,
    required this.correct,
    required this.title,
    this.message,
    this.buttonLabel = 'Continue',
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final tint = correct ? c.goodWeak : c.badWeak;
    final ink = correct ? c.good : c.bad;
    return AnimatedSlide(
      offset: visible ? Offset.zero : const Offset(0, 1),
      duration: Motion.reduced(context) ? Duration.zero : Motion.medium,
      curve: Curves.easeOutCubic,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(Gap.pad, 18, Gap.pad, 16 + MediaQuery.paddingOf(context).bottom),
        decoration: BoxDecoration(
          color: tint,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(correct ? Icons.check_circle_rounded : Icons.cancel_rounded, color: ink, size: 26),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(title, style: TextStyle(color: ink, fontWeight: FontWeight.w800, fontSize: 19)),
                ),
              ],
            ),
            if (message != null) ...[
              const SizedBox(height: 6),
              Text(message!, style: TextStyle(color: c.ink, fontSize: 14.5, height: 1.4)),
            ],
            const SizedBox(height: 14),
            PressableButton(
              label: buttonLabel,
              tone: correct ? PressableTone.good : PressableTone.bad,
              onPressed: visible ? onContinue : null,
            ),
          ],
        ),
      ),
    );
  }
}
