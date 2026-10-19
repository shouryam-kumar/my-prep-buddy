import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:exam_prep_os/learn/levels.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:exam_prep_os/services/streak_service.dart';
import 'package:intl/intl.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/models/profile.dart';
import 'package:exam_prep_os/screens/profile/my_cards_section.dart';

class ProfileScreen extends StatefulWidget {
  final String? targetUserId;
  /// The Profile tab, which has nothing to go back to (as opposed to a pushed
  /// /profile page).
  final bool isTab;
  const ProfileScreen({super.key, this.targetUserId, this.isTab = false});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoading = true;
  bool _isOwnProfile = true;
  Profile? _profile;
  Map<String, dynamic>? _stats;
  Map<String, dynamic>? _topStrength;
  Map<String, dynamic>? _topWeakness;
  double? _bestMock; // 0–1, own profile only (RLS)
  Map<String, double> _heatmap = {};
  List<Map<String, dynamic>> _posts = [];
  int _postCount = 0;
  DateTime? _joinedAt;
  int _refreshes = 0; // rebuilds the on-device sections on pull-to-refresh

  static const int _heatmapWeeks = 17;

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    setState(() {
      _isLoading = _profile == null;
      _refreshes++;
    });
    final service = context.read<SupabaseService>();
    final currentUser = service.effectiveUserId;
    _isOwnProfile = widget.targetUserId == null || widget.targetUserId == currentUser;
    final userId = widget.targetUserId ?? currentUser;
    final cacheKey = 'profile_view_$userId';
    final prefs = await SharedPreferences.getInstance();

    // The saved copy first, so Profile opens instantly and works offline.
    if (_profile == null) {
      try {
        final saved = prefs.getString(cacheKey);
        if (saved != null && mounted) _apply(Map<String, dynamic>.from(jsonDecode(saved) as Map));
      } catch (_) {}
    }

    try {
      final results = await Future.wait([
        service.getPublicProfileData(userId),
        service.getActivityHeatmap(userId, days: _heatmapWeeks * 7),
        service.getUserForumPosts(userId),
        service.getBestMockScore(userId),
      ]).timeout(const Duration(seconds: 10));
      final pubData = results[0] as Map<String, dynamic>;
      final posts = results[2] as ({List<Map<String, dynamic>> posts, int total});
      final snapshot = <String, dynamic>{
        'profile': (pubData['profile'] as Profile?)?.toJson(),
        'streak': pubData['streak'],
        'mockCount': pubData['mockCount'],
        'created_at': pubData['created_at']?.toString(),
        'topStrength': pubData['topStrength'],
        'topWeakness': pubData['topWeakness'],
        'heatmap': results[1] as Map<String, double>,
        'posts': posts.posts,
        'postTotal': posts.total,
        'bestMock': results[3] as double?,
      };
      if (mounted) _apply(snapshot);
      try {
        await prefs.setString(cacheKey, jsonEncode(snapshot));
      } catch (e) {
        debugPrint('Profile: not cached ($e)');
      }
    } catch (e) {
      debugPrint('Error loading profile: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  /// Shows a profile snapshot: fresh from the server or the saved copy.
  void _apply(Map<String, dynamic> data) {
    final profileJson = data['profile'];
    setState(() {
      _profile = profileJson is Map ? Profile.fromJson(Map<String, dynamic>.from(profileJson)) : null;
      _stats = {
        'streak': data['streak'],
        'mockTestsCount': data['mockCount'],
      };
      _topStrength = data['topStrength'] == null ? null : Map<String, dynamic>.from(data['topStrength'] as Map);
      _topWeakness = data['topWeakness'] == null ? null : Map<String, dynamic>.from(data['topWeakness'] as Map);
      _joinedAt = DateTime.tryParse(data['created_at']?.toString() ?? '');
      _heatmap = {
        for (final e in Map<String, dynamic>.from(data['heatmap'] as Map? ?? const {}).entries)
          e.key: (e.value as num).toDouble(),
      };
      _posts = [for (final p in data['posts'] as List? ?? const []) Map<String, dynamic>.from(p as Map)];
      _postCount = (data['postTotal'] as num?)?.toInt() ?? _posts.length;
      _bestMock = (data['bestMock'] as num?)?.toDouble();
      _isLoading = false;
    });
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

    final displayName = _profile?.fullName ?? 'Aspirant';
    final int xp = _isOwnProfile ? context.watch<StreakService>().state.totalXp : (_profile?.totalXp ?? 0);
    final lvl = Level.fromXp(xp); // same formula as Community
    final int level = lvl.level;
    final double levelProgress = lvl.progress;

    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        leading: !widget.isTab
            ? IconButton(
                icon: Icon(Icons.arrow_back_ios_new_rounded, color: c.ink, size: 20),
                onPressed: () => context.pop(),
              )
            : null,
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
                  Center(child: _buildAvatarHeader(displayName, level, levelProgress, c)),
                  const SizedBox(height: 24),

                  // Posts / Mocks / Joined
                  _buildSocialStats(c),
                  const SizedBox(height: 24),

                  // XP, Day streak, Best mock stats box
                  _buildKeyStatsCard(c),
                  const SizedBox(height: 28),

                  if (_isOwnProfile) ...[
                    _buildSectionHeader('SUBJECT MASTERY'),
                    const SizedBox(height: 12),
                    SubjectMasteryRings(key: ValueKey('rings$_refreshes')),
                    const SizedBox(height: 24),
                    _buildSectionHeader('MY CARDS'),
                    const SizedBox(height: 12),
                    MyCardsSection(key: ValueKey('cards$_refreshes')),
                    const SizedBox(height: 24),
                    const StreakFreezeCard(),
                    const SizedBox(height: 28),
                    _buildSectionHeader('MORE'),
                    const SizedBox(height: 12),
                    _buildMoreLinks(c),
                    const SizedBox(height: 28),
                  ],

                  // Best Subjects Section
                  _buildSectionHeader('STRENGTHS & GAPS'),
                  const SizedBox(height: 12),
                  _buildBestSubjectsRow(c),
                  const SizedBox(height: 28),

                  // Consistency (Activity Grid) Section
                  _buildSectionHeader('CONSISTENCY · LAST $_heatmapWeeks WEEKS'),
                  const SizedBox(height: 12),
                  _buildConsistencyCard(c),
                  const SizedBox(height: 28),

                  // Achievements Section
                  _buildSectionHeader(
                    'ACHIEVEMENTS',
                    actionText: '${_achievements().where((a) => a['earned'] == true).length} of ${_achievements().length}',
                  ),
                  const SizedBox(height: 12),
                  _buildAchievementsList(c),
                  const SizedBox(height: 28),

                  // Recent Posts Section
                  _buildSectionHeader(
                    'RECENT POSTS',
                    actionText: 'Forum',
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
                  color: context.prep.xp.withValues(alpha: 0.2),
                  width: 3.5,
                ),
              ),
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 3.5,
                color: context.prep.xp,
                backgroundColor: Colors.transparent,
              ),
            ),
            // Solid Green Avatar Circle
            Container(
              width: 86,
              height: 86,
              decoration: BoxDecoration(
                color: context.prep.accent,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                name.isNotEmpty ? name[0].toUpperCase() : 'P',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // Level Pill
            Positioned(
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: Color.lerp(context.prep.accent, Colors.black, 0.3),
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
        const SizedBox(height: 10),
        // Details Row (Exam)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.assignment_turned_in_outlined, color: c.ink3, size: 15),
            const SizedBox(width: 4),
            Text(
              _profile?.targetExam ?? 'No target exam set',
              style: TextStyle(
                color: c.ink3,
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
          _buildSocialItem('$_postCount', 'Posts', c),
          Container(width: 1, height: 28, color: c.line),
          // Others' tests are hidden by RLS, so only show the count on your own profile
          _buildSocialItem(_isOwnProfile ? '${_stats?['mockTestsCount'] ?? 0}' : '—', 'Mocks', c),
          Container(width: 1, height: 28, color: c.line),
          _buildSocialItem(_joinedAt != null ? DateFormat('MMM yyyy').format(_joinedAt!) : '—', 'Joined', c),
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

  Widget _buildKeyStatsCard(PrepColors c) {
    final streak = _isOwnProfile ? context.watch<StreakService>().state.streak : (_stats?['streak'] ?? 0);
    final totalXp = _isOwnProfile ? context.watch<StreakService>().state.totalXp : (_profile?.totalXp ?? 0);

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
            c.xpInk,
            c.xp.withValues(alpha: 0.16),
            c,
          ),
          Container(width: 1, height: 36, color: c.line),
          _buildKeyStatItem(
            '$streak',
            'Day streak',
            Icons.local_fire_department_rounded,
            c.flame,
            c.flameWeak,
            c,
          ),
          Container(width: 1, height: 36, color: c.line),
          _buildKeyStatItem(
            _bestMock != null ? '${(_bestMock! * 100).round()}%' : '—',
            'Best mock',
            Icons.check_box_outlined,
            c.good,
            c.goodWeak,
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
    // Needs a topic with more than 5 attempts (see getPublicProfileData)
    if (_topStrength == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: prepCard(context, radius: R.card),
        child: Text(
          _isOwnProfile
              ? 'Practise a topic a few times to see your strongest and weakest areas here.'
              : 'Not enough practice yet to show strengths.',
          style: TextStyle(color: c.ink2, fontSize: 13, fontWeight: FontWeight.w600, height: 1.4),
        ),
      );
    }
    final strongAcc = ((_topStrength!['accuracy'] as num?) ?? 0).toDouble();
    final weakAcc = ((_topWeakness?['accuracy'] as num?) ?? 0).toDouble();
    final sameTopic = _topWeakness == null || _topWeakness!['topic'] == _topStrength!['topic'];
    return Row(
      children: [
        Expanded(
          child: _buildSubjectCard(
            '↑ STRONGEST',
            _topStrength!['topic'] ?? 'Unknown',
            '${(strongAcc * 100).round()}% accuracy • ${_topStrength!['subject']}',
            strongAcc,
            c,
          ),
        ),
        if (!sameTopic) ...[
          const SizedBox(width: 12),
          Expanded(
            child: _buildSubjectCard(
              '↓ NEEDS WORK',
              _topWeakness!['topic'] ?? 'Unknown',
              '${(weakAcc * 100).round()}% accuracy • ${_topWeakness!['subject']}',
              weakAcc,
              c,
            ),
          ),
        ],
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
    final tone = badgeText.startsWith('↓') ? c.bad : c.good;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: prepCard(context, radius: R.card),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            badgeText,
            style: TextStyle(
              color: tone,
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
              valueColor: AlwaysStoppedAnimation<Color>(tone),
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
                  color: c.flameWeak,
                  borderRadius: BorderRadius.circular(R.pill),
                ),
                child: Text(
                  '${_isOwnProfile ? context.watch<StreakService>().state.streak : (_stats?['streak'] ?? 0)}-day streak',
                  style: TextStyle(
                    color: c.flame,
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
              children: List.generate(_heatmapWeeks, (colIndex) {
                return Padding(
                  padding: const EdgeInsets.only(right: 3.5),
                  child: Column(
                    children: List.generate(7, (rowIndex) {
                      final intensity = _getGridIntensity(colIndex, rowIndex);
                      Color color = c.bg2;
                      if (intensity == 1) {
                        color = c.accent.withValues(alpha: 0.25);
                      } else if (intensity == 2) {
                        color = c.accent.withValues(alpha: 0.5);
                      } else if (intensity == 3) {
                        color = c.accent.withValues(alpha: 0.75);
                      } else if (intensity == 4) {
                        color = c.accent;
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
              _buildGridLegendBox(c.accent.withValues(alpha: 0.25)),
              const SizedBox(width: 3),
              _buildGridLegendBox(c.accent.withValues(alpha: 0.5)),
              const SizedBox(width: 3),
              _buildGridLegendBox(c.accent.withValues(alpha: 0.75)),
              const SizedBox(width: 3),
              _buildGridLegendBox(c.accent),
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

  /// 0–4 intensity for a grid cell; columns are weeks (oldest first) and the
  /// last cell is today.
  int _getGridIntensity(int col, int row) {
    final daysAgo = (_heatmapWeeks * 7 - 1) - (col * 7 + row);
    final day = DateTime.now().subtract(Duration(days: daysAgo));
    final v = _heatmap[DateFormat('yyyy-MM-dd').format(day)] ?? 0.0;
    if (v <= 0) return 0;
    if (v < 0.25) return 1;
    if (v < 0.5) return 2;
    if (v < 0.9) return 3;
    return 4;
  }

  List<Map<String, dynamic>> _achievements() {
    final c = context.prep;
    final int streak = _isOwnProfile ? context.read<StreakService>().state.streak : (_stats?['streak'] as num?)?.toInt() ?? 0;
    final int xp = _isOwnProfile ? context.read<StreakService>().state.totalXp : (_profile?.totalXp ?? 0);
    return [
      {
        'title': '7-day streak',
        'earned': streak >= 7,
        'icon': Icons.local_fire_department_rounded,
        'color': c.flame,
        'bg': c.flameWeak,
      },
      {
        'title': '30-day streak',
        'earned': streak >= 30,
        'icon': Icons.whatshot_rounded,
        'color': c.flame,
        'bg': c.flameWeak,
      },
      {
        'title': '1k XP',
        'earned': xp >= 1000,
        'icon': Icons.star_rounded,
        'color': c.xpInk,
        'bg': c.xp.withValues(alpha: 0.16),
      },
      {
        'title': '90% mock',
        'earned': (_bestMock ?? 0) >= 0.9,
        'icon': Icons.check_rounded,
        'color': c.good,
        'bg': c.goodWeak,
      },
      {
        'title': 'First post',
        'earned': _postCount > 0,
        'icon': Icons.forum_rounded,
        'color': c.accent,
        'bg': c.accentWeak,
      },
    ];
  }

  Widget _buildAchievementsList(PrepColors c) {
    final achievements = _achievements();

    return SizedBox(
      height: 84,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: achievements.length,
        itemBuilder: (context, index) {
          final item = achievements[index];
          // Unearned badges are dimmed
          return Opacity(
            opacity: item['earned'] == true ? 1.0 : 0.3,
            child: Padding(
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
          ),
          );
        },
      ),
    );
  }

  String _timeAgo(String? iso) {
    final dt = DateTime.tryParse(iso ?? '');
    if (dt == null) return '';
    final diff = DateTime.now().difference(dt);
    if (diff.inDays >= 1) return '${diff.inDays}d ago';
    if (diff.inHours >= 1) return '${diff.inHours}h ago';
    return '${diff.inMinutes.clamp(1, 59)}m ago';
  }

  Widget _buildRecentPosts(PrepColors c) {
    if (_posts.isEmpty) {
      return Text(
        _isOwnProfile ? 'You haven\'t posted in the forum yet.' : 'No posts yet.',
        style: TextStyle(color: c.ink3, fontSize: 13, fontWeight: FontWeight.w600),
      );
    }

    final posts = _posts.map((p) => {
      'tag': (p['tag'] ?? '').toString().toUpperCase(),
      'title': (p['title'] ?? '').toString(),
      'body': (p['content'] ?? '').toString(),
      'likes': '${p['upvote_count'] ?? 0}',
      'replies': '${p['comment_count'] ?? 0}',
      'time': _timeAgo(p['created_at']?.toString()),
    }).toList();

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
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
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

  /// Places that used to be tabs (Progress, Community) plus tools.
  Widget _buildMoreLinks(PrepColors c) {
    final links = [
      (Icons.insights_rounded, 'Your progress', 'Readiness, accuracy and pace', '/analytics'),
      (Icons.people_alt_rounded, 'Community', 'Ask, answer and share tips', '/forum'),
      (Icons.event_note_rounded, 'Study planner', 'Your week, day by day', '/planner'),
      (Icons.psychology_rounded, 'Medha Focus', 'Deep-focus sessions', '/focus/setup'),
      (Icons.settings_rounded, 'Settings', 'Theme, goals and account', '/settings'),
    ];
    return Container(
      decoration: prepCard(context, radius: R.card),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (var i = 0; i < links.length; i++) ...[
            if (i > 0) Divider(height: 1, color: c.line),
            ListTile(
              leading: Icon(links[i].$1, color: c.accent),
              title: Text(links[i].$2, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 15)),
              subtitle: Text(links[i].$3, style: TextStyle(color: c.ink2, fontSize: 12.5)),
              trailing: Icon(Icons.chevron_right_rounded, color: c.ink3),
              onTap: () => context.push(links[i].$4),
            ),
          ],
        ],
      ),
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
