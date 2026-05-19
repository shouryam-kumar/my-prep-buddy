import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/services/supabase_service.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  String? _selectedExam;
  double _studyHours = 4.0;
  final TextEditingController _nameController = TextEditingController();

  final List<Map<String, dynamic>> _exams = [
    {'name': 'SSC CGL', 'icon': Icons.account_balance, 'badge': 'Highly Popular', 'color': DesignSystem.accent},
    {'name': 'UPSC CSE', 'icon': Icons.public, 'badge': 'Elite Tier', 'color': DesignSystem.primary},
    {'name': 'Bank PO', 'icon': Icons.monetization_on, 'badge': 'High Velocity', 'color': DesignSystem.warning},
    {'name': 'CAT', 'icon': Icons.business_center, 'badge': 'Management', 'color': DesignSystem.accent},
    {'name': 'GATE', 'icon': Icons.engineering, 'badge': 'Technical', 'color': DesignSystem.primary},
  ];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text('Target & Capability', style: DesignSystem.interFont.copyWith(fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: DesignSystem.padding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),
                    Text(
                      'Welcome to PrepBuddy',
                      style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Let\'s customize your adaptive practice experience.',
                      style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12),
                    ),
                    const SizedBox(height: 20),

                    // Name input card
                    Text(
                      'What should we call you?',
                      style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _nameController,
                      style: const TextStyle(color: Colors.white),
                      textCapitalization: TextCapitalization.words,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white.withValues(alpha: 0.03),
                        hintText: 'Enter your full name',
                        hintStyle: const TextStyle(color: Colors.white24),
                        prefixIcon: const Icon(Icons.person, color: DesignSystem.primary),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: DesignSystem.primary, width: 1.5),
                        ),
                      ),
                      onChanged: (val) {
                        setState(() {}); // Rebuild button disabled state
                      },
                    ),
                    const SizedBox(height: 28),

                    Text(
                      'Select Your Mission Goal',
                      style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Choose your primary competitive focus to calibrate internal algorithms.',
                      style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12),
                    ),
                    const SizedBox(height: 16),

                    // Dynamic Target Options Matrix
                    ..._exams.map((exam) => _buildExamCard(exam)),

                    const SizedBox(height: 32),

                    // Daily study commitment dashboard
                    Text(
                      'Daily Training Commitment',
                      style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    GlassCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(color: DesignSystem.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                                child: const Icon(Icons.schedule, color: DesignSystem.primary, size: 20),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${_studyHours.toInt()} Hours / Day',
                                      style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      _getCommitmentLabel(_studyHours.toInt()),
                                      style: const TextStyle(color: DesignSystem.accent, fontSize: 11, fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          SliderTheme(
                            data: SliderThemeData(
                              activeTrackColor: DesignSystem.primary,
                              inactiveTrackColor: Colors.white.withValues(alpha: 0.05),
                              thumbColor: Colors.white,
                              overlayColor: DesignSystem.primary.withValues(alpha: 0.2),
                              trackHeight: 6,
                            ),
                            child: Slider(
                              value: _studyHours,
                              min: 1,
                              max: 12,
                              divisions: 11,
                              onChanged: (val) => setState(() => _studyHours = val),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text('1h (Casual)', style: TextStyle(color: Colors.white38, fontSize: 10)),
                              Text('6h (Regular)', style: TextStyle(color: Colors.white38, fontSize: 10)),
                              Text('12h (Intense)', style: TextStyle(color: Colors.white38, fontSize: 10)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: DesignSystem.padding),
                  ],
                ),
              ),
            ),

            // Continuous layout handoff
            Padding(
              padding: const EdgeInsets.all(DesignSystem.padding),
              child: SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: (_selectedExam != null && _nameController.text.trim().isNotEmpty) ? () async {
                    final service = context.read<SupabaseService>();
                    final navigator = GoRouter.of(context);
                    await service.updateProfileSetup(
                      exam: _selectedExam!,
                      hours: _studyHours.toInt(),
                      fullName: _nameController.text.trim(),
                    );
                    if (mounted) navigator.go('/diagnostic-test');
                  } : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: DesignSystem.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 4,
                    disabledBackgroundColor: Colors.white.withValues(alpha: 0.05),
                  ),
                  child: const Text(
                    'START DIAGNOSTIC ASSESSMENT',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 1.1),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExamCard(Map<String, dynamic> exam) {
    final isSelected = _selectedExam == exam['name'];
    final badgeColor = exam['color'] as Color;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        borderColor: isSelected ? DesignSystem.primary : null,
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isSelected ? DesignSystem.primary.withValues(alpha: 0.2) : Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: isSelected ? DesignSystem.primary : Colors.transparent),
            ),
            child: Icon(exam['icon'] as IconData, color: isSelected ? DesignSystem.primary : Colors.white70),
          ),
          title: Row(
            children: [
              Text(
                exam['name'] as String,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white70,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 15,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: badgeColor.withValues(alpha: 0.3)),
                ),
                child: Text(
                  exam['badge'] as String,
                  style: TextStyle(color: badgeColor, fontSize: 9, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          trailing: isSelected 
            ? const Icon(Icons.check_circle, color: DesignSystem.primary)
            : const Icon(Icons.circle_outlined, color: Colors.white24),
          onTap: () => setState(() => _selectedExam = exam['name'] as String),
        ),
      ),
    );
  }

  String _getCommitmentLabel(int hours) {
    if (hours <= 2) return 'Maintaining active foundation';
    if (hours <= 5) return 'Highly competitive steady pace';
    return 'Maximum high-speed output tier';
  }
}
