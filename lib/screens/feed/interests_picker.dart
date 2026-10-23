import 'package:flutter/material.dart';

import 'package:exam_prep_os/feed/interests.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

/// Broad interests as chips; picking one shows its specifics to narrow it
/// down (optional). Two tiers at most.
class InterestsPicker extends StatefulWidget {
  final List<Interest> all;
  final Set<String> initial;
  final String doneLabel;
  final void Function(Set<String> picks) onDone;
  final VoidCallback? onSkip;
  /// Whether "done" works with nothing picked (clearing your interests).
  final bool allowEmpty;
  const InterestsPicker({
    super.key,
    required this.all,
    required this.initial,
    required this.onDone,
    this.onSkip,
    this.doneLabel = 'Done',
    this.allowEmpty = false,
  });

  @override
  State<InterestsPicker> createState() => _InterestsPickerState();
}

class _InterestsPickerState extends State<InterestsPicker> {
  late final Set<String> _picks = {...widget.initial};

  void _toggle(Interest i) => setState(() {
        if (_picks.remove(i.id)) {
          // Unpicking a broad interest drops its specifics too.
          if (i.parentId == null) _picks.removeAll([for (final s in widget.all) if (s.parentId == i.id) s.id]);
        } else {
          _picks.add(i.id);
        }
      });

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final broad = [for (final i in widget.all) if (i.parentId == null) i];
    Widget chip(Interest i, {bool small = false}) {
      final on = _picks.contains(i.id);
      return FilterChip(
        label: Text(i.name),
        selected: on,
        onSelected: (_) => _toggle(i),
        showCheckmark: false,
        labelStyle: TextStyle(
          fontSize: small ? 13.5 : 15,
          fontWeight: FontWeight.w700,
          color: on ? c.onAccent : c.ink,
        ),
        backgroundColor: c.surface,
        selectedColor: c.accent,
        side: BorderSide(color: on ? c.accent : c.line),
        shape: const StadiumBorder(),
        padding: EdgeInsets.symmetric(horizontal: small ? 4 : 8, vertical: small ? 2 : 6),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final b in broad) chip(b),
          ],
        ),
        // Specifics under each picked broad interest.
        for (final b in broad)
          if (_picks.contains(b.id)) ...[
            const SizedBox(height: 14),
            Text('${b.name}: anything in particular?',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: c.ink2)),
            const SizedBox(height: 6),
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final s in widget.all)
                if (s.parentId == b.id) chip(s, small: true),
            ]),
          ],
        const SizedBox(height: 20),
        Row(children: [
          if (widget.onSkip != null)
            TextButton(onPressed: widget.onSkip, child: Text('Skip', style: TextStyle(color: c.ink2))),
          const Spacer(),
          FilledButton(
            onPressed: _picks.isEmpty && !widget.allowEmpty ? null : () => widget.onDone(_picks),
            child: Text(widget.doneLabel),
          ),
        ]),
      ],
    );
  }
}

/// "What pulls you in?" as a page in the feed.
class InterestsCard extends StatefulWidget {
  final List<Interest> all;
  final Future<void> Function(Set<String> picks, {required bool skipped}) answer;
  const InterestsCard({super.key, required this.all, required this.answer});

  @override
  State<InterestsCard> createState() => _InterestsCardState();
}

class _InterestsCardState extends State<InterestsCard> {
  String? _thanks;

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('What pulls you in?', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, height: 1.1, color: c.ink)),
        const SizedBox(height: 8),
        Text('Pick a few. New topics will lean towards them. You can change this any time from Me.',
            style: TextStyle(fontSize: 15.5, height: 1.4, color: c.ink2)),
        const SizedBox(height: 20),
        if (_thanks != null)
          Text(_thanks!, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: c.ink))
        else
          InterestsPicker(
            all: widget.all,
            initial: const {},
            onDone: (picks) {
              widget.answer(picks, skipped: false);
              setState(() => _thanks = 'Got it. Swipe up to keep reading.');
            },
            onSkip: () {
              widget.answer(const {}, skipped: true);
              setState(() => _thanks = 'No problem. Swipe up to keep reading.');
            },
          ),
      ],
    );
  }
}
