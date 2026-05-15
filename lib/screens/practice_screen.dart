import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:go_router/go_router.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text('Practice Lab', style: DesignSystem.interFont.copyWith(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignSystem.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('CHOOSE MODE', style: DesignSystem.interFont.copyWith(color: DesignSystem.onSurfaceVariant, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.2)),
            const SizedBox(height: DesignSystem.gap),
            
            _modeTile(context, Icons.list_alt, 'Topic‑wise Practice', 'Master specific subjects and topics', onTap: () => context.push('/practice/topics')),
            _modeTile(context, Icons.shuffle, 'Mixed Drill', 'Randomized questions within a selected subject', onTap: () => context.push('/practice/topics', extra: {'isMixedDrill': true})),
            _modeTile(context, Icons.warning, 'Weak‑Area Focus', 'AI-suggested drills to fix gaps', onTap: () => context.push('/practice/topics')),
            
            const SizedBox(height: DesignSystem.padding * 2),
            
            Text('QUICK STATS', style: DesignSystem.interFont.copyWith(color: DesignSystem.onSurfaceVariant, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.2)),
            const SizedBox(height: DesignSystem.gap),
            Row(
              children: [
                Expanded(child: _buildStatCard('Solved', '1.2k', Icons.check_circle, DesignSystem.accent)),
                const SizedBox(width: DesignSystem.gap),
                Expanded(child: _buildStatCard('Accuracy', '88%', Icons.gps_fixed, DesignSystem.primary)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _modeTile(BuildContext context, IconData icon, String title, String subtitle, {VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: DesignSystem.gap),
      child: GlassCard(
        padding: EdgeInsets.zero,
        child: ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: DesignSystem.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: DesignSystem.primary),
          ),
          title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          subtitle: Text(subtitle, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12)),
          trailing: const Icon(Icons.chevron_right, color: DesignSystem.onSurfaceVariant),
          onTap: onTap ?? () => context.push('/practice/topics'),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
          Text(label, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12)),
        ],
      ),
    );
  }
}

