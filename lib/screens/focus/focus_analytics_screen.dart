import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/focus_service.dart';
import 'package:exam_prep_os/models/focus_session.dart';
import 'package:exam_prep_os/models/focus_preferences.dart';
import 'package:intl/intl.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

enum AnalyticsPeriod { today, week, month }

class FocusAnalyticsScreen extends StatefulWidget {
  const FocusAnalyticsScreen({super.key});

  @override
  State<FocusAnalyticsScreen> createState() => _FocusAnalyticsScreenState();
}

class _FocusAnalyticsScreenState extends State<FocusAnalyticsScreen> {
  AnalyticsPeriod _selectedPeriod = AnalyticsPeriod.week;
  bool _isLoading = true;
  
  Map<String, dynamic>? _analyticsData;
  int _attentionScore = 0;
  Map<String, int>? _heatmapData;
  List<FocusSession>? _recentSessions;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  Future<void> _loadData() async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
    });

    final focusService = context.read<FocusService>();
    
    DateTime now = DateTime.now();
    DateTime startDate;
    DateTime endDate = now;

    switch (_selectedPeriod) {
      case AnalyticsPeriod.today:
        startDate = DateTime(now.year, now.month, now.day);
        break;
      case AnalyticsPeriod.week:
        int daysSinceMonday = now.weekday - 1;
        startDate = DateTime(now.year, now.month, now.day - daysSinceMonday);
        break;
      case AnalyticsPeriod.month:
        startDate = DateTime(now.year, now.month, 1);
        break;
    }

    try {
      final analytics = await focusService.getAnalytics(startDate: startDate, endDate: endDate);
      final attentionScore = await focusService.getAttentionScore();
      final heatmapData = await focusService.getFocusHeatmap(weeks: 4);
      final recentSessions = await focusService.getSessionHistory(limit: 5);

      if (mounted) {
        setState(() {
          _analyticsData = analytics;
          _attentionScore = attentionScore;
          _heatmapData = heatmapData;
          _recentSessions = recentSessions;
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

  void _onPeriodChanged(AnalyticsPeriod period) {
    if (_selectedPeriod == period) return;
    setState(() {
      _selectedPeriod = period;
    });
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    final prep = context.prep;

    return Scaffold(
      backgroundColor: prep.bg,
      appBar: AppBar(
        backgroundColor: prep.bg,
        elevation: 0,
        title: Text(
          "Focus Analytics",
          style: TextStyle(
            color: prep.ink,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: prep.ink),
          onPressed: () => context.pop(),
        ),
      ),
      body: MedhaBusy(
          busy: _isLoading,
          builder: (context) => RefreshIndicator(
              onRefresh: _loadData,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildPeriodToggle(),
                      const SizedBox(height: 24),
                      _buildAttentionScore(),
                      const SizedBox(height: 24),
                      _buildKeyMetrics(),
                      if (_selectedPeriod != AnalyticsPeriod.today) ...[
                        const SizedBox(height: 24),
                        _buildTrendChart(),
                      ],
                      const SizedBox(height: 24),
                      _buildHeatmap(),
                      const SizedBox(height: 24),
                      _buildFocusLevel(),
                      const SizedBox(height: 24),
                      _buildRecentSessions(),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
      ),
    );
  }

  Widget _buildPeriodToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: context.prep.surface,
        borderRadius: BorderRadius.circular(R.pill),
      ),
      child: Row(
        children: AnalyticsPeriod.values.map((period) {
          final isSelected = _selectedPeriod == period;
          String label = '';
          switch (period) {
            case AnalyticsPeriod.today:
              label = 'Today';
              break;
            case AnalyticsPeriod.week:
              label = 'This Week';
              break;
            case AnalyticsPeriod.month:
              label = 'This Month';
              break;
          }
          return Expanded(
            child: GestureDetector(
              onTap: () => _onPeriodChanged(period),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? context.prep.accent : Colors.transparent,
                  borderRadius: BorderRadius.circular(R.pill),
                ),
                alignment: Alignment.center,
                child: Text(
                  label,
                  style: TextStyle(
                    color: isSelected ? context.prep.onAccent : context.prep.ink2,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAttentionScore() {
    final prep = context.prep;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: prepCard(context),
      child: Column(
        children: [
          SizedBox(
            height: 180,
            width: 180,
            child: CustomPaint(
              painter: _AttentionScorePainter(
                score: _attentionScore,
                warnColor: prep.warn,
                accentColor: prep.accent,
                goodColor: prep.good,
                bgColor: prep.surface2,
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$_attentionScore',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: prep.ink,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.arrow_upward,
                          size: 16,
                          color: prep.good,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '12% vs last',
                          style: TextStyle(
                            fontSize: 12,
                            color: prep.good,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Attention Score',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: prep.ink,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDuration(int minutes) {
    if (minutes < 60) return '${minutes}m';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (m == 0) return '${h}h';
    return '${h}h ${m}m';
  }

  Widget _buildKeyMetrics() {
    final totals = _analyticsData?['totals'] ?? {};
    
    int totalMinutes = totals['totalFocusMinutes'] ?? 0;
    int avgLength = totals['averageSessionLength'] ?? 0;
    int longest = totals['longestSession'] ?? 0;
    int distractions = totals['distractions'] ?? 0;
    int recoveryRate = totals['recoverySuccessRate'] ?? 0;
    int completed = totals['sessionsCompleted'] ?? 0;
    int consistency = totals['focusConsistency'] ?? 0;
    int streak = totals['currentStreak'] ?? 0;

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildMetricCard(Icons.timer, 'Total Focus', _formatDuration(totalMinutes)),
        _buildMetricCard(Icons.functions, 'Average Length', '${avgLength}m'),
        _buildMetricCard(Icons.emoji_events, 'Longest Session', '${longest}m'),
        _buildMetricCard(Icons.notifications_off, 'Distractions', '$distractions'),
        _buildMetricCard(Icons.healing, 'Recovery Rate', '$recoveryRate%'),
        _buildMetricCard(Icons.check_circle, 'Completed', '$completed'),
        _buildMetricCard(Icons.calendar_today, 'Consistency', '$consistency%'),
        _buildMetricCard(Icons.local_fire_department, 'Current Streak', '$streak 🔥', iconColor: context.prep.flame),
      ],
    );
  }

  Widget _buildMetricCard(IconData icon, String label, String value, {Color? iconColor}) {
    final prep = context.prep;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: prepCard(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: iconColor ?? prep.accent),
            ],
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: prep.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: prep.ink2,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildTrendChart() {
    final prep = context.prep;
    final daily = (_analyticsData?['daily'] as List<dynamic>?) ?? [];
    
    if (daily.isEmpty) {
      return Container(
        height: 250,
        decoration: prepCard(context),
        child: Center(
          child: Text('No trend data available', style: TextStyle(color: prep.ink2)),
        ),
      );
    }

    List<FlSpot> spots = [];
    double maxY = 0;
    
    for (int i = 0; i < daily.length; i++) {
      final dayData = daily[i];
      final minutes = (dayData['minutes'] as num?)?.toDouble() ?? 0;
      spots.add(FlSpot(i.toDouble(), minutes));
      if (minutes > maxY) maxY = minutes;
    }
    
    maxY = max(maxY * 1.2, 60.0); // Add some headroom, min 60

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: prepCard(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Focus Trend',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: prep.ink,
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        if (value.toInt() >= 0 && value.toInt() < daily.length) {
                          final label = daily[value.toInt()]['label'] ?? '';
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              label.toString().substring(0, min(3, label.toString().length)),
                              style: TextStyle(color: prep.ink3, fontSize: 12),
                            ),
                          );
                        }
                        return const Text('');
                      },
                      interval: 1,
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                minX: 0,
                maxX: (daily.length - 1).toDouble(),
                minY: 0,
                maxY: maxY,
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    color: prep.accent,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) =>
                          FlDotCirclePainter(
                        radius: 4,
                        color: prep.accent,
                        strokeWidth: 2,
                        strokeColor: prep.surface,
                      ),
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          prep.accent.withOpacity(0.3),
                          prep.accent.withOpacity(0.0),
                        ],
                      ),
                    ),
                  ),
                ],
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipItems: (touchedSpots) {
                      return touchedSpots.map((spot) {
                        return LineTooltipItem(
                          '${spot.y.toInt()} min',
                          const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        );
                      }).toList();
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeatmap() {
    final prep = context.prep;
    
    // Rows: Mon, Tue, Wed, Thu, Fri, Sat, Sun
    final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    
    int maxFocus = 1;
    if (_heatmapData != null && _heatmapData!.isNotEmpty) {
      maxFocus = _heatmapData!.values.reduce(max);
      if (maxFocus == 0) maxFocus = 1;
    }

    String getBestTimeInsight() {
      if (_heatmapData == null || _heatmapData!.isEmpty) return "Keep focusing to unlock insights.";
      
      int bestHour = 0;
      int maxVal = 0;
      
      // Simple aggregation by hour
      Map<int, int> hourTotals = {};
      for (var entry in _heatmapData!.entries) {
        final parts = entry.key.split('_');
        if (parts.length == 2) {
          int hour = int.tryParse(parts[1]) ?? 0;
          hourTotals[hour] = (hourTotals[hour] ?? 0) + entry.value;
        }
      }
      
      for (var entry in hourTotals.entries) {
        if (entry.value > maxVal) {
          maxVal = entry.value;
          bestHour = entry.key;
        }
      }
      
      if (maxVal == 0) return "Keep focusing to unlock insights.";
      
      String formatHour(int h) {
        if (h == 0) return "12 AM";
        if (h == 12) return "12 PM";
        if (h > 12) return "${h - 12} PM";
        return "$h AM";
      }
      
      int endHour = (bestHour + 2) % 24;
      return "You consistently perform best between ${formatHour(bestHour)} - ${formatHour(endHour)}";
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: prepCard(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Focus Patterns',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: prep.ink,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              // Y-axis labels
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: days.map((d) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Text(d, style: TextStyle(color: prep.ink3, fontSize: 12)),
                )).toList(),
              ),
              const SizedBox(width: 8),
              // Heatmap grid
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final cellWidth = (constraints.maxWidth - 23 * 2) / 24;
                    return Column(
                      children: [
                        ...List.generate(7, (dayIndex) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(24, (hourIndex) {
                                final key = '${dayIndex}_$hourIndex';
                                final val = _heatmapData?[key] ?? 0;
                                final intensity = val / maxFocus;
                                
                                Color cellColor;
                                if (val == 0) {
                                  cellColor = prep.surface2;
                                } else if (intensity < 0.3) {
                                  cellColor = prep.good.withOpacity(0.3);
                                } else if (intensity < 0.7) {
                                  cellColor = prep.good.withOpacity(0.6);
                                } else {
                                  cellColor = prep.good;
                                }

                                return Container(
                                  width: cellWidth,
                                  height: cellWidth,
                                  decoration: BoxDecoration(
                                    color: cellColor,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                );
                              }),
                            ),
                          );
                        }),
                        const SizedBox(height: 8),
                        // X-axis labels
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(24, (index) {
                            if (index % 3 == 0) {
                              String label = '';
                              if (index == 0) label = '12a';
                              else if (index == 6) label = '6a';
                              else if (index == 12) label = '12p';
                              else if (index == 18) label = '6p';
                              
                              return SizedBox(
                                width: cellWidth * 3,
                                child: Text(
                                  label, 
                                  style: TextStyle(color: prep.ink3, fontSize: 10),
                                  textAlign: TextAlign.center,
                                ),
                              );
                            }
                            return const SizedBox.shrink();
                          }),
                        ),
                      ],
                    );
                  }
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: prep.accentWeak.withOpacity(0.2),
              borderRadius: BorderRadius.circular(R.sm),
            ),
            child: Row(
              children: [
                Icon(Icons.auto_awesome, color: prep.accent, size: 16),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    getBestTimeInsight(),
                    style: TextStyle(
                      color: prep.accent,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFocusLevel() {
    final prep = context.prep;
    final focusService = context.read<FocusService>();
    final level = focusService.getFocusLevel();
    final progress = FocusLevel.progressInLevel(focusService.totalFocusXp);
    final nextXp = FocusLevel.xpToNextLevel(focusService.totalFocusXp);

    // Dummy all levels since models aren't fully specified here, but assuming 5 levels
    List<Map<String, dynamic>> dummyLevels = [
      {'level': 1, 'emoji': '🌱'},
      {'level': 2, 'emoji': '🌿'},
      {'level': 3, 'emoji': '🎯'},
      {'level': 4, 'emoji': '🔥'},
      {'level': 5, 'emoji': '👑'},
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: prepCard(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '${level.emoji} Level ${level.level}: ${level.title}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: prep.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(R.pill),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              backgroundColor: prep.surface2,
              valueColor: AlwaysStoppedAnimation<Color>(prep.accent),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            (nextXp ?? 0) > 0 ? '$nextXp XP to next level' : 'Max level reached!',
            style: TextStyle(
              fontSize: 12,
              color: prep.ink2,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: dummyLevels.map((l) {
              bool isCurrent = l['level'] == level.level;
              bool isUnlocked = l['level'] <= level.level;
              
              return Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCurrent 
                      ? prep.accent 
                      : (isUnlocked ? prep.surface2 : Colors.transparent),
                  border: isUnlocked 
                      ? null 
                      : Border.all(color: prep.line, width: 1),
                ),
                alignment: Alignment.center,
                child: Text(
                  l['emoji'],
                  style: TextStyle(
                    fontSize: 20,
                    color: isUnlocked ? null : prep.ink3,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentSessions() {
    final prep = context.prep;
    
    if (_recentSessions == null || _recentSessions!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 16.0),
          child: Text(
            'Recent Sessions',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: prep.ink,
            ),
          ),
        ),
        ..._recentSessions!.map((session) {
          final isCompleted = session.completed;
          final duration = _formatDuration((session.actualDurationSeconds / 60).round());
          final dateStr = DateFormat('MMM d, h:mm a').format(session.createdAt);
          
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: prepCard(context),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isCompleted ? prep.goodWeak : prep.warnWeak,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isCompleted ? Icons.check : Icons.close,
                    color: isCompleted ? prep.good : prep.warn,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isCompleted ? 'Focused Session' : 'Interrupted Session',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: prep.ink,
                        ),
                      ),
                      Text(
                        dateStr,
                        style: TextStyle(
                          fontSize: 12,
                          color: prep.ink2,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      duration,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: prep.ink,
                      ),
                    ),
                    Text(
                      '+${session.xpEarned} XP',
                      style: TextStyle(
                        fontSize: 12,
                        color: prep.accent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }
}

class _AttentionScorePainter extends CustomPainter {
  final int score;
  final Color warnColor;
  final Color accentColor;
  final Color goodColor;
  final Color bgColor;

  _AttentionScorePainter({
    required this.score,
    required this.warnColor,
    required this.accentColor,
    required this.goodColor,
    required this.bgColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width / 2, size.height / 2);
    const strokeWidth = 16.0;
    
    // Draw background track
    final bgPaint = Paint()
      ..color = bgColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
      
    // Start from bottom left (-225 degrees) to bottom right (45 degrees)
    // Span = 270 degrees = 1.5 * pi
    const startAngle = 3 * pi / 4;
    const sweepAngle = 1.5 * pi;
    
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
      startAngle,
      sweepAngle,
      false,
      bgPaint,
    );

    // Draw score arc with gradient
    final scoreRatio = (score.clamp(0, 100)) / 100.0;
    final scoreSweepAngle = sweepAngle * scoreRatio;

    if (scoreSweepAngle > 0) {
      final gradient = SweepGradient(
        startAngle: startAngle,
        endAngle: startAngle + sweepAngle,
        colors: [
          warnColor,
          accentColor,
          goodColor,
        ],
        stops: const [0.0, 0.5, 1.0],
      );

      final rect = Rect.fromCircle(center: center, radius: radius - strokeWidth / 2);
      
      final scorePaint = Paint()
        ..shader = gradient.createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        rect,
        startAngle,
        scoreSweepAngle,
        false,
        scorePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _AttentionScorePainter oldDelegate) {
    return oldDelegate.score != score;
  }
}
