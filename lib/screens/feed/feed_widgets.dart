import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/learn/course_style.dart';
import 'package:exam_prep_os/learn/learn_repository.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

/// Space the feed keeps clear on the right for the action rail.
const double kRailWidth = 68;

/// A card page that fills the height (so Spacers spread the content) and
/// never scrolls inside: when the text is too tall (large font sizes) the
/// whole page scales down to fit, so every vertical swipe reaches the feed.
class FitPage extends StatelessWidget {
  final List<Widget> children;
  final MainAxisAlignment mainAxisAlignment;
  const FitPage({super.key, required this.children, this.mainAxisAlignment = MainAxisAlignment.start});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, box) => FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: box.maxWidth,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: box.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: mainAxisAlignment,
                  children: children,
                ),
              ),
            ),
          ),
        ),
      );
}

/// "● HISTORY · INDUS VALLEY            2 OF 4"
class FeedKicker extends StatelessWidget {
  final Bundle bundle;
  final int? index;
  const FeedKicker({super.key, required this.bundle, this.index});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final style = TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, letterSpacing: 1.0, color: c.ink2);
    final n = bundle.cards.length;
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: courseColor(c, bundle.topic.subject), shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            '${bundle.topic.subject} · ${bundle.topic.name}'.toUpperCase(),
            style: style,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (index != null && n > 1) ...[
          const SizedBox(width: 8),
          Text('${index! + 1} OF $n', style: style.copyWith(color: c.ink)),
        ],
      ],
    );
  }
}

/// The line to keep, with the flame rule on its left.
class RememberLine extends StatelessWidget {
  final String text;
  const RememberLine(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    if (text.isEmpty) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.only(left: 12, top: 2, bottom: 2),
      decoration: BoxDecoration(border: Border(left: BorderSide(color: c.flame, width: 3))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('REMEMBER',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 0.9, color: c.flame)),
          const SizedBox(height: 2),
          Text(text, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, height: 1.35, color: c.ink)),
        ],
      ),
    );
  }
}

/// A card's diagram in a framed box; tapping opens it full screen.
class DiagramFrame extends StatelessWidget {
  final String path;
  final double aspectRatio;
  const DiagramFrame(this.path, {super.key, this.aspectRatio = 16 / 10});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final url = capsuleImageUrl(path);
    return GestureDetector(
      onTap: () => openDiagram(context, url),
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1D1B19), // the diagrams' own dark paper
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: c.line),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: url,
                fit: BoxFit.contain,
                fadeInDuration: const Duration(milliseconds: 150),
                errorWidget: (_, _, _) => const Icon(Icons.image_not_supported_outlined, color: Colors.white38),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(color: Color(0x8C000000), shape: BoxShape.circle),
                  child: const Icon(Icons.open_in_full_rounded, size: 15, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The full diagram, turned on its side to use the whole screen, with
/// pinch to zoom.
void openDiagram(BuildContext context, String url) {
  Navigator.of(context).push(PageRouteBuilder(
    opaque: true,
    pageBuilder: (context, _, _) => Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: InteractiveViewer(
              maxScale: 5,
              child: Center(
                child: RotatedBox(
                  quarterTurns: 1,
                  child: CachedNetworkImage(imageUrl: url, fit: BoxFit.contain),
                ),
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.paddingOf(context).top + 8,
            right: 12,
            child: IconButton.filled(
              style: IconButton.styleFrom(backgroundColor: const Color(0x99000000)),
              icon: const Icon(Icons.close_rounded, color: Colors.white),
              tooltip: 'Close',
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    ),
    transitionsBuilder: (_, a, _, child) => FadeTransition(opacity: a, child: child),
  ));
}

/// The right-edge actions, like Reels: Discuss, Share, Save, ⋯.
class FeedRail extends StatelessWidget {
  final bool saved;
  final VoidCallback onDiscuss;
  final VoidCallback onShare;
  final VoidCallback onSave;
  final VoidCallback onMore;

  const FeedRail({
    super.key,
    required this.saved,
    required this.onDiscuss,
    required this.onShare,
    required this.onSave,
    required this.onMore,
  });

  @override
  Widget build(BuildContext context) {
    Widget item(IconData icon, String label, VoidCallback onTap, {double size = 28}) => Semantics(
          button: true,
          label: label,
          child: InkResponse(
            onTap: onTap,
            radius: 30,
            child: SizedBox(
              width: 56,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: size, color: context.prep.ink),
                  if (label.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    // One line even with large text: shrinks rather than breaking "Discuss".
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(label,
                          maxLines: 1,
                          softWrap: false,
                          style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: context.prep.ink)),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        item(Icons.chat_bubble_outline_rounded, 'Discuss', onDiscuss),
        const SizedBox(height: 18),
        item(Icons.send_outlined, 'Share', onShare),
        const SizedBox(height: 18),
        item(saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded, saved ? 'Saved' : 'Save', onSave),
        const SizedBox(height: 18),
        Semantics(
          button: true,
          label: 'More',
          child: item(Icons.more_horiz_rounded, '', onMore, size: 26),
        ),
      ],
    );
  }
}
