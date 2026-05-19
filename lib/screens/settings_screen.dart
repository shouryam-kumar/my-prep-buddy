import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/models/profile.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isLoading = true;
  Profile? _profile;
  bool _morningReminders = true;
  bool _mockAlerts = false;
  bool _darkMode = true;
  bool _glassEffects = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final service = context.read<SupabaseService>();
    final prefs = await SharedPreferences.getInstance();
    
    try {
      final userId = service.currentUser?.id;
      if (userId != null) {
        final profile = await service.getProfile();
        if (mounted) {
          setState(() {
            _profile = profile;
          });
        }
      }
      
      if (mounted) {
        setState(() {
          _morningReminders = prefs.getBool('settings_morning_reminders') ?? true;
          _mockAlerts = prefs.getBool('settings_mock_alerts') ?? false;
          _darkMode = prefs.getBool('settings_dark_mode') ?? true;
          _glassEffects = prefs.getBool('settings_glass_effects') ?? true;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('ERROR loading settings: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _toggleMorningReminders(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('settings_morning_reminders', value);
    setState(() {
      _morningReminders = value;
    });
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(value ? 'Morning reminders enabled!' : 'Morning reminders disabled!'),
          backgroundColor: DesignSystem.accent,
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  Future<void> _toggleMockAlerts(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('settings_mock_alerts', value);
    setState(() {
      _mockAlerts = value;
    });
  }

  Future<void> _toggleDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('settings_dark_mode', value);
    setState(() {
      _darkMode = value;
    });
  }

  Future<void> _toggleGlassEffects(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('settings_glass_effects', value);
    setState(() {
      _glassEffects = value;
    });
  }

  Future<void> _showTargetExamPicker() async {
    if (_profile == null) return;
    final service = context.read<SupabaseService>();
    
    final selected = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: DesignSystem.surface,
        title: const Text('Select Target Exam', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('SSC CGL', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              subtitle: const Text('Active and fully supported', style: TextStyle(color: DesignSystem.primary, fontSize: 11)),
              trailing: const Icon(Icons.check_circle, color: DesignSystem.primary),
              onTap: () => Navigator.pop(ctx, 'SSC CGL'),
            ),
            const Divider(color: Colors.white10),
            const ListTile(
              enabled: false,
              title: Text('UPSC Civil Services', style: TextStyle(color: Colors.white38)),
              subtitle: Text('Coming Soon', style: TextStyle(color: Colors.white24, fontSize: 11)),
              onTap: null,
            ),
            const Divider(color: Colors.white10),
            const ListTile(
              enabled: false,
              title: Text('JEE / NEET', style: TextStyle(color: Colors.white38)),
              subtitle: Text('Coming Soon', style: TextStyle(color: Colors.white24, fontSize: 11)),
              onTap: null,
            ),
          ],
        ),
      ),
    );

    if (selected != null && selected != _profile?.targetExam) {
      setState(() {
        _isLoading = true;
      });
      
      final updatedProfile = Profile(
        id: _profile!.id,
        targetExam: selected,
        studyHoursDaily: _profile!.studyHoursDaily,
        streakCount: _profile!.streakCount,
        totalXp: _profile!.totalXp,
        onboardingCompleted: _profile!.onboardingCompleted,
        fullName: _profile!.fullName,
      );
      await service.updateProfile(updatedProfile);
      
      setState(() {
        _profile = updatedProfile;
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Target exam updated successfully!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 1),
          ),
        );
      }
    }
  }

  Future<void> _showDailyStudyGoalPicker() async {
    if (_profile == null) return;
    final service = context.read<SupabaseService>();
    
    int selectedHours = _profile!.studyHoursDaily;

    final selected = await showDialog<int>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          return AlertDialog(
            backgroundColor: DesignSystem.surface,
            title: const Text('Daily Study Goal', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Select target study hours per day:', style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12)),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline, color: DesignSystem.primary, size: 30),
                      onPressed: selectedHours > 1 ? () => setModalState(() => selectedHours--) : null,
                    ),
                    const SizedBox(width: 20),
                    Text(
                      '$selectedHours Hrs',
                      style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 20),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline, color: DesignSystem.primary, size: 30),
                      onPressed: selectedHours < 16 ? () => setModalState(() => selectedHours++) : null,
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel', style: TextStyle(color: DesignSystem.onSurfaceVariant)),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx, selectedHours),
                style: ElevatedButton.styleFrom(backgroundColor: DesignSystem.primary),
                child: const Text('Save', style: TextStyle(color: Colors.white)),
              ),
            ],
          );
        }
      ),
    );

    if (selected != null && selected != _profile?.studyHoursDaily) {
      setState(() {
        _isLoading = true;
      });
      
      final updatedProfile = Profile(
        id: _profile!.id,
        targetExam: _profile!.targetExam,
        studyHoursDaily: selected,
        streakCount: _profile!.streakCount,
        totalXp: _profile!.totalXp,
        onboardingCompleted: _profile!.onboardingCompleted,
        fullName: _profile!.fullName,
      );
      await service.updateProfile(updatedProfile);
      
      setState(() {
        _profile = updatedProfile;
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Daily study goal updated successfully!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 1),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: DesignSystem.background,
        body: Center(child: CircularProgressIndicator(color: DesignSystem.primary)),
      );
    }

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(DesignSystem.padding),
        children: [
          _buildSectionHeader('Appearance'),
          _buildSettingTile(
            context,
            'Dark Mode',
            'Always use a dark theme',
            trailing: Switch(value: _darkMode, onChanged: _toggleDarkMode, activeThumbColor: DesignSystem.primary),
          ),
          _buildSettingTile(
            context,
            'Glassmorphism Effects',
            'Blur effects on cards',
            trailing: Switch(value: _glassEffects, onChanged: _toggleGlassEffects, activeThumbColor: DesignSystem.primary),
          ),
          const SizedBox(height: DesignSystem.padding),
          _buildSectionHeader('Study Preferences'),
          _buildSettingTile(
            context,
            'Target Exam',
            _profile?.targetExam ?? 'SSC CGL',
            icon: Icons.edit_note,
            onTap: _showTargetExamPicker,
          ),
          _buildSettingTile(
            context,
            'Daily Study Goal',
            '${_profile?.studyHoursDaily ?? 2} Hours / Day',
            icon: Icons.timer,
            onTap: _showDailyStudyGoalPicker,
          ),
          const SizedBox(height: DesignSystem.padding),
          _buildSectionHeader('Notifications'),
          _buildSettingTile(
            context,
            'Morning Reminders',
            'Plan your day at 8:00 AM',
            trailing: Switch(value: _morningReminders, onChanged: _toggleMorningReminders, activeThumbColor: DesignSystem.primary),
          ),
          _buildSettingTile(
            context,
            'Mock Test Alerts',
            'New mock tests release',
            trailing: Switch(value: _mockAlerts, onChanged: _toggleMockAlerts, activeThumbColor: DesignSystem.primary),
          ),
          const SizedBox(height: DesignSystem.padding * 2),
          ElevatedButton(
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  backgroundColor: DesignSystem.surface,
                  title: const Text('Reset Progress', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  content: const Text(
                    'Are you absolutely sure you want to reset all practice stats, study plans, and diagnostic baselines? This action is irreversible.',
                    style: TextStyle(color: DesignSystem.onSurfaceVariant),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('Cancel', style: TextStyle(color: DesignSystem.onSurfaceVariant)),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context, true),
                      style: ElevatedButton.styleFrom(backgroundColor: DesignSystem.warning),
                      child: const Text('Reset', style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              );

              if (confirm == true) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Resetting all progress...'),
                    backgroundColor: DesignSystem.primary,
                  ),
                );
                
                try {
                  await context.read<SupabaseService>().resetAllProgress();
                  if (!context.mounted) return;
                  
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('All progress successfully reset!'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  
                  context.go('/profile-setup');
                } catch (e) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Failed to reset: $e'),
                      backgroundColor: DesignSystem.error,
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: DesignSystem.warning.withValues(alpha: 0.1),
              foregroundColor: DesignSystem.warning,
              side: const BorderSide(color: DesignSystem.warning),
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text('Reset All Progress'),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  backgroundColor: DesignSystem.surface,
                  title: const Text('Delete Account', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  content: const Text(
                    'Are you absolutely sure you want to completely delete your account? This action will permanently erase your profile, practice history, study plans, and credentials. This is irreversible.',
                    style: TextStyle(color: DesignSystem.onSurfaceVariant),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('Cancel', style: TextStyle(color: DesignSystem.onSurfaceVariant)),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context, true),
                      style: ElevatedButton.styleFrom(backgroundColor: DesignSystem.error),
                      child: const Text('Delete', style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              );

              if (confirm == true) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Deleting account...'),
                    backgroundColor: DesignSystem.error,
                  ),
                );
                
                try {
                  await context.read<SupabaseService>().deleteAccount();
                  if (!context.mounted) return;
                  
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Account successfully deleted!'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  
                  context.go('/auth');
                } catch (e) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Failed to delete: $e'),
                      backgroundColor: DesignSystem.error,
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: DesignSystem.error.withValues(alpha: 0.1),
              foregroundColor: DesignSystem.error,
              side: const BorderSide(color: DesignSystem.error),
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text('Delete Account'),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: DesignSystem.gap),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: DesignSystem.onSurfaceVariant,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingTile(BuildContext context, String title, String subtitle, {Widget? trailing, IconData? icon, VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: DesignSystem.gap),
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          subtitle: Text(subtitle, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12)),
          leading: icon != null ? Icon(icon, color: DesignSystem.primary) : null,
          trailing: trailing ?? const Icon(Icons.chevron_right, color: DesignSystem.onSurfaceVariant),
          onTap: onTap,
        ),
      ),
    );
  }
}
