import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/widgets/content_cards.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  String? _selectedExam;
  double _studyHours = 4.0;
  DateTime _examDate = DateTime.now().add(const Duration(days: 90));
  final TextEditingController _nameController = TextEditingController();

  final List<Map<String, dynamic>> _exams = const [
    {'name': 'SSC CGL', 'icon': Icons.account_balance, 'badge': 'Highly Popular', 'color': Color(0xFFF97316)},
    {'name': 'UPSC CSE', 'icon': Icons.public, 'badge': 'Elite Tier', 'color': Color(0xFF4F46E5)},
    {'name': 'Bank PO', 'icon': Icons.monetization_on, 'badge': 'High Velocity', 'color': Color(0xFF14B8A6)},
    {'name': 'CAT', 'icon': Icons.business_center, 'badge': 'Management', 'color': Color(0xFF7C3AED)},
    {'name': 'GATE', 'icon': Icons.engineering, 'badge': 'Technical', 'color': Color(0xFF1F9D57)},
  ];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        title: Text(
          'Target & Capability',
          style: TextStyle(color: c.ink, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),
                    Text(
                      'Welcome to PrepBuddy',
                      style: TextStyle(color: c.ink, fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Let\'s customize your adaptive practice experience.',
                      style: TextStyle(color: c.ink2, fontSize: 12),
                    ),
                    const SizedBox(height: 20),

                    // Name input card
                    Text(
                      'What should we call you?',
                      style: TextStyle(color: c.ink, fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _nameController,
                      style: TextStyle(color: c.ink),
                      textCapitalization: TextCapitalization.words,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: c.surface,
                        hintText: 'Enter your full name',
                        hintStyle: TextStyle(color: c.ink3),
                        prefixIcon: Icon(Icons.person, color: c.accent),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(R.btn),
                          borderSide: BorderSide(color: c.line),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(R.btn),
                          borderSide: BorderSide(color: c.line),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(R.btn),
                          borderSide: BorderSide(color: c.accent, width: 1.5),
                        ),
                      ),
                      onChanged: (val) {
                        setState(() {}); // Rebuild button disabled state
                      },
                    ),
                    const SizedBox(height: 28),

                    Text(
                      'When is your Exam?',
                      style: TextStyle(color: c.ink, fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _examDate,
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(const Duration(days: 730)),
                          builder: (context, child) {
                            return Theme(
                              data: Theme.of(context).copyWith(
                                colorScheme: ColorScheme.light(
                                  primary: c.accent,
                                  onPrimary: Colors.white,
                                  onSurface: c.ink,
                                ),
                              ),
                              child: child!,
                            );
                          },
                        );
                        if (picked != null) {
                          setState(() => _examDate = picked);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        decoration: BoxDecoration(
                          color: c.surface,
                          borderRadius: BorderRadius.circular(R.btn),
                          border: Border.all(color: c.line),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.calendar_today, color: c.accent, size: 20),
                            const SizedBox(width: 16),
                            Text(
                              DateFormat('MMMM dd, yyyy').format(_examDate),
                              style: TextStyle(color: c.ink, fontSize: 15),
                            ),
                            const Spacer(),
                            Text(
                              '${_examDate.difference(DateTime.now()).inDays} days left',
                              style: TextStyle(color: c.accent, fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    Text(
                      'Select Your Mission Goal',
                      style: TextStyle(color: c.ink, fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Choose your primary competitive focus to calibrate internal algorithms.',
                      style: TextStyle(color: c.ink2, fontSize: 12),
                    ),
                    const SizedBox(height: 16),

                    // Dynamic Target Options Matrix
                    ..._exams.map((exam) => _buildExamCard(context, exam)),

                    const SizedBox(height: 32),

                    // Daily study commitment dashboard
                    Text(
                      'Daily Training Commitment',
                      style: TextStyle(color: c.ink, fontSize: 15, fontWeight: FontWeight.bold),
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
                                decoration: BoxDecoration(
                                  color: c.accentWeak,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(Icons.schedule, color: c.accent, size: 20),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${_studyHours.toInt()} Hours / Day',
                                      style: TextStyle(color: c.ink, fontSize: 20, fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      _getCommitmentLabel(_studyHours.toInt()),
                                      style: TextStyle(color: c.accent, fontSize: 11, fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          SliderTheme(
                            data: SliderThemeData(
                              activeTrackColor: c.accent,
                              inactiveTrackColor: c.line,
                              thumbColor: c.ink,
                              overlayColor: c.accentWeak,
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
                            children: [
                              Text('1h (Casual)', style: TextStyle(color: c.ink3, fontSize: 10)),
                              Text('6h (Regular)', style: TextStyle(color: c.ink3, fontSize: 10)),
                              Text('12h (Intense)', style: TextStyle(color: c.ink3, fontSize: 10)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: Gap.pad),
                  ],
                ),
              ),
            ),

            // Continuous layout handoff
            Padding(
              padding: const EdgeInsets.all(Gap.pad),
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
                      examDate: _examDate,
                    );
                    if (mounted) navigator.go('/diagnostic-test');
                  } : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: c.accent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                    elevation: 4,
                    disabledBackgroundColor: c.line,
                  ),
                  child: Text(
                    'START DIAGNOSTIC ASSESSMENT',
                    style: TextStyle(
                      color: (_selectedExam != null && _nameController.text.trim().isNotEmpty) ? c.surface : c.ink3,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExamCard(BuildContext context, Map<String, dynamic> exam) {
    final c = context.prep;
    final isSelected = _selectedExam == exam['name'];
    final badgeColor = exam['color'] as Color;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        borderColor: isSelected ? c.accent : null,
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isSelected ? c.accentWeak : c.bg2,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: isSelected ? c.accent : Colors.transparent),
            ),
            child: Icon(exam['icon'] as IconData, color: isSelected ? c.accent : c.ink2),
          ),
          title: Row(
            children: [
              Text(
                exam['name'] as String,
                style: TextStyle(
                  color: isSelected ? c.ink : c.ink2,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 15,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: badgeColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: badgeColor.withOpacity(0.3)),
                ),
                child: Text(
                  exam['badge'] as String,
                  style: TextStyle(color: badgeColor, fontSize: 9, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          trailing: isSelected 
            ? Icon(Icons.check_circle, color: c.accent)
            : Icon(Icons.circle_outlined, color: c.lineStrong),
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
