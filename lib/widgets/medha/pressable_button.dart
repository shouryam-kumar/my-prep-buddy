import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/motion.dart';

enum PressableTone { primary, secondary, good, bad }

/// The E5 button: a solid face sitting on a 3px darker "lip" that sinks on
/// press. Primary = indigo (act), good/bad = answer feedback, secondary =
/// quiet surface button.
class PressableButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final PressableTone tone;
  final IconData? icon;
  final bool expand;

  const PressableButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.tone = PressableTone.primary,
    this.icon,
    this.expand = true,
  });

  @override
  State<PressableButton> createState() => _PressableButtonState();
}

class _PressableButtonState extends State<PressableButton> {
  static const double _lip = 3;
  bool _down = false;

  void _setDown(bool value) {
    if (widget.onPressed == null || _down == value) return;
    setState(() => _down = value);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final enabled = widget.onPressed != null;
    final (Color face, Color text) = switch (widget.tone) {
      PressableTone.primary => (c.accent, c.onAccent),
      PressableTone.good => (c.good, Colors.white),
      PressableTone.bad => (c.bad, Colors.white),
      PressableTone.secondary => (c.surface, c.ink),
    };
    final lipColor = widget.tone == PressableTone.secondary
        ? c.lineStrong
        : Color.lerp(face, Colors.black, 0.35)!;
    final faceColor = enabled ? face : c.line;
    final textColor = enabled ? text : c.ink3;
    final sunk = _down ? _lip - 1 : 0.0;

    final content = Row(
      mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.icon != null) ...[
          Icon(widget.icon, size: 18, color: textColor),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            widget.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: textColor, fontWeight: FontWeight.w800, fontSize: 16),
          ),
        ),
      ],
    );

    return Semantics(
      button: true,
      enabled: enabled,
      child: GestureDetector(
        onTapDown: (_) => _setDown(true),
        onTapUp: (_) => _setDown(false),
        onTapCancel: () => _setDown(false),
        onTap: enabled
            ? () {
                HapticFeedback.lightImpact();
                widget.onPressed!();
              }
            : null,
        child: AnimatedContainer(
          duration: Motion.reduced(context) ? Duration.zero : Motion.fast,
          margin: EdgeInsets.only(top: sunk),
          constraints: const BoxConstraints(minHeight: 50),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: faceColor,
            borderRadius: BorderRadius.circular(R.btn),
            border: widget.tone == PressableTone.secondary ? Border.all(color: c.lineStrong, width: 1.5) : null,
            boxShadow: enabled ? [BoxShadow(color: lipColor, offset: Offset(0, _lip - sunk))] : null,
          ),
          child: content,
        ),
      ),
    );
  }
}
