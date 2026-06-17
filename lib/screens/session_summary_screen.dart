import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/models/question.dart';
import 'package:exam_prep_os/widgets/content_cards.dart';

class SessionSummaryScreen extends StatelessWidget {
  final Map<String, dynamic> summaryData;
  const SessionSummaryScreen({super.key, required this.summaryData});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;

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
      backgroundColor: c.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(Gap.pad),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: Gap.pad),
                      // Dynamic Celebration Header
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: c.accentWeak,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.emoji_events, color: c.accent, size: 64),
                        ),
                      ),
                      const SizedBox(height: Gap.gap),
                      Text(
                        'Session Complete!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: c.ink,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        topicName,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: c.ink2, fontSize: 14),
                      ),
                      const SizedBox(height: Gap.pad * 1.5),

                      // Glassmorphism Statistics Dashboard
                      Row(
                        children: [
                          Expanded(
                            child: _buildMetricCard(
                              context,
                              'XP Earned',
                              '+$xpEarned',
                              Icons.bolt,
                              c.accent,
                            ),
                          ),
                          const SizedBox(width: Gap.gap),
                          Expanded(
                            child: _buildMetricCard(
                              context,
                              'Accuracy',
                              '${accuracy.toStringAsFixed(0)}%',
                              Icons.gps_fixed,
                              c.accent,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: Gap.gap),
                      Row(
                        children: [
                          Expanded(
                            child: _buildMetricCard(
                              context,
                              'Score',
                              '$correctCount / $totalCount',
                              Icons.check_circle_outline,
                              c.accent,
                            ),
                          ),
                          const SizedBox(width: Gap.gap),
                          Expanded(
                            child: _buildMetricCard(
                              context,
                              'Time Taken',
                              timeString,
                              Icons.timer_outlined,
                              c.warn,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: Gap.pad * 1.5),

                      // AI Insight Feedback Banner
                      GlassCard(
                        borderColor: c.accent.withOpacity(0.3),
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: c.accentWeak,
                                borderRadius: BorderRadius.circular(R.sm),
                              ),
                              child: Icon(Icons.auto_awesome, color: c.accent),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'AI Learning Insight',
                                    style: TextStyle(
                                      color: c.ink,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    accuracy >= 80 
                                      ? 'Outstanding retention! You have clearly mastered the structural core of this topic.'
                                      : 'Solid practice attempt. Focus closely on the option exclusions to eliminate trap answers.',
                                    style: TextStyle(color: c.ink2, fontSize: 12, height: 1.3),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: Gap.pad),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: Gap.gap),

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
                        icon: Icon(Icons.menu_book, color: c.accent),
                        label: Text(
                          'REVIEW THEORY TO FIX MISTAKES',
                          style: TextStyle(color: c.accent, fontWeight: FontWeight.bold, letterSpacing: 1.1),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: c.accent.withOpacity(0.4), width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                          backgroundColor: c.accentWeak,
                        ),
                      ),
                    ),
                    // Existing CTA: Practice Review
                    Container(
                      margin: const EdgeInsets.only(bottom: Gap.gap),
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
                        icon: Icon(Icons.refresh, color: c.warn),
                        label: Text(
                          'RE-ATTEMPT ${incorrectQuestions.length} MISTAKES',
                          style: TextStyle(color: c.warn, fontWeight: FontWeight.bold, letterSpacing: 1.1),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: c.warn.withOpacity(0.4), width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                          backgroundColor: c.warnWeak,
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
                    backgroundColor: c.accent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                    elevation: 0,
                  ),
                  child: const Text(
                    'CONTINUE TO PATH',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 1.2),
                  ),
                ),
              ),
              const SizedBox(height: Gap.pad),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricCard(BuildContext context, String label, String value, IconData icon, Color color) {
    final c = context.prep;
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const Spacer(),
              Text(label, style: TextStyle(color: c.ink3, fontSize: 11)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              color: c.ink,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
