import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/motion.dart';

/// How a [KolamMark] moves.
enum KolamMotion {
  /// Drawn as it is in the app icon.
  still,

  /// The line traces itself in one stroke, then the dots pop in (intro).
  drawOn,

  /// A bright stretch of line keeps travelling round the kolam (loading).
  loading,
}

/// The Medha mark: a five-loop sikku kolam, one unbroken line woven around
/// five gold dots, with the flame dot at the centre. Matches the app icon
/// drawn by design/icons/make_icons.py.
class KolamMark extends StatefulWidget {
  final double size;
  final KolamMotion motion;

  /// Draws the indigo rounded tile behind the mark, as in the app icon.
  final bool tile;

  /// Line colour; defaults to white on a tile and the accent colour without.
  final Color? lineColor;

  /// Writes "medha." under the mark. With [KolamMotion.drawOn] the name
  /// rises in once the kolam is complete.
  final bool showName;

  /// After [KolamMotion.drawOn], a gold light runs once round the line every
  /// few seconds (welcome screen).
  final bool glint;

  const KolamMark({
    super.key,
    this.size = 48,
    this.motion = KolamMotion.still,
    this.tile = true,
    this.lineColor,
    this.showName = false,
    this.glint = false,
  });

  /// One lap of [KolamMotion.loading].
  static const loadingLap = Duration(milliseconds: 1100);

  @override
  State<KolamMark> createState() => _KolamMarkState();
}

class _KolamMarkState extends State<KolamMark> with TickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this);
  // One glint cycle: the light runs round in the first part, then a pause.
  late final AnimationController _g = AnimationController(vsync: this, duration: _glintEvery);
  bool _started = false;

  static const _drawOn = Duration(milliseconds: 1700);
  static const _name = Duration(milliseconds: 600);
  static const _glintEvery = Duration(milliseconds: 4000);
  static const _glintRun = 0.35;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Theme changes also land here; only the first call starts the motion.
    if (!_started) _start();
    _started = true;
  }

  @override
  void didUpdateWidget(KolamMark old) {
    super.didUpdateWidget(old);
    if (old.motion != widget.motion || old.showName != widget.showName || old.glint != widget.glint) _start();
  }

  void _start() {
    _c.stop();
    _g.reset();
    if (Motion.reduced(context) || widget.motion == KolamMotion.still) {
      _c.value = 1;
    } else if (widget.motion == KolamMotion.drawOn) {
      _c.duration = widget.showName ? _drawOn + _name : _drawOn;
      _c.forward(from: 0).whenCompleteOrCancel(() {
        if (mounted && widget.glint && _c.isCompleted) _g.repeat();
      });
    } else {
      _c.duration = KolamMark.loadingLap;
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    _g.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final line = widget.lineColor ?? (widget.tile ? Colors.white : c.accent);
    final mark = RepaintBoundary(
      child: AnimatedBuilder(
        animation: Listenable.merge([_c, _g]),
        builder: (context, _) => CustomPaint(
          size: Size.square(widget.size),
          painter: _KolamPainter(
            t: _markT,
            motion: Motion.reduced(context) ? KolamMotion.still : widget.motion,
            line: line,
            dots: c.xp,
            centre: c.flame,
            glint: _g.isAnimating ? _g.value / _glintRun : null,
            // In the icon the kolam's radius is 320/1024 of the tile.
            radius: widget.tile ? widget.size * 0.3125 : widget.size / 2 / (1 + _lineW / 2),
          ),
        ),
      ),
    );
    final framed = widget.tile ? _tile(mark) : mark;
    if (!widget.showName) return framed;
    return Column(mainAxisSize: MainAxisSize.min, children: [
      framed,
      SizedBox(height: widget.size * 0.14),
      AnimatedBuilder(
        animation: _c,
        builder: (context, child) {
          final t = Curves.easeOutCubic.transform(_nameT);
          return Opacity(
            opacity: t,
            child: Transform.translate(offset: Offset(0, (1 - t) * widget.size * 0.15), child: child),
          );
        },
        child: Text.rich(
          TextSpan(text: 'medha', children: [TextSpan(text: '.', style: TextStyle(color: c.flame))]),
          style: TextStyle(
            color: c.ink,
            fontSize: widget.size * 0.4,
            fontWeight: FontWeight.w800,
            letterSpacing: -widget.size * 0.01,
            height: 1,
          ),
        ),
      ),
    ]);
  }

  /// Progress of the kolam (0..1) and of the name rising in after it.
  double get _markT => widget.motion == KolamMotion.drawOn && widget.showName
      ? (_c.value * (_drawOn + _name).inMilliseconds / _drawOn.inMilliseconds).clamp(0.0, 1.0)
      : _c.value;

  double get _nameT {
    if (widget.motion != KolamMotion.drawOn || Motion.reduced(context)) return 1;
    final ms = _c.value * (_drawOn + _name).inMilliseconds;
    return ((ms - _drawOn.inMilliseconds) / _name.inMilliseconds).clamp(0.0, 1.0);
  }

  Widget _tile(Widget mark) {
    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.size * 0.23),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [kAccent, Color(0xFF3429A0)],
        ),
      ),
      child: mark,
    );
  }
}

// Proportions, as fractions of the kolam's outer radius (same as the icon).
const _loops = 5;
const _lineW = 44 / 320;
const _dotR = 28 / 320;
const _centreR = 40 / 320;
const _dotAt = 0.5;
const _rot = -math.pi / 2;

/// The kolam line in unit coordinates (outer radius 1), built once.
final Path _unitPath = () {
  const k = _loops + 1;
  const n = 720;
  final raw = <Offset>[
    for (var i = 0; i <= n; i++)
      () {
        final t = 2 * math.pi * i / n;
        return Offset(math.cos(t) - 0.6 * math.cos(k * t), math.sin(t) - 0.6 * math.sin(k * t));
      }(),
  ];
  final m = raw.map((p) => p.distance).reduce(math.max);
  final cr = math.cos(_rot), sr = math.sin(_rot);
  final path = Path();
  for (var i = 0; i < raw.length; i++) {
    final p = raw[i];
    final q = Offset((p.dx * cr - p.dy * sr) / m, (p.dx * sr + p.dy * cr) / m);
    i == 0 ? path.moveTo(q.dx, q.dy) : path.lineTo(q.dx, q.dy);
  }
  return path..close();
}();

class _KolamPainter extends CustomPainter {
  final double t;
  final KolamMotion motion;
  final Color line, dots, centre;
  final double radius;

  /// Where the gold light is on its run (0..1), if it is running.
  final double? glint;

  _KolamPainter({
    required this.t,
    required this.motion,
    required this.line,
    required this.dots,
    required this.centre,
    required this.radius,
    this.glint,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final mid = size.center(Offset.zero);
    final path = _unitPath.transform(Float64List.fromList(
        [radius, 0, 0, 0, 0, radius, 0, 0, 0, 0, 1, 0, mid.dx, mid.dy, 0, 1]));
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * _lineW
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = line;
    final metric = path.computeMetrics().first;

    // Line and dot timings (0..1) for each kind of motion.
    double traced = 1, pop = 1;
    switch (motion) {
      case KolamMotion.still:
        canvas.drawPath(path, stroke);
      case KolamMotion.drawOn:
        traced = Curves.easeInOutCubic.transform((t / 0.6).clamp(0.0, 1.0));
        pop = ((t - 0.55) / 0.45).clamp(0.0, 1.0);
        if (traced > 0) canvas.drawPath(metric.extractPath(0, metric.length * traced), stroke);
      case KolamMotion.loading:
        canvas.drawPath(path, Paint.from(stroke)..color = line.withValues(alpha: 0.4));
        // A lit stretch a third of the line long, wrapping round the closed path.
        final len = metric.length, head = len * t, tail = head - len / 3;
        canvas.drawPath(metric.extractPath(math.max(0, tail), head), stroke);
        if (tail < 0) canvas.drawPath(metric.extractPath(len + tail, len), stroke);
    }

    // The gold light: a stretch a third of the line long, fading in and out.
    final g = glint;
    if (g != null && g < 1) {
      final len = metric.length, head = len * (g * 4 / 3), tail = head - len / 3;
      final fade = math.min(1.0, math.min(g, 1 - g) * 8);
      final gold = Paint.from(stroke)
        ..strokeWidth = stroke.strokeWidth * 1.15
        ..color = const Color(0xFFFFD27A).withValues(alpha: 0.95 * fade);
      canvas.drawPath(metric.extractPath(math.max(0, tail), math.min(len, head)), gold);
    }

    // Dots pop in one after another, the centre one last.
    double grow(int i) {
      final local = (pop * (_loops + 1) - i).clamp(0.0, 1.0);
      return motion == KolamMotion.drawOn ? Motion.pop.transform(local) : local;
    }

    for (var j = 0; j < _loops; j++) {
      final g = grow(j);
      if (g <= 0) continue;
      final a = _rot + 2 * math.pi * j / _loops;
      canvas.drawCircle(mid + Offset(math.cos(a), math.sin(a)) * (_dotAt * radius),
          radius * _dotR * g, Paint()..color = dots);
    }
    var cg = grow(_loops);
    if (motion == KolamMotion.loading) cg = 0.85 + 0.15 * math.sin(2 * math.pi * t).abs();
    if (cg > 0) canvas.drawCircle(mid, radius * _centreR * cg, Paint()..color = centre);
  }

  @override
  bool shouldRepaint(_KolamPainter old) =>
      old.t != t || old.motion != motion || old.line != line ||
      old.dots != dots || old.centre != centre || old.radius != radius || old.glint != glint;
}
