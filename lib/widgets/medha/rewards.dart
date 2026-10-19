import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/motion.dart';

/// Streak count with a gently flickering flame (flame colour = streak only).
class StreakFlame extends StatefulWidget {
  final int days;
  final double size;
  final bool showCount;

  const StreakFlame({super.key, required this.days, this.size = 20, this.showCount = true});

  @override
  State<StreakFlame> createState() => _StreakFlameState();
}

class _StreakFlameState extends State<StreakFlame> with SingleTickerProviderStateMixin {
  late final AnimationController _flicker =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1600));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // An endless animation also keeps tools like uiautomator from ever seeing
    // the app idle, so it stops when motion is reduced.
    if (Motion.reduced(context) || widget.days == 0) {
      _flicker.stop();
    } else if (!_flicker.isAnimating) {
      _flicker.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _flicker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final active = widget.days > 0;
    return Semantics(
      label: '${widget.days}-day streak',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _flicker,
            builder: (context, child) {
              final t = Curves.easeInOut.transform(_flicker.value);
              return Transform.rotate(
                angle: (t - 0.5) * 0.08,
                child: Transform.scale(scale: 1 + t * 0.06, alignment: Alignment.bottomCenter, child: child),
              );
            },
            child: Icon(Icons.local_fire_department_rounded,
                size: widget.size, color: active ? c.flame : c.ink3),
          ),
          if (widget.showCount) ...[
            const SizedBox(width: 3),
            Text('${widget.days}',
                style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: widget.size * 0.78)),
          ],
        ],
      ),
    );
  }
}

/// XP total in a gold pill that bumps when the value goes up.
class XpPill extends StatefulWidget {
  final int xp;

  const XpPill({super.key, required this.xp});

  @override
  State<XpPill> createState() => _XpPillState();
}

class _XpPillState extends State<XpPill> {
  bool _bump = false;

  @override
  void didUpdateWidget(XpPill old) {
    super.didUpdateWidget(old);
    if (widget.xp > old.xp && !Motion.reduced(context)) {
      setState(() => _bump = true);
      Future.delayed(Motion.fast * 2, () {
        if (mounted) setState(() => _bump = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return AnimatedScale(
      scale: _bump ? 1.15 : 1,
      duration: Motion.fast,
      curve: Motion.pop,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(
          color: c.xp.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(R.pill),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.bolt_rounded, size: 16, color: c.xpInk),
            const SizedBox(width: 2),
            Text('${widget.xp}', style: TextStyle(color: c.xpInk, fontWeight: FontWeight.w800, fontSize: 14)),
          ],
        ),
      ),
    );
  }
}

/// The lesson-complete trophy: a gold-to-flame tile that drops in with a
/// small bounce.
class TrophyLand extends StatelessWidget {
  final double size;

  const TrophyLand({super.key, this.size = 112});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final tile = Transform.rotate(
      angle: -0.14,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [c.xp, c.flame],
          ),
          borderRadius: BorderRadius.circular(size * 0.3),
          boxShadow: [
            BoxShadow(color: Color.lerp(c.flame, Colors.black, 0.4)!, offset: const Offset(0, 6)),
            BoxShadow(color: c.flame.withValues(alpha: 0.35), blurRadius: 40, offset: const Offset(0, 18)),
          ],
        ),
        child: Icon(Icons.emoji_events_rounded, color: Colors.white, size: size * 0.5),
      ),
    );
    if (Motion.reduced(context)) return tile;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Motion.slow,
      curve: Motion.pop,
      builder: (context, t, child) => Opacity(
        opacity: t.clamp(0, 1),
        child: Transform.translate(
          offset: Offset(0, (1 - t) * -40),
          child: Transform.scale(scale: 0.6 + 0.4 * t, child: child),
        ),
      ),
      child: tile,
    );
  }
}

/// A one-shot confetti burst. Change [trigger] (e.g. increment a counter) to
/// fire it again. Draws nothing when motion is reduced.
class ConfettiBurst extends StatefulWidget {
  final int trigger;
  final int pieces;

  const ConfettiBurst({super.key, required this.trigger, this.pieces = 28});

  @override
  State<ConfettiBurst> createState() => _ConfettiBurstState();
}

class _ConfettiBurstState extends State<ConfettiBurst> with SingleTickerProviderStateMixin {
  late final AnimationController _anim =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1100));
  List<_Piece> _pieces = const [];

  @override
  void didUpdateWidget(ConfettiBurst old) {
    super.didUpdateWidget(old);
    if (widget.trigger != old.trigger) _fire();
  }

  void _fire() {
    if (Motion.reduced(context)) return;
    final c = context.prep;
    final colors = [c.accent, c.flame, c.xp, c.good, c.geo, c.pol];
    final rnd = math.Random();
    _pieces = List.generate(widget.pieces, (i) {
      final angle = -math.pi / 2 + (rnd.nextDouble() - 0.5) * math.pi * 1.1;
      return _Piece(
        dx: math.cos(angle) * (90 + rnd.nextDouble() * 110),
        dy: math.sin(angle) * (90 + rnd.nextDouble() * 110),
        spin: (rnd.nextDouble() - 0.5) * 8,
        color: colors[i % colors.length],
      );
    });
    _anim.forward(from: 0);
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _anim,
        builder: (context, _) => CustomPaint(
          painter: _ConfettiPainter(_pieces, _anim.value),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _Piece {
  final double dx, dy, spin;
  final Color color;
  const _Piece({required this.dx, required this.dy, required this.spin, required this.color});
}

class _ConfettiPainter extends CustomPainter {
  final List<_Piece> pieces;
  final double t;
  _ConfettiPainter(this.pieces, this.t);

  @override
  void paint(Canvas canvas, Size size) {
    if (t == 0 || t == 1) return;
    final origin = size.center(Offset.zero);
    final eased = Curves.easeOutCubic.transform(t);
    for (final p in pieces) {
      final pos = origin + Offset(p.dx * eased, p.dy * eased + 160 * t * t); // fling, then fall
      final paint = Paint()..color = p.color.withValues(alpha: (1 - t).clamp(0, 1));
      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(p.spin * t);
      canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(-4, -2.5, 8, 5), const Radius.circular(1.5)),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.t != t || old.pieces != pieces;
}
