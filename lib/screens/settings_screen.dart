import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
            trailing: Switch(value: true, onChanged: (v) {}, activeThumbColor: DesignSystem.primary),
          ),
          _buildSettingTile(
            context,
            'Glassmorphism Effects',
            'Blur effects on cards',
            trailing: Switch(value: true, onChanged: (v) {}, activeThumbColor: DesignSystem.primary),
          ),
          const SizedBox(height: DesignSystem.padding),
          _buildSectionHeader('Study Preferences'),
          _buildSettingTile(
            context,
            'Target Exam',
            'SSC CGL 2024',
            icon: Icons.edit_note,
          ),
          _buildSettingTile(
            context,
            'Daily Study Goal',
            '4 Hours / Day',
            icon: Icons.timer,
          ),
          const SizedBox(height: DesignSystem.padding),
          _buildSectionHeader('Notifications'),
          _buildSettingTile(
            context,
            'Morning Reminders',
            'Plan your day at 8:00 AM',
            trailing: Switch(value: true, onChanged: (v) {}, activeThumbColor: DesignSystem.primary),
          ),
          _buildSettingTile(
            context,
            'Mock Test Alerts',
            'New mock tests release',
            trailing: Switch(value: false, onChanged: (v) {}, activeThumbColor: DesignSystem.primary),
          ),
          const SizedBox(height: DesignSystem.padding * 2),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: DesignSystem.error.withValues(alpha: 0.1),
              foregroundColor: DesignSystem.error,
              side: const BorderSide(color: DesignSystem.error),
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text('Reset All Progress'),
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

  Widget _buildSettingTile(BuildContext context, String title, String subtitle, {Widget? trailing, IconData? icon}) {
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
          onTap: trailing == null ? () {} : null,
        ),
      ),
    );
  }
}
