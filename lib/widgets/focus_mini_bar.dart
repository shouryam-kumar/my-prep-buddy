
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/focus_service.dart';
import 'package:exam_prep_os/screens/focus/focus_urge_overlay.dart';

class FocusMiniBar extends StatefulWidget {
  const FocusMiniBar({super.key});

  @override
  State<FocusMiniBar> createState() => _FocusMiniBarState();
}

class _FocusMiniBarState extends State<FocusMiniBar> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  String _formatTime(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Consumer<FocusService>(
      builder: (context, focusService, child) {
        if (!focusService.hasActiveSession) return const SizedBox.shrink();

        final remaining = focusService.remainingSeconds;
        final timeStr = _formatTime(remaining);

        return GestureDetector(
          onTap: () {
            context.push('/focus/active');
          },
          child: Container(
            margin: EdgeInsets.zero,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: c.accent.withValues(alpha: 0.05),
              border: Border(bottom: BorderSide(color: c.accent.withValues(alpha: 0.2), width: 1)),
            ),
            child: Row(
              children: [
                // Pulsing dot
                AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    return Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: focusService.isPaused
                            ? c.warn
                            : c.accent.withValues(alpha: 0.4 + (_pulseController.value * 0.6)),
                        boxShadow: [
                          if (!focusService.isPaused)
                            BoxShadow(
                              color: c.accent.withValues(alpha: _pulseController.value * 0.5),
                              blurRadius: 6,
                              spreadRadius: 2,
                            )
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(width: 12),
                
                // Time
                Text(
                  timeStr,
                  style: TextStyle(
                    color: c.ink,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.0,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                
                const SizedBox(width: 12),
                // Sound icon if any
                if (focusService.activeSession!.backgroundSound != 'none')
                  Icon(Icons.audiotrack, size: 14, color: c.ink3),

                const Spacer(),

                // Distracted Button
                if (!focusService.isPaused)
                  TextButton(
                    onPressed: () async {
                      final intervention = await focusService.triggerUrge();
                      if (!context.mounted) return;
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) => FocusUrgeOverlay(
                          interventionType: intervention,
                          focusService: focusService,
                        ),
                      );
                    },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      backgroundColor: c.warn.withValues(alpha: 0.1),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(
                      'Distracted?',
                      style: TextStyle(
                        color: c.warn,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                
                const SizedBox(width: 8),

                // Expand icon
                Icon(Icons.open_in_full_rounded, color: c.ink2, size: 18),
              ],
            ),
          ),
        );
      },
    );
  }
}
