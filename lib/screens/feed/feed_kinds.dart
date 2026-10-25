import 'dart:async';
import 'dart:math';
import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:exam_prep_os/feed/card_content.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/learn/course_style.dart';
import 'package:exam_prep_os/learn/learn_repository.dart';
import 'package:exam_prep_os/screens/feed/feed_widgets.dart';
import 'package:exam_prep_os/services/feedback_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

// The card kinds (docs/m6-content-format.md, design/feed_mockups/
// cards_Designs.html). Each takes the page and whether it is the page on
// screen ([active]), so timed kinds (chat, story) only play when seen.

Color _subjectColor(BuildContext context, Bundle b) => courseColor(context.prep, b.topic.subject);

// ---------------------------------------------------------------- Poster

/// One fact set huge: a number, a date, a word, or a myth struck out.
class PosterView extends StatelessWidget {
  final CardPage page;
  final PosterData data;
  const PosterView({super.key, required this.page, required this.data});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final card = page.card;
    final accent = _subjectColor(context, page.bundle);
    final line = data.line.isNotEmpty ? data.line : card.answer;
    return FitPage(children: [
      FeedKicker(bundle: page.bundle, index: page.index),
      const Spacer(),
      if (data.isMyth) ...[
        Text('MYTH', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, letterSpacing: 1.2, color: c.bad)),
        const SizedBox(height: 6),
        Text(
          data.claim,
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            height: 1.15,
            color: c.ink3,
            decoration: TextDecoration.lineThrough,
            decorationColor: c.bad,
            decorationThickness: 3,
          ),
        ),
        const SizedBox(height: 14),
        Text(card.answer, style: TextStyle(fontSize: 21, fontWeight: FontWeight.w600, height: 1.3, color: c.ink)),
      ] else ...[
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            data.hero,
            style: TextStyle(fontSize: 96, fontWeight: FontWeight.w900, height: 0.95, letterSpacing: -3, color: accent),
          ),
        ),
        const SizedBox(height: 14),
        Text(line, style: TextStyle(fontSize: 21, fontWeight: FontWeight.w600, height: 1.3, color: c.ink)),
      ],
      const Spacer(),
      const SizedBox(height: 16),
      RememberLine(card.remember),
    ]);
  }
}

// ---------------------------------------------------------------- Reveal

/// A question, then layers that unblur one tap at a time.
class RevealView extends StatefulWidget {
  final CardPage page;
  final RevealData data;
  const RevealView({super.key, required this.page, required this.data});

  @override
  State<RevealView> createState() => _RevealViewState();
}

class _RevealViewState extends State<RevealView> {
  int _shown = 0;

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final card = widget.page.card;
    final layers = widget.data.layers;
    final accent = _subjectColor(context, widget.page.bundle);
    final done = _shown >= layers.length;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: done ? null : () => setState(() => _shown++),
      child: FitPage(children: [
        FeedKicker(bundle: widget.page.bundle, index: widget.page.index),
        const SizedBox(height: 12),
        Text(card.hook,
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, height: 1.15, letterSpacing: -0.4, color: c.ink)),
        const SizedBox(height: 16),
        for (var i = 0; i < layers.length; i++) ...[
          _layer(context, layers[i], i < _shown, accent),
          const SizedBox(height: 10),
        ],
        const Spacer(),
        if (done)
          RememberLine(card.remember)
        else
          Row(children: [
            for (var i = 0; i < layers.length; i++)
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(right: 6),
                decoration: BoxDecoration(color: i < _shown ? c.ink : c.lineStrong, shape: BoxShape.circle),
              ),
            const SizedBox(width: 6),
            Text('Tap to reveal', style: TextStyle(fontSize: 13, color: c.ink2)),
          ]),
      ]),
    );
  }

  Widget _layer(BuildContext context, RevealLayer l, bool open, Color accent) {
    final c = context.prep;
    final card = widget.page.card;
    final Widget body = l.type == 'image'
        ? ((card.imageUrl ?? '').isEmpty ? const SizedBox.shrink() : DiagramFrame(card.imageUrl!))
        : Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 13),
            decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(16)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.type == 'but' ? 'BUT' : 'ANSWER',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.9, color: accent)),
              const SizedBox(height: 3),
              Text(l.text, style: TextStyle(fontSize: 15.5, height: 1.42, color: c.ink)),
            ]),
          );
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: open ? 1 : 0.5,
      child: ImageFiltered(
        enabled: !open,
        imageFilter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
        child: IgnorePointer(ignoring: !open, child: body),
      ),
    );
  }
}

// ---------------------------------------------------------------- Chat

/// The idea as a short conversation with Medha; messages arrive one by one
/// once the card is on screen.
class ChatView extends StatefulWidget {
  final CardPage page;
  final ChatData data;
  final bool active;
  const ChatView({super.key, required this.page, required this.data, required this.active});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  int _shown = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.active) _play();
  }

  @override
  void didUpdateWidget(ChatView old) {
    super.didUpdateWidget(old);
    if (widget.active && !old.active && _shown == 0) _play();
  }

  void _play() {
    _timer?.cancel();
    setState(() => _shown = 0);
    _timer = Timer.periodic(const Duration(milliseconds: 900), (t) {
      if (!mounted) return t.cancel();
      setState(() => _shown++);
      if (_shown >= widget.data.messages.length) t.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final b = widget.page.bundle;
    final card = widget.page.card;
    final msgs = widget.data.messages.take(_shown).toList();
    final n = b.cards.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: c.surface2,
            child: Text('M', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Medha', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14.5, color: c.ink)),
              Text(
                '${b.topic.subject} · ${b.topic.name}${n > 1 ? ' · ${widget.page.index + 1} of $n' : ''}',
                style: TextStyle(fontSize: 12, color: c.ink2),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ]),
          ),
        ]),
        Divider(color: c.line, height: 20),
        // Newest messages at the bottom; older ones slide off the top, as in
        // a messaging app. No scrolling inside, so swipes always reach the feed.
        Expanded(
          child: ClipRect(
            child: OverflowBox(
              alignment: Alignment.bottomCenter,
              maxHeight: double.infinity,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final m in msgs) _bubble(context, m, card),
                ],
              ),
            ),
          ),
        ),
        SizedBox(
          height: 44,
          child: _shown >= widget.data.messages.length
              ? Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: _play,
                    icon: Icon(Icons.replay_rounded, size: 18, color: c.ink2),
                    label: Text('Replay', style: TextStyle(color: c.ink2)),
                  ),
                )
              : null,
        ),
      ],
    );
  }

  Widget _bubble(BuildContext context, ChatMessage m, BundleCard card) {
    final c = context.prep;
    final mine = m.fromUser;
    final bg = mine ? c.accent : c.surface;
    final fg = mine ? c.onAccent : c.ink;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        constraints: const BoxConstraints(maxWidth: 260),
        padding: m.image ? const EdgeInsets.all(4) : const EdgeInsets.fromLTRB(13, 9, 13, 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(mine ? 18 : 5),
            bottomRight: Radius.circular(mine ? 5 : 18),
          ),
        ),
        child: m.image && (card.imageUrl ?? '').isNotEmpty
            ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                ClipRRect(borderRadius: BorderRadius.circular(14), child: DiagramFrame(card.imageUrl!)),
                if (m.text.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(9, 6, 9, 5),
                    child: Text(m.text, style: TextStyle(fontSize: 15, color: fg)),
                  ),
              ])
            : Text(m.text, style: TextStyle(fontSize: 15, height: 1.35, color: fg)),
      ),
    );
  }
}

// ---------------------------------------------------------------- Cloze

/// The fact with key words missing; tap the right chips to fill the gaps.
class ClozeView extends StatefulWidget {
  final CardPage page;
  final ClozeData data;
  const ClozeView({super.key, required this.page, required this.data});

  @override
  State<ClozeView> createState() => _ClozeViewState();
}

class _ClozeViewState extends State<ClozeView> with SingleTickerProviderStateMixin {
  late final List<String> _chips =
      ([...widget.data.answers, ...widget.data.decoys]..shuffle(Random(widget.page.card.id.hashCode)));
  /// Gaps filled so far: in order, or, for a list-like cloze
  /// ([ClozeData.anyOrder]), the first open gap the word belongs in.
  final Set<int> _filled = {};
  final Set<int> _used = {};
  int? _wrong;
  late final AnimationController _shake = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  void _pick(int i) {
    final answers = widget.data.answers;
    if (_filled.length >= answers.length || _used.contains(i)) return;
    final open = [for (var k = 0; k < answers.length; k++) if (!_filled.contains(k)) k];
    final gap = (widget.data.anyOrder ? open : open.take(1)).where((k) => answers[k] == _chips[i]).firstOrNull;
    if (gap != null) {
      FeedbackService.instance.play(Cue.right);
      setState(() {
        _used.add(i);
        _filled.add(gap);
        _wrong = null;
      });
    } else {
      FeedbackService.instance.play(Cue.wrong);
      setState(() => _wrong = i);
      _shake.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final card = widget.page.card;
    final answers = widget.data.answers;
    final done = _filled.length >= answers.length;
    final next = [for (var k = 0; k < answers.length; k++) if (!_filled.contains(k)) k].firstOrNull;
    var gap = 0;
    final spans = <InlineSpan>[
      for (final p in widget.data.parts)
        if (!p.isGap)
          TextSpan(text: p.text)
        else
          () {
            final k = gap++;
            final filled = _filled.contains(k);
            return WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                constraints: const BoxConstraints(minWidth: 70),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: filled ? c.good : (k == next ? c.ink : c.lineStrong), width: 3)),
                ),
                child: Text(filled ? p.text : ' ', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: c.good)),
              ),
            );
          }(),
    ];
    return FitPage(children: [
      FeedKicker(bundle: widget.page.bundle, index: widget.page.index),
      const Spacer(),
      Text.rich(
        TextSpan(children: spans),
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, height: 1.45, letterSpacing: -0.2, color: c.ink),
      ),
      const SizedBox(height: 20),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (var i = 0; i < _chips.length; i++)
            AnimatedBuilder(
              animation: _shake,
              builder: (context, child) => Transform.translate(
                offset: Offset(_wrong == i ? sin(_shake.value * pi * 6) * 6 : 0, 0),
                child: child,
              ),
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: _used.contains(i) ? 0.25 : 1,
                child: OutlinedButton(
                  onPressed: done || _used.contains(i) ? null : () => _pick(i),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 44),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    backgroundColor: c.surface,
                    side: BorderSide(color: _wrong == i ? c.bad : c.line, width: 1.5),
                    shape: const StadiumBorder(),
                    textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 15.5, fontWeight: FontWeight.w700),
                  ),
                  child: Text(_chips[i]),
                ),
              ),
            ),
        ],
      ),
      const Spacer(),
      const SizedBox(height: 16),
      AnimatedOpacity(
        duration: const Duration(milliseconds: 300),
        opacity: done ? 1 : 0,
        child: RememberLine(card.remember),
      ),
    ]);
  }
}

// ---------------------------------------------------------------- Deck

/// A whole bundle as a stack of index cards: tap to flip, "Next card" puts
/// the top card away.
class DeckView extends StatefulWidget {
  final Bundle bundle;
  const DeckView({super.key, required this.bundle});

  @override
  State<DeckView> createState() => _DeckViewState();
}

class _DeckViewState extends State<DeckView> {
  int _top = 0;
  bool _flipped = false;

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final cards = widget.bundle.cards;
    final accent = _subjectColor(context, widget.bundle);
    final last = _top >= cards.length - 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Expanded(child: FeedKicker(bundle: widget.bundle)),
          Text('${_top + 1} OF ${cards.length}',
              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, letterSpacing: 1, color: c.ink)),
        ]),
        const SizedBox(height: 16),
        Expanded(
          child: LayoutBuilder(
            builder: (context, box) => Stack(
              clipBehavior: Clip.none,
              children: [
                for (var k = min(cards.length - 1, _top + 2); k >= _top; k--)
                  Positioned(
                    left: 0,
                    right: 0,
                    top: (k - _top) * 12.0,
                    height: box.maxHeight - 40,
                    child: Transform.scale(
                      scale: 1 - (k - _top) * 0.04,
                      alignment: Alignment.topCenter,
                      child: _indexCard(context, cards[k], k == _top, accent),
                    ),
                  ),
              ],
            ),
          ),
        ),
        Row(children: [
          Text(_flipped ? 'Tap to flip back' : 'Tap to flip', style: TextStyle(fontSize: 13, color: c.ink2)),
          const Spacer(),
          FilledButton(
            onPressed: last
                ? null
                : () => setState(() {
                      _top++;
                      _flipped = false;
                    }),
            style: FilledButton.styleFrom(minimumSize: const Size(0, 40), shape: const StadiumBorder()),
            child: Text(last ? 'Last card' : 'Next card'),
          ),
        ]),
      ],
    );
  }

  Widget _indexCard(BuildContext context, BundleCard card, bool top, Color accent) {
    final c = context.prep;
    final data = card.content!.data as DeckData;
    final back = top && _flipped;
    return GestureDetector(
      onTap: top ? () => setState(() => _flipped = !_flipped) : null,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: Container(
          key: ValueKey('${card.id}-$back'),
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: back ? c.surface2 : c.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: c.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(height: 4, width: 44, decoration: BoxDecoration(color: accent, borderRadius: BorderRadius.circular(2))),
              const Spacer(),
              Text(
                back ? data.back : data.front,
                style: back
                    ? TextStyle(fontSize: 19, height: 1.45, color: c.ink)
                    : TextStyle(fontSize: 30, fontWeight: FontWeight.w800, height: 1.12, letterSpacing: -0.5, color: c.ink),
              ),
              const Spacer(),
              if (back) RememberLine(card.remember),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- Story

/// A whole bundle as auto-playing frames: tap right/left to skip, hold to
/// pause.
class StoryView extends StatefulWidget {
  final Bundle bundle;
  final bool active;
  const StoryView({super.key, required this.bundle, required this.active});

  @override
  State<StoryView> createState() => _StoryViewState();
}

class _StoryViewState extends State<StoryView> with SingleTickerProviderStateMixin {
  late final List<(StoryFrame, BundleCard)> _frames = [
    for (final card in widget.bundle.cards)
      for (final f in (card.content!.data as StoryData).frames) (f, card),
  ];
  late final AnimationController _clock = AnimationController(vsync: this, duration: const Duration(seconds: 5))
    ..addStatusListener((s) {
      if (s == AnimationStatus.completed) _go(1);
    });
  int _i = 0;

  @override
  void initState() {
    super.initState();
    if (widget.active) _clock.forward();
  }

  @override
  void didUpdateWidget(StoryView old) {
    super.didUpdateWidget(old);
    if (widget.active && !old.active) _clock.forward();
    if (!widget.active && old.active) _clock.stop();
  }

  void _go(int dir) {
    final next = _i + dir;
    if (next < 0 || next >= _frames.length) {
      _clock.stop();
      if (next >= _frames.length) _clock.value = 1;
      return;
    }
    setState(() => _i = next);
    _clock.forward(from: 0);
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final (frame, card) = _frames[_i];
    final lastFrame = _i == _frames.length - 1;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapUp: (d) => _go(d.localPosition.dx < context.size!.width / 3 ? -1 : 1),
      onLongPressStart: (_) => _clock.stop(),
      onLongPressEnd: (_) => _clock.forward(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedBuilder(
            animation: _clock,
            builder: (context, _) => Row(children: [
              for (var k = 0; k < _frames.length; k++)
                Expanded(
                  child: Container(
                    height: 3,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(color: c.lineStrong, borderRadius: BorderRadius.circular(2)),
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: k < _i ? 1 : (k > _i ? 0 : _clock.value),
                      child: Container(decoration: BoxDecoration(color: c.ink, borderRadius: BorderRadius.circular(2))),
                    ),
                  ),
                ),
            ]),
          ),
          const SizedBox(height: 14),
          FeedKicker(bundle: widget.bundle),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Column(
                key: ValueKey(_i),
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (frame.image && (card.imageUrl ?? '').isNotEmpty) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: AspectRatio(
                        aspectRatio: 16 / 10,
                        child: Container(
                          color: const Color(0xFF1D1B19),
                          child: CachedNetworkImage(imageUrl: capsuleImageUrl(card.imageUrl!), fit: BoxFit.contain),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],
                  Text(
                    frame.text,
                    style: TextStyle(
                      fontSize: frame.image ? 21 : 28,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                      letterSpacing: -0.4,
                      color: c.ink,
                    ),
                  ),
                  if (lastFrame) ...[
                    const SizedBox(height: 22),
                    RememberLine(card.remember),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
