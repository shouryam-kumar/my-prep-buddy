import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class QuestionFeedbackScreen extends StatelessWidget {
  final bool isCorrect;
  const QuestionFeedbackScreen({super.key, this.isCorrect = true});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: const Text('Question Review'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignSystem.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isCorrect ? DesignSystem.accent.withValues(alpha: 0.1) : DesignSystem.error.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isCorrect ? DesignSystem.accent : DesignSystem.error, width: 1),
              ),
              child: Row(
                children: [
                  Icon(
                    isCorrect ? Icons.check_circle : Icons.cancel,
                    color: isCorrect ? DesignSystem.accent : DesignSystem.error,
                    size: 32,
                  ),
                  const SizedBox(width: 16),
                  Text(
                    isCorrect ? 'Correct Answer!' : 'Incorrect Answer',
                    style: TextStyle(
                      color: isCorrect ? DesignSystem.accent : DesignSystem.error,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            Text('EXPLANATION', style: DesignSystem.interFont.copyWith(color: DesignSystem.onSurfaceVariant, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.2)),
            const SizedBox(height: 16),
            const GlassCard(
              child: Text(
                'The question asks for the value of x in 3x + 5 = 20.\n\nStep 1: Subtract 5 from both sides:\n3x = 15\n\nStep 2: Divide by 3:\nx = 5.',
                style: TextStyle(color: Colors.white, height: 1.6, fontSize: 16),
              ),
            ),
            
            const SizedBox(height: 30),
            
            // AI Hint / Strategy
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.auto_awesome, color: DesignSystem.primary, size: 20),
                      const SizedBox(width: 8),
                      Text('AI STRATEGY', style: DesignSystem.interFont.copyWith(color: DesignSystem.primary, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.2)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'For linear equations, always isolate the variable term first. This type of question usually appears in the first 5 questions of the SSC CGL Quant section.',
                    style: TextStyle(color: Colors.white70, height: 1.4, fontSize: 14),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: DesignSystem.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Next Question', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
