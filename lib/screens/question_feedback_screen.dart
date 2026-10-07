import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/content_cards.dart';

class QuestionFeedbackScreen extends StatelessWidget {
  final bool isCorrect;
  const QuestionFeedbackScreen({super.key, this.isCorrect = true});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;

    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        title: Text(
          'Question Review',
          style: TextStyle(color: c.ink, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: c.ink),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(Gap.pad),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isCorrect ? c.goodWeak : c.warnWeak,
                borderRadius: BorderRadius.circular(R.card),
                border: Border.all(color: isCorrect ? c.good : c.warn, width: 1),
              ),
              child: Row(
                children: [
                  Icon(
                    isCorrect ? Icons.check_circle : Icons.cancel,
                    color: isCorrect ? c.good : c.warn,
                    size: 32,
                  ),
                  const SizedBox(width: 16),
                  Text(
                    isCorrect ? 'Correct Answer!' : 'Incorrect Answer',
                    style: TextStyle(
                      color: isCorrect ? c.good : c.warn,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            Text(
              'EXPLANATION',
              style: TextStyle(
                color: c.ink2,
                fontWeight: FontWeight.w800,
                fontSize: 12,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 16),
            GlassCard(
              child: Text(
                'The question asks for the value of x in 3x + 5 = 20.\n\nStep 1: Subtract 5 from both sides:\n3x = 15\n\nStep 2: Divide by 3:\nx = 5.',
                style: TextStyle(color: c.ink, height: 1.6, fontSize: 16),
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
                      Icon(Icons.auto_awesome, color: c.accent, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'AI STRATEGY',
                        style: TextStyle(
                          color: c.accent,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'For linear equations, always isolate the variable term first. This type of question usually appears in the first 5 questions of the SSC CGL Quant section.',
                    style: TextStyle(color: c.ink2, height: 1.4, fontSize: 14),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            
            SizedBox(
              width: double.infinity,
              height: 56,
              child: FilledButton(
                onPressed: () => Navigator.pop(context),
                style: FilledButton.styleFrom(
                  backgroundColor: c.accent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                ),
                child: const Text(
                  'Next Question',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
