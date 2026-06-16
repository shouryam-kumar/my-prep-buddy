import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/models/profile.dart';

class ProfileScreen extends StatefulWidget {
  final String? targetUserId;
  const ProfileScreen({super.key, this.targetUserId});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoading = true;
  bool _isOwnProfile = true;
  
  Profile? _profile;
  Map<String, dynamic>? _stats;
  Map<String, double> _heatmap = {};
  Map<String, dynamic>? _topStrength;
  Map<String, dynamic>? _topWeakness;
  String? _memberSince;

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    setState(() => _isLoading = true);
    try {
      final service = context.read<SupabaseService>();
      final currentUser = service.effectiveUserId;
      _isOwnProfile = widget.targetUserId == null || widget.targetUserId == currentUser;

      if (_isOwnProfile) {
        final profile = await service.getProfile();
        final stats = await service.getDashboardStats();
        final heatmap = await service.getActivityHeatmap(currentUser);
        // Own profile needs public fetch for combat record
        final pubData = await service.getPublicProfileData(currentUser);
        
        setState(() {
          _profile = profile;
          _stats = stats;
          _heatmap = heatmap;
          _topStrength = pubData['topStrength'] as Map<String, dynamic>?;
          _topWeakness = pubData['topWeakness'] as Map<String, dynamic>?;
          
          final dateStr = pubData['created_at'] as String?;
          if (dateStr != null) {
            final date = DateTime.tryParse(dateStr);
            if (date != null) {
              const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
              _memberSince = '${months[date.month - 1]} ${date.year}';
            }
          }
          _isLoading = false;
        });
      } else {
        final pubData = await service.getPublicProfileData(widget.targetUserId!);
        final heatmap = await service.getActivityHeatmap(widget.targetUserId!);
        
        setState(() {
          _profile = pubData['profile'] as Profile?;
          _stats = {
            'streak': pubData['streak'],
            'mockTestsCount': pubData['mockCount'],
          };
          _heatmap = heatmap;
          _topStrength = pubData['topStrength'] as Map<String, dynamic>?;
          _topWeakness = pubData['topWeakness'] as Map<String, dynamic>?;
          
          final dateStr = pubData['created_at'] as String?;
          if (dateStr != null) {
            final date = DateTime.tryParse(dateStr);
            if (date != null) {
              const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
              _memberSince = '${months[date.month - 1]} ${date.year}';
            }
          }
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading profile: $e');
      setState(() => _isLoading = false);
    }
  }

  int _calculateLevel(int xp) {
    return (sqrt(xp) / 5).floor() + 1; // Simple progression curve
  }

  String _getTitleForLevel(int level) {
    if (level < 5) return 'Novice Aspirant';
    if (level < 10) return 'Dedicated Scholar';
    if (level < 20) return 'Tactical Expert';
    if (level < 30) return 'Master Strategist';
    return 'Prep OS Legend';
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
                  _loadProfileData();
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
    final int totalXp = _profile?.totalXp ?? 0;
    final int level = _calculateLevel(totalXp);
    final String title = _getTitleForLevel(level);
    
    // Level progress calculation
    final int currentLevelBaseXp = pow((level - 1) * 5, 2).toInt();
    final int nextLevelBaseXp = pow(level * 5, 2).toInt();
    final int xpIntoLevel = totalXp - currentLevelBaseXp;
    final int xpRequiredForNextLevel = nextLevelBaseXp - currentLevelBaseXp;
    final double levelProgress = xpRequiredForNextLevel > 0 ? (xpIntoLevel / xpRequiredForNextLevel) : 0.0;

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text(_isOwnProfile ? 'Your Profile' : '$displayName\'s Profile'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: _isOwnProfile ? [
          IconButton(
            icon: const Icon(Icons.settings), 
            onPressed: () async {
              await context.push('/settings');
              _loadProfileData();
            },
          ),
        ] : null,
      ),
      body: RefreshIndicator(
        onRefresh: _loadProfileData,
        color: DesignSystem.primary,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(DesignSystem.padding),
          child: Column(
            children: [
              // 1. Gamer Tag Header
              _buildGamerTag(displayName, level, title, levelProgress),
              
              const SizedBox(height: 32),
              
              // 2. The Stat Bar
              _buildStatBar(),
              
              const SizedBox(height: 32),
              
              // 3. Consistency Heatmap
              _buildSectionHeader('Consistency Heatmap'),
              const SizedBox(height: 16),
              _buildHeatmap(),
              
              const SizedBox(height: 32),
              
              // 4. Combat Record
              _buildSectionHeader('Combat Record'),
              const SizedBox(height: 16),
              _buildCombatRecord(),
              
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGamerTag(String name, int level, String title, double progress) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 120,
              height: 120,
              child: CircularProgressIndicator(
                value: progress,
                backgroundColor: Colors.white.withValues(alpha: 0.05),
                color: DesignSystem.accent,
                strokeWidth: 6,
              ),
            ),
            const CircleAvatar(
              radius: 50,
              backgroundColor: DesignSystem.primary,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            Positioned(
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: DesignSystem.accent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: DesignSystem.background, width: 2),
                ),
                child: Text('LVL $level', style: const TextStyle(color: DesignSystem.background, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isOwnProfile) const SizedBox(width: 32),
            Text(
              name,
              style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            if (_isOwnProfile) ...[
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.edit, size: 18, color: DesignSystem.primary),
                onPressed: _showEditNameDialog,
                tooltip: 'Edit name',
              ),
            ]
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.military_tech, color: DesignSystem.warning, size: 16),
            const SizedBox(width: 4),
            Text(
              title.toUpperCase(),
              style: const TextStyle(color: DesignSystem.warning, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.1),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text('Member since ${_memberSince ?? "Recently"}', style: const TextStyle(color: Colors.white54, fontSize: 10)),
        ),
      ],
    );
  }

  Widget _buildStatBar() {
    final streak = _stats?['streak'] ?? 0;
    final totalXp = _profile?.totalXp ?? 0;
    final mockCount = _stats?['mockTestsCount'] ?? 0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatItem('$totalXp', 'Total XP', Icons.stars, DesignSystem.accent),
          Container(width: 1, height: 40, color: Colors.white10),
          _buildStatItem('$streak', 'Day Streak', Icons.local_fire_department, DesignSystem.warning),
          Container(width: 1, height: 40, color: Colors.white10),
          _buildStatItem('$mockCount', 'Mock Tests', Icons.assignment, DesignSystem.primary),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11)),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildHeatmap() {
    // Determine the last 30 days window
    final today = DateTime.now();
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Last 30 Days Activity', style: TextStyle(color: Colors.white54, fontSize: 12)),
          const SizedBox(height: 16),
          // Heatmap Grid (about 4 weeks, 7 days per column)
          SizedBox(
            height: 120, // 7 boxes * 12px + 6 gaps * 4px
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              reverse: true, // Scroll from right (today) to left
              itemCount: 5, // ~30 days is about 4.5 columns
              itemBuilder: (context, colIndex) {
                return Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(7, (rowIndex) {
                      // Calculate the date for this cell
                      final daysAgo = (colIndex * 7) + rowIndex;
                      if (daysAgo >= 30) return const SizedBox(width: 14, height: 14); // Empty space for days > 30

                      final dateStr = today.subtract(Duration(days: daysAgo)).toIso8601String().split('T').first;
                      final intensity = _heatmap[dateStr] ?? 0.0;
                      
                      Color boxColor = Colors.white.withValues(alpha: 0.05);
                      if (intensity > 0.0) {
                        boxColor = DesignSystem.primary.withValues(alpha: 0.2 + (intensity * 0.8));
                      }
                      
                      return Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: boxColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Text('Less', style: TextStyle(color: Colors.white54, fontSize: 10)),
              const SizedBox(width: 8),
              _buildLegendBox(Colors.white.withValues(alpha: 0.05)),
              const SizedBox(width: 4),
              _buildLegendBox(DesignSystem.primary.withValues(alpha: 0.4)),
              const SizedBox(width: 4),
              _buildLegendBox(DesignSystem.primary.withValues(alpha: 0.7)),
              const SizedBox(width: 4),
              _buildLegendBox(DesignSystem.primary),
              const SizedBox(width: 8),
              const Text('More', style: TextStyle(color: Colors.white54, fontSize: 10)),
            ],
          )
        ],
      ),
    );
  }
  
  Widget _buildLegendBox(Color color) {
    return Container(width: 10, height: 10, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)));
  }

  Widget _buildCombatRecord() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: DesignSystem.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: DesignSystem.primary.withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.arrow_upward, color: DesignSystem.primary),
                const SizedBox(height: 8),
                const Text('Top Strength', style: TextStyle(color: Colors.white54, fontSize: 11)),
                const SizedBox(height: 4),
                Text(
                  _topStrength?['topic'] ?? 'N/A', 
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  _topStrength != null ? '${((_topStrength!['accuracy'] as num) * 100).toInt()}% Accuracy' : 'Need more data', 
                  style: const TextStyle(color: DesignSystem.primary, fontSize: 12, fontWeight: FontWeight.bold)
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: DesignSystem.error.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: DesignSystem.error.withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.arrow_downward, color: DesignSystem.error),
                const SizedBox(height: 8),
                const Text('Top Weakness', style: TextStyle(color: Colors.white54, fontSize: 11)),
                const SizedBox(height: 4),
                Text(
                  _topWeakness?['topic'] ?? 'N/A', 
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  _topWeakness != null ? '${((_topWeakness!['accuracy'] as num) * 100).toInt()}% Accuracy' : 'Need more data', 
                  style: const TextStyle(color: DesignSystem.error, fontSize: 12, fontWeight: FontWeight.bold)
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

