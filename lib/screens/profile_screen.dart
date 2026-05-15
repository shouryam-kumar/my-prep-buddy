import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings), 
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignSystem.padding),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: DesignSystem.primary,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Shouryam Kumar',
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              'SSC CGL Aspirant',
              style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 16),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStat('Streak', '12 Days', Icons.local_fire_department, DesignSystem.warning),
                _buildStat('Mock Tests', '24', Icons.assignment, DesignSystem.primary),
                _buildStat('Rank', '#452', Icons.emoji_events, DesignSystem.accent),
              ],
            ),
            const SizedBox(height: 30),
            _buildSectionHeader(context, 'Achievements'),
            const SizedBox(height: 12),
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildAchievement('Early Bird', 'Studied at 5 AM', Icons.wb_sunny),
                  _buildAchievement('Mock Pro', 'Finished 10 Mocks', Icons.star),
                  _buildAchievement('Streak King', '7 Day Streak', Icons.bolt),
                  _buildAchievement('Accuracy Ninja', '90%+ in a test', Icons.gps_fixed),
                ],
              ),
            ),
            const SizedBox(height: 30),
            _buildSectionHeader(context, 'Recent Activity'),
            const SizedBox(height: 12),
            const GlassCard(
              child: Column(
                children: [
                  _ActivityItem(title: 'Completed Mock Test #13', time: '2 hours ago'),
                  Divider(color: Colors.white10),
                  _ActivityItem(title: 'Solved 50 Quant questions', time: 'Yesterday'),
                  Divider(color: Colors.white10),
                  _ActivityItem(title: 'Achieved 12 Day Streak', time: 'Yesterday'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12)),
      ],
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 18)),
        const Text('View All', style: TextStyle(color: DesignSystem.primary, fontSize: 14)),
      ],
    );
  }

  Widget _buildAchievement(String title, String desc, IconData icon) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      child: GlassCard(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: DesignSystem.accent, size: 30),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12), textAlign: TextAlign.center),
            Text(desc, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 10), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _ActivityItem extends StatelessWidget {
  final String title;
  final String time;

  const _ActivityItem({required this.title, required this.time});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14))),
          Text(time, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12)),
        ],
      ),
    );
  }
}
