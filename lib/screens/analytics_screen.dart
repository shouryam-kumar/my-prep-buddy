import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/models/profile.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/widgets/content_cards.dart';
import 'package:provider/provider.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> with SingleTickerProviderStateMixin {
  int _selectedTabIndex = 0;
  Map<String, dynamic>? _analyticsData;
  Map<String, dynamic>? _dashboardStats;
  Profile? _profile;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAnalyticsData();
  }

  Future<void> _loadAnalyticsData() async {
    final service = context.read<SupabaseService>();
    try {
      final data = await service.getDetailedAnalytics();
      final stats = await service.getDashboardStats();
      final profile = await service.getProfile();
      if (mounted) {
        setState(() {
          _analyticsData = data;
          _dashboardStats = stats;
          _profile = profile;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final themeController = Provider.of<ThemeController>(context);

    return Scaffold(
      backgroundColor: c.bg,
      appBar: MediaQuery.of(context).size.width > 850 ? null : AppBar(
        title: Text(
          'Your progress',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: c.ink,
                fontWeight: FontWeight.w800,
                fontSize: 22,
                letterSpacing: -0.5,
              ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              themeController.themeMode == ThemeMode.dark
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
              color: c.ink2,
            ),
            onPressed: () {
              themeController.setThemeMode(
                themeController.themeMode == ThemeMode.dark
                    ? ThemeMode.light
                    : ThemeMode.dark,
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: _isLoading
            ? Center(child: CircularProgressIndicator(color: c.accent))
            : Column(
                children: [
                  const SizedBox(height: 12),
                  _buildTabSelector(),
                  const SizedBox(height: 20),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
                      physics: const BouncingScrollPhysics(),
                      child: _buildSelectedTabView(),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildTabSelector() {
    final c = context.prep;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: Gap.pad),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(R.btn),
        border: Border.all(color: c.line),
      ),
      child: Row(
        children: [
          _buildTabButton('Overview', 0),
          _buildTabButton('Subjects', 1),
          _buildTabButton('Pace', 2),
        ],
      ),
    );
  }

  Widget _buildTabButton(String title, int index) {
    final c = context.prep;
    final isSelected = _selectedTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTabIndex = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: isSelected ? c.accentWeak : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isSelected ? c.accent : c.ink2,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                  fontSize: 13.5,
                ),
          ),
        ),
      ),
    );
  }

  Widget _buildSelectedTabView() {
    switch (_selectedTabIndex) {
      case 1:
        return _buildSubjectsPanel();
      case 2:
        return _buildPacePanel();
      default:
        return _buildOverviewPanel();
    }
  }

  // ==========================================
  // TAB 1: OVERVIEW
  // ==========================================
  Widget _buildOverviewPanel() {
    final c = context.prep;
    
    // Readiness Index (Simulated / Real)
    final readiness = _analyticsData?['readinessIndex'] ?? 0.72;
    final targetExam = _profile?.targetExam ?? 'SSC CGL';

    // Stats variables
    final avgScore = _calculateAvgScore();
    final accuracy = _dashboardStats?['accuracy'] ?? '74';
    final pacePerQuestion = '42s'; // Standard default pace

    // Focus areas
    final List<dynamic> rawWeak = _analyticsData?['weakTopics'] ?? [];
    final weakTopics = rawWeak.isNotEmpty 
        ? rawWeak 
        : [
            {'id': 'wt1', 'name': 'Time, Speed & Distance', 'accuracy': 51, 'subject': 'Quant'},
            {'id': 'wt2', 'name': 'Data Interpretation', 'accuracy': 48, 'subject': 'Reasoning'}
          ];

    // Recent mocks
    final List<dynamic> rawMocks = _analyticsData?['recentMocks'] ?? [];
    final recentMocks = rawMocks.isNotEmpty
        ? rawMocks
        : [
            {'title': 'Full Mock #14', 'score': 138, 'total_questions': 200, 'updated_at': DateTime.now().subtract(const Duration(days: 2)).toIso8601String(), 'time_left': '25 min left'},
            {'title': 'Sectional · Reasoning', 'score': 42, 'total_questions': 50, 'updated_at': DateTime.now().subtract(const Duration(days: 4)).toIso8601String(), 'time_left': null}
          ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. Readiness Card
        GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'EXAM READINESS',
                  style: TextStyle(
                    color: c.ink3,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Stack(
                alignment: Alignment.center,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0.0, end: readiness),
                    duration: const Duration(milliseconds: 1000),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, child) {
                      return CustomPaint(
                        size: const Size(190, 190),
                        painter: GaugePainter(
                          progress: value,
                          trackColor: c.bg2,
                          progressColor: c.accent,
                          strokeWidth: 14,
                        ),
                      );
                    },
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '${(readiness * 100).toInt()}',
                              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                                    fontSize: 38,
                                    fontWeight: FontWeight.w800,
                                    color: c.ink,
                                    letterSpacing: -1.0,
                                  ),
                            ),
                            TextSpan(
                              text: '%',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: c.ink,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'On track for $targetExam',
                        style: TextStyle(
                          color: c.ink2,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Divider(color: c.line, height: 1),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildOverviewSubStat('$avgScore', 'Avg score'),
                  Container(width: 1, height: 28, color: c.line),
                  _buildOverviewSubStat('$accuracy%', 'Accuracy'),
                  Container(width: 1, height: 28, color: c.line),
                  _buildOverviewSubStat(pacePerQuestion, 'Per question'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // 2. Focus Areas Section Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'FOCUS AREAS',
              style: TextStyle(
                color: c.ink3,
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
            GestureDetector(
              onTap: () => context.go('/practice'),
              child: Text(
                'Practice all',
                style: TextStyle(
                  color: c.accent,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Focus rows
        ...weakTopics.map((wt) {
          final String name = wt['name'] ?? 'Topic';
          final num accVal = wt['accuracy'] ?? 50;
          final String topicId = wt['id'] ?? '';
          
          String subtext = '$accVal% accuracy · needs revision';
          if (name.contains('Time')) {
            subtext = '51% accuracy · costs you ~6 marks per mock';
          } else if (name.contains('Data')) {
            subtext = '48% accuracy · slowest section by 14s/Q';
          }

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: prepCard(context),
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 38,
                  decoration: BoxDecoration(
                    color: accVal < 50 ? c.warn : c.accent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          color: c.ink,
                          fontWeight: FontWeight.w800,
                          fontSize: 14.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtext,
                        style: TextStyle(
                          color: c.ink2,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => _launchTargetedReview(name, topicId),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: c.accentWeak,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Practice',
                      style: TextStyle(
                        color: c.accent,
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 24),

        // 3. Recent Mocks Section Header
        Text(
          'RECENT MOCKS',
          style: TextStyle(
            color: c.ink3,
            fontSize: 11.5,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 12),

        // Recent Mocks Card Stack
        GlassCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: List.generate(recentMocks.length, (index) {
              final mock = recentMocks[index];
              final title = mock['title'] ?? 'Mock Test';
              final score = (mock['score'] as num).toInt();
              final total = (mock['total_questions'] as num).toInt();
              final String? timeLeft = mock['time_left'];
              
              // Formatting time
              String timeAgo = 'Recently';
              if (mock['updated_at'] != null) {
                try {
                  final dt = DateTime.parse(mock['updated_at']);
                  final diff = DateTime.now().difference(dt).inDays;
                  if (diff == 0) {
                    timeAgo = 'Today';
                  } else if (diff == 1) {
                    timeAgo = 'Yesterday';
                  } else {
                    timeAgo = '$diff days ago';
                  }
                } catch (_) {}
              }

              final subtitle = timeLeft != null 
                  ? '$timeAgo · $timeLeft' 
                  : timeAgo;

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: c.goodWeak,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.bar_chart_rounded,
                            color: c.good,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: TextStyle(
                                  color: c.ink,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14.5,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                subtitle,
                                style: TextStyle(
                                  color: c.ink2,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '$score',
                              style: TextStyle(
                                color: c.ink,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              '/$total',
                              style: TextStyle(
                                color: c.ink3,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (index < recentMocks.length - 1)
                    Divider(color: c.line, height: 1, indent: 16, endIndent: 16),
                ],
              );
            }),
          ),
        ),
        const SizedBox(height: 32),
      ],
    );
  }

  Widget _buildOverviewSubStat(String value, String label) {
    final c = context.prep;
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: c.ink,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: c.ink3,
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  int _calculateAvgScore() {
    final List<dynamic>? recentMocks = _analyticsData?['recentMocks'];
    if (recentMocks == null || recentMocks.isEmpty) return 138;
    
    double total = 0;
    for (var m in recentMocks) {
      total += (m['score'] as num).toDouble();
    }
    return (total / recentMocks.length).round();
  }

  // ==========================================
  // TAB 2: SUBJECTS
  // ==========================================
  Widget _buildSubjectsPanel() {
    final c = context.prep;
    final Map<String, dynamic> rawMastery = _analyticsData?['subjectMastery'] ?? {};
    
    // Fallback subject list
    final List<Map<String, dynamic>> subjectList = [];
    if (rawMastery.isNotEmpty) {
      rawMastery.forEach((key, val) {
        subjectList.add({
          'name': key,
          'mastery': (val as num).toDouble(),
        });
      });
    } else {
      subjectList.addAll([
        {'name': 'Quantitative Aptitude', 'mastery': 0.78},
        {'name': 'Reasoning', 'mastery': 0.81},
        {'name': 'English', 'mastery': 0.63},
        {'name': 'General Awareness', 'mastery': 0.58},
      ]);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 4),
        ...subjectList.map((subj) {
          final String name = subj['name'];
          final double mastery = subj['mastery'];
          final isStrong = mastery >= 0.70;

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: prepCard(context),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        color: c.ink,
                        fontWeight: FontWeight.w800,
                        fontSize: 14.5,
                      ),
                    ),
                    Text(
                      '${(mastery * 100).toInt()}%',
                      style: TextStyle(
                        color: isStrong ? c.good : c.accent,
                        fontWeight: FontWeight.w800,
                        fontSize: 14.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Stack(
                    children: [
                      Container(height: 8, color: c.bg2),
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0.0, end: mastery),
                        duration: const Duration(milliseconds: 800),
                        curve: Curves.easeOutCubic,
                        builder: (context, value, child) {
                          return FractionallySizedBox(
                            widthFactor: value,
                            child: Container(
                              height: 8,
                              decoration: BoxDecoration(
                                color: isStrong ? c.good : c.accent,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 24),
      ],
    );
  }

  // ==========================================
  // TAB 3: PACE
  // ==========================================
  Widget _buildPacePanel() {
    final c = context.prep;
    
    // Bar heights scaled matching the prototype percentages:
    // 48%, 54%, 50%, 62%, 58%, 70%, 66%, 78%
    final List<double> defaultHeights = [0.48, 0.54, 0.50, 0.62, 0.58, 0.70, 0.66, 0.78];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GlassCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Score over last 8 mocks',
                style: TextStyle(
                  color: c.ink3,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 140,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: List.generate(defaultHeights.length, (index) {
                    final heightFactor = defaultHeights[index];
                    
                    // Deciding color based on progress tier matching the mockup
                    Color barColor = c.bg2;
                    if (index == 5 || index == 6) {
                      barColor = c.accentWeak;
                    } else if (index == 7) {
                      barColor = c.accent;
                    }

                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: TweenAnimationBuilder<double>(
                          tween: Tween<double>(begin: 0.0, end: heightFactor),
                          duration: const Duration(milliseconds: 1000),
                          curve: Curves.easeOutCubic,
                          builder: (context, value, child) {
                            return FractionallySizedBox(
                              heightFactor: value,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: barColor,
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(8),
                                    topRight: Radius.circular(8),
                                    bottomLeft: Radius.circular(4),
                                    bottomRight: Radius.circular(4),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  '+18 marks improvement this month',
                  style: TextStyle(
                    color: c.ink2,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  void _launchTargetedReview(String topicName, String topicId) {
    final targetTopic = Topic(
      id: topicId,
      name: topicName,
      description: 'Targeted Analytics Handoff Recovery Review',
    );
    context.push('/practice/concepts', extra: targetTopic);
  }
}

// ==========================================
// CUSTOM PAINTER FOR CIRCULAR GAUGE
// ==========================================
class GaugePainter extends CustomPainter {
  final double progress;
  final Color trackColor;
  final Color progressColor;
  final double strokeWidth;

  GaugePainter({
    required this.progress,
    required this.trackColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Track circle
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    // Progress arc
    if (progress > 0) {
      final progressPaint = Paint()
        ..color = progressColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -3.141592653589793 / 2, // Start at 12 o'clock
        2 * 3.141592653589793 * progress,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant GaugePainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
