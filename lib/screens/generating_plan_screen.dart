import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class GeneratingPlanScreen extends StatefulWidget {
  const GeneratingPlanScreen({super.key});

  @override
  State<GeneratingPlanScreen> createState() => _GeneratingPlanScreenState();
}

class _GeneratingPlanScreenState extends State<GeneratingPlanScreen> {
  double _progress = 0.0;
  String _currentStep = 'Analyzing syllabus...';
  final List<String> _steps = [
    'Analyzing syllabus...',
    'Mapping weak areas...',
    'Calculating study slots...',
    'Optimizing for SSC CGL...',
    'Finalizing mission plan...',
  ];
  int _stepIdx = 0;

  @override
  void initState() {
    super.initState();
    _startGeneration();
  }

  void _startGeneration() {
    Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        if (_progress < 1.0) {
          _progress += 0.01;
          if (_progress > (_stepIdx + 1) / _steps.length && _stepIdx < _steps.length - 1) {
            _stepIdx++;
            _currentStep = _steps[_stepIdx];
          }
        } else {
          timer.cancel();
          context.go('/home');
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(DesignSystem.padding * 2),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.auto_awesome, color: DesignSystem.primary, size: 60),
              const SizedBox(height: 40),
              Text(
                'Constructing Your Mission',
                textAlign: TextAlign.center,
                style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              GlassCard(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Text(
                      _currentStep,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: DesignSystem.accent, fontSize: 13, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 24),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: _progress,
                        minHeight: 8,
                        backgroundColor: Colors.white.withValues(alpha: 0.05),
                        color: DesignSystem.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '${(_progress * 100).toInt()}%',
                      style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
