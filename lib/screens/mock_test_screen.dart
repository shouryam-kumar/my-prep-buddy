import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class MockTestScreen extends StatelessWidget {
  const MockTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: const Text('Mock Test Series'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignSystem.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Full Length Tests', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: DesignSystem.gap),
            _buildTestCard(context, 'Mock Test #14', '100 Questions • 60 Mins', 'Available', true),
            _buildTestCard(context, 'Mock Test #15', '100 Questions • 60 Mins', 'Available', true),
            _buildTestCard(context, 'Mock Test #16', '100 Questions • 60 Mins', 'Unlocks in 2 days', false),
            const SizedBox(height: DesignSystem.padding * 2),
            Text('Sectional Tests', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: DesignSystem.gap),
            _buildTestCard(context, 'Quant Sectional #5', '25 Questions • 20 Mins', 'Completed', true, score: '22/25'),
            _buildTestCard(context, 'English Sectional #3', '25 Questions • 15 Mins', 'Available', true),
          ],
        ),
      ),
    );
  }

  Widget _buildTestCard(BuildContext context, String title, String subtitle, String status, bool isEnabled, {String? score}) {
    return Container(
      margin: const EdgeInsets.only(bottom: DesignSystem.gap),
      child: Opacity(
        opacity: isEnabled ? 1.0 : 0.5,
        child: GlassCard(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12)),
                    const SizedBox(height: 8),
                    Text(
                      score != null ? 'Score: $score' : status,
                      style: TextStyle(
                        color: score != null ? DesignSystem.accent : (isEnabled ? DesignSystem.primary : DesignSystem.onSurfaceVariant),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: isEnabled ? () {} : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: score != null ? Colors.white12 : DesignSystem.primary,
                  foregroundColor: score != null ? Colors.white : Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(score != null ? 'Review' : 'Start'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
