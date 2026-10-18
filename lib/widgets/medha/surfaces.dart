import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/motion.dart';

/// A white (or dark-surface) card on the tinted canvas with a soft shadow.
/// With [onTap] it dips slightly while pressed.
class SoftCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;

  const SoftCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.color,
  });

  @override
  State<SoftCard> createState() => _SoftCardState();
}

class _SoftCardState extends State<SoftCard> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final card = AnimatedScale(
      scale: _down ? 0.98 : 1,
      duration: Motion.reduced(context) ? Duration.zero : Motion.fast,
      child: Container(
        padding: widget.padding,
        decoration: BoxDecoration(
          color: widget.color ?? c.surface,
          borderRadius: BorderRadius.circular(R.card),
          border: Border.all(color: c.line),
          boxShadow: dark ? kCardShadowDark : kCardShadowLight,
        ),
        child: widget.child,
      ),
    );
    if (widget.onTap == null) return card;
    return GestureDetector(
      onTapDown: (_) => setState(() => _down = true),
      onTapUp: (_) => setState(() => _down = false),
      onTapCancel: () => setState(() => _down = false),
      onTap: widget.onTap,
      child: card,
    );
  }
}

/// Which colour role a [Pill] uses. Each role means one thing (see PrepColors).
enum PillTone { neutral, accent, flame, xp, good, bad, ice }

/// A small rounded label: tags, counts, status.
class Pill extends StatelessWidget {
  final String label;
  final IconData? icon;
  final PillTone tone;

  const Pill({super.key, required this.label, this.icon, this.tone = PillTone.neutral});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final (Color bg, Color fg) = switch (tone) {
      PillTone.neutral => (c.bg2, c.ink2),
      PillTone.accent => (c.accentWeak, c.accent),
      PillTone.flame => (c.flameWeak, c.flame),
      PillTone.xp => (c.xp.withValues(alpha: 0.16), c.xpInk),
      PillTone.good => (c.goodWeak, c.good),
      PillTone.bad => (c.badWeak, c.bad),
      PillTone.ice => (c.iceWeak, c.ice),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(R.pill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: fg),
            const SizedBox(width: 4),
          ],
          Text(label, style: TextStyle(color: fg, fontWeight: FontWeight.w800, fontSize: 12.5)),
        ],
      ),
    );
  }
}
