import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: const Text('Analytics & Weakness'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignSystem.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Accuracy Trend
            Text('Accuracy Trend', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: DesignSystem.gap),
            const GlassCard(
              height: 200,
              child: Center(child: Text('Accuracy Trend Chart Placeholder')),
            ),
            const SizedBox(height: DesignSystem.padding),

            // Speed Trend
            Text('Speed Trend', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: DesignSystem.gap),
            const GlassCard(
              height: 200,
              child: Center(child: Text('Speed Trend Chart Placeholder')),
            ),
            const SizedBox(height: DesignSystem.padding),

            // Topic Breakdown
            Text('Topic Breakdown', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: DesignSystem.gap),
            const GlassCard(
              height: 200,
              child: Center(child: Text('Topic Breakdown Chart Placeholder')),
            ),
            const SizedBox(height: DesignSystem.padding),

            // Weak vs Strong Indicators
            Text('Weak vs Strong', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: DesignSystem.gap),
            Row(
              children: [
                _indicatorChip(context, 'Weak', DesignSystem.warning),
                const SizedBox(width: DesignSystem.gap),
                _indicatorChip(context, 'Strong', DesignSystem.accent),
              ],
            ),
            const SizedBox(height: DesignSystem.padding),

            // Suggested Focus Areas
            Text('Suggested Focus Areas', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: DesignSystem.gap),
            _suggestionItem(context, 'Number System (Quant)', Icons.calculate),
            _suggestionItem(context, 'Logical Reasoning (Verbal)', Icons.lightbulb),
            _suggestionItem(context, 'Time Management', Icons.timer),
            const SizedBox(height: DesignSystem.padding),

            // Score Prediction Range
            GlassCard(
              width: double.infinity,
              child: Text(
                'Predicted Score Range: 78% – 84%',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(color: DesignSystem.accent),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _indicatorChip(BuildContext context, String label, Color color) {
    return Chip(
      label: Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white)),
      backgroundColor: color,
    );
  }

  Widget _suggestionItem(BuildContext context, String title, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: DesignSystem.primary),
      title: Text(title, style: Theme.of(context).textTheme.bodyLarge),
    );
  }
}

