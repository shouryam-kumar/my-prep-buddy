import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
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
  bool _isFollowing = false;
  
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
      final currentUser = service.effectiveUserId;
      _isOwnProfile = widget.targetUserId == null || widget.targetUserId == currentUser;

      if (_isOwnProfile) {
        final profile = await service.getProfile();
        final stats = await service.getDashboardStats();
        
        if (mounted) {
          setState(() {
            _profile = profile;
            _stats = stats;
            _isLoading = false;
          });
        }
      } else {
        final pubData = await service.getPublicProfileData(widget.targetUserId!);
        
        if (mounted) {
          setState(() {
            _profile = pubData['profile'] as Profile?;
            _stats = {
              'streak': pubData['streak'],
              'mockTestsCount': pubData['mockCount'],
            };
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      debugPrint('Error loading profile: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showEditNameDialog() {
    final c = context.prep;
    final controller = TextEditingController(text: _profile?.fullName ?? '');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: c.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: c.line),
        ),
        title: Text(
          'Edit Profile Name',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(color: c.ink),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Enter your name to personalize your study dashboards.',
              style: TextStyle(color: c.ink2, fontSize: 13, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              style: TextStyle(color: c.ink),
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                filled: true,
                fillColor: c.bg2,
                hintText: 'Enter your full name',
                hintStyle: TextStyle(color: c.ink3),
                prefixIcon: Icon(Icons.person, color: c.accent),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: c.line),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: c.line),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: c.accent, width: 1.5),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: c.ink3, fontWeight: FontWeight.w700)),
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
              backgroundColor: c.accent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Save Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showProfileOptionsMenu(BuildContext context) {
    final c = context.prep;
    showModalBottomSheet(
      context: context,
      backgroundColor: c.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_isOwnProfile) ...[
                ListTile(
                  leading: Icon(Icons.settings_rounded, color: c.ink),
                  title: Text('Settings', style: TextStyle(color: c.ink)),
                  onTap: () {
                    context.pop();
                    context.push('/settings');
                  },
                ),
                ListTile(
                  leading: Icon(Icons.edit_rounded, color: c.ink),
                  title: Text('Edit Profile Name', style: TextStyle(color: c.ink)),
                  onTap: () {
                    context.pop();
                    _showEditNameDialog();
                  },
                ),
              ] else ...[
                ListTile(
                  leading: Icon(Icons.share_rounded, color: c.ink),
                  title: Text('Share Profile', style: TextStyle(color: c.ink)),
                  onTap: () {
                    context.pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: const Text('Profile link copied!'), backgroundColor: c.good),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(Icons.report_problem_rounded, color: c.warn),
                  title: Text('Report User', style: TextStyle(color: c.ink)),
                  onTap: () {
                    context.pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: const Text('User reported.'), backgroundColor: c.accent),
                    );
                  },
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    
    if (_isLoading) {
      return Scaffold(
        backgroundColor: c.bg,
        body: Center(child: CircularProgressIndicator(color: c.accent)),
      );
    }

    final displayName = _isOwnProfile 
        ? (_profile?.fullName ?? 'Aspirant') 
        : (_profile?.fullName ?? 'Priya Nair');

    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: c.ink, size: 20),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Profile',
          style: TextStyle(
            color: c.ink,
            fontWeight: FontWeight.w800,
            fontSize: 19,
            letterSpacing: -0.4,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.more_vert_rounded, color: c.ink, size: 24),
            onPressed: () => _showProfileOptionsMenu(context),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: RefreshIndicator(
            onRefresh: _loadProfileData,
            color: c.accent,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar, Name, Bio Header
                  Center(child: _buildAvatarHeader(displayName, 9, 0.85, c)),
                  const SizedBox(height: 24),
    
                  // Followers / Following / Posts Social Stats Card
                  _buildSocialStats(c),
                  const SizedBox(height: 18),
    
                  // Follow / Message CTAs
                  _buildCTARow(c),
                  const SizedBox(height: 24),
    
                  // XP, Day streak, Best mock stats box
                  _buildKeyStatsCard(c),
                  const SizedBox(height: 28),
    
                  // Best Subjects Section
                  _buildSectionHeader('BEST SUBJECTS'),
                  const SizedBox(height: 12),
                  _buildBestSubjectsRow(c),
                  const SizedBox(height: 28),
    
                  // Consistency (Activity Grid) Section
                  _buildSectionHeader(
                    'CONSISTENCY', 
                    actionText: '17-week view',
                    onAction: () {},
                  ),
                  const SizedBox(height: 12),
                  _buildConsistencyCard(c),
                  const SizedBox(height: 28),
    
                  // Achievements Section
                  _buildSectionHeader(
                    'ACHIEVEMENTS',
                    actionText: '11 of 12',
                    onAction: () {},
                  ),
                  const SizedBox(height: 12),
                  _buildAchievementsList(c),
                  const SizedBox(height: 28),
    
                  // Recent Posts Section
                  _buildSectionHeader(
                    'RECENT POSTS',
                    actionText: 'See all',
                    onAction: () => context.push('/forum'),
                  ),
                  const SizedBox(height: 12),
                  _buildRecentPosts(c),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAvatarHeader(String name, int level, double progress, PrepColors c) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // Outer progress ring
            Container(
              width: 104,
              height: 104,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF10B981).withOpacity(0.2),
                  width: 3.5,
                ),
              ),
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 3.5,
                color: const Color(0xFF10B981),
                backgroundColor: Colors.transparent,
              ),
            ),
            // Solid Green Avatar Circle
            Container(
              width: 86,
              height: 86,
              decoration: const BoxDecoration(
                color: Color(0xFF10B981),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                name.isNotEmpty ? name[0].toUpperCase() : 'P',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Plus Jakarta Sans',
                ),
              ),
            ),
            // Level Pill
            Positioned(
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF047857),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    width: 2,
                  ),
                ),
                child: Text(
                  'Level $level',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 10.5,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        // Name and verified checkmark
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              name,
              style: TextStyle(
                color: c.ink,
                fontSize: 22,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.check_circle_rounded, color: Color(0xFF10B981), size: 20),
            if (_isOwnProfile) ...[
              const SizedBox(width: 4),
              IconButton(
                icon: Icon(Icons.edit_rounded, size: 16, color: c.accent),
                onPressed: _showEditNameDialog,
                tooltip: 'Edit name',
                constraints: const BoxConstraints(),
                padding: EdgeInsets.zero,
              ),
            ]
          ],
        ),
        const SizedBox(height: 4),
        // Badge
        const Text(
          '★  TOPPER · TOP 1%',
          style: TextStyle(
            color: Color(0xFF10B981),
            fontSize: 11.5,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.1,
          ),
        ),
        const SizedBox(height: 12),
        // Bio Text
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Cleared SSC CGL Tier 1 twice. Sharing Quant shortcuts & daily targets. Ask me anything about Time & Work.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: c.ink2,
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
          ),
        ),
        const SizedBox(height: 14),
        // Details Row (Exam and Location)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.assignment_turned_in_outlined, color: c.ink3, size: 15),
            const SizedBox(width: 4),
            Text(
              _profile?.targetExam ?? 'SSC CGL 2026',
              style: TextStyle(
                color: c.ink3,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 8),
            Text('•', style: TextStyle(color: c.ink3, fontSize: 12)),
            const SizedBox(width: 8),
            Icon(Icons.location_on_outlined, color: c.ink3, size: 15),
            const SizedBox(width: 4),
            const Text(
              'Kochi',
              style: TextStyle(
                color: Color(0xFF8A8077),
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialStats(PrepColors c) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: prepCard(context, radius: R.card),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildSocialItem('1,284', 'Followers', c),
          Container(width: 1, height: 28, color: c.line),
          _buildSocialItem('312', 'Following', c),
          Container(width: 1, height: 28, color: c.line),
          _buildSocialItem('96', 'Posts', c),
        ],
      ),
    );
  }

  Widget _buildSocialItem(String count, String label, PrepColors c) {
    return Column(
      children: [
        Text(
          count,
          style: TextStyle(
            color: c.ink,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: TextStyle(
            color: c.ink3,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildCTARow(PrepColors c) {
    if (_isOwnProfile) return const SizedBox.shrink();
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 48,
            child: FilledButton(
              onPressed: () {
                setState(() {
                  _isFollowing = !_isFollowing;
                });
              },
              style: FilledButton.styleFrom(
                backgroundColor: _isFollowing ? c.good : c.accent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _isFollowing ? Icons.done_rounded : Icons.person_add_alt_1_rounded,
                    size: 18,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 8),
                  Text(_isFollowing ? 'Following' : 'Follow'),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SizedBox(
            height: 48,
            child: OutlinedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Chat started successfully'),
                    backgroundColor: c.accent,
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: c.ink,
                backgroundColor: c.surface,
                side: BorderSide(color: c.lineStrong, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.chat_bubble_outline_rounded, size: 18, color: c.ink),
                  const SizedBox(width: 8),
                  const Text('Message'),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildKeyStatsCard(PrepColors c) {
    final streak = _isOwnProfile ? (_stats?['streak'] ?? 128) : 128;
    final totalXp = _isOwnProfile ? (_profile?.totalXp ?? 14200) : 14200;
    
    String xpStr = '${(totalXp / 1000).toStringAsFixed(1)}k';
    if (totalXp < 1000) xpStr = '$totalXp';

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: prepCard(context, radius: R.card),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildKeyStatItem(
            xpStr,
            'Total XP',
            Icons.star_rounded,
            const Color(0xFFF59E0B),
            const Color(0xFFFEF3C7),
            c,
          ),
          Container(width: 1, height: 36, color: c.line),
          _buildKeyStatItem(
            '$streak',
            'Day streak',
            Icons.local_fire_department_rounded,
            const Color(0xFFF97316),
            const Color(0xFFFFEDD5),
            c,
          ),
          Container(width: 1, height: 36, color: c.line),
          _buildKeyStatItem(
            '94%',
            'Best mock',
            Icons.check_box_outlined,
            const Color(0xFF10B981),
            const Color(0xFFD1FAE5),
            c,
          ),
        ],
      ),
    );
  }

  Widget _buildKeyStatItem(
    String value,
    String label,
    IconData icon,
    Color iconColor,
    Color iconBg,
    PrepColors c,
  ) {
    return Column(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: Icon(icon, color: iconColor, size: 20),
        ),
        const SizedBox(height: 10),
        Text(
          value,
          style: TextStyle(
            color: c.ink,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: TextStyle(
            color: c.ink3,
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildBestSubjectsRow(PrepColors c) {
    return Row(
      children: [
        Expanded(
          child: _buildSubjectCard(
            '↑ STRONGEST',
            'Quant Aptitude',
            '93% accuracy • 2,100 solved',
            0.93,
            c,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildSubjectCard(
            '↑ STRONG',
            'Reasoning',
            '88% accuracy • 1,640 solved',
            0.88,
            c,
          ),
        ),
      ],
    );
  }

  Widget _buildSubjectCard(
    String badgeText,
    String title,
    String statsText,
    double progress,
    PrepColors c,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: prepCard(context, radius: R.card),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            badgeText,
            style: const TextStyle(
              color: Color(0xFF10B981),
              fontSize: 10.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              color: c.ink,
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            statsText,
            style: TextStyle(
              color: c.ink2,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: c.line,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF10B981)),
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConsistencyCard(PrepColors c) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: prepCard(context, radius: R.card),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Study activity',
                style: TextStyle(
                  color: c.ink,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: c.goodWeak,
                  borderRadius: BorderRadius.circular(R.pill),
                ),
                child: const Text(
                  '128-day streak',
                  style: TextStyle(
                    color: Color(0xFF1F9D57),
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Scrollable Contribution Grid
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(17, (colIndex) {
                return Padding(
                  padding: const EdgeInsets.only(right: 3.5),
                  child: Column(
                    children: List.generate(7, (rowIndex) {
                      final intensity = _getGridIntensity(colIndex, rowIndex);
                      Color color = c.bg2;
                      if (intensity == 1) {
                        color = const Color(0xFFFFEDD5);
                      } else if (intensity == 2) {
                        color = const Color(0xFFFDBA74);
                      } else if (intensity == 3) {
                        color = const Color(0xFFF97316);
                      } else if (intensity == 4) {
                        color = const Color(0xFFEA580C);
                      }

                      return Container(
                        width: 10,
                        height: 10,
                        margin: const EdgeInsets.symmetric(vertical: 1.8),
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(2.5),
                        ),
                      );
                    }),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text('Less', style: TextStyle(color: c.ink3, fontSize: 11, fontWeight: FontWeight.w600)),
              const SizedBox(width: 4),
              _buildGridLegendBox(c.bg2),
              const SizedBox(width: 3),
              _buildGridLegendBox(const Color(0xFFFFEDD5)),
              const SizedBox(width: 3),
              _buildGridLegendBox(const Color(0xFFFDBA74)),
              const SizedBox(width: 3),
              _buildGridLegendBox(const Color(0xFFF97316)),
              const SizedBox(width: 3),
              _buildGridLegendBox(const Color(0xFFEA580C)),
              const SizedBox(width: 4),
              Text('More', style: TextStyle(color: c.ink3, fontSize: 11, fontWeight: FontWeight.w600)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildGridLegendBox(Color color) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  int _getGridIntensity(int col, int row) {
    final index = col * 7 + row;
    if (index % 11 == 0) return 4;
    if (index % 7 == 0) return 3;
    if (index % 5 == 0) return 2;
    if (index % 3 == 0) return 1;
    if (index % 2 == 0) return 0;
    return 2;
  }

  Widget _buildAchievementsList(PrepColors c) {
    final achievements = [
      {
        'title': 'Top 1%',
        'icon': Icons.star_rounded,
        'color': const Color(0xFF7C3AED),
        'bg': const Color(0xFFF3E8FF),
      },
      {
        'title': '100-day streak',
        'icon': Icons.local_fire_department_rounded,
        'color': const Color(0xFFF97316),
        'bg': const Color(0xFFFFEDD5),
      },
      {
        'title': '90% mock',
        'icon': Icons.check_rounded,
        'color': const Color(0xFF10B981),
        'bg': const Color(0xFFD1FAE5),
      },
      {
        'title': '2k cards',
        'icon': Icons.bookmark_rounded,
        'color': const Color(0xFFEF4444),
        'bg': const Color(0xFFFEE2E2),
      },
    ];

    return SizedBox(
      height: 84,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: achievements.length,
        itemBuilder: (context, index) {
          final item = achievements[index];
          return Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Column(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: item['bg'] as Color,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    item['icon'] as IconData,
                    color: item['color'] as Color,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item['title'] as String,
                  style: TextStyle(
                    color: c.ink2,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildRecentPosts(PrepColors c) {
    final posts = [
      {
        'tag': 'QUANT',
        'title': 'My 3-step trick for Time & Work',
        'body': 'Convert everything to "units of work per day" first — it makes the rest trivial. Worked example inside.',
        'likes': '142',
        'replies': '36',
        'time': '1d ago',
      },
      {
        'tag': 'STRATEGY',
        'title': 'How I plan a 7-day revision sprint',
        'body': 'Two subjects a day, one full mock on Sunday. Here\'s the exact timetable I followed before Tier 1.',
        'likes': '89',
        'replies': '21',
        'time': '4d ago',
      },
    ];

    return Column(
      children: posts.map((post) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(18),
          decoration: prepCard(context, radius: R.card),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: c.bg2,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  post['tag']!,
                  style: TextStyle(
                    color: c.ink3,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                post['title']!,
                style: TextStyle(
                  color: c.ink,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                post['body']!,
                style: TextStyle(
                  color: c.ink2,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Icon(Icons.arrow_upward_rounded, size: 16, color: c.ink3),
                  const SizedBox(width: 4),
                  Text(
                    post['likes']!,
                    style: TextStyle(
                      color: c.ink3,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 18),
                  Icon(Icons.chat_bubble_outline_rounded, size: 15, color: c.ink3),
                  const SizedBox(width: 4),
                  Text(
                    post['replies']!,
                    style: TextStyle(
                      color: c.ink3,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    post['time']!,
                    style: TextStyle(
                      color: c.ink3,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSectionHeader(String title, {String? actionText, VoidCallback? onAction}) {
    final c = context.prep;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title.toUpperCase(),
          style: TextStyle(
            color: c.ink3,
            fontSize: 11.5,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
        if (actionText != null && onAction != null)
          GestureDetector(
            onTap: onAction,
            child: Text(
              actionText,
              style: TextStyle(
                color: c.accent,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
      ],
    );
  }
}
