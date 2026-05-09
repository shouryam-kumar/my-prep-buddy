import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class StrategyScreen extends StatelessWidget {
  const StrategyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: const Text('Exam Strategy'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignSystem.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const GlassCard(
              child: Column(
                children: [
                  Text(
                    'Your Best Strategy',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: DesignSystem.gap),
                  Text(
                    'Start with English (10m) → General Awareness (5m) → Reasoning (15m) → Quant (30m). This maximizes your attempts in easier sections first.',
                    style: TextStyle(color: DesignSystem.onSurfaceVariant, height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DesignSystem.padding),
            Text('Time Allocation', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: DesignSystem.gap),
            _buildAllocationCard(context, 'Quant', '30 Mins', 0.5),
            _buildAllocationCard(context, 'Reasoning', '15 Mins', 0.25),
            _buildAllocationCard(context, 'English', '10 Mins', 0.15),
            _buildAllocationCard(context, 'General Awareness', '5 Mins', 0.1),
            const SizedBox(height: DesignSystem.padding),
            Text('Target Score Strategy', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: DesignSystem.gap),
            const GlassCard(
              child: Column(
                children: [
                  _StrategyRow(label: 'Accuracy Target', value: '90%+'),
                  Divider(color: Colors.white10),
                  _StrategyRow(label: 'Attempt Target', value: '85/100'),
                  Divider(color: Colors.white10),
                  _StrategyRow(label: 'Skip Threshold', value: '45s/ques'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAllocationCard(BuildContext context, String title, String time, double ratio) {
    return Container(
      margin: const EdgeInsets.only(bottom: DesignSystem.gap),
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            Expanded(
              flex: 4,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: ratio,
                  backgroundColor: Colors.white10,
                  color: DesignSystem.primary,
                  minHeight: 8,
                ),
              ),
            ),
            const SizedBox(width: DesignSystem.gap),
            Expanded(
              flex: 2,
              child: Text(time, textAlign: TextAlign.end, style: const TextStyle(color: DesignSystem.accent, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

class _StrategyRow extends StatelessWidget {
  final String label;
  final String value;

  const _StrategyRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: DesignSystem.onSurfaceVariant)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
