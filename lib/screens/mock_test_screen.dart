import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class MockTestScreen extends StatefulWidget {
  const MockTestScreen({super.key});

  @override
  State<MockTestScreen> createState() => _MockTestScreenState();
}

class _MockTestScreenState extends State<MockTestScreen> {
  // Categorized mock databases
  final List<Map<String, dynamic>> _fullTests = [
    {'title': 'Full Mock Test #14', 'details': '100 Questions • 60 Mins', 'badge': 'Recommended', 'available': true},
    {'title': 'Full Mock Test #15', 'details': '100 Questions • 60 Mins', 'badge': 'High Yield', 'available': true},
    {'title': 'Full Mock Test #16', 'details': '100 Questions • 60 Mins', 'badge': 'Locked', 'available': false},
  ];

  final List<Map<String, dynamic>> _sectionalTests = [
    {'title': 'Quantitative Aptitude Sectional #5', 'details': '25 Questions • 20 Mins', 'score': '22/25 Score', 'available': true},
    {'title': 'Logical Reasoning Sectional #3', 'details': '25 Questions • 15 Mins', 'score': 'Pending Run', 'available': true},
    {'title': 'Verbal Ability Sectional #4', 'details': '25 Questions • 15 Mins', 'score': 'Locked', 'available': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text('Simulation Sprints', style: DesignSystem.interFont.copyWith(fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignSystem.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Full Length Live Mocks
            Text(
              'Full-Length Mocks',
              style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Comprehensive cross-subject endurance simulators.',
              style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12),
            ),
            const SizedBox(height: 16),
            
            ..._fullTests.map((test) => _buildMockItemCard(test, isSectional: false)),
            
            const SizedBox(height: 32),
            
            // Sectional focused modules
            Text(
              'Subject Sectional Sprints',
              style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'High-speed targeted topic isolation loops.',
              style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12),
            ),
            const SizedBox(height: 16),
            
            ..._sectionalTests.map((test) => _buildMockItemCard(test, isSectional: true)),
            
            const SizedBox(height: DesignSystem.padding * 2),
          ],
        ),
      ),
    );
  }

  Widget _buildMockItemCard(Map<String, dynamic> test, {required bool isSectional}) {
    final available = test['available'] as bool;
    final title = test['title'] as String;
    final details = test['details'] as String;
    final badgeOrScore = isSectional ? (test['score'] as String) : (test['badge'] as String);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Opacity(
        opacity: available ? 1.0 : 0.5,
        child: GlassCard(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: available ? DesignSystem.primary.withValues(alpha: 0.15) : Colors.white10,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: available ? DesignSystem.primary.withValues(alpha: 0.3) : Colors.white12),
                    ),
                    child: Text(
                      badgeOrScore.toUpperCase(),
                      style: TextStyle(
                        color: available ? DesignSystem.primary : Colors.white54,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.timer_outlined, color: available ? DesignSystem.accent : Colors.white38, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        available ? 'Ready' : 'Locked',
                        style: TextStyle(color: available ? DesignSystem.accent : Colors.white38, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                details,
                style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 42,
                child: ElevatedButton(
                  onPressed: available ? () => _launchStrategyCheck(title) : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: DesignSystem.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    disabledBackgroundColor: Colors.white.withValues(alpha: 0.05),
                  ),
                  child: const Text(
                    'CONFIGURE MOCK RUN',
                    style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.1),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _launchStrategyCheck(String mockTitle) {
    String selectedStrategy = 'Balanced Precision';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          return Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.all(DesignSystem.padding),
            child: GlassCard(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: DesignSystem.accent.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                        child: const Icon(Icons.flight_takeoff, color: DesignSystem.accent, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Pre-Simulation Strategy Check',
                          style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Select your target approach for this endurance run:',
                    style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12),
                  ),
                  const SizedBox(height: 16),

                  // Strategy Radio options
                  _buildStrategyOption(
                    title: 'Aggressive Attempt',
                    desc: 'Prioritizes maximum volume and attempt speed throughput.',
                    isSelected: selectedStrategy == 'Aggressive Attempt',
                    onTap: () => setModalState(() => selectedStrategy = 'Aggressive Attempt'),
                  ),
                  _buildStrategyOption(
                    title: 'Balanced Precision',
                    desc: 'Equidistant time division aiming for clean ~85%+ accuracy baseline.',
                    isSelected: selectedStrategy == 'Balanced Precision',
                    onTap: () => setModalState(() => selectedStrategy = 'Balanced Precision'),
                  ),
                  _buildStrategyOption(
                    title: 'Deep Precision Goal',
                    desc: 'Absolute defense mode; answers validated solution concepts only.',
                    isSelected: selectedStrategy == 'Deep Precision Goal',
                    onTap: () => setModalState(() => selectedStrategy = 'Deep Precision Goal'),
                  ),

                  const SizedBox(height: 24),
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(ctx);
                        // Forward directly to dedicated live simulation endurance dashboard
                        context.push('/tests/live-test');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: DesignSystem.accent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text(
                        'INITIATE TIMED RUN',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.1),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStrategyOption({
    required String title,
    required String desc,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? DesignSystem.accent.withValues(alpha: 0.1) : Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? DesignSystem.accent : Colors.white10),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: isSelected ? DesignSystem.accent : Colors.white38,
              size: 16,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(color: isSelected ? Colors.white : Colors.white70, fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    desc,
                    style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
