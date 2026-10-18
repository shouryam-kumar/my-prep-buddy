import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/motion.dart';

/// Lesson progress as one segment per exercise: done segments are green,
/// the current one is indigo, the rest are empty.
class ProgressSegments extends StatelessWidget {
  final int total;
  final int done;

  const ProgressSegments({super.key, required this.total, required this.done})
      : assert(total > 0);

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final duration = Motion.reduced(context) ? Duration.zero : Motion.medium;
    return Semantics(
      label: '$done of $total done',
      child: Row(
        children: [
          for (var i = 0; i < total; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            Expanded(
              child: AnimatedContainer(
                duration: duration,
                height: 8,
                decoration: BoxDecoration(
                  color: i < done ? c.good : (i == done ? c.accent : c.line),
                  borderRadius: BorderRadius.circular(R.pill),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
