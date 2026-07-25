import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/focus_service.dart';
import 'package:exam_prep_os/models/focus_session.dart';
import 'package:exam_prep_os/screens/focus/focus_urge_overlay.dart';
import 'dart:math' as math;

class FocusActiveScreen extends StatefulWidget {
  final Map<String, dynamic> config;

  const FocusActiveScreen({super.key, required this.config});

  @override
  State<FocusActiveScreen> createState() => _FocusActiveScreenState();
}

class _FocusActiveScreenState extends State<FocusActiveScreen> with SingleTickerProviderStateMixin {
  late Timer _clockTimer;
  String _currentTime = '';
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _updateClock();
    _clockTimer = Timer.periodic(const Duration(minutes: 1), (_) => _updateClock());
    
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startSession();
    });
  }

  void _updateClock() {
    setState(() {
      _currentTime = DateFormat('h:mm a').format(DateTime.now());
    });
  }

  Future<void> _startSession() async {
    final focusService = context.read<FocusService>();
    if (focusService.hasActiveSession) return; // Already running, just attaching UI
    
    final int duration = widget.config['duration'] as int;
    final String sound = widget.config['sound'] as String;
    
    await focusService.startSession(durationMinutes: duration, sound: sound);
  }

  @override
  void dispose() {
    _clockTimer.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  String _formatTime(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  Future<void> _handleUrge() async {
    final focusService = context.read<FocusService>();
    final intervention = await focusService.triggerUrge();
    
    if (!mounted) return;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => FocusUrgeOverlay(
        interventionType: intervention,
        focusService: focusService,
      ),
    );
  }

  Future<void> _confirmEndSession() async {
    final focusService = context.read<FocusService>();
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: context.prep.surface,
        title: Text('End Session Early?', style: TextStyle(color: context.prep.ink)),
        content: Text(
          'You\'re doing great! Are you sure you want to stop now?',
          style: TextStyle(color: context.prep.ink2),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Keep Going', style: TextStyle(color: context.prep.accent)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('End Session', style: TextStyle(color: context.prep.warn)),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      final results = await focusService.endSessionEarly(reason: 'Other');
      if (mounted) {
        context.go('/focus/complete', extra: results);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        _confirmEndSession();
      },
      child: Scaffold(
        backgroundColor: context.prep.bg,
        body: Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: 1.0,
              colors: [
                context.prep.accent.withOpacity(0.08),
                context.prep.bg,
              ],
              stops: const [0.0, 1.0],
            ),
          ),
          child: SafeArea(
            child: Consumer<FocusService>(
              builder: (context, focusService, child) {
                // Check if session completed automatically
                if (focusService.hasActiveSession && focusService.remainingSeconds <= 0 && !focusService.isPaused) {
                  WidgetsBinding.instance.addPostFrameCallback((_) async {
                    final results = await focusService.completeSession();
                    if (mounted) {
                      context.go('/focus/complete', extra: results);
                    }
                  });
                }

                return Column(
                  children: [
                    Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Minimize button
                      IconButton(
                        icon: Icon(Icons.keyboard_arrow_down_rounded, color: context.prep.ink2, size: 32),
                        onPressed: () => context.pop(),
                        tooltip: 'Minimize to background',
                      ),
                      Text(
                        _currentTime,
                        style: TextStyle(
                          color: context.prep.ink2,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(width: 48), // Balance for centering
                    ],
                  ),
                ),
                const Spacer(flex: 1),
                    
                    // Timer Ring
                    Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          AnimatedBuilder(
                            animation: _pulseController,
                            builder: (context, child) {
                              return Container(
                                width: 280,
                                height: 280,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    if (!focusService.isPaused)
                                      BoxShadow(
                                        color: context.prep.accent.withOpacity(0.1 + (_pulseController.value * 0.1)),
                                        blurRadius: 40,
                                        spreadRadius: 10 + (_pulseController.value * 10),
                                      ),
                                  ],
                                ),
                              );
                            },
                          ),
                          SizedBox(
                            width: 260,
                            height: 260,
                            child: CustomPaint(
                              painter: _ProgressRingPainter(
                                progress: focusService.progress,
                                accentColor: context.prep.accent,
                                trackColor: context.prep.line,
                              ),
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _formatTime(focusService.remainingSeconds),
                                style: TextStyle(
                                  fontSize: 64,
                                  fontWeight: FontWeight.w300,
                                  color: context.prep.ink,
                                  fontFeatures: const [FontFeature.tabularFigures()],
                                ),
                              ),
                              if (focusService.isPaused)
                                Text(
                                  'PAUSED',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: context.prep.ink2,
                                    letterSpacing: 4.0,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: Gap.pad * 2),
                    
                    // Today's Goal
                    Text(
                      'Session 1 of 3', // Placeholder
                      style: TextStyle(
                        fontSize: 16,
                        color: context.prep.ink2,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    
                    const SizedBox(height: Gap.gap),
                    
                    // Streak Badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: context.prep.surface2,
                        borderRadius: BorderRadius.circular(R.pill),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('🔥', style: TextStyle(fontSize: 14)),
                          const SizedBox(width: 4),
                          Text(
                            '3 Day Streak', // Placeholder
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: context.prep.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const Spacer(flex: 1),
                    
                    // Distracted Button
                    GestureDetector(
                      onTap: _handleUrge,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        decoration: BoxDecoration(
                          color: context.prep.surface,
                          borderRadius: BorderRadius.circular(R.pill),
                          border: Border.all(color: context.prep.line),
                        ),
                        child: Text(
                          "I'm Feeling Distracted",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: context.prep.ink2,
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: Gap.pad * 1.5),
                    
                    // Play/Pause Button
                    GestureDetector(
                      onTap: () {
                        if (focusService.isPaused) {
                          focusService.resumeSession();
                        } else {
                          focusService.pauseSession();
                        }
                      },
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: context.prep.accent,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: context.prep.accent.withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Icon(
                          focusService.isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                          color: Colors.white,
                          size: 36,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: Gap.gap),
                    
                    // End Session Button
                    TextButton(
                      onPressed: _confirmEndSession,
                      child: Text(
                        'End Session',
                        style: TextStyle(
                          color: context.prep.warn,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: Gap.pad),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressRingPainter extends CustomPainter {
  final double progress; // 0.0 to 1.0
  final Color accentColor;
  final Color trackColor;

  _ProgressRingPainter({
    required this.progress,
    required this.accentColor,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const strokeWidth = 8.0;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, trackPaint);

    final progressPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final sweepAngle = 2 * math.pi * progress;
    // Start at top (-90 degrees or -pi/2)
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ProgressRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
           oldDelegate.accentColor != accentColor ||
           oldDelegate.trackColor != trackColor;
  }
}
