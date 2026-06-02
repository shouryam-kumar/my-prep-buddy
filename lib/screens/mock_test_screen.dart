import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class MockTestScreen extends StatefulWidget {
  const MockTestScreen({super.key});

  @override
  State<MockTestScreen> createState() => _MockTestScreenState();
}

class _MockTestScreenState extends State<MockTestScreen> {
  // Custom Engine State
  String _customSubject = 'All Subjects';
  String _customTag = 'SSC CGL 2025';
  int _customCount = 25;
  int _customTime = 15;

  final List<String> _subjects = [
    'Quantitative Aptitude', 
    'Logical Reasoning', 
    'English Language', 
    'General Awareness'
  ];

  final List<String> _tags = [
    'All (Global Pool)',
    'SSC CGL 2025',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text('Simulation Engine', style: DesignSystem.interFont.copyWith(fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(DesignSystem.padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // SECTION 1: STRICT EXAM SIMULATORS
              _buildSectionHeader('Official Exam Patterns', 'Strict endurance runs following actual exam guidelines.'),
              const SizedBox(height: 16),
              _buildStrictCard(
                title: 'Full-Length Sprint',
                details: '100 Qs • 60 Mins',
                icon: Icons.public,
                onTap: () => _launchStrictSimulation(isFull: true),
              ),
              const SizedBox(height: 12),
              _buildStrictCard(
                title: 'Sectional Sprint',
                details: '25 Qs • 15 Mins',
                icon: Icons.pie_chart_outline,
                onTap: () => _showSectionalSubjectPicker(),
              ),
              
              const SizedBox(height: 40),

              // SECTION 2: CUSTOM PRACTICE ENGINE
              _buildSectionHeader('Custom Practice Engine', 'Build flexible sprint sets to target specific weaknesses.'),
              const SizedBox(height: 16),
              
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.02),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Subject Scope
                    Text(
                      'Target Subject',
                      style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _buildSubjectChip('All Subjects'),
                        ..._subjects.map((sub) => _buildSubjectChip(sub)).toList(),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Source Pool Selection
                    Text(
                      'Source Pool',
                      style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _tags.map((tag) => _buildTagChip(tag)).toList(),
                    ),

                    const SizedBox(height: 32),

                    // Custom Volume Slider
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Question Volume',
                          style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '$_customCount Qs',
                          style: const TextStyle(color: DesignSystem.primary, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    SliderTheme(
                      data: SliderThemeData(
                        activeTrackColor: DesignSystem.primary,
                        inactiveTrackColor: Colors.white10,
                        thumbColor: Colors.white,
                        overlayColor: DesignSystem.primary.withValues(alpha: 0.2),
                        trackHeight: 6,
                      ),
                      child: Slider(
                        value: _customCount.toDouble(),
                        min: 10,
                        max: 100,
                        divisions: 9,
                        onChanged: (val) => setState(() => _customCount = val.toInt()),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Time Available Slider
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Time Available',
                          style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '$_customTime Mins',
                          style: const TextStyle(color: DesignSystem.accent, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    SliderTheme(
                      data: SliderThemeData(
                        activeTrackColor: DesignSystem.accent,
                        inactiveTrackColor: Colors.white10,
                        thumbColor: Colors.white,
                        overlayColor: DesignSystem.accent.withValues(alpha: 0.2),
                        trackHeight: 6,
                      ),
                      child: Slider(
                        value: _customTime.toDouble(),
                        min: 5,
                        max: 120,
                        divisions: 23,
                        onChanged: (val) => setState(() => _customTime = val.toInt()),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Launch Custom Button
                    SizedBox(
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: _launchCustomSimulation,
                        icon: const Icon(Icons.tune, color: Colors.white, size: 18),
                        label: const Text('GENERATE CUSTOM SET', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: DesignSystem.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildStrictCard({required String title, required String details, required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: DesignSystem.primary.withValues(alpha: 0.15), shape: BoxShape.circle),
              child: Icon(icon, color: DesignSystem.primary, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    details,
                    style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.chevron_right, color: Colors.white, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubjectChip(String subject) {
    final isSelected = _customSubject == subject;
    return GestureDetector(
      onTap: () => setState(() => _customSubject = subject),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? DesignSystem.primary.withValues(alpha: 0.15) : Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? DesignSystem.primary : Colors.white10,
          ),
        ),
        child: Text(
          subject,
          style: TextStyle(
            color: isSelected ? DesignSystem.primary : Colors.white54,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildTagChip(String tag) {
    final isSelected = _customTag == tag;
    return GestureDetector(
      onTap: () => setState(() => _customTag = tag),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white.withValues(alpha: 0.1) : Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.white : Colors.white10,
          ),
        ),
        child: Text(
          tag,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white54,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  void _showSectionalSubjectPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: DesignSystem.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Select Sectional Subject',
              style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Launch a strict 25 Question / 15 Minute sprint.',
              style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12),
            ),
            const SizedBox(height: 24),
            ..._subjects.map((sub) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                onTap: () {
                  Navigator.pop(ctx);
                  _launchStrictSimulation(isFull: false, subject: sub);
                },
                tileColor: Colors.white.withValues(alpha: 0.03),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                title: Text(sub, style: const TextStyle(color: Colors.white, fontSize: 14)),
                trailing: const Icon(Icons.chevron_right, color: Colors.white54),
              ),
            )),
          ],
        ),
      ),
    );
  }

  void _launchStrictSimulation({required bool isFull, String? subject}) {
    context.push(
      '/tests/live-test', 
      extra: {
        'title': isFull ? 'Official Full Mock' : '$subject Sectional',
        'questionCount': isFull ? 100 : 25,
        'timeLimit': isFull ? 60 : 15,
        'subject': isFull ? null : subject, // Null subject means all subjects
        'strategy': 'Balanced Precision',
        'tag': 'SSC CGL 2025', // Default strict mocks to the official tag
      }
    );
  }

  void _launchCustomSimulation() {
    final actualTag = _customTag == 'All (Global Pool)' ? null : _customTag;
    final actualSubject = _customSubject == 'All Subjects' ? null : _customSubject;

    context.push(
      '/tests/live-test', 
      extra: {
        'title': 'Custom Practice Set',
        'questionCount': _customCount,
        'timeLimit': _customTime,
        'subject': actualSubject,
        'strategy': 'Aggressive Attempt',
        'tag': actualTag,
      }
    );
  }
}
