import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

final List<String> _globalSubjects = [
  'Quantitative Aptitude', 
  'Logical Reasoning', 
  'English Language', 
  'General Awareness'
];

final List<String> _globalTags = [
  'All (Global Pool)',
  'SSC CGL 2025',
];

class OfficialPatternsTab extends StatelessWidget {
  const OfficialPatternsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(Gap.pad),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSectionHeader(context, 'Official Exam Patterns', 'Strict endurance runs following actual exam guidelines.'),
          const SizedBox(height: 16),
          _buildStrictCard(
            context: context,
            title: 'Full-Length Sprint',
            details: '100 Qs • 60 Mins',
            icon: Icons.public,
            onTap: () => _launchStrictSimulation(context, isFull: true),
          ),
          const SizedBox(height: 12),
          _buildStrictCard(
            context: context,
            title: 'Sectional Sprint',
            details: '25 Qs • 15 Mins',
            icon: Icons.pie_chart_outline,
            onTap: () => _showSectionalSubjectPicker(context),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, String subtitle) {
    final c = context.prep;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(color: c.ink2, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildStrictCard({required BuildContext context, required String title, required String details, required IconData icon, required VoidCallback onTap}) {
    final c = context.prep;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(R.card),
          border: Border.all(color: c.line),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: c.accentWeak, shape: BoxShape.circle),
              child: Icon(icon, color: c.accent, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(color: c.ink, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    details,
                    style: TextStyle(color: c.ink2, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: c.bg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.chevron_right, color: c.ink, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  void _showSectionalSubjectPicker(BuildContext context) {
    final c = context.prep;
    showModalBottomSheet(
      context: context,
      backgroundColor: c.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Select Sectional Subject',
              style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Launch a strict 25 Question / 15 Minute sprint.',
              style: TextStyle(color: c.ink2, fontSize: 12),
            ),
            const SizedBox(height: 24),
            ..._globalSubjects.map((sub) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                onTap: () {
                  Navigator.pop(ctx);
                  _launchStrictSimulation(context, isFull: false, subject: sub);
                },
                tileColor: c.surface2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                title: Text(sub, style: TextStyle(color: c.ink, fontSize: 14)),
                trailing: Icon(Icons.chevron_right, color: c.ink3),
              ),
            )),
          ],
        ),
      ),
    );
  }

  void _launchStrictSimulation(BuildContext context, {required bool isFull, String? subject}) {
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
}

class CustomEngineTab extends StatefulWidget {
  const CustomEngineTab({super.key});

  @override
  State<CustomEngineTab> createState() => _CustomEngineTabState();
}

class _CustomEngineTabState extends State<CustomEngineTab> {
  String _customSubject = 'All Subjects';
  String _customTag = 'SSC CGL 2025';
  int _customCount = 25;
  int _customTime = 15;

  @override
  Widget build(BuildContext context) {
    final c = context.prep;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(Gap.pad),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSectionHeader(context, 'Custom Practice Engine', 'Build flexible sprint sets to target specific weaknesses.'),
          const SizedBox(height: 16),
          
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: c.line),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Subject Scope
                Text(
                  'Target Subject',
                  style: TextStyle(color: c.ink, fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildSubjectChip('All Subjects'),
                    ..._globalSubjects.map((sub) => _buildSubjectChip(sub)),
                  ],
                ),

                const SizedBox(height: 24),

                // Source Pool Selection
                Text(
                  'Source Pool',
                  style: TextStyle(color: c.ink, fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _globalTags.map((tag) => _buildTagChip(tag)).toList(),
                ),

                const SizedBox(height: 32),

                // Custom Volume Slider
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Question Volume',
                      style: TextStyle(color: c.ink, fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '$_customCount Qs',
                      style: TextStyle(color: c.accent, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: c.accent,
                    inactiveTrackColor: c.line,
                    thumbColor: Colors.white,
                    overlayColor: c.accentWeak,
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
                      style: TextStyle(color: c.ink, fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '$_customTime Mins',
                      style: TextStyle(color: c.accent, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: c.accent,
                    inactiveTrackColor: c.line,
                    thumbColor: Colors.white,
                    overlayColor: c.accentWeak,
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
                      backgroundColor: c.accent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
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
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, String subtitle) {
    final c = context.prep;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(color: c.ink2, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildSubjectChip(String subject) {
    final c = context.prep;
    final isSelected = _customSubject == subject;
    return GestureDetector(
      onTap: () => setState(() => _customSubject = subject),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? c.accentWeak : c.surface2,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? c.accent : c.line,
          ),
        ),
        child: Text(
          subject,
          style: TextStyle(
            color: isSelected ? c.accent : c.ink2,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildTagChip(String tag) {
    final c = context.prep;
    final isSelected = _customTag == tag;
    return GestureDetector(
      onTap: () => setState(() => _customTag = tag),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? c.accentWeak : c.surface2,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? c.accent : c.line,
          ),
        ),
        child: Text(
          tag,
          style: TextStyle(
            color: isSelected ? c.accent : c.ink2,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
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
