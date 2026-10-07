import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/content_cards.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

  int _studyStartHour = 18; // default 6 PM (18:00)
  int _studyDurationHours = 2; // default 2 hours
  String _alertStyle = 'Aggressive (Streak Keepers)'; // default

  @override
  void initState() {
    super.initState();
    _loadSavedStrategySettings();
  }

  Future<void> _loadSavedStrategySettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _selectedPriority = prefs.getString('strategy_priority') ?? 'Balanced Verbal Anchor';
      _quantTimeRatio = prefs.getDouble('strategy_quant_ratio') ?? 0.40;
      _reasoningTimeRatio = prefs.getDouble('strategy_reasoning_ratio') ?? 0.25;
      _verbalTimeRatio = prefs.getDouble('strategy_verbal_ratio') ?? 0.20;
      _generalTimeRatio = prefs.getDouble('strategy_general_ratio') ?? 0.15;
      _enableSkipThresholds = prefs.getBool('strategy_skip_thresholds') ?? true;
      _studyStartHour = prefs.getInt('strategy_study_start_hour') ?? 18;
      _studyDurationHours = prefs.getInt('strategy_study_duration') ?? 2;
      _alertStyle = prefs.getString('strategy_alert_style') ?? 'Aggressive (Streak Keepers)';
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;

    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        title: Text(
          'Tactical Strategy Hub',
          style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: c.ink),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(Gap.pad),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Core Psychological Strategy Blueprints
            Text(
              'Section Prioritization Models',
              style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'Optimize cross-subject attempt momentum during active sprints.',
              style: TextStyle(color: c.ink2, fontSize: 12),
            ),
            const SizedBox(height: 16),

            _buildPriorityTierCard(
              title: 'Aggressive Quant Sweep',
              sequence: 'Quant (35m) → Reasoning (12m) → Verbal (8m) → Awareness (5m)',
              desc: 'Front-loads cognitive fatigue onto deep quantitative items first.',
              badgeColor: c.accent,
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
              badgeColor: c.accent,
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
              badgeColor: c.warn,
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
                  style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  '60 Mins Total',
                  style: TextStyle(color: c.accent, fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Dynamic time budgets recalculated against real-time accuracy indexes.',
              style: TextStyle(color: c.ink2, fontSize: 12),
            ),
            const SizedBox(height: 16),

            GlassCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  _buildTimeSliderRow('Quantitative', _quantTimeRatio, c.accent),
                  const SizedBox(height: 12),
                  _buildTimeSliderRow('Logical Reasoning', _reasoningTimeRatio, c.warn),
                  const SizedBox(height: 12),
                  _buildTimeSliderRow('Verbal Ability', _verbalTimeRatio, c.accent),
                  const SizedBox(height: 12),
                  _buildTimeSliderRow('General Awareness', _generalTimeRatio, c.ink3),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Attempt Pacing & Skip Limits
            Text(
              'Psychological Pacing Mechanics',
              style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            GlassCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  SwitchListTile(
                    value: _enableSkipThresholds,
                    onChanged: (val) => setState(() => _enableSkipThresholds = val),
                    title: Text('Strict Skip Boundaries', style: TextStyle(color: c.ink, fontSize: 14, fontWeight: FontWeight.bold)),
                    subtitle: Text('Auto-alerts if single question runtime drifts past 45s cutoff.', style: TextStyle(color: c.ink2, fontSize: 11)),
                    activeTrackColor: c.accent,
                    contentPadding: EdgeInsets.zero,
                  ),
                  Divider(color: c.line),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Target Accuracy Core', style: TextStyle(color: c.ink2, fontSize: 13)),
                        Text('88% - 92% Baseline', style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  Divider(color: c.line),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Endgame Review Buffer', style: TextStyle(color: c.ink2, fontSize: 13)),
                        Text('Final 3 Mins Lock', style: TextStyle(color: c.warn, fontSize: 13, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Reminders & Study Slots Settings
            Text(
              'Reminders & Study Slots',
              style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'Customize your active study hours and memory streak notifications.',
              style: TextStyle(color: c.ink2, fontSize: 12),
            ),
            const SizedBox(height: 12),

            GlassCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Preferred Start Time', style: TextStyle(color: c.ink2, fontSize: 13)),
                      DropdownButton<int>(
                        value: _studyStartHour,
                        dropdownColor: c.surface,
                        style: TextStyle(color: c.ink, fontWeight: FontWeight.bold, fontSize: 13),
                        underline: const SizedBox(),
                        items: List.generate(24, (index) {
                          final label = index == 0
                              ? '12:00 AM'
                              : index == 12
                                  ? '12:00 PM'
                                  : index > 12
                                      ? '${index - 12}:00 PM'
                                      : '$index:00 AM';
                          return DropdownMenuItem(
                            value: index,
                            child: Text(label),
                          );
                        }),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _studyStartHour = val);
                          }
                        },
                      ),
                    ],
                  ),
                  Divider(color: c.line),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Daily Study Duration', style: TextStyle(color: c.ink2, fontSize: 13)),
                      DropdownButton<int>(
                        value: _studyDurationHours,
                        dropdownColor: c.surface,
                        style: TextStyle(color: c.ink, fontWeight: FontWeight.bold, fontSize: 13),
                        underline: const SizedBox(),
                        items: List.generate(6, (index) {
                          final hours = index + 1;
                          return DropdownMenuItem(
                            value: hours,
                            child: Text('$hours Hour${hours > 1 ? 's' : ''}'),
                          );
                        }),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _studyDurationHours = val);
                          }
                        },
                      ),
                    ],
                  ),
                  Divider(color: c.line),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Alert Notification Style', style: TextStyle(color: c.ink2, fontSize: 13)),
                      DropdownButton<String>(
                        value: _alertStyle,
                        dropdownColor: c.surface,
                        style: TextStyle(color: c.ink, fontWeight: FontWeight.bold, fontSize: 13),
                        underline: const SizedBox(),
                        items: const [
                          DropdownMenuItem(
                            value: 'Aggressive (Streak Keepers)',
                            child: Text('Aggressive 🔥'),
                          ),
                          DropdownMenuItem(
                            value: 'Balanced',
                            child: Text('Balanced ⚖️'),
                          ),
                          DropdownMenuItem(
                            value: 'Silent / Disabled',
                            child: Text('Silent 📕'),
                          ),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _alertStyle = val);
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Persistence activation button
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () async {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setString('strategy_priority', _selectedPriority);
                  await prefs.setDouble('strategy_quant_ratio', _quantTimeRatio);
                  await prefs.setDouble('strategy_reasoning_ratio', _reasoningTimeRatio);
                  await prefs.setDouble('strategy_verbal_ratio', _verbalTimeRatio);
                  await prefs.setDouble('strategy_general_ratio', _generalTimeRatio);
                  await prefs.setBool('strategy_skip_thresholds', _enableSkipThresholds);
                  await prefs.setInt('strategy_study_start_hour', _studyStartHour);
                  await prefs.setInt('strategy_study_duration', _studyDurationHours);
                  await prefs.setString('strategy_alert_style', _alertStyle);

                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Row(
                          children: [
                            const Icon(Icons.check_circle, color: Colors.white, size: 18),
                            const SizedBox(width: 8),
                            Text('Strategy & Reminders saved successfully!', style: const TextStyle(fontSize: 12)),
                          ],
                        ),
                        backgroundColor: c.accent,
                        behavior: SnackBarBehavior.floating,
                        duration: const Duration(seconds: 2),
                      ),
                    );
                    context.pop();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: c.accent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                ),
                child: const Text(
                  'SAVE & ACTIVATE STRATEGY',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.1),
                ),
              ),
            ),

            const SizedBox(height: Gap.pad * 2),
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
    final c = context.prep;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: isSelected ? badgeColor.withOpacity(0.12) : c.surface,
          borderRadius: BorderRadius.circular(R.card),
          border: Border.all(color: isSelected ? badgeColor : c.line, width: isSelected ? 1.5 : 1.0),
        ),
        child: Padding(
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
                        color: isSelected ? badgeColor : c.ink3,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        title,
                        style: TextStyle(color: isSelected ? c.ink : c.ink2, fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  if (isSelected)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: badgeColor.withOpacity(0.2), borderRadius: BorderRadius.circular(4)),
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
                style: TextStyle(color: c.ink2, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeSliderRow(String label, double ratio, Color barColor) {
    final c = context.prep;
    final int minutes = (ratio * 60).round();

    return Row(
      children: [
        Expanded(
          flex: 4,
          child: Text(label, style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.bold)),
        ),
        Expanded(
          flex: 5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: ratio,
              backgroundColor: c.bg2,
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
