import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class ResultDetailScreen extends StatelessWidget {
  const ResultDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: const Text('Mock Test #13 Result'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignSystem.padding),
        child: Column(
          children: [
            const GlassCard(
              child: Column(
                children: [
                  Text('Overall Score', style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 16)),
                  SizedBox(height: 8),
                  Text('154 / 200', style: TextStyle(color: DesignSystem.accent, fontSize: 40, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Percentile: 92.4%', style: TextStyle(color: Colors.white70, fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: DesignSystem.padding),
            _buildSectionResult(context, 'Quant', '42/50', 0.84, 'Strong'),
            _buildSectionResult(context, 'Reasoning', '48/50', 0.96, 'Master'),
            _buildSectionResult(context, 'English', '35/50', 0.70, 'Average'),
            _buildSectionResult(context, 'Gen. Awareness', '29/50', 0.58, 'Weak'),
            const SizedBox(height: DesignSystem.padding),
            Text('Time Analysis', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: DesignSystem.gap),
            const GlassCard(
              child: Column(
                children: [
                  _TimeRow(label: 'Total Time Spent', value: '58:24'),
                  Divider(color: Colors.white10),
                  _TimeRow(label: 'Avg. Time per Q', value: '35s'),
                  Divider(color: Colors.white10),
                  _TimeRow(label: 'Time on Correct Q', value: '28s'),
                  Divider(color: Colors.white10),
                  _TimeRow(label: 'Time on Incorrect Q', value: '54s'),
                ],
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.share),
              label: const Text('Share Result'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: DesignSystem.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionResult(BuildContext context, String title, String score, double progress, String label) {
    return Container(
      margin: const EdgeInsets.only(bottom: DesignSystem.gap),
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(label, style: TextStyle(color: _getColor(label), fontWeight: FontWeight.bold, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.white10,
                    color: _getColor(label),
                    minHeight: 6,
                  ),
                ),
                const SizedBox(width: 12),
                Text(score, style: const TextStyle(color: Colors.white, fontSize: 14)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getColor(String label) {
    switch (label) {
      case 'Master': return DesignSystem.accent;
      case 'Strong': return DesignSystem.primary;
      case 'Average': return DesignSystem.warning;
      case 'Weak': return DesignSystem.error;
      default: return DesignSystem.primary;
    }
  }
}

class _TimeRow extends StatelessWidget {
  final String label;
  final String value;

  const _TimeRow({required this.label, required this.value});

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
