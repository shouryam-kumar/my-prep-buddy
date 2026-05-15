import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/models/topic.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> with SingleTickerProviderStateMixin {
  int _selectedTabIndex = 0;
  late AnimationController _animController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this, 
      duration: const Duration(milliseconds: 800),
    )..forward();
    
    _scaleAnimation = CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text('Mastery Analytics', style: DesignSystem.interFont.copyWith(fontSize: 18, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Custom Visual Tab Selector
            _buildTabSelector(),
            const SizedBox(height: DesignSystem.gap),
            
            // Dynamic Scrollable Dashboard Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: DesignSystem.padding),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  child: _buildSelectedTabView(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabSelector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: DesignSystem.padding),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: DesignSystem.surface.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          _buildTabButton('Overview', 0),
          _buildTabButton('Subjects', 1),
          _buildTabButton('Velocity', 2),
        ],
      ),
    );
  }

  Widget _buildTabButton(String title, int index) {
    final isSelected = _selectedTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTabIndex = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? DesignSystem.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : DesignSystem.onSurfaceVariant,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSelectedTabView() {
    switch (_selectedTabIndex) {
      case 1:
        return _buildSubjectsDrilldownView();
      case 2:
        return _buildVelocityView();
      default:
        return _buildOverviewView();
    }
  }

  // ==========================================
  // TAB 1: READINESS OVERVIEW
  // ==========================================
  Widget _buildOverviewView() {
    return Column(
      key: const ValueKey('overview'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Premium Core Readiness Ring Indicator
        ScaleTransition(
          scale: _scaleAnimation,
          child: GlassCard(
            padding: const EdgeInsets.all(24),
            borderColor: DesignSystem.accent.withValues(alpha: 0.3),
            child: Column(
              children: [
                Text('EXAM READINESS INDEX', style: TextStyle(color: DesignSystem.accent.withValues(alpha: 0.8), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                const SizedBox(height: 16),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 140,
                      height: 140,
                      child: CircularProgressIndicator(
                        value: 0.78,
                        strokeWidth: 12,
                        backgroundColor: Colors.white.withValues(alpha: 0.05),
                        color: DesignSystem.accent,
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '78%',
                          style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                        ),
                        const Text('Mastered', style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 11)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildSubMetric('Target', '85%'),
                    Container(width: 1, height: 24, color: Colors.white10),
                    _buildSubMetric('Pace', '+3.2% /wk'),
                    Container(width: 1, height: 24, color: Colors.white10),
                    _buildSubMetric('Questions', '1,240'),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: DesignSystem.padding),

        // Actionable Weakness Tray
        Text('Critical Weaknesses', style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: DesignSystem.gap),
        _buildActionableWeaknessCard(
          title: 'Logical Reasoning: Puzzles',
          accuracy: '42%',
          priorityColor: DesignSystem.error,
          onTap: () => _launchTargetedDrill('Grid Puzzles', '22222222-2222-2222-2222-000000000002'),
        ),
        _buildActionableWeaknessCard(
          title: 'Quantitative: Number System',
          accuracy: '58%',
          priorityColor: DesignSystem.warning,
          onTap: () => _launchTargetedDrill('Number System', '11111111-1111-1111-1111-000000000001'),
        ),
        const SizedBox(height: DesignSystem.padding),

        // Predicted Score Band
        GlassCard(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: DesignSystem.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.analytics, color: DesignSystem.primary),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Projected Tier', style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12)),
                    const SizedBox(height: 2),
                    Text('Top 5% Percentile Band', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const Text('165 - 172', style: TextStyle(color: DesignSystem.accent, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Dedicated Strategy Layer Hub Launcher
        GlassCard(
          padding: const EdgeInsets.all(16),
          borderColor: DesignSystem.accent,
          onTap: () => context.push('/analytics/strategy'),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: DesignSystem.accent.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.psychology_alt, color: DesignSystem.accent),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('TACTICAL STRATEGY HUB', style: TextStyle(color: DesignSystem.accent, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
                    const SizedBox(height: 2),
                    const Text('Configure section priority & pacing buffers.', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: DesignSystem.accent, size: 14),
            ],
          ),
        ),
        const SizedBox(height: DesignSystem.padding),
      ],
    );
  }

  Widget _buildSubMetric(String label, String val) {
    return Column(
      children: [
        Text(val, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 10)),
      ],
    );
  }

  Widget _buildActionableWeaknessCard({required String title, required String accuracy, required Color priorityColor, required VoidCallback onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        borderColor: priorityColor.withValues(alpha: 0.3),
        child: Row(
          children: [
            Container(
              width: 10,
              height: 40,
              decoration: BoxDecoration(color: priorityColor, borderRadius: BorderRadius.circular(5)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text('Current Accuracy: $accuracy', style: TextStyle(color: priorityColor, fontSize: 11, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: priorityColor.withValues(alpha: 0.15),
                foregroundColor: priorityColor,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: priorityColor.withValues(alpha: 0.4))),
              ),
              child: const Text('REMEDY', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  // Helper integration firing targeted drills
  void _launchTargetedDrill(String topicName, String topicId) {
    final targetTopic = Topic(id: topicId, name: topicName, description: 'Targeted Analytics Handoff Recovery Drill');
    context.push('/practice/active', extra: targetTopic);
  }

  // ==========================================
  // TAB 2: SUBJECTS DRILLDOWN
  // ==========================================
  Widget _buildSubjectsDrilldownView() {
    return Column(
      key: const ValueKey('subjects'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Curriculum Progress Tracks', style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: DesignSystem.gap),
        _buildSubjectTrackMeter('Quantitative Aptitude', 0.82, DesignSystem.accent),
        _buildSubjectTrackMeter('Logical Reasoning', 0.45, DesignSystem.warning),
        _buildSubjectTrackMeter('Verbal & English', 0.91, DesignSystem.primary),
        const SizedBox(height: DesignSystem.padding),
        
        Text('Recent Completion Flow', style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: DesignSystem.gap),
        GlassCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _buildTimelineRow('Geometry Basics', 'Mastered • 100%', DesignSystem.accent, isFirst: true),
              _buildTimelineRow('Syllogisms Logic', 'Reviewed • 70%', DesignSystem.primary),
              _buildTimelineRow('Scheduling Puzzles', 'Critical Gap • 30%', DesignSystem.error, isLast: true),
            ],
          ),
        ),
        const SizedBox(height: DesignSystem.padding),
      ],
    );
  }

  Widget _buildSubjectTrackMeter(String title, double progress, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                const Spacer(),
                Text('${(progress * 100).toInt()}%', style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Stack(
                children: [
                  Container(height: 8, color: Colors.white.withValues(alpha: 0.05)),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOutCubic,
                    height: 8,
                    width: (MediaQuery.of(context).size.width - 96) * progress,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: [BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 4)],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineRow(String title, String status, Color dotColor, {bool isFirst = false, bool isLast = false}) {
    return ListTile(
      leading: Column(
        children: [
          Container(width: 2, height: isFirst ? 0 : 12, color: Colors.white10),
          Container(width: 10, height: 10, decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle)),
          Expanded(child: Container(width: 2, color: isLast ? Colors.transparent : Colors.white10)),
        ],
      ),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
      subtitle: Text(status, style: TextStyle(color: dotColor, fontSize: 11)),
      dense: true,
      minLeadingWidth: 16,
    );
  }

  // ==========================================
  // TAB 3: VELOCITY & EFFICIENCY
  // ==========================================
  Widget _buildVelocityView() {
    return Column(
      key: const ValueKey('velocity'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: _buildVelocityTile('Avg Speed', '42s', 'Optimal pace')),
            const SizedBox(width: DesignSystem.gap),
            Expanded(child: _buildVelocityTile('Streak Ratio', '4.2x', 'Highly consistent')),
          ],
        ),
        const SizedBox(height: DesignSystem.gap),
        GlassCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Cognitive Stamina Index', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 4),
              const Text('Performance drift over standard 60-min continuous mock sprints.', style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 11)),
              const SizedBox(height: 24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStaminaBar('0-15m', 0.95, DesignSystem.accent),
                  _buildStaminaBar('15-30m', 0.90, DesignSystem.accent),
                  _buildStaminaBar('30-45m', 0.85, DesignSystem.primary),
                  _buildStaminaBar('45-60m', 0.65, DesignSystem.warning),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: DesignSystem.padding),
      ],
    );
  }

  Widget _buildVelocityTile(String title, String val, String subtitle) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 11)),
          const SizedBox(height: 8),
          Text(val, style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(color: DesignSystem.accent, fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildStaminaBar(String label, double heightRatio, Color color) {
    return Column(
      children: [
        Text('${(heightRatio * 100).toInt()}%', style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          width: 24,
          height: 100 * heightRatio,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 10)),
      ],
    );
  }
}
