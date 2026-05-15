import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class StrategyScreen extends StatefulWidget {
  const StrategyScreen({super.key});

  @override
  State<StrategyScreen> createState() => _StrategyScreenState();
}

class _StrategyScreenState extends State<StrategyScreen> {
  // Configured local simulation state variables
  String _selectedPriority = 'Balanced Verbal Anchor';
  double _quantTimeRatio = 0.40;
  double _reasoningTimeRatio = 0.25;
  double _verbalTimeRatio = 0.20;
  double _generalTimeRatio = 0.15;
  bool _enableSkipThresholds = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text('Tactical Strategy Hub', style: DesignSystem.interFont.copyWith(fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignSystem.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Core Psychological Strategy Blueprints
            Text(
              'Section Prioritization Models',
              style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Optimize cross-subject attempt momentum during active sprints.',
              style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12),
            ),
            const SizedBox(height: 16),

            _buildPriorityTierCard(
              title: 'Aggressive Quant Sweep',
              sequence: 'Quant (35m) → Reasoning (12m) → Verbal (8m) → Awareness (5m)',
              desc: 'Front-loads cognitive fatigue onto deep quantitative items first.',
              badgeColor: DesignSystem.accent,
              isSelected: _selectedPriority == 'Aggressive Quant Sweep',
              onTap: () => setState(() {
                _selectedPriority = 'Aggressive Quant Sweep';
                _quantTimeRatio = 0.50;
                _reasoningTimeRatio = 0.20;
                _verbalTimeRatio = 0.18;
                _generalTimeRatio = 0.12;
              }),
            ),

            _buildPriorityTierCard(
              title: 'Balanced Verbal Anchor',
              sequence: 'Verbal (10m) → Awareness (5m) → Reasoning (15m) → Quant (30m)',
              desc: 'Locks in rapid early scoring bands before hitting complex sequences.',
              badgeColor: DesignSystem.primary,
              isSelected: _selectedPriority == 'Balanced Verbal Anchor',
              onTap: () => setState(() {
                _selectedPriority = 'Balanced Verbal Anchor';
                _quantTimeRatio = 0.40;
                _reasoningTimeRatio = 0.25;
                _verbalTimeRatio = 0.20;
                _generalTimeRatio = 0.15;
              }),
            ),

            _buildPriorityTierCard(
              title: 'High-Speed Logic Sweep',
              sequence: 'Reasoning (18m) → Verbal (12m) → Quant (25m) → Awareness (5m)',
              desc: 'Capitalizes on spatial deductive accuracy baseline immediately.',
              badgeColor: DesignSystem.warning,
              isSelected: _selectedPriority == 'High-Speed Logic Sweep',
              onTap: () => setState(() {
                _selectedPriority = 'High-Speed Logic Sweep';
                _quantTimeRatio = 0.35;
                _reasoningTimeRatio = 0.30;
                _verbalTimeRatio = 0.22;
                _generalTimeRatio = 0.13;
              }),
            ),

            const SizedBox(height: 32),

            // Optimized Time Allocation Mechanics
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Optimized Time Allocations',
                  style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  '60 Mins Total',
                  style: TextStyle(color: DesignSystem.accent, fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              'Dynamic time budgets recalculated against real-time accuracy indexes.',
              style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12),
            ),
            const SizedBox(height: 16),

            GlassCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  _buildTimeSliderRow('Quantitative', _quantTimeRatio, DesignSystem.accent),
                  const SizedBox(height: 12),
                  _buildTimeSliderRow('Logical Reasoning', _reasoningTimeRatio, DesignSystem.warning),
                  const SizedBox(height: 12),
                  _buildTimeSliderRow('Verbal Ability', _verbalTimeRatio, DesignSystem.primary),
                  const SizedBox(height: 12),
                  _buildTimeSliderRow('General Awareness', _generalTimeRatio, Colors.white54),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Attempt Pacing & Skip Limits
            Text(
              'Psychological Pacing Mechanics',
              style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            GlassCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  SwitchListTile(
                    value: _enableSkipThresholds,
                    onChanged: (val) => setState(() => _enableSkipThresholds = val),
                    title: const Text('Strict Skip Boundaries', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                    subtitle: const Text('Auto-alerts if single question runtime drifts past 45s cutoff.', style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 11)),
                    activeTrackColor: DesignSystem.accent,
                    contentPadding: EdgeInsets.zero,
                  ),
                  const Divider(color: Colors.white10),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Target Accuracy Core', style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 13)),
                        Text('88% - 92% Baseline', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  const Divider(color: Colors.white10),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Endgame Review Buffer', style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 13)),
                        Text('Final 3 Mins Lock', style: TextStyle(color: DesignSystem.warning, fontSize: 13, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Persistence activation button
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: [
                          const Icon(Icons.check_circle, color: Colors.white, size: 18),
                          const SizedBox(width: 8),
                          Text('Strategy initialized: $_selectedPriority', style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                      backgroundColor: DesignSystem.accent,
                      behavior: SnackBarBehavior.floating,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                  context.pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: DesignSystem.accent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text(
                  'SAVE & ACTIVATE STRATEGY',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.1),
                ),
              ),
            ),

            const SizedBox(height: DesignSystem.padding * 2),
          ],
        ),
      ),
    );
  }

  Widget _buildPriorityTierCard({
    required String title,
    required String sequence,
    required String desc,
    required Color badgeColor,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: isSelected ? badgeColor.withValues(alpha: 0.1) : Colors.white.withValues(alpha: 0.02),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? badgeColor : Colors.white10, width: isSelected ? 1.5 : 1.0),
        ),
        child: GlassCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                        color: isSelected ? badgeColor : Colors.white38,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        title,
                        style: TextStyle(color: isSelected ? Colors.white : Colors.white70, fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  if (isSelected)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: badgeColor.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(4)),
                      child: Text('ACTIVE TIER', style: TextStyle(color: badgeColor, fontSize: 8, fontWeight: FontWeight.bold)),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                sequence,
                style: TextStyle(color: badgeColor, fontSize: 11, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                desc,
                style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeSliderRow(String label, double ratio, Color barColor) {
    final int minutes = (ratio * 60).round();

    return Row(
      children: [
        Expanded(
          flex: 4,
          child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
        ),
        Expanded(
          flex: 5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: ratio,
              backgroundColor: Colors.white.withValues(alpha: 0.05),
              color: barColor,
              minHeight: 6,
            ),
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 50,
          child: Text(
            '$minutes Mins',
            textAlign: TextAlign.right,
            style: TextStyle(color: barColor, fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
