import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:provider/provider.dart';

class TestsScreen extends StatefulWidget {
  const TestsScreen({super.key});

  @override
  State<TestsScreen> createState() => _TestsScreenState();
}

class _TestsScreenState extends State<TestsScreen> {
  String _customSubject = 'Quantitative Aptitude';
  int _customCount = 25;
  int _customTime = 20;

  final List<String> _subjects = ['Quantitative Aptitude', 'Reasoning', 'English', 'GA/GS'];

  // Readiness strip data; null until loaded
  double? _readiness;
  Map<String, dynamic>? _lastMock;

  @override
  void initState() {
    super.initState();
    _loadReadiness();
  }

  Future<void> _loadReadiness() async {
    final data = await context.read<SupabaseService>().getDetailedAnalytics();
    if (!mounted) return;
    final List<dynamic> mocks = data['recentMocks'] ?? [];
    setState(() {
      _readiness = (data['readinessIndex'] as num?)?.toDouble() ?? 0.0;
      _lastMock = mocks.isNotEmpty ? Map<String, dynamic>.from(mocks.first) : null;
    });
  }

  String _readinessSubtitle() {
    if (_readiness == null) return 'Loading your progress…';
    final parts = <String>[];
    if (_readiness! > 0) parts.add('Readiness ${(_readiness! * 100).round()}%');
    if (_lastMock != null) {
      parts.add('last mock scored ${(_lastMock!['score'] as num).round()}/${_lastMock!['total_questions']}');
    }
    return parts.isEmpty ? 'Take a quick quiz to see where you stand' : parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;

    return Scaffold(
      backgroundColor: c.bg,
      appBar: MediaQuery.of(context).size.width > 850 ? null : AppBar(
        title: Text(
          'Mock tests',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            fontSize: 20,
            color: c.ink,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Readiness Strip Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
              child: GestureDetector(
                onTap: () => context.push('/analytics'),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: prepCard(context, radius: R.card),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: c.goodWeak,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.insights_rounded, color: c.good, size: 24),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Your test readiness',
                              style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 16),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _readinessSubtitle(),
                              style: TextStyle(color: c.ink3, fontSize: 12.5, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.chevron_right, color: c.ink3),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Choose a Format Header
            _buildSectionHeader('Choose a format'),
            
            // Format List Cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
              child: Container(
                decoration: prepCard(context, radius: R.card),
                child: Column(
                  children: [
                    _buildFormatTile(
                      context,
                      title: 'Full-length test',
                      subtitle: '100 questions · 60 min · like the real Tier 1',
                      icon: Icons.assignment_rounded,
                      onTap: () => _launchMockSimulation(context, isFull: true),
                    ),
                    Divider(height: 1, color: c.line),
                    _buildFormatTile(
                      context,
                      title: 'Sectional test',
                      subtitle: 'Focus one subject · 25 questions · 20 min',
                      icon: Icons.pie_chart_rounded,
                      onTap: () => _showSectionalSubjectPicker(context),
                    ),
                    Divider(height: 1, color: c.line),
                    _buildFormatTile(
                      context,
                      title: 'Quick quiz',
                      subtitle: '10 questions · 8 min · daily warm-up',
                      icon: Icons.offline_bolt_rounded,
                      onTap: () => _launchMockSimulation(context, isFull: false, questionCount: 10, timeLimit: 8, title: 'Quick Quiz'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Custom Practice Generator
            _buildSectionHeader('Custom practice'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: prepCard(context, radius: R.card),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Build a set to target weak spots',
                      style: TextStyle(color: c.ink2, fontSize: 13.5, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 14),
                    
                    // Subject selection chips
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _subjects.map((subj) {
                        final isSelected = _customSubject == subj;
                        return ChoiceChip(
                          label: Text(
                            subj,
                            style: TextStyle(
                              color: isSelected ? Colors.white : c.ink2,
                              fontWeight: FontWeight.w800,
                              fontSize: 12,
                            ),
                          ),
                          selected: isSelected,
                          selectedColor: c.accent,
                          backgroundColor: c.bg2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(R.pill),
                            side: BorderSide(color: isSelected ? Colors.transparent : c.line),
                          ),
                          showCheckmark: false,
                          onSelected: (val) {
                            if (val) {
                              setState(() {
                                _customSubject = subj;
                              });
                            }
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),

                    // Sliders for Questions and Time Limit
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Question Volume',
                          style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w800),
                        ),
                        Text(
                          '$_customCount Qs',
                          style: TextStyle(color: c.accent, fontSize: 14, fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                    SliderTheme(
                      data: SliderThemeData(
                        activeTrackColor: c.accent,
                        inactiveTrackColor: c.line,
                        thumbColor: Colors.white,
                        trackHeight: 4,
                      ),
                      child: Slider(
                        value: _customCount.toDouble(),
                        min: 10,
                        max: 100,
                        divisions: 9,
                        onChanged: (val) => setState(() => _customCount = val.toInt()),
                      ),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Time Limit',
                          style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w800),
                        ),
                        Text(
                          '$_customTime min',
                          style: TextStyle(color: c.accent, fontSize: 14, fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                    SliderTheme(
                      data: SliderThemeData(
                        activeTrackColor: c.accent,
                        inactiveTrackColor: c.line,
                        thumbColor: Colors.white,
                        trackHeight: 4,
                      ),
                      child: Slider(
                        value: _customTime.toDouble(),
                        min: 5,
                        max: 120,
                        divisions: 23,
                        onChanged: (val) => setState(() => _customTime = val.toInt()),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Start CTA
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: FilledButton(
                        onPressed: _launchCustomSimulation,
                        child: const Text('Start practice set'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    final c = context.prep;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Gap.pad, 0, Gap.pad, 12),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: c.ink3,
          fontWeight: FontWeight.w800,
          fontSize: 10.5,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _buildFormatTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    final c = context.prep;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(R.card),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: c.accentWeak,
                borderRadius: BorderRadius.circular(R.sm),
              ),
              child: Icon(icon, color: c.accent, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 15),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(color: c.ink3, fontSize: 12.5, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: c.ink3),
          ],
        ),
      ),
    );
  }

  void _showSectionalSubjectPicker(BuildContext context) {
    final c = context.prep;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Fix overflow on smaller devices
      backgroundColor: c.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => SingleChildScrollView( // Add scrollability
        child: Padding(
          padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.of(ctx).viewInsets.bottom + 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Select Sectional Subject',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: c.ink),
              ),
              const SizedBox(height: 6),
              Text(
                'Launch a strict 25 Question / 20 Minute sectional sprint.',
                style: TextStyle(color: c.ink3, fontSize: 13, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 20),
              ..._subjects.map((sub) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  onTap: () {
                    Navigator.pop(ctx);
                    _launchMockSimulation(
                      context, 
                      isFull: false, 
                      subject: sub == 'GA/GS' ? 'GA & GS' : sub, 
                      title: '$sub Sectional',
                      questionCount: 25, // Explicitly pass sectional defaults
                      timeLimit: 20,
                    );
                  },
                  tileColor: c.bg2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.sm)),
                  title: Text(sub, style: TextStyle(color: c.ink, fontSize: 14.5, fontWeight: FontWeight.w700)),
                  trailing: Icon(Icons.chevron_right, color: c.ink3),
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }

  void _launchMockSimulation(
    BuildContext context, {
    required bool isFull,
    String? subject,
    int questionCount = 100,
    int timeLimit = 120,
    String? title,
  }) {
    context.push(
      '/tests/live-test', 
      extra: {
        'title': title ?? (isFull ? 'Official Full Mock' : 'Sectional Mock'),
        'questionCount': isFull ? 100 : questionCount,
        'timeLimit': isFull ? 60 : timeLimit, // SSC CGL Tier 1: 100 questions in 60 min
        'subject': subject,
        'strategy': 'Balanced Precision',
        'tag': 'SSC CGL 2025', // Assuming this was intended or needed
      }
    ).then((_) => _loadReadiness()); // the tab stays alive, so refresh after a test
  }

  void _launchCustomSimulation() {
    final actualSubject = _customSubject == 'All Subjects'
        ? null
        : _customSubject == 'GA/GS'
            ? 'GA & GS'
            : _customSubject;
    context.push(
      '/tests/live-test', 
      extra: {
        'title': 'Custom Practice Set',
        'questionCount': _customCount,
        'timeLimit': _customTime,
        'subject': actualSubject,
        'strategy': 'Aggressive Attempt',
        'tag': null,
      }
    ).then((_) => _loadReadiness());
  }
}
