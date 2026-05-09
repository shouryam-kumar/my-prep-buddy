import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class RevisionScreen extends StatelessWidget {
  const RevisionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: const Text('Revision Hub'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignSystem.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Daily Revision', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: DesignSystem.gap),
            _buildRevisionCard(context, 'Mistakes from Mock #12', '15 Questions', 0.4),
            _buildRevisionCard(context, 'Formula Review: Geometry', '12 Concepts', 0.8),
            _buildRevisionCard(context, 'Current Affairs: April', '50 Items', 0.2),
            const SizedBox(height: DesignSystem.padding * 2),
            Text('Spaced Repetition', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: DesignSystem.gap),
            const GlassCard(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Vocabulary (English)', style: TextStyle(color: Colors.white, fontSize: 16)),
                      Text('Next: Tomorrow', style: TextStyle(color: DesignSystem.onSurfaceVariant)),
                    ],
                  ),
                  SizedBox(height: DesignSystem.gap),
                  LinearProgressIndicator(
                    value: 0.6,
                    backgroundColor: Colors.white10,
                    color: DesignSystem.primary,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRevisionCard(BuildContext context, String title, String subtitle, double progress) {
    return Container(
      margin: const EdgeInsets.only(bottom: DesignSystem.gap),
      child: GlassCard(
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: DesignSystem.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.history, color: DesignSystem.primary),
            ),
            const SizedBox(width: DesignSystem.gap),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text(subtitle, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12)),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.white10,
                    color: DesignSystem.accent,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: DesignSystem.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
