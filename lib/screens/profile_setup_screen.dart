import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  /// The exam picked, or [_noExam] for someone who is just learning.
  String? _choice;
  bool _saving = false;
  final TextEditingController _nameController = TextEditingController();

  static const _noExam = 'none';
  static const _exams = [
    (name: 'SSC CGL', icon: Icons.account_balance_rounded),
    (name: 'Bank PO', icon: Icons.savings_rounded),
    (name: 'UPSC CSE', icon: Icons.public_rounded),
    (name: 'Another exam', icon: Icons.school_rounded),
  ];

  bool get _ready => _choice != null && _nameController.text.trim().isNotEmpty && !_saving;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    setState(() => _saving = true);
    final service = context.read<SupabaseService>();
    final navigator = GoRouter.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await service.updateProfileSetup(
        exam: _choice == _noExam ? null : _choice,
        fullName: _nameController.text.trim(),
      );
      await service.completeOnboarding();
    } catch (e) {
      debugPrint('Saving onboarding failed: $e');
      if (!mounted) return;
      setState(() => _saving = false);
      messenger.showSnackBar(
        const SnackBar(content: Text("Couldn't save that. Check your connection and try again.")),
      );
      return;
    }
    if (mounted) navigator.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Scaffold(
      backgroundColor: c.bg,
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
                    const SizedBox(height: 28),
                    const Align(alignment: Alignment.centerLeft, child: KolamMark(size: 44)),
                    const SizedBox(height: 20),
                    Text(
                      'Welcome to Medha',
                      style: TextStyle(color: c.ink, fontSize: 24, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Two quick questions and you\'re in.',
                      style: TextStyle(color: c.ink2, fontSize: 14, height: 1.4),
                    ),
                    const SizedBox(height: 28),
                    _question(c, 'What should we call you?'),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _nameController,
                      style: TextStyle(color: c.ink),
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.done,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: c.surface,
                        hintText: 'Your name',
                        hintStyle: TextStyle(color: c.ink3),
                        prefixIcon: Icon(Icons.person_rounded, color: c.accent),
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
                      onChanged: (_) => setState(() {}), // enables the button
                    ),
                    const SizedBox(height: 28),
                    _question(c, 'Are you preparing for an exam?'),
                    const SizedBox(height: 4),
                    Text(
                      'Medha works either way. This just tunes your practice.',
                      style: TextStyle(color: c.ink2, fontSize: 13),
                    ),
                    const SizedBox(height: 14),
                    ..._exams.map((e) => _option(c, e.name, e.name, e.icon)),
                    _option(c, _noExam, 'No, just learning', Icons.auto_stories_rounded),
                    const SizedBox(height: Gap.pad),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(Gap.pad),
              child: PressableButton(
                label: _saving ? 'Setting things up…' : 'Get started',
                icon: Icons.arrow_forward_rounded,
                onPressed: _ready ? _continue : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _question(PrepColors c, String text) =>
      Text(text, style: TextStyle(color: c.ink, fontSize: 16, fontWeight: FontWeight.w800));

  Widget _option(PrepColors c, String value, String label, IconData icon) {
    final selected = _choice == value;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: selected ? c.accentWeak : c.surface,
        borderRadius: BorderRadius.circular(R.btn),
        child: InkWell(
          borderRadius: BorderRadius.circular(R.btn),
          onTap: () => setState(() => _choice = value),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(R.btn),
              border: Border.all(color: selected ? c.accent : c.line, width: selected ? 1.5 : 1),
            ),
            child: Row(children: [
              Icon(icon, color: selected ? c.accent : c.ink2, size: 22),
              const SizedBox(width: 14),
              Expanded(
                child: Text(label,
                    style: TextStyle(
                      color: c.ink,
                      fontSize: 15,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    )),
              ),
              Icon(selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                  color: selected ? c.accent : c.lineStrong),
            ]),
          ),
        ),
      ),
    );
  }
}
