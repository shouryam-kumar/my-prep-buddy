import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/models/question.dart';

class SessionSummaryScreen extends StatelessWidget {
  final Map<String, dynamic> summaryData;
  const SessionSummaryScreen({super.key, required this.summaryData});

  @override
  Widget build(BuildContext context) {
    final topicName = summaryData['topicName'] as String? ?? 'Practice Session';
    final correctCount = summaryData['correctCount'] as int? ?? 0;
    final totalCount = summaryData['totalCount'] as int? ?? 1;
    final xpEarned = summaryData['xpEarned'] as int? ?? 0;
    final accuracy = summaryData['accuracy'] as double? ?? 0.0;
    final timeSeconds = summaryData['timeSeconds'] as int? ?? 0;
    final incorrectQuestions = (summaryData['incorrectQuestions'] as List<dynamic>?)?.cast<Question>() ?? [];

    final minutes = timeSeconds ~/ 60;
    final seconds = timeSeconds % 60;
    final timeString = minutes > 0 ? '$minutes m $seconds s' : '$seconds s';

    return Scaffold(
      backgroundColor: DesignSystem.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(DesignSystem.padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: DesignSystem.padding),
                      // Dynamic Celebration Header
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: DesignSystem.accent.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.emoji_events, color: DesignSystem.accent, size: 64),
                        ),
                      ),
                      const SizedBox(height: DesignSystem.gap),
                      Text(
                        'Session Complete!',
                        textAlign: TextAlign.center,
                        style: DesignSystem.interFont.copyWith(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        topicName,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 14),
                      ),
                      const SizedBox(height: DesignSystem.padding * 1.5),

                      // Glassmorphism Statistics Dashboard
                      Row(
                        children: [
                          Expanded(
                            child: _buildMetricCard(
                              'XP Earned',
                              '+$xpEarned',
                              Icons.bolt,
                              DesignSystem.accent,
                            ),
                          ),
                          const SizedBox(width: DesignSystem.gap),
                          Expanded(
                            child: _buildMetricCard(
                              'Accuracy',
                              '${accuracy.toStringAsFixed(0)}%',
                              Icons.gps_fixed,
                              DesignSystem.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: DesignSystem.gap),
                      Row(
                        children: [
                          Expanded(
                            child: _buildMetricCard(
                              'Score',
                              '$correctCount / $totalCount',
                              Icons.check_circle_outline,
                              DesignSystem.accent,
                            ),
                          ),
                          const SizedBox(width: DesignSystem.gap),
                          Expanded(
                            child: _buildMetricCard(
                              'Time Taken',
                              timeString,
                              Icons.timer_outlined,
                              DesignSystem.warning,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: DesignSystem.padding * 1.5),

                      // AI Insight Feedback Banner
                      GlassCard(
                        borderColor: DesignSystem.primary.withValues(alpha: 0.3),
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: DesignSystem.primary.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.auto_awesome, color: DesignSystem.primary),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'AI Learning Insight',
                                    style: DesignSystem.interFont.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    accuracy >= 80 
                                      ? 'Outstanding retention! You have clearly mastered the structural core of this topic.'
                                      : 'Solid practice attempt. Focus closely on the option exclusions to eliminate trap answers.',
                                    style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12, height: 1.3),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: DesignSystem.padding),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: DesignSystem.gap),

              // Interactive Action Lifecycles
              if (incorrectQuestions.isNotEmpty)
                Column(
                  children: [
                    // New CTA: Fast Theory Review
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      height: 56,
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          final topicId = summaryData['topicId'] as String?;
                          if (topicId != null) {
                            final reviewTopic = Topic(
                              id: topicId,
                              name: topicName,
                              description: 'Targeted theory review for mistake recovery',
                            );
                            context.push('/practice/concepts', extra: reviewTopic);
                          }
                        },
                        icon: const Icon(Icons.menu_book, color: DesignSystem.accent),
                        label: const Text(
                          'REVIEW THEORY TO FIX MISTAKES',
                          style: TextStyle(color: DesignSystem.accent, fontWeight: FontWeight.bold, letterSpacing: 1.1),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: DesignSystem.accent.withValues(alpha: 0.4), width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          backgroundColor: DesignSystem.accent.withValues(alpha: 0.05),
                        ),
                      ),
                    ),
                    // Existing CTA: Practice Review
                    Container(
                      margin: const EdgeInsets.only(bottom: DesignSystem.gap),
                      height: 56,
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          final reviewTopic = Topic(
                            id: 'review_mistakes',
                            name: 'Review: $topicName',
                            description: 'Targeted feedback loop on mistaken items',
                          );
                          // Launch target sub-session directly
                          context.push('/practice/active', extra: {
                            'topic': reviewTopic,
                            'questions': incorrectQuestions,
                          });
                        },
                        icon: const Icon(Icons.refresh, color: DesignSystem.warning),
                        label: Text(
                          'RE-ATTEMPT ${incorrectQuestions.length} MISTAKES',
                          style: const TextStyle(color: DesignSystem.warning, fontWeight: FontWeight.bold, letterSpacing: 1.1),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: DesignSystem.warning.withValues(alpha: 0.4), width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          backgroundColor: DesignSystem.warning.withValues(alpha: 0.05),
                        ),
                      ),
                    ),
                  ],
                ),

              // Safe stack clearing unmount redirect
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: () => context.go('/practice'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: DesignSystem.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 4,
                  ),
                  child: const Text(
                    'CONTINUE TO PATH',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 1.2),
                  ),
                ),
              ),
              const SizedBox(height: DesignSystem.padding),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricCard(String label, String value, IconData icon, Color color) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const Spacer(),
              Text(label, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 11)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: DesignSystem.interFont.copyWith(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
