import 'dart:async';
import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

class DeepFocusScreen extends StatefulWidget {
  const DeepFocusScreen({super.key});

  @override
  State<DeepFocusScreen> createState() => _DeepFocusScreenState();
}

class _DeepFocusScreenState extends State<DeepFocusScreen> {
  int _seconds = 1500; // 25 minutes
  Timer? _timer;
  bool _isRunning = false;

  void _toggleTimer() {
    if (_isRunning) {
      _timer?.cancel();
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          if (_seconds > 0) {
            _seconds--;
          } else {
            _timer?.cancel();
            _isRunning = false;
          }
        });
      });
    }
    setState(() => _isRunning = !_isRunning);
  }

  String _formatTime(int seconds) {
    final mins = seconds ~/ 60;
    final secs = seconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;

    return Scaffold(
      backgroundColor: c.bg,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.0,
            colors: [
              c.accent.withOpacity(0.12),
              c.bg,
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shield, color: c.accent, size: 40),
            const SizedBox(height: 20),
            Text(
              'DEEP FOCUS MODE',
              style: TextStyle(
                color: c.ink2,
                fontWeight: FontWeight.bold,
                fontSize: 14,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 60),
            Text(
              _formatTime(_seconds),
              style: TextStyle(
                color: c.ink,
                fontSize: 80,
                fontWeight: FontWeight.w200,
              ),
            ),
            const SizedBox(height: 60),
            GestureDetector(
              onTap: _toggleTimer,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _isRunning ? c.surface : c.accent,
                  border: Border.all(color: c.line),
                ),
                child: Icon(
                  _isRunning ? Icons.pause : Icons.play_arrow,
                  color: _isRunning ? c.ink : Colors.white,
                  size: 40,
                ),
              ),
            ),
            const SizedBox(height: 40),
            Text(
              'Distractions are blocked.\nFocus on your Number System mission.',
              textAlign: TextAlign.center,
              style: TextStyle(color: c.ink2, fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 80),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Exit Session', style: TextStyle(color: c.warn)),
            ),
          ],
        ),
      ),
    );
  }
}
