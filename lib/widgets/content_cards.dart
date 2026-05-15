import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';

/// The base Glassmorphic container for all content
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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: padding ?? const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: DesignSystem.surface.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: borderColor ?? Colors.white.withValues(alpha: 0.1),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}

/// A Card specifically for Topics/Subjects
class TopicCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final double progress; // 0.0 to 1.0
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
    return GlassCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: DesignSystem.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: DesignSystem.primary, size: 24),
              ),
              Text(
                '${(progress * 100).toInt()}%',
                style: DesignSystem.interFont.copyWith(
                  color: DesignSystem.accent,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 13),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white.withValues(alpha: 0.05),
              color: DesignSystem.accent,
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }
}

/// A Card for AI Insights and Tips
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
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: [
            DesignSystem.primary.withValues(alpha: 0.2),
            DesignSystem.accent.withValues(alpha: 0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: DesignSystem.primary.withValues(alpha: 0.3)),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: DesignSystem.primary, size: 18),
              const SizedBox(width: 8),
              Text(
                category.toUpperCase(),
                style: DesignSystem.interFont.copyWith(
                  color: DesignSystem.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            tip,
            style: const TextStyle(color: Colors.white, fontSize: 15, height: 1.5),
          ),
          if (onAction != null) ...[
            const SizedBox(height: 16),
            InkWell(
              onTap: onAction,
              child: Row(
                children: [
                  const Text('Optimize Now', style: TextStyle(color: DesignSystem.accent, fontWeight: FontWeight.bold, fontSize: 13)),
                  const SizedBox(width: 4),
                  const Icon(Icons.arrow_forward, color: DesignSystem.accent, size: 14),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// A tactile, Duolingo-style Choice Card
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
    Color borderColor = Colors.white10;
    Color bgColor = DesignSystem.surface.withValues(alpha: 0.4);
    
    if (isSelected) {
      borderColor = DesignSystem.primary;
      bgColor = DesignSystem.primary.withValues(alpha: 0.1);
    }
    
    if (isCorrect == true) {
      borderColor = DesignSystem.accent;
      bgColor = DesignSystem.accent.withValues(alpha: 0.1);
    } else if (isCorrect == false) {
      borderColor = DesignSystem.error;
      bgColor = DesignSystem.error.withValues(alpha: 0.1);
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white70,
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                isCorrect == true ? Icons.check_circle : (isCorrect == false ? Icons.cancel : Icons.radio_button_checked),
                color: isCorrect == true ? DesignSystem.accent : (isCorrect == false ? DesignSystem.error : DesignSystem.primary),
              ),
          ],
        ),
      ),
    );
  }
}

/// The "Bottom Snap" Feedback Tray (Duolingo Style)
class FeedbackTray extends StatelessWidget {
  final bool isCorrect;
  final String explanation;
  final VoidCallback onContinue;

  const FeedbackTray({
    super.key,
    required this.isCorrect,
    required this.explanation,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    final color = isCorrect ? DesignSystem.accent : DesignSystem.error;
    
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: DesignSystem.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(isCorrect ? Icons.check_circle : Icons.error, color: color, size: 32),
              const SizedBox(width: 12),
              Text(
                isCorrect ? 'EXCELLENT!' : 'NOT QUITE',
                style: DesignSystem.interFont.copyWith(
                  color: color,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            explanation,
            style: const TextStyle(color: Colors.white70, fontSize: 15, height: 1.4),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: onContinue,
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text('CONTINUE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
