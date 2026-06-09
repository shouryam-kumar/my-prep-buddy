import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/models/profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoading = true;
  Profile? _profile;
  Map<String, dynamic>? _stats;

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    setState(() => _isLoading = true);
    try {
      final service = context.read<SupabaseService>();
      final profile = await service.getProfile();
      final stats = await service.getDashboardStats();
      setState(() {
        _profile = profile;
        _stats = stats;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Error loading profile: $e');
      setState(() => _isLoading = false);
    }
  }

  void _showEditNameDialog() {
    final controller = TextEditingController(text: _profile?.fullName ?? '');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: DesignSystem.background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: const BorderSide(color: Colors.white10)),
        title: Text(
          'Edit Profile Name',
          style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enter your name to personalize your study dashboards.',
              style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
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
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            onPressed: () async {
              final newName = controller.text.trim();
              if (newName.isNotEmpty) {
                final service = context.read<SupabaseService>();
                final navigator = Navigator.of(context);
                await service.updateProfileSetup(
                  exam: _profile?.targetExam ?? 'SSC CGL',
                  hours: _profile?.studyHoursDaily ?? 4,
                  fullName: newName,
                );
                if (mounted) {
                  navigator.pop();
                  _loadProfileData(); // Reload profile from DB
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: DesignSystem.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Save Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: DesignSystem.background,
        body: Center(child: CircularProgressIndicator(color: DesignSystem.primary)),
      );
    }

    final displayName = _profile?.fullName ?? 'Aspirant';
    final targetExam = _profile?.targetExam ?? 'SSC CGL';
    final streak = _stats?['streak'] ?? 0;
    final solvedCount = _stats?['solved'] ?? 0;
    final mockCount = _stats?['mockTestsCount'] ?? 0;
    final double accuracy = double.tryParse(_stats?['accuracy'] ?? '0.0') ?? 0.0;

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings), 
            onPressed: () async {
              await context.push('/settings');
              // Reload when returning from settings (e.g. in case of progress reset)
              _loadProfileData();
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadProfileData,
        color: DesignSystem.primary,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(DesignSystem.padding),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: DesignSystem.primary,
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
              const SizedBox(height: 16),
              
              // Interactive editable Name display
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(width: 32), // spacer to offset edit button for visual centering
                  Text(
                    displayName,
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.edit, size: 18, color: DesignSystem.primary),
                    onPressed: _showEditNameDialog,
                    tooltip: 'Edit name',
                  ),
                ],
              ),
              
              Text(
                '$targetExam Aspirant',
                style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 16),
              ),
              const SizedBox(height: 30),
              
              // Dynamic stats row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStat('Streak', '$streak Days', Icons.local_fire_department, DesignSystem.warning),
                  _buildStat('XP', '${_profile?.totalXp ?? 0}', Icons.stars, DesignSystem.accent),
                  _buildStat('Solved', '$solvedCount Qs', Icons.task_alt, DesignSystem.primary),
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
                    if (streak >= 7)
                      _buildAchievement('Streak King', '7 Day Streak Active', Icons.bolt, DesignSystem.warning)
                    else
                      _buildAchievement('Early Bird', 'Active Study Track', Icons.wb_sunny, Colors.amber),
                    
                    if (accuracy >= 80 && solvedCount >= 10)
                      _buildAchievement('Accuracy Ninja', '90%+ in Drills', Icons.gps_fixed, DesignSystem.primary)
                    else
                      _buildAchievement('Scholar', 'Began Practice Loop', Icons.school, DesignSystem.primary),

                    if (mockCount > 0)
                      _buildAchievement('Mock Pro', 'Attempted First Mock', Icons.star, DesignSystem.accent)
                    else
                      _buildAchievement('Rookie', 'Registered Account', Icons.verified_user, DesignSystem.accent),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              
              _buildSectionHeader(context, 'Recent Activity'),
              const SizedBox(height: 12),
              GlassCard(
                child: Column(
                  children: [
                    if (solvedCount > 0)
                      _ActivityItem(
                        title: 'Solved $solvedCount adaptive study questions',
                        time: 'Just now',
                      )
                    else
                      const _ActivityItem(
                        title: 'Completed setup and diagnostic placement test',
                        time: 'Just now',
                      ),
                    const Divider(color: Colors.white10),
                    _ActivityItem(
                      title: 'Set target exam focus to $targetExam',
                      time: 'Recent',
                    ),
                  ],
                ),
              ),
            ],
          ),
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

  Widget _buildAchievement(String title, String desc, IconData icon, Color color) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      child: GlassCard(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 30),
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
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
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
