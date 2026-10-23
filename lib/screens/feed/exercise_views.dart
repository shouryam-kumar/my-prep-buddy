import 'dart:math';

import 'package:flutter/material.dart';

import 'package:exam_prep_os/feed/card_content.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/learn/course_style.dart';
import 'package:exam_prep_os/screens/feed/feed_widgets.dart';
import 'package:exam_prep_os/screens/feed/living_diagrams.dart';
import 'package:exam_prep_os/services/feedback_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

// The exercise kinds (docs/m6-content-format.md, "order" and "locate"). Like
// fill-the-gap, they're marked on the device: a wrong tap shakes and nothing
// is recorded.

// ---------------------------------------------------------------- Order

/// "Put in order": tap the items in the right order to fill the numbered
/// slots; each placed item shows its note (a year, say).
class OrderView extends StatefulWidget {
  final CardPage page;
  final OrderData data;
  const OrderView({super.key, required this.page, required this.data});

  @override
  State<OrderView> createState() => _OrderViewState();
}

class _OrderViewState extends State<OrderView> with SingleTickerProviderStateMixin {
  /// Notes up to this long (years, "1,200 km") sit beside the label.
  static const _sideNote = 8;

  /// Indexes into the items, shuffled, never already in order.
  late final List<int> _chips = () {
    final n = widget.data.items.length;
    final order = List.generate(n, (i) => i)..shuffle(Random(widget.page.card.id.hashCode));
    final sorted = [for (var i = 0; i < n; i++) order[i] == i].every((x) => x);
    return sorted ? [...order.skip(1), order.first] : order;
  }();
  int _placed = 0;
  int? _wrong;
  late final AnimationController _shake = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  void _pick(int item) {
    if (_placed >= widget.data.items.length || item < _placed) return;
    if (item == _placed) {
      FeedbackService.instance.play(Cue.right);
      setState(() {
        _placed++;
        _wrong = null;
      });
    } else {
      FeedbackService.instance.play(Cue.wrong);
      setState(() => _wrong = item);
      _shake.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final card = widget.page.card;
    final items = widget.data.items;
    final done = _placed >= items.length;
    final accent = courseColor(c, widget.page.bundle.topic.subject);
    return FitPage(children: [
      FeedKicker(bundle: widget.page.bundle, index: widget.page.index),
      const SizedBox(height: 10),
      Text(card.hook, style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, height: 1.15, letterSpacing: -0.4, color: c.ink)),
      const SizedBox(height: 14),
      Text((widget.data.prompt.isEmpty ? 'Put these in order' : widget.data.prompt).toUpperCase(),
          style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 0.9, color: c.ink2)),
      const SizedBox(height: 8),
      for (var i = 0; i < items.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            // At least one line high; a long label wraps to a second line.
            constraints: const BoxConstraints(minHeight: 46),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: i < _placed ? c.surface : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: i < _placed ? c.line : (i == _placed ? c.ink : c.line), width: i == _placed ? 1.8 : 1.2),
            ),
            child: Row(children: [
              Container(
                width: 24,
                height: 24,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: i < _placed ? accent : c.surface2, shape: BoxShape.circle),
                child: Text('${i + 1}',
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: i < _placed ? c.on(accent) : c.ink2)),
              ),
              const SizedBox(width: 12),
              // A short note (a year) sits on the right; a longer one goes
              // under the label so neither gets cut off on a narrow phone.
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(i < _placed ? items[i].label : '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: c.ink)),
                  if (i < _placed && items[i].note.length > _sideNote)
                    Text(items[i].note,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: c.ink2)),
                ]),
              ),
              if (i < _placed && items[i].note.isNotEmpty && items[i].note.length <= _sideNote) ...[
                const SizedBox(width: 10),
                Text(items[i].note, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: c.ink2)),
              ],
            ]),
          ),
        ),
      const SizedBox(height: 12),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final item in _chips)
            if (item >= _placed)
              AnimatedBuilder(
                animation: _shake,
                builder: (context, child) => Transform.translate(
                  offset: Offset(_wrong == item ? sin(_shake.value * pi * 6) * 6 : 0, 0),
                  child: child,
                ),
                child: OutlinedButton(
                  onPressed: () => _pick(item),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 44),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    backgroundColor: c.surface,
                    side: BorderSide(color: _wrong == item ? c.bad : c.line, width: 1.5),
                    shape: const StadiumBorder(),
                    textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 15.5, fontWeight: FontWeight.w700),
                  ),
                  child: Text(items[item].label),
                ),
              ),
        ],
      ),
      const Spacer(),
      const SizedBox(height: 14),
      AnimatedOpacity(
        duration: const Duration(milliseconds: 300),
        opacity: done ? 1 : 0,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(card.answer, style: TextStyle(fontSize: 15.5, height: 1.4, color: c.ink)),
          const SizedBox(height: 10),
          RememberLine(card.remember),
        ]),
      ),
    ]);
  }
}

// ---------------------------------------------------------------- Locate

/// "Tap the map": unnamed dots on India; find each asked place in turn.
/// Found dots get their name; a wrong dot flashes.
class LocateView extends StatefulWidget {
  final CardPage page;
  final LocateData data;
  const LocateView({super.key, required this.page, required this.data});

  @override
  State<LocateView> createState() => _LocateViewState();
}

class _LocateViewState extends State<LocateView> with SingleTickerProviderStateMixin {
  int _found = 0;
  int? _wrong;
  late final AnimationController _flash = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));

  @override
  void dispose() {
    _flash.dispose();
    super.dispose();
  }

  void _tap(Offset at, Size size) {
    final pins = widget.data.pins;
    if (_found >= pins.length) return;
    // The nearest dot within a finger's reach.
    final india = IndiaFrame(size);
    int? hit;
    var best = 30.0;
    for (var i = 0; i < pins.length; i++) {
      final d = (india.at(pins[i].$3, pins[i].$2) - at).distance;
      if (d < best) {
        best = d;
        hit = i;
      }
    }
    if (hit == null || hit < _found) return;
    if (hit == _found) {
      FeedbackService.instance.play(Cue.right);
      setState(() {
        _found++;
        _wrong = null;
      });
    } else {
      FeedbackService.instance.play(Cue.wrong);
      setState(() => _wrong = hit);
      _flash.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final card = widget.page.card;
    final pins = widget.data.pins;
    final done = _found >= pins.length;
    final accent = courseColor(c, widget.page.bundle.topic.subject);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FeedKicker(bundle: widget.page.bundle, index: widget.page.index),
        const SizedBox(height: 10),
        Text(card.hook, style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, height: 1.15, letterSpacing: -0.4, color: c.ink)),
        const SizedBox(height: 12),
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(18)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Text(done ? 'ALL FOUND' : 'TAP THE MAP',
                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 0.9, color: c.ink2)),
                  const Spacer(),
                  Text('$_found of ${pins.length}', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: c.ink2)),
                ]),
                const SizedBox(height: 6),
                // Room for two lines, so a long name doesn't shrink the map
                // and move the dots between taps.
                SizedBox(
                  height: MediaQuery.textScalerOf(context).scale(19) * 1.3 * 2 + 2,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    layoutBuilder: (current, previous) =>
                        Stack(alignment: Alignment.topLeft, children: [...previous, ?current]),
                    child: Text(
                      done ? 'Well found.' : 'Where is ${pins[_found].$1}?',
                      key: ValueKey(_found),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 19, height: 1.3, fontWeight: FontWeight.w800, color: c.ink),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, box) => GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTapUp: (d) => _tap(d.localPosition, box.biggest),
                      child: CustomPaint(
                        size: box.biggest,
                        painter: _LocateMap(
                          pins: pins,
                          found: _found,
                          wrong: _wrong,
                          flash: _flash,
                          accent: accent,
                          land: c.surface2,
                          border: c.ink3,
                          ink: c.ink,
                          bad: c.bad,
                          labelBg: c.bg,
                          text: DefaultTextStyle.of(context).style,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        AnimatedOpacity(
          duration: const Duration(milliseconds: 300),
          opacity: done ? 1 : 0,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(card.answer, style: TextStyle(fontSize: 15.5, height: 1.4, color: c.ink)),
            const SizedBox(height: 10),
            RememberLine(card.remember),
          ]),
        ),
      ],
    );
  }
}

class _LocateMap extends CustomPainter {
  final List<(String, double, double)> pins;
  final int found;
  final int? wrong;
  final Animation<double> flash;
  final Color accent, land, border, ink, bad, labelBg;
  final TextStyle text;
  _LocateMap({
    required this.pins,
    required this.found,
    required this.wrong,
    required this.flash,
    required this.accent,
    required this.land,
    required this.border,
    required this.ink,
    required this.bad,
    required this.labelBg,
    required this.text,
  }) : super(repaint: flash);

  @override
  void paint(Canvas canvas, Size size) {
    final india = IndiaFrame(size)..paintLand(canvas, land: land, border: border);
    final spots = [for (final (_, lat, lon) in pins) india.at(lon, lat)];
    final taken = <Rect>[for (final p in spots) Rect.fromCircle(center: p, radius: 9)];
    for (var i = 0; i < pins.length; i++) {
      final p = spots[i];
      if (i < found) {
        canvas.drawCircle(p, 12, Paint()..color = accent.withValues(alpha: 0.25));
        canvas.drawCircle(p, 7, Paint()..color = accent);
        canvas.drawCircle(p, 7, Paint()
          ..color = labelBg
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2);
        final tp = TextPainter(
          text: TextSpan(text: pins[i].$1, style: text.copyWith(fontSize: 13.5, fontWeight: FontWeight.w800, color: ink)),
          textDirection: TextDirection.ltr,
          maxLines: 1,
          ellipsis: '…',
        )..layout(maxWidth: size.width * 0.5);
        final box = placeMapLabel(p, Size(tp.width + 10, tp.height + 6), size, taken);
        taken.add(box);
        if ((box.center.dy - p.dy).abs() > 4) {
          // Nudged off its dot: a thin leader line shows which dot it names.
          final end = Offset(box.center.dx < p.dx ? box.right : box.left, box.center.dy);
          canvas.drawLine(p, end, Paint()
            ..color = ink.withValues(alpha: 0.5)
            ..strokeWidth = 1.2);
        }
        canvas.drawRRect(RRect.fromRectAndRadius(box, const Radius.circular(6)), Paint()..color = labelBg.withValues(alpha: 0.85));
        tp.paint(canvas, box.topLeft + const Offset(5, 3));
      } else {
        // Unnamed dot; a wrong tap flashes it.
        final f = i == wrong ? sin(flash.value * pi) : 0.0;
        canvas.drawCircle(p, 9, Paint()..color = Color.lerp(labelBg, bad, f)!);
        canvas.drawCircle(p, 9, Paint()
          ..color = Color.lerp(ink, bad, f)!
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2);
      }
    }
  }

  @override
  bool shouldRepaint(_LocateMap old) => old.found != found || old.wrong != wrong || old.accent != accent || old.land != land;
}
