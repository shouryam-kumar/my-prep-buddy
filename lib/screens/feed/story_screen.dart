import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/learn/feed_builder.dart';
import 'package:exam_prep_os/learn/learn_repository.dart';
import 'package:exam_prep_os/learn/revision_store.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

class StoryArgs {
  final String title;
  final List<FeedCard> cards;
  const StoryArgs({required this.title, required this.cards});
}

/// Revision story (E5): one card at a time. Drag right if you knew it, left
/// to see it again (a stamp shows which), or use the buttons. Each choice
/// reschedules the card in the RevisionStore.
class StoryScreen extends StatefulWidget {
  final StoryArgs args;
  const StoryScreen({super.key, required this.args});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  int _index = 0;
  double _dx = 0;
  int _knew = 0;
  int _again = 0;

  List<FeedCard> get _cards => widget.args.cards;

  Future<void> _decide(bool knew) async {
    if (_index >= _cards.length) return;
    HapticFeedback.selectionClick();
    final id = _cards[_index].card.id;
    knew ? await RevisionStore.instance.knew(id) : await RevisionStore.instance.again(id);
    setState(() {
      knew ? _knew++ : _again++;
      _index++;
      _dx = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final done = _index >= _cards.length;
    return Scaffold(
      backgroundColor: const Color(0xFF0E0C1C),
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(center: Alignment(0, -1.2), radius: 1.3, colors: [Color(0xFF3D3590), Color(0xFF0E0C1C)]),
        ),
        child: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Gap.pad, 10, 8, 0),
              child: Row(children: [
                for (var i = 0; i < _cards.length; i++) ...[
                  if (i > 0) const SizedBox(width: 4),
                  Expanded(
                    child: Container(
                      height: 3,
                      decoration: BoxDecoration(
                        color: i < _index ? Colors.white : Colors.white.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ],
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(Gap.pad, 10, 8, 6),
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(widget.args.title,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
                    Text(done ? 'Done' : 'Card ${_index + 1} of ${_cards.length}',
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12.5)),
                  ]),
                ),
                IconButton(icon: const Icon(Icons.close_rounded, color: Colors.white), onPressed: () => context.pop()),
              ]),
            ),
            Expanded(child: done ? _summary(c) : _card(c, _cards[_index])),
            if (!done)
              Padding(
                padding: const EdgeInsets.fromLTRB(Gap.pad, 8, Gap.pad, 16),
                child: Row(children: [
                  Expanded(
                    child: _StoryButton(label: 'Again', color: Colors.white.withValues(alpha: 0.12), textColor: Colors.white, onTap: () => _decide(false)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StoryButton(label: 'Knew it', color: Colors.white, textColor: const Color(0xFF0E0C1C), onTap: () => _decide(true)),
                  ),
                ]),
              ),
          ]),
        ),
      ),
    );
  }

  Widget _card(PrepColors c, FeedCard fc) {
    final card = fc.card;
    final tilt = (_dx / 600).clamp(-0.25, 0.25);
    return GestureDetector(
      onHorizontalDragUpdate: (d) => setState(() => _dx += d.delta.dx),
      onHorizontalDragEnd: (d) {
        if (_dx > 110 || d.primaryVelocity! > 900) {
          _decide(true);
        } else if (_dx < -110 || d.primaryVelocity! < -900) {
          _decide(false);
        } else {
          setState(() => _dx = 0);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 8),
        child: Transform.translate(
          offset: Offset(_dx, 0),
          child: Transform.rotate(
            angle: tilt,
            child: Stack(children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1828),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                ),
                child: SingleChildScrollView(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    if (fc.topicName.isNotEmpty)
                      Text(fc.topicName.toUpperCase(),
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1)),
                    const SizedBox(height: 10),
                    if (card.imageUrl != null && card.imageUrl!.isNotEmpty) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          height: 190,
                          width: double.infinity,
                          color: Colors.black26,
                          child: CachedNetworkImage(
                            imageUrl: capsuleImageUrl(card.imageUrl!),
                            fit: BoxFit.contain,
                            errorWidget: (_, _, _) => const SizedBox.shrink(),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    Text(card.title,
                        style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800, height: 1.2)),
                    const SizedBox(height: 10),
                    Text(card.subtitle, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 16, height: 1.5)),
                    if (card.tip.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Text(card.tip, style: TextStyle(color: c.xp, fontSize: 14.5, fontWeight: FontWeight.w600)),
                    ],
                  ]),
                ),
              ),
              if (_dx.abs() > 30)
                Positioned(
                  top: 24,
                  left: _dx > 0 ? 18 : null,
                  right: _dx < 0 ? 18 : null,
                  child: Transform.rotate(
                    angle: _dx > 0 ? -0.2 : 0.2,
                    child: Opacity(
                      opacity: ((_dx.abs() - 30) / 80).clamp(0, 1).toDouble(),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          border: Border.all(color: _dx > 0 ? c.good : c.bad, width: 3),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(_dx > 0 ? 'KNEW IT' : 'AGAIN',
                            style: TextStyle(color: _dx > 0 ? c.good : c.bad, fontWeight: FontWeight.w900, fontSize: 20)),
                      ),
                    ),
                  ),
                ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _summary(PrepColors c) => Padding(
        padding: const EdgeInsets.all(Gap.pad),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const TrophyLand(size: 88),
          const SizedBox(height: 20),
          const Text('Story done', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text('Knew $_knew · Again $_again',
              style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 16)),
          const SizedBox(height: 6),
          Text(_again > 0 ? 'The ones you missed come back tomorrow.' : 'These come back later, spaced out.',
              textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: 0.6))),
          const SizedBox(height: 28),
          PressableButton(label: 'Back to the feed', onPressed: () => context.pop()),
        ]),
      );
}

class _StoryButton extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;
  const _StoryButton({required this.label, required this.color, required this.textColor, required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
        color: color,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Center(child: Text(label, style: TextStyle(color: textColor, fontWeight: FontWeight.w800, fontSize: 16))),
          ),
        ),
      );
}
