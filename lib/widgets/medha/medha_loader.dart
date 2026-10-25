import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import 'package:exam_prep_os/widgets/medha/kolam_mark.dart';
import 'package:exam_prep_os/widgets/medha/motion.dart';

/// The app's one loader: the kolam with a bright stretch running round its
/// line (no tile). Use it wherever a spinner would go: 56 for a page, 28 in a
/// button, smaller only beside a line of text.
///
/// It waits [delay] before it appears, so a quick load never flashes it. Put
/// it in a [MedhaBusy] so that once it appears it always goes round at least
/// once.
class MedhaLoader extends StatefulWidget {
  final double size;

  /// Line colour; the accent (ink) by default. Use onAccent on a filled button.
  final Color? color;

  final Duration delay;

  const MedhaLoader({super.key, this.size = 56, this.color, this.delay = MedhaLoader.pageDelay});

  /// Inline (button) loaders: no wait, since a tap should answer at once.
  const MedhaLoader.inline({super.key, this.size = 28, this.color}) : delay = Duration.zero;

  static const pageDelay = Duration(milliseconds: 200);

  @override
  State<MedhaLoader> createState() => _MedhaLoaderState();
}

class _MedhaLoaderState extends State<MedhaLoader> {
  Timer? _wait;
  late bool _shown = widget.delay == Duration.zero;

  @override
  void initState() {
    super.initState();
    if (!_shown) _wait = Timer(widget.delay, () => setState(() => _shown = true));
  }

  @override
  void dispose() {
    _wait?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Center(
        child: _shown
            ? KolamMark(size: widget.size, motion: KolamMotion.loading, tile: false, lineColor: widget.color)
            : SizedBox.square(dimension: widget.size),
      );
}

/// Shows [loader] while [busy], then what [builder] makes. Once the loader
/// has appeared it stays until it has gone round at least once, and it always
/// stops at the end of a lap, never mid-turn. A load quicker than the
/// loader's delay shows no loader at all.
class MedhaBusy extends StatefulWidget {
  final bool busy;
  final Widget loader;
  final WidgetBuilder builder;

  /// The loader's own delay before it appears.
  final Duration delay;

  const MedhaBusy({
    super.key,
    required this.busy,
    required this.builder,
    this.loader = const MedhaLoader(),
    this.delay = MedhaLoader.pageDelay,
  });

  @override
  State<MedhaBusy> createState() => _MedhaBusyState();
}

class _MedhaBusyState extends State<MedhaBusy> with SingleTickerProviderStateMixin {
  late bool _showing = widget.busy;
  // Time since the loader went up (frame time, so tests can step it).
  late final Ticker _ticker = createTicker(_tick);
  Duration _elapsed = Duration.zero;
  Duration? _until;

  @override
  void initState() {
    super.initState();
    if (_showing) _ticker.start();
  }

  @override
  void didUpdateWidget(MedhaBusy old) {
    super.didUpdateWidget(old);
    if (widget.busy && !old.busy) {
      _until = null;
      if (!_showing) {
        _showing = true;
        _elapsed = Duration.zero;
        _ticker.start();
      }
    } else if (!widget.busy && old.busy) {
      _finish();
    }
  }

  void _finish() {
    final shown = _elapsed - widget.delay;
    if (shown <= Duration.zero || Motion.reduced(context)) return _stop();
    // Round up to whole laps, at least one, counted from when it appeared.
    const lap = KolamMark.loadingLap;
    final laps = math.max(1, (shown.inMicroseconds / lap.inMicroseconds).ceil());
    _until = widget.delay + lap * laps;
  }

  void _tick(Duration elapsed) {
    _elapsed = elapsed;
    final until = _until;
    if (until != null && elapsed >= until) setState(_stop);
  }

  void _stop() {
    _ticker.stop();
    _showing = false;
    _until = null;
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _showing ? widget.loader : widget.builder(context);
}
