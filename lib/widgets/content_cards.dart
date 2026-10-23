import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:provider/provider.dart';

/// The base Card container matching the redesign's card specs (hairline border + soft shadow)
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? borderColor;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final double radius = Provider.of<ThemeController>(context).cardRadius;
    final decoration = prepCard(context, radius: radius);
    
    // Override border color if custom color is passed
    final finalDecoration = borderColor != null 
        ? decoration.copyWith(border: Border.all(color: borderColor!, width: 1)) 
        : decoration;

    if (onTap != null) {
      return Container(
        decoration: finalDecoration,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(radius),
            child: Padding(
              padding: padding ?? const EdgeInsets.all(Gap.pad),
              child: child,
            ),
          ),
        ),
      );
    }

    return Container(
      padding: padding ?? const EdgeInsets.all(Gap.pad),
      decoration: finalDecoration,
      child: child,
    );
  }
}

/// A Card specifically for Topics/Subjects (featuring dual progress bars + actions)
class TopicCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final double progress; // 0.0 to 1.0 (accuracy)
  final IconData icon;
  final VoidCallback onTap;

  const TopicCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.progress,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final accuracyPct = (progress * 100).toInt();

    // Decide status pill based on progress/accuracy
    String pillText = 'Not started';
    Color pillColor = c.line;
    Color pillTextCol = c.ink3;
    if (progress > 0) {
      if (progress >= 0.75) {
        pillText = 'Strong';
        pillColor = c.goodWeak;
        pillTextCol = c.good;
      } else {
        pillText = 'Needs work';
        pillColor = c.accentWeak;
        pillTextCol = c.accent;
      }
    }

    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsets.all(Gap.pad),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              // Status pill
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: pillColor,
                  borderRadius: BorderRadius.circular(R.pill),
                ),
                child: Text(
                  pillText,
                  style: TextStyle(
                    color: pillTextCol,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Progress metrics stack
          Column(
            children: [
              // Accuracy progress bar
              Row(
                children: [
                  Icon(Icons.check, size: 14, color: progress >= 0.75 ? c.good : c.ink3),
                  const SizedBox(width: 6),
                  Text(
                    'Accuracy',
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: c.ink2),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: c.bg2,
                        valueColor: AlwaysStoppedAnimation<Color>(progress >= 0.75 ? c.good : c.accent),
                        minHeight: 8,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    progress > 0 ? '$accuracyPct%' : '—',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: progress > 0 ? (progress >= 0.75 ? c.good : c.accent) : c.ink3,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Cards/Lessons progress bar
              Row(
                children: [
                  Icon(Icons.book, size: 14, color: c.ink3),
                  const SizedBox(width: 6),
                  Text(
                    'Progress',
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: c.ink2),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress > 0 ? 0.45 : 0.0,
                        backgroundColor: c.bg2,
                        valueColor: AlwaysStoppedAnimation<Color>(c.accent),
                        minHeight: 8,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: c.ink2,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Action Buttons
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: OutlinedButton(
                    onPressed: onTap,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 40),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.sm)),
                      textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800, fontSize: 13),
                    ),
                    child: const Text('Learn'),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: FilledButton(
                    onPressed: onTap,
                    style: FilledButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 40),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.sm)),
                      textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800, fontSize: 13),
                    ),
                    child: const Text('Practice'),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A Card for AI Insights, Memory Callouts, and Exam Traps
class InsightCard extends StatelessWidget {
  final String tip;
  final String category;
  final VoidCallback? onAction;

  const InsightCard({
    super.key,
    required this.tip,
    required this.category,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final isTrap = category.toLowerCase().contains('trap') || category.toLowerCase().contains('caution');

    return GlassCard(
      padding: const EdgeInsets.all(18),
      borderColor: isTrap ? c.warn : c.accent,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon Tile
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: isTrap ? c.warnWeak : c.accentWeak,
              borderRadius: BorderRadius.circular(R.sm),
            ),
            child: Icon(
              isTrap ? Icons.warning_amber_rounded : Icons.lightbulb_outline_rounded,
              color: isTrap ? c.warn : c.accent,
              size: 20,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.toUpperCase(),
                  style: TextStyle(
                    color: isTrap ? c.warn : c.accent,
                    fontWeight: FontWeight.w800,
                    fontSize: 11,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  tip,
                  style: TextStyle(
                    color: c.ink,
                    fontSize: 14,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (onAction != null) ...[
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: onAction,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Practice now',
                          style: TextStyle(
                            color: isTrap ? c.warn : c.accent,
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.arrow_forward,
                          color: isTrap ? c.warn : c.accent,
                          size: 14,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A tactile Choice Card for Questions (matching mock test `.opt` selection blocks)
class InteractiveChoiceCard extends StatelessWidget {
  final String text;
  final bool isSelected;
  final bool? isCorrect; // null = pending, true = correct, false = wrong
  final VoidCallback onTap;

  const InteractiveChoiceCard({
    super.key,
    required this.text,
    required this.isSelected,
    this.isCorrect,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.prep;

    Color borderColor = c.line;
    Color bgColor = c.surface;
    Color textColor = c.ink;

    if (isSelected) {
      borderColor = c.accent;
      bgColor = c.accentWeak;
    }

    if (isCorrect == true) {
      borderColor = c.good;
      bgColor = c.goodWeak;
      textColor = c.good;
    } else if (isCorrect == false) {
      borderColor = c.warn;
      bgColor = c.warnWeak;
      textColor = c.warn;
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(R.sm),
          border: Border.all(
            color: borderColor,
            width: isSelected || isCorrect != null ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: textColor,
                  fontSize: 15,
                  fontWeight: isSelected || isCorrect != null ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(width: 8),
            // Selector Circle Indicator
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isCorrect == true
                      ? c.good
                      : (isCorrect == false ? c.warn : (isSelected ? c.accent : c.lineStrong)),
                  width: 2,
                ),
                color: isCorrect == true
                    ? c.good
                    : (isCorrect == false
                        ? c.warn
                        : (isSelected ? c.accent : Colors.transparent)),
              ),
              child: isCorrect == true || isSelected
                  ? Icon(Icons.check, size: 12, color: c.on(isCorrect == true ? c.good : c.accent))
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

/// The Bottom Draggable Feedback Tray
class FeedbackTray extends StatelessWidget {
  final bool isCorrect;
  final String explanation;
  final VoidCallback onContinue;
  final VoidCallback? onAskAI;

  const FeedbackTray({
    super.key,
    required this.isCorrect,
    required this.explanation,
    required this.onContinue,
    this.onAskAI,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final color = isCorrect ? c.good : c.warn;
    final label = isCorrect ? 'EXCELLENT' : 'NOT QUITE';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 24),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(R.card)),
        border: Border(top: BorderSide(color: c.line, width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: isCorrect ? c.goodWeak : c.warnWeak,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isCorrect ? Icons.check_circle_rounded : Icons.cancel_rounded,
                  color: color,
                  size: 24,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                label,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: color,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            explanation,
            style: TextStyle(
              color: c.ink2,
              fontSize: 14.5,
              height: 1.45,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              if (onAskAI != null) ...[
                Expanded(
                  child: SizedBox(
                    height: 52,
                    child: OutlinedButton.icon(
                      onPressed: onAskAI,
                      icon: const Icon(Icons.auto_awesome, size: 16),
                      label: const Text('ASK AI TUTOR'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: c.accent,
                        side: BorderSide(color: c.accent, width: 1.5),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: FilledButton(
                    onPressed: onContinue,
                    style: FilledButton.styleFrom(
                      backgroundColor: color,
                      foregroundColor: context.prep.on(color),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                    ),
                    child: const Text('CONTINUE'),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
