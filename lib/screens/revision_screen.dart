import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/models/topic.dart';

class RevisionScreen extends StatelessWidget {
  const RevisionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text('Spaced Repetition Hub', style: DesignSystem.interFont.copyWith(fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignSystem.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Retention Curve Header Visualization
            Text(
              'Memory Retention Timeline',
              style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Optimizing review frequency via exponential forgetting algorithms.',
              style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12),
            ),
            const SizedBox(height: 16),
            
            // Custom timeline nodes stack
            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildIntervalNode('Day 1', 'Immediate Decay', 0.95, DesignSystem.error, true),
                  _buildIntervalNode('Day 3', 'Reinforcement', 0.75, DesignSystem.warning, true),
                  _buildIntervalNode('Day 7', 'Stabilization', 0.45, DesignSystem.primary, false),
                  _buildIntervalNode('Day 15', 'Long-Term Anchor', 0.15, DesignSystem.accent, false),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Active Revision Action Queue
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Priority Review Sets',
                  style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: DesignSystem.accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: DesignSystem.accent.withValues(alpha: 0.3)),
                  ),
                  child: const Text(
                    '3 Active Queues',
                    style: TextStyle(color: DesignSystem.accent, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Highly customized review dispatch items
            _buildDispatchCard(
              context: context,
              subject: 'Quantitative Aptitude',
              title: 'Arithmetic & Algebraic Mistakes',
              subtitle: '15 High-impact conceptual errors from Mock cycles',
              progress: 0.4,
              icon: Icons.calculate,
              badgeColor: DesignSystem.accent,
              targetTopic: Topic(id: 'quant_rev', name: 'Quant Mistakes Review', subject: 'Quantitative Aptitude'),
            ),
            
            _buildDispatchCard(
              context: context,
              subject: 'Logical Reasoning',
              title: 'Deductive Sequences & Syllogisms',
              subtitle: '8 Flawed logic chains awaiting spatial review',
              progress: 0.7,
              icon: Icons.psychology,
              badgeColor: DesignSystem.warning,
              targetTopic: Topic(id: 'logic_rev', name: 'Logic Review Drills', subject: 'Logical Reasoning'),
            ),
            
            _buildDispatchCard(
              context: context,
              subject: 'Core Fundamentals',
              title: 'Syntax Rules & Formula Identity Matrices',
              subtitle: 'Essential grammar structures and geometric formulas',
              progress: 0.2,
              icon: Icons.rule_folder,
              badgeColor: DesignSystem.primary,
              targetTopic: Topic(id: 'formula_rev', name: 'Formula Identity Drills', subject: 'Fundamentals'),
            ),
            
            const SizedBox(height: DesignSystem.padding * 2),
          ],
        ),
      ),
    );
  }

  Widget _buildIntervalNode(String day, String phase, double memoryLevel, Color accentColor, bool isDue) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      child: GlassCard(
        padding: const EdgeInsets.all(14),
        borderColor: isDue ? accentColor : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  day,
                  style: TextStyle(color: isDue ? accentColor : Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                ),
                if (isDue)
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(color: accentColor.withValues(alpha: 0.2), shape: BoxShape.circle),
                    child: Icon(Icons.bolt, color: accentColor, size: 12),
                  ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  phase,
                  style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value: memoryLevel,
                          backgroundColor: Colors.white.withValues(alpha: 0.05),
                          color: accentColor,
                          minHeight: 3,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${(memoryLevel * 100).toInt()}%',
                      style: TextStyle(color: accentColor, fontSize: 9, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDispatchCard({
    required BuildContext context,
    required String subject,
    required String title,
    required String subtitle,
    required double progress,
    required IconData icon,
    required Color badgeColor,
    required Topic targetTopic,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: const EdgeInsets.all(18),
        onTap: () {
          // Trigger live recovery handoff directly to practice drill state
          context.push('/practice/active', extra: targetTopic);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(icon, color: badgeColor, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      subject.toUpperCase(),
                      style: TextStyle(color: badgeColor, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.1),
                    ),
                  ],
                ),
                Text(
                  '${(progress * 100).toInt()}% Reviewed',
                  style: const TextStyle(color: Colors.white54, fontSize: 11),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: Colors.white.withValues(alpha: 0.05),
                      color: badgeColor,
                      minHeight: 4,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Row(
                  children: [
                    Text('LAUNCH DRILL', style: TextStyle(color: badgeColor, fontSize: 11, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 2),
                    Icon(Icons.arrow_forward, color: badgeColor, size: 12),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
