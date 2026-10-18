import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/models/profile.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:exam_prep_os/widgets/content_cards.dart';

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
      final c = context.prep;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(value ? 'Morning reminders enabled!' : 'Morning reminders disabled!'),
          backgroundColor: c.accent,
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
    final c = context.prep;
    
    final selected = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: c.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: c.line),
        ),
        title: Text(
          'Select Target Exam',
          style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 18),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text('SSC CGL', style: TextStyle(color: c.ink, fontWeight: FontWeight.bold)),
              subtitle: Text('Active and fully supported', style: TextStyle(color: c.accent, fontSize: 11, fontWeight: FontWeight.w700)),
              trailing: Icon(Icons.check_circle_rounded, color: c.accent),
              onTap: () => Navigator.pop(ctx, 'SSC CGL'),
              contentPadding: EdgeInsets.zero,
            ),
            Divider(color: c.line),
            ListTile(
              enabled: false,
              title: Text('UPSC Civil Services', style: TextStyle(color: c.ink3)),
              subtitle: const Text('Coming Soon', style: TextStyle(color: Colors.white24, fontSize: 11)),
              onTap: null,
              contentPadding: EdgeInsets.zero,
            ),
            Divider(color: c.line),
            ListTile(
              enabled: false,
              title: Text('JEE / NEET', style: TextStyle(color: c.ink3)),
              subtitle: const Text('Coming Soon', style: TextStyle(color: Colors.white24, fontSize: 11)),
              onTap: null,
              contentPadding: EdgeInsets.zero,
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
          SnackBar(
            content: const Text('Target exam updated successfully!'),
            backgroundColor: c.good,
            duration: const Duration(seconds: 1),
          ),
        );
      }
    }
  }

  Future<void> _showDailyStudyGoalPicker() async {
    if (_profile == null) return;
    final service = context.read<SupabaseService>();
    final c = context.prep;
    
    int selectedHours = _profile!.studyHoursDaily;

    final selected = await showDialog<int>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          return AlertDialog(
            backgroundColor: c.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: c.line),
            ),
            title: Text(
              'Daily Study Goal',
              style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 18),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Select target study hours per day:',
                  style: TextStyle(color: c.ink2, fontSize: 13, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: Icon(Icons.remove_circle_outline_rounded, color: c.accent, size: 30),
                      onPressed: selectedHours > 1 ? () => setModalState(() => selectedHours--) : null,
                    ),
                    const SizedBox(width: 20),
                    Text(
                      '$selectedHours Hrs',
                      style: TextStyle(color: c.ink, fontSize: 24, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(width: 20),
                    IconButton(
                      icon: Icon(Icons.add_circle_outline_rounded, color: c.accent, size: 30),
                      onPressed: selectedHours < 16 ? () => setModalState(() => selectedHours++) : null,
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text('Cancel', style: TextStyle(color: c.ink3, fontWeight: FontWeight.w700)),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx, selectedHours),
                style: ElevatedButton.styleFrom(backgroundColor: c.accent),
                child: const Text('Save', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
          SnackBar(
            content: const Text('Daily study goal updated successfully!'),
            backgroundColor: c.good,
            duration: const Duration(seconds: 1),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final themeController = Provider.of<ThemeController>(context);

    if (_isLoading) {
      return Scaffold(
        backgroundColor: c.bg,
        body: Center(child: CircularProgressIndicator(color: c.accent)),
      );
    }

    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        title: Text(
          'Settings',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: c.ink,
                fontWeight: FontWeight.w800,
                fontSize: 18,
              ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: c.ink2, size: 18),
          onPressed: () => context.pop(),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 16),
            physics: const BouncingScrollPhysics(),
            children: [
              _buildSectionHeader('Appearance'),
              
              _buildSettingTile(
                context,
                'Dark Mode',
                'Always use a dark theme',
                trailing: Switch(
                  value: themeController.themeMode == ThemeMode.dark,
                  onChanged: (val) {
                    themeController.setThemeMode(val ? ThemeMode.dark : ThemeMode.light);
                  },
                  activeThumbColor: c.accent,
                ),
              ),
              
              _buildSettingTile(
                context,
                'Glassmorphism Effects',
                'Blur effects on cards',
                trailing: Switch(
                  value: _glassEffects,
                  onChanged: _toggleGlassEffects,
                  activeThumbColor: c.accent,
                ),
              ),

              // 1. BRAND ACCENT COLOR PANEL
              _buildSwatchPickerPanel(themeController),
              const SizedBox(height: 12),

              // 2. CARD CORNER CONFIGURATION
              _buildCornerConfigurationPanel(themeController),
              const SizedBox(height: 20),

              _buildSectionHeader('Study Preferences'),
              _buildSettingTile(
                context,
                'Target Exam',
                _profile?.targetExam ?? 'SSC CGL',
                icon: Icons.edit_note_rounded,
                onTap: _showTargetExamPicker,
              ),
              _buildSettingTile(
                context,
                'Daily Study Goal',
                '${_profile?.studyHoursDaily ?? 2} Hours / Day',
                icon: Icons.timer_rounded,
                onTap: _showDailyStudyGoalPicker,
              ),
              const SizedBox(height: 20),

              _buildSectionHeader('Notifications'),
              _buildSettingTile(
                context,
                'Morning Reminders',
                'Plan your day at 8:00 AM',
                trailing: Switch(
                  value: _morningReminders,
                  onChanged: _toggleMorningReminders,
                  activeThumbColor: c.accent,
                ),
              ),
              _buildSettingTile(
                context,
                'Mock Test Alerts',
                'New mock tests release',
                trailing: Switch(
                  value: _mockAlerts,
                  onChanged: _toggleMockAlerts,
                  activeThumbColor: c.accent,
                ),
              ),
              const SizedBox(height: 32),

              // Sign out button
              OutlinedButton(
                onPressed: () => _handleSignOut(c),
                style: OutlinedButton.styleFrom(
                  foregroundColor: c.ink,
                  side: BorderSide(color: c.lineStrong, width: 1.5),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                ),
                child: const Text('Sign Out', style: TextStyle(fontWeight: FontWeight.w800)),
              ),
              const SizedBox(height: 14),

              // Reset progress button
              ElevatedButton(
                onPressed: () => _handleResetProgress(c),
                style: ElevatedButton.styleFrom(
                  backgroundColor: c.warn.withValues(alpha: 0.08),
                  foregroundColor: c.warn,
                  side: BorderSide(color: c.warn.withValues(alpha: 0.4), width: 1.5),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                  elevation: 0,
                ),
                child: const Text('Reset All Progress', style: TextStyle(fontWeight: FontWeight.w800)),
              ),
              const SizedBox(height: 14),

              // Delete account button
              ElevatedButton(
                onPressed: () => _handleDeleteAccount(c),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent.withValues(alpha: 0.08),
                  foregroundColor: Colors.redAccent,
                  side: BorderSide(color: Colors.redAccent.withValues(alpha: 0.4), width: 1.5),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                  elevation: 0,
                ),
                child: const Text('Delete Account', style: TextStyle(fontWeight: FontWeight.w800)),
              ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwatchPickerPanel(ThemeController controller) {
    final c = context.prep;
    
    return Container(
      margin: const EdgeInsets.only(bottom: Gap.gap),
      decoration: prepCard(context),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Brand Accent Color',
            style: TextStyle(color: c.ink, fontWeight: FontWeight.bold, fontSize: 14.5),
          ),
          const SizedBox(height: 4),
          Text(
            'Personalize the accent across the interface',
            style: TextStyle(color: c.ink3, fontSize: 12, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildSwatch(controller, kAccent, 'Orange'),
              _buildSwatch(controller, kAccentIndigo, 'Indigo'),
              _buildSwatch(controller, kAccentTeal, 'Teal'),
              _buildSwatch(controller, kAccentViolet, 'Violet'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSwatch(ThemeController controller, Color color, String name) {
    final isSelected = controller.accent == color;
    return GestureDetector(
      onTap: () => controller.setAccent(color),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.white : Colors.transparent,
            width: 3,
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: color.withValues(alpha: 0.4),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: isSelected
            ? const Icon(Icons.check_rounded, color: Colors.white, size: 20)
            : null,
      ),
    );
  }

  Widget _buildCornerConfigurationPanel(ThemeController controller) {
    final c = context.prep;
    final double radius = controller.cardRadius;
    
    String label = 'Default';
    if (radius == 0.0) {
      label = 'Sharp';
    } else if (radius == 12.0) {
      label = 'Compact';
    } else if (radius == 32.0) {
      label = 'Round';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: Gap.gap),
      decoration: prepCard(context),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Card Corner Style',
                style: TextStyle(color: c.ink, fontWeight: FontWeight.bold, fontSize: 14.5),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: c.accentWeak,
                  borderRadius: BorderRadius.circular(R.pill),
                ),
                child: Text(
                  label,
                  style: TextStyle(color: c.accent, fontWeight: FontWeight.w800, fontSize: 11.5),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Adjust corner roundness of elements',
            style: TextStyle(color: c.ink3, fontSize: 12, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCornerButton(controller, 0.0, 'Sharp'),
              _buildCornerButton(controller, 12.0, 'Compact'),
              _buildCornerButton(controller, 22.0, 'Default'),
              _buildCornerButton(controller, 32.0, 'Round'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCornerButton(ThemeController controller, double radiusVal, String name) {
    final c = context.prep;
    final isSelected = controller.cardRadius == radiusVal;
    return GestureDetector(
      onTap: () => controller.setCardRadius(radiusVal),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? c.accentWeak : c.bg2,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: isSelected ? c.accent : c.line),
        ),
        child: Text(
          name,
          style: TextStyle(
            color: isSelected ? c.accent : c.ink2,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    final c = context.prep;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: c.ink3,
          fontSize: 11.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingTile(BuildContext context, String title, String subtitle, {Widget? trailing, IconData? icon, VoidCallback? onTap}) {
    final c = context.prep;
    return Container(
      margin: const EdgeInsets.only(bottom: Gap.gap),
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(title, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 14.5)),
          subtitle: Text(subtitle, style: TextStyle(color: c.ink3, fontSize: 12, fontWeight: FontWeight.w600)),
          leading: icon != null ? Icon(icon, color: c.accent, size: 22) : null,
          trailing: trailing ?? Icon(Icons.arrow_forward_ios_rounded, color: c.ink3, size: 14),
          onTap: onTap,
        ),
      ),
    );
  }

  Future<void> _handleSignOut(PrepColors c) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: c.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: c.line),
        ),
        title: Text(
          'Sign out?',
          style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 18),
        ),
        content: Text(
          'Your progress is saved to your account. Sign in again to pick up where you left off.',
          style: TextStyle(color: c.ink2, fontSize: 13.5, fontWeight: FontWeight.w600),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel', style: TextStyle(color: c.ink3, fontWeight: FontWeight.w700)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: c.accent),
            child: const Text('Sign Out', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;
    try {
      await context.read<SupabaseService>().signOut();
      if (!mounted) return;
      context.go('/auth');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Couldn't sign out: $e"), backgroundColor: Colors.redAccent),
      );
    }
  }

  Future<void> _handleResetProgress(PrepColors c) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: c.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: c.line),
        ),
        title: Text(
          'Reset Progress',
          style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 18),
        ),
        content: Text(
          'Are you absolutely sure you want to reset all practice stats, study plans, and diagnostic baselines? This action is irreversible.',
          style: TextStyle(color: c.ink2, fontSize: 13.5, fontWeight: FontWeight.w600),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel', style: TextStyle(color: c.ink3, fontWeight: FontWeight.w700)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: c.warn),
            child: const Text('Reset', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Resetting all progress...'),
          backgroundColor: c.accent,
        ),
      );
      
      try {
        await context.read<SupabaseService>().resetAllProgress();
        if (!mounted) return;
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('All progress successfully reset!'),
            backgroundColor: c.good,
          ),
        );
        
        context.go('/profile-setup');
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to reset: $e'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  Future<void> _handleDeleteAccount(PrepColors c) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: c.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: c.line),
        ),
        title: Text(
          'Delete Account',
          style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 18),
        ),
        content: Text(
          'Are you absolutely sure you want to completely delete your account? This action will permanently erase your profile, practice history, study plans, and credentials. This is irreversible.',
          style: TextStyle(color: c.ink2, fontSize: 13.5, fontWeight: FontWeight.w600),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel', style: TextStyle(color: c.ink3, fontWeight: FontWeight.w700)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text('Delete', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Deleting account...'),
          backgroundColor: Colors.redAccent,
        ),
      );
      
      try {
        await context.read<SupabaseService>().deleteAccount();
        if (!mounted) return;
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Account successfully deleted!'),
            backgroundColor: c.good,
          ),
        );
        
        context.go('/auth');
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to delete: $e'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }
}
