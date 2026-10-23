import 'dart:math';

import 'package:flutter/material.dart';

import 'package:exam_prep_os/feed/card_content.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/learn/course_style.dart';
import 'package:exam_prep_os/screens/feed/feed_widgets.dart';
import 'package:exam_prep_os/screens/feed/india_outline.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

// Living diagrams (M6.4a): small diagrams the app draws from a card's data,
// tall, with large labels, animated while on screen. Templates and limits
// are in docs/m6-content-format.md ("living"). A template the app doesn't
// know, or data that doesn't fit it, returns null and the card shows as
// basic.

/// The diagram for [data], or null when it can't be drawn.
Widget? livingDiagram(LivingData data, {required Color accent, required bool animate}) {
  String s(Object? v) => v is String ? v.trim() : '';
  List<Map<String, dynamic>> list(Object? v) =>
      [for (final x in (v as List?) ?? const []) if (x is Map) Map<String, dynamic>.from(x)];
  final d = data.data;
  switch (data.template) {
    case 'flow':
      final steps = [for (final m in list(d['steps'])) if (s(m['label']).isNotEmpty) (s(m['label']), s(m['note']))];
      if (steps.length < 2 || steps.length > 6) return null;
      return FlowDiagram(steps: steps, accent: accent, animate: animate);
    case 'versus':
      final left = s((d['left'] as Map?)?['label']);
      final right = s((d['right'] as Map?)?['label']);
      final rows = [for (final m in list(d['rows'])) (s(m['k']), s(m['left']), s(m['right']))];
      if (left.isEmpty || right.isEmpty || rows.isEmpty || rows.length > 5) return null;
      return VersusDiagram(left: left, right: right, rows: rows, accent: accent, animate: animate);
    case 'cycle':
      final steps = [for (final m in list(d['steps'])) if (s(m['label']).isNotEmpty) s(m['label'])];
      if (steps.length < 3 || steps.length > 5) return null;
      return CycleDiagram(steps: steps, center: s(d['center']), accent: accent, animate: animate);
    case 'map':
      double? n(Object? v) => v is num ? v.toDouble() : null;
      final pins = [
        for (final m in list(d['pins']))
          if (s(m['label']).isNotEmpty && n(m['lat']) != null && n(m['lon']) != null)
            (s(m['label']), n(m['lat'])!, n(m['lon'])!),
      ];
      // India's area only (the template draws India); anything else is bad data.
      final inIndia = pins.every((p) => p.$2 >= 6 && p.$2 <= 37.5 && p.$3 >= 68 && p.$3 <= 97.5);
      if (pins.isEmpty || pins.length > 6 || !inIndia) return null;
      return MapPinDiagram(pins: pins, accent: accent, animate: animate);
  }
  return null;
}

/// A card shown as a Living diagram: label, hook, the diagram, answer,
/// remember.
class LivingView extends StatelessWidget {
  final CardPage page;
  final Widget diagram;
  final String title;
  const LivingView({super.key, required this.page, required this.diagram, required this.title});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final card = page.card;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FeedKicker(bundle: page.bundle, index: page.index),
        const SizedBox(height: 10),
        Text(card.hook,
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, height: 1.15, letterSpacing: -0.4, color: c.ink)),
        const SizedBox(height: 12),
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(18)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title.isNotEmpty) ...[
                  Text(title.toUpperCase(),
                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 0.9, color: c.ink2)),
                  const SizedBox(height: 8),
                ],
                Expanded(child: diagram),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(card.answer, style: TextStyle(fontSize: 15.5, height: 1.4, color: c.ink)),
        const SizedBox(height: 10),
        RememberLine(card.remember),
      ],
    );
  }
}

/// Builds a Living diagram page for [page], or null to fall back to basic.
Widget? livingPage(BuildContext context, CardPage page, LivingData data, {required bool active}) {
  final animate = active && !MediaQuery.disableAnimationsOf(context);
  final diagram = livingDiagram(data, accent: courseColor(context.prep, page.bundle.topic.subject), animate: animate);
  if (diagram == null) return null;
  final title = data.data['title'] is String ? (data.data['title'] as String).trim() : '';
  return LivingView(page: page, diagram: diagram, title: title);
}

/// Runs a looping animation while [animate] is true; otherwise holds still.
mixin _Looping<T extends StatefulWidget> on State<T>, SingleTickerProviderStateMixin<T> {
  late final AnimationController loop = AnimationController(vsync: this, duration: loopDuration);
  Duration get loopDuration;
  bool get animate;

  void syncLoop() {
    if (animate && !loop.isAnimating) {
      loop.repeat();
    } else if (!animate && loop.isAnimating) {
      loop.stop();
    }
  }

  @override
  void dispose() {
    loop.dispose();
    super.dispose();
  }
}

// ---------------------------------------------------------------- Flow

/// 2–6 steps down the page, joined by a line with a dot moving along it.
class FlowDiagram extends StatefulWidget {
  final List<(String, String)> steps;
  final Color accent;
  final bool animate;
  const FlowDiagram({super.key, required this.steps, required this.accent, required this.animate});

  @override
  State<FlowDiagram> createState() => _FlowDiagramState();
}

class _FlowDiagramState extends State<FlowDiagram> with SingleTickerProviderStateMixin, _Looping {
  @override
  Duration get loopDuration => Duration(milliseconds: 900 * widget.steps.length);
  @override
  bool get animate => widget.animate;

  @override
  void initState() {
    super.initState();
    syncLoop();
  }

  @override
  void didUpdateWidget(FlowDiagram old) {
    super.didUpdateWidget(old);
    syncLoop();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    const badge = 34.0;
    return Stack(
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: _FlowLine(
              count: widget.steps.length,
              x: badge / 2,
              color: widget.accent,
              track: c.lineStrong,
              t: loop,
              moving: widget.animate,
            ),
          ),
        ),
        Column(
          children: [
            for (var i = 0; i < widget.steps.length; i++)
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: badge,
                      height: badge,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: widget.accent, shape: BoxShape.circle),
                      child: Text('${i + 1}',
                          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: c.on(widget.accent))),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.steps[i].$1,
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, height: 1.15, color: c.ink)),
                          if (widget.steps[i].$2.isNotEmpty)
                            Text(widget.steps[i].$2, style: TextStyle(fontSize: 13.5, height: 1.3, color: c.ink2)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _FlowLine extends CustomPainter {
  final int count;
  final double x;
  final Color color;
  final Color track;
  final Animation<double> t;
  final bool moving;
  _FlowLine({required this.count, required this.x, required this.color, required this.track, required this.t, required this.moving})
      : super(repaint: t);

  @override
  void paint(Canvas canvas, Size size) {
    final slot = size.height / count;
    final top = slot / 2, bottom = size.height - slot / 2;
    canvas.drawLine(Offset(x, top), Offset(x, bottom), Paint()
      ..color = track
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round);
    // Dashes flowing down, and a dot travelling the whole way.
    final dash = Paint()
      ..color = color
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    const on = 9.0, gap = 9.0;
    final shift = moving ? t.value * (on + gap) * 6 % (on + gap) : 0.0;
    for (var y = top - (on + gap) + shift; y < bottom; y += on + gap) {
      final a = max(y, top), b = min(y + on, bottom);
      if (b > a) canvas.drawLine(Offset(x, a), Offset(x, b), dash);
    }
    if (moving) {
      canvas.drawCircle(Offset(x, top + (bottom - top) * t.value), 7, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(_FlowLine old) => old.color != color || old.count != count || old.moving != moving;
}

// ---------------------------------------------------------------- Versus

/// Two things compared row by row; rows appear one after another.
class VersusDiagram extends StatefulWidget {
  final String left;
  final String right;
  final List<(String, String, String)> rows;
  final Color accent;
  final bool animate;
  const VersusDiagram({
    super.key,
    required this.left,
    required this.right,
    required this.rows,
    required this.accent,
    required this.animate,
  });

  @override
  State<VersusDiagram> createState() => _VersusDiagramState();
}

class _VersusDiagramState extends State<VersusDiagram> with SingleTickerProviderStateMixin {
  late final AnimationController _in =
      AnimationController(vsync: this, duration: Duration(milliseconds: 450 * (widget.rows.length + 1)));

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void didUpdateWidget(VersusDiagram old) {
    super.didUpdateWidget(old);
    if (widget.animate && !old.animate) _start();
  }

  void _start() {
    if (widget.animate) {
      _in.forward(from: 0);
    } else if (_in.value == 0) {
      _in.value = 1; // not animating (off screen or reduced motion): show it all
    }
  }

  @override
  void dispose() {
    _in.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    Widget head(String text, bool first) => Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: first ? widget.accent : Colors.transparent,
              border: Border.all(color: first ? widget.accent : c.ink, width: 2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(text,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800, color: first ? c.on(widget.accent) : c.ink)),
          ),
        );
    Widget cell(String text) => Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            alignment: Alignment.center,
            decoration: BoxDecoration(color: c.surface2, borderRadius: BorderRadius.circular(12)),
            child: Text(text,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, height: 1.2, color: c.ink)),
          ),
        );
    final n = widget.rows.length;
    return Column(
      children: [
        Row(children: [head(widget.left, true), const SizedBox(width: 10), head(widget.right, false)]),
        for (var i = 0; i < n; i++)
          Expanded(
            child: AnimatedBuilder(
              animation: _in,
              builder: (context, child) {
                final start = (i + 1) / (n + 1);
                final v = ((_in.value - start) * (n + 1)).clamp(0.0, 1.0);
                return Opacity(opacity: v, child: Transform.translate(offset: Offset(0, 10 * (1 - v)), child: child));
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.rows[i].$1.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(widget.rows[i].$1.toUpperCase(),
                          style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 0.9, color: c.ink2)),
                    ),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [cell(widget.rows[i].$2), const SizedBox(width: 10), cell(widget.rows[i].$3)],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------- Cycle

/// 3–5 steps round a ring (an upright oval, to use the tall card), with the
/// ring flowing from one step to the next.
class CycleDiagram extends StatefulWidget {
  final List<String> steps;
  final String center;
  final Color accent;
  final bool animate;
  const CycleDiagram({super.key, required this.steps, required this.center, required this.accent, required this.animate});

  @override
  State<CycleDiagram> createState() => _CycleDiagramState();
}

class _CycleDiagramState extends State<CycleDiagram> with SingleTickerProviderStateMixin, _Looping {
  @override
  Duration get loopDuration => const Duration(seconds: 6);
  @override
  bool get animate => widget.animate;

  @override
  void initState() {
    super.initState();
    syncLoop();
  }

  @override
  void didUpdateWidget(CycleDiagram old) {
    super.didUpdateWidget(old);
    syncLoop();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return LayoutBuilder(builder: (context, box) {
      final n = widget.steps.length;
      // Narrower boxes when there are more steps, so neighbours don't touch.
      // Never wider than half the card less a gap, so side-by-side boxes don't touch.
      final nodeW = min(n >= 5 ? 104.0 : 128.0, box.maxWidth / 2 - 12);
      const nodeH = 48.0;
      final center = Offset(box.maxWidth / 2, box.maxHeight / 2);
      // Widest |cos| among the steps decides how wide the oval can be so the
      // side boxes stay inside the card; the height is limited by the card.
      final widest = [for (var i = 0; i < n; i++) cos(-pi / 2 + 2 * pi * i / n).abs()].reduce(max);
      final ry = max(40.0, box.maxHeight / 2 - nodeH / 2 - 4);
      final rx = max(40.0, min(ry, (box.maxWidth / 2 - nodeW / 2) / max(widest, 0.01)));
      final radii = Offset(rx, ry);
      Offset at(int i) {
        final a = -pi / 2 + 2 * pi * i / n;
        return center + Offset(cos(a) * rx, sin(a) * ry);
      }

      return Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _Ring(center: center, radii: radii, count: n, color: widget.accent, t: loop, moving: widget.animate),
            ),
          ),
          if (widget.center.isNotEmpty)
            Positioned(
              left: center.dx - 70,
              top: center.dy - 30,
              width: 140,
              height: 60,
              child: Center(
                child: Text(widget.center,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, height: 1.2, color: c.ink2)),
              ),
            ),
          for (var i = 0; i < n; i++)
            Positioned(
              left: at(i).dx - nodeW / 2,
              top: at(i).dy - nodeH / 2,
              width: nodeW,
              height: nodeH,
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: c.surface2,
                  border: Border.all(color: widget.accent, width: 2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(widget.steps[i],
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800, height: 1.1, color: c.ink)),
              ),
            ),
        ],
      );
    });
  }
}

class _Ring extends CustomPainter {
  final Offset center;
  /// The oval's half-width and half-height.
  final Offset radii;
  final int count;
  final Color color;
  final Animation<double> t;
  final bool moving;
  _Ring({required this.center, required this.radii, required this.count, required this.color, required this.t, required this.moving})
      : super(repaint: t);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final rect = Rect.fromCenter(center: center, width: radii.dx * 2, height: radii.dy * 2);
    // Dashed ring turning clockwise.
    const dashes = 36;
    final spin = moving ? t.value * 2 * pi : 0.0;
    for (var k = 0; k < dashes; k++) {
      final a = -pi / 2 + spin + 2 * pi * k / dashes;
      canvas.drawArc(rect, a, pi / dashes, false, paint);
    }
    // An arrowhead just before each step, pointing on round the ring.
    final head = Paint()..color = color;
    for (var i = 0; i < count; i++) {
      final a = -pi / 2 + 2 * pi * (i + 0.5) / count;
      final p = center + Offset(cos(a) * radii.dx, sin(a) * radii.dy);
      // Along the oval (clockwise) and across it.
      final tangent = Offset(-sin(a) * radii.dx, cos(a) * radii.dy);
      final dir = tangent / tangent.distance;
      final side = Offset(-dir.dy, dir.dx);
      final path = Path()
        ..moveTo(p.dx + dir.dx * 9, p.dy + dir.dy * 9)
        ..lineTo(p.dx - dir.dx * 6 + side.dx * 7, p.dy - dir.dy * 6 + side.dy * 7)
        ..lineTo(p.dx - dir.dx * 6 - side.dx * 7, p.dy - dir.dy * 6 - side.dy * 7)
        ..close();
      canvas.drawPath(path, head);
    }
  }

  @override
  bool shouldRepaint(_Ring old) => old.radii != radii || old.center != center || old.color != color || old.moving != moving;
}

// ---------------------------------------------------------------- Map

/// India's outline with 1–6 labelled pins that drop in one after another.
class MapPinDiagram extends StatefulWidget {
  /// (label, latitude, longitude)
  final List<(String, double, double)> pins;
  final Color accent;
  final bool animate;
  const MapPinDiagram({super.key, required this.pins, required this.accent, required this.animate});

  @override
  State<MapPinDiagram> createState() => _MapPinDiagramState();
}

class _MapPinDiagramState extends State<MapPinDiagram> with SingleTickerProviderStateMixin {
  late final AnimationController _in =
      AnimationController(vsync: this, duration: Duration(milliseconds: 500 * (widget.pins.length + 1)));

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void didUpdateWidget(MapPinDiagram old) {
    super.didUpdateWidget(old);
    if (widget.animate && !old.animate) _start();
  }

  void _start() {
    if (widget.animate) {
      _in.forward(from: 0);
    } else if (_in.value == 0) {
      _in.value = 1;
    }
  }

  @override
  void dispose() {
    _in.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return CustomPaint(
      size: Size.infinite,
      painter: _IndiaMap(
        pins: widget.pins,
        accent: widget.accent,
        land: c.surface2,
        border: c.ink3,
        ink: c.ink,
        labelBg: c.bg,
        t: _in,
        text: DefaultTextStyle.of(context).style,
      ),
    );
  }
}

class _IndiaMap extends CustomPainter {
  final List<(String, double, double)> pins;
  final Color accent, land, border, ink, labelBg;
  final Animation<double> t;
  final TextStyle text;
  _IndiaMap({
    required this.pins,
    required this.accent,
    required this.land,
    required this.border,
    required this.ink,
    required this.labelBg,
    required this.t,
    required this.text,
  }) : super(repaint: t);

  @override
  void paint(Canvas canvas, Size size) {
    final india = IndiaFrame(size)..paintLand(canvas, land: land, border: border);
    final at = india.at;

    // Pins drop in one after another. Labels go right of the pin, else left,
    // nudged up or down until they don't cover an earlier label or pin.
    final n = pins.length;
    final taken = <Rect>[for (final (_, lat, lon) in pins) Rect.fromCircle(center: at(lon, lat), radius: 7)];
    for (var i = 0; i < n; i++) {
      final v = ((t.value - i / (n + 1)) * (n + 1)).clamp(0.0, 1.0);
      if (v == 0) continue;
      final (label, lat, lon) = pins[i];
      final p = at(lon, lat);
      final drop = Offset(p.dx, p.dy - 18 * (1 - Curves.easeOutBack.transform(v)));
      canvas.drawCircle(p, 12 * v, Paint()..color = accent.withValues(alpha: 0.25 * v));
      canvas.drawCircle(drop, 6.5, Paint()..color = accent);
      canvas.drawCircle(drop, 6.5, Paint()
        ..color = labelBg
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2);

      final tp = TextPainter(
        text: TextSpan(text: label, style: text.copyWith(fontSize: 13.5, fontWeight: FontWeight.w800, color: ink.withValues(alpha: v))),
        textDirection: TextDirection.ltr,
        maxLines: 1,
        ellipsis: '…',
      )..layout(maxWidth: size.width * 0.5);
      final box = placeMapLabel(p, Size(tp.width + 10, tp.height + 6), size, taken);
      taken.add(box);
      if ((box.center.dy - p.dy).abs() > 4) {
        // Nudged off its pin: a thin leader line shows which pin it names.
        final end = Offset(box.center.dx < p.dx ? box.right : box.left, box.center.dy);
        canvas.drawLine(p, end, Paint()
          ..color = ink.withValues(alpha: 0.5 * v)
          ..strokeWidth = 1.2);
      }
      final o = Paint()..color = labelBg.withValues(alpha: 0.85 * v);
      canvas.drawRRect(RRect.fromRectAndRadius(box, const Radius.circular(6)), o);
      canvas.save();
      canvas.translate(box.left + 5, box.top + 3);
      tp.paint(canvas, Offset.zero);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_IndiaMap old) => old.pins != pins || old.accent != accent || old.land != land;
}

/// Where a pin's label goes: right of the pin, else left, nudged up or down
/// until it doesn't cover [taken] (earlier labels and pins).
Rect placeMapLabel(Offset pin, Size label, Size area, List<Rect> taken) {
  Rect at(bool right, double dy) =>
      Rect.fromLTWH(right ? pin.dx + 11 : pin.dx - 11 - label.width, pin.dy - label.height / 2 + dy, label.width, label.height);
  bool fits(Rect r) =>
      r.left >= 0 && r.right <= area.width && r.top >= 0 && r.bottom <= area.height && !taken.any((t) => t.overlaps(r));
  for (final dy in [0.0, label.height + 2, -(label.height + 2), 2 * (label.height + 2), -2 * (label.height + 2)]) {
    for (final right in [true, false]) {
      final r = at(right, dy);
      if (fits(r)) return r;
    }
  }
  return at(pin.dx + 11 + label.width <= area.width, 0);
}

/// India's outline fitted and centred in a box, shared by the map diagram
/// and the "Tap the map" exercise.
class IndiaFrame {
  // Equirectangular, with longitude shrunk by cos(22°) like the card diagrams.
  static final double _k = cos(22 * pi / 180);
  static const double _west = 67.8, _east = 97.8, _south = 6.3, _north = 37.4;

  late final double _scale, _dx, _dy;

  IndiaFrame(Size size) {
    final w = (_east - _west) * _k, h = _north - _south;
    _scale = min(size.width / w, size.height / h);
    _dx = (size.width - w * _scale) / 2;
    _dy = (size.height - h * _scale) / 2;
  }

  Offset at(double lon, double lat) => Offset(_dx + (lon - _west) * _k * _scale, _dy + (_north - lat) * _scale);

  void paintLand(Canvas canvas, {required Color land, required Color border}) {
    final outline = Path()..addPolygon([for (final p in kIndiaOutline) at(p.dx, p.dy)], true);
    canvas.drawPath(outline, Paint()..color = land);
    canvas.drawPath(outline, Paint()
      ..color = border
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeJoin = StrokeJoin.round);
    final isle = Paint()..color = border;
    for (final (lon, lat, rx, ry, rot) in kAndamanNicobar) {
      canvas.save();
      canvas.translate(at(lon, lat).dx, at(lon, lat).dy);
      canvas.rotate(rot * pi / 180);
      canvas.drawOval(
          Rect.fromCenter(center: Offset.zero, width: max(3, 2 * rx * _k * _scale), height: max(3, 2 * ry * _scale)), isle);
      canvas.restore();
    }
    for (final p in kLakshadweep) {
      canvas.drawCircle(at(p.dx, p.dy), 1.6, isle);
    }
  }
}
