import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/models/question.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/widgets/content_cards.dart';

class RevisionScreen extends StatefulWidget {
  const RevisionScreen({super.key});

  @override
  State<RevisionScreen> createState() => _RevisionScreenState();
}

class _RevisionScreenState extends State<RevisionScreen> {
  bool _isLoading = true;
  List<Question> _incorrectQuestions = [];
  Map<String, List<Question>> _groupedMistakes = {};
  List<Map<String, dynamic>> _scheduledTasks = [];
  
  double _day1Memory = 0.95;
  double _day3Memory = 0.75;
  double _day7Memory = 0.45;
  double _day15Memory = 0.15;

  @override
  void initState() {
    super.initState();
    _loadMistakesQueue();
  }

  Future<void> _loadMistakesQueue() async {
    final service = context.read<SupabaseService>();
    try {
      final incorrect = await service.getIncorrectQuestions();
      final scheduled = await service.getScheduledRevisionTasks();
      final stats = await service.getDashboardStats();
      final totalSolved = (stats['solved'] as num?)?.toInt() ?? 0;
      
      // Dynamic memory timeline updates based on incorrect question ratio
      if (totalSolved > 0 && incorrect.isNotEmpty) {
        final errorRatio = incorrect.length / totalSolved;
        if (mounted) {
          setState(() {
            _day1Memory = (0.95 - (errorRatio * 0.1)).clamp(0.4, 0.95);
            _day3Memory = (0.75 - (errorRatio * 0.2)).clamp(0.3, 0.75);
            _day7Memory = (0.45 - (errorRatio * 0.15)).clamp(0.2, 0.45);
            _day15Memory = (0.15 - (errorRatio * 0.05)).clamp(0.05, 0.15);
          });
        }
      }

      // Group questions by subject matching tags
      final Map<String, List<Question>> groups = {};
      for (var q in incorrect) {
        final subject = _getSubject(q);
        groups.putIfAbsent(subject, () => []);
        groups[subject]!.add(q);
      }

      if (mounted) {
        setState(() {
          _incorrectQuestions = incorrect;
          _groupedMistakes = groups;
          _scheduledTasks = scheduled;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('ERROR loading mistakes queue: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  String _getSubject(dynamic item) {
    if (item is Question) {
      if (item.tags.isEmpty) return 'General Studies';
      final tags = item.tags.map((t) => t.toLowerCase()).toList();
      if (tags.any((t) => t.contains('math') || t.contains('arithmetic') || t.contains('quant'))) {
        return 'Quantitative Aptitude';
      }
      if (tags.any((t) => t.contains('english') || t.contains('vocabulary') || t.contains('grammar') || t.contains('spelling') || t.contains('reading'))) {
        return 'Verbal Ability';
      }
      if (tags.any((t) => t.contains('reasoning') || t.contains('logic') || t.contains('syllogism') || t.contains('aptitude'))) {
        return 'Logical Reasoning';
      }
      return 'General Studies';
    } else if (item is String) {
      final s = item.toLowerCase();
      if (s.contains('quant') || s.contains('math')) return 'Quantitative Aptitude';
      if (s.contains('reasoning') || s.contains('logic')) return 'Logical Reasoning';
      if (s.contains('verbal') || s.contains('english')) return 'Verbal Ability';
      return 'General Studies';
    }
    return 'General Studies';
  }

  IconData _getSubjectIcon(String subject) {
    switch (subject) {
      case 'Quantitative Aptitude':
        return Icons.calculate;
      case 'Logical Reasoning':
        return Icons.psychology;
      case 'Verbal Ability':
        return Icons.translate;
      default:
        return Icons.rule_folder;
    }
  }

  Color _getSubjectColor(BuildContext context, String subject) {
    final c = context.prep;
    switch (subject) {
      case 'Quantitative Aptitude':
        return c.accent;
      case 'Logical Reasoning':
        return c.warn;
      case 'Verbal Ability':
        return c.good;
      default:
        return c.ink3;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    if (_isLoading) {
      return Scaffold(
        backgroundColor: c.bg,
        body: Center(child: CircularProgressIndicator(color: c.accent)),
      );
    }

    final hasRealMistakes = _incorrectQuestions.isNotEmpty;

    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        title: Text(
          'Spaced Repetition Hub',
          style: TextStyle(color: c.ink, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: RefreshIndicator(
            onRefresh: _loadMistakesQueue,
            color: c.accent,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(Gap.pad),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Retention Curve Header Visualization
                  Text(
                    'Memory Retention Timeline',
                    style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Optimizing review frequency via exponential forgetting algorithms.',
                    style: TextStyle(color: c.ink2, fontSize: 12),
                  ),
                  const SizedBox(height: 16),
                  
                  // Custom timeline nodes stack
                  SizedBox(
                    height: 110,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildIntervalNode(context, 'Day 1', 'Immediate Decay', _day1Memory, const Color(0xFFEF4444), _scheduledTasks.any((t) => t['cycle_count'] == 1)),
                        _buildIntervalNode(context, 'Day 3', 'Reinforcement', _day3Memory, c.warn, _scheduledTasks.any((t) => t['cycle_count'] == 3)),
                        _buildIntervalNode(context, 'Day 7', 'Stabilization', _day7Memory, c.accent, _scheduledTasks.any((t) => t['cycle_count'] == 7)),
                        _buildIntervalNode(context, 'Day 15', 'Long-Term Anchor', _day15Memory, c.good, _scheduledTasks.any((t) => t['cycle_count'] == 15)),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // NEW: Scheduled Topic Revisions
                  if (_scheduledTasks.isNotEmpty) ...[
                    Text(
                      'Scheduled for Today',
                      style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Topics due for reinforcement based on your last practice session.',
                      style: TextStyle(color: c.ink2, fontSize: 12),
                    ),
                    const SizedBox(height: 16),
                    ..._scheduledTasks.map((task) {
                      final topicData = task['topics'] as Map<String, dynamic>;
                      final subject = topicData['subject'] ?? 'General Studies';
                      final name = topicData['name'] ?? 'Topic';
                      final color = _getSubjectColor(context, subject);
                      final icon = _getSubjectIcon(subject);
                      final cycle = task['cycle_count'] ?? 1;

                      return _buildDispatchCard(
                        context: context,
                        subject: subject,
                        title: name,
                        subtitle: 'Spaced Repetition: Day $cycle reinforcement cycle active.',
                        progress: 0.0,
                        icon: icon,
                        badgeColor: color,
                        targetTopic: Topic(id: topicData['id'], name: name, subject: subject),
                        isScheduled: true,
                      );
                    }),
                    const SizedBox(height: 24),
                  ],

                  // Active Revision Action Queue Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Mistake Recovery',
                        style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: hasRealMistakes ? c.accentWeak : c.bg2,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: hasRealMistakes ? c.accent.withOpacity(0.3) : c.line),
                        ),
                        child: Text(
                          hasRealMistakes ? '${_groupedMistakes.length} Sets' : '0 Sets',
                          style: TextStyle(color: hasRealMistakes ? c.accent : c.ink3, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  if (hasRealMistakes) ...[
                    // Banner congratulating the dynamic retrieval
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: c.accentWeak,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: c.accent.withOpacity(0.2)),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.auto_awesome, color: c.accent, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Conceptual Weakness Loop is live. These sets contain questions you answered incorrectly in practice cycles.',
                              style: TextStyle(color: c.ink2, fontSize: 11, height: 1.3),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Dynamically grouped cards
                    ..._groupedMistakes.entries.map((entry) {
                      final subject = entry.key;
                      final list = entry.value;
                      final color = _getSubjectColor(context, subject);
                      final icon = _getSubjectIcon(subject);
                      
                      return _buildDispatchCard(
                        context: context,
                        subject: subject,
                        title: '$subject Recovery',
                        subtitle: '${list.length} high-impact errors waiting to be cleared.',
                        progress: 0.0,
                        icon: icon,
                        badgeColor: color,
                        targetTopic: Topic(id: 'remedy_${subject.toLowerCase().replaceAll(' ', '_')}', name: '$subject Remedy Drill', subject: subject),
                        questions: list,
                      );
                    }),
                  ] else if (_scheduledTasks.isEmpty) ...[
                    // Rich, premium fallbacks only if BOTH lists are empty
                    _buildDispatchCard(
                      context: context,
                      subject: 'Quantitative Aptitude',
                      title: 'Arithmetic & Algebraic Warmup',
                      subtitle: '15 High-yield conceptual checkpoints based on standard exam models',
                      progress: 0.4,
                      icon: Icons.calculate,
                      badgeColor: c.accent,
                      targetTopic: Topic(id: 'quant_rev', name: 'Quant Mistakes Review', subject: 'Quantitative Aptitude'),
                    ),
                    
                    _buildDispatchCard(
                      context: context,
                      subject: 'Logical Reasoning',
                      title: 'Deductive Sequences & Syllogisms',
                      subtitle: '8 Classic logic drills calibrated against standard syllogism boundaries',
                      progress: 0.7,
                      icon: Icons.psychology,
                      badgeColor: c.warn,
                      targetTopic: Topic(id: 'logic_rev', name: 'Logic Review Drills', subject: 'Logical Reasoning'),
                    ),
                    
                    _buildDispatchCard(
                      context: context,
                      subject: 'Core Fundamentals',
                      title: 'Syntax Rules & Formula Identity Matrices',
                      subtitle: 'Essential grammar structures and geometric formula guides',
                      progress: 0.2,
                      icon: Icons.rule_folder,
                      badgeColor: c.good,
                      targetTopic: Topic(id: 'formula_rev', name: 'Formula Identity Drills', subject: 'Fundamentals'),
                    ),
                  ],
                  
                  const SizedBox(height: Gap.pad * 2),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIntervalNode(BuildContext context, String day, String phase, double memoryLevel, Color accentColor, bool isDue) {
    final c = context.prep;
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
                  style: TextStyle(color: isDue ? accentColor : c.ink, fontWeight: FontWeight.bold, fontSize: 14),
                ),
                if (isDue)
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(color: accentColor.withOpacity(0.2), shape: BoxShape.circle),
                    child: Icon(Icons.bolt, color: accentColor, size: 12),
                  ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  phase,
                  style: TextStyle(color: c.ink2, fontSize: 11, fontWeight: FontWeight.bold),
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
                          backgroundColor: c.bg2,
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
    List<Question>? questions,
    bool isScheduled = false,
  }) {
    final c = context.prep;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: const EdgeInsets.all(18),
        borderColor: isScheduled ? badgeColor.withOpacity(0.3) : null,
        onTap: () {
          if (questions != null && questions.isNotEmpty) {
            // Trigger dynamic recovery handoff directly to practice drill state with preloaded incorrect questions
            context.push('/practice/active', extra: {
              'topic': targetTopic,
              'questions': questions,
            });
          } else {
            // High-fidelity fallback practice launch
            context.push('/practice/active', extra: targetTopic);
          }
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
                  isScheduled ? 'DUE NOW' : (questions != null ? 'Remedy Loop' : '${(progress * 100).toInt()}% Reviewed'),
                  style: TextStyle(
                    color: (isScheduled || questions != null) 
                        ? (isScheduled ? c.warn : c.accent) 
                        : c.ink3, 
                    fontSize: 11, 
                    fontWeight: (isScheduled || questions != null) ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(color: c.ink, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(color: c.ink2, fontSize: 12),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: isScheduled ? 1.0 : progress,
                      backgroundColor: c.bg2,
                      color: isScheduled ? badgeColor.withOpacity(0.4) : badgeColor,
                      minHeight: 4,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Row(
                  children: [
                    Text(isScheduled ? 'START REVISION' : 'LAUNCH DRILL', style: TextStyle(color: badgeColor, fontSize: 11, fontWeight: FontWeight.bold)),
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
