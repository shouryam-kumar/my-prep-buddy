import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/supabase_service.dart';

class ForumScreen extends StatefulWidget {
  const ForumScreen({super.key});

  @override
  State<ForumScreen> createState() => _ForumScreenState();
}

class _ForumScreenState extends State<ForumScreen> with SingleTickerProviderStateMixin {
  int _selectedTabIndex = 0;
  bool _isLoading = true;
  List<Map<String, dynamic>> _posts = [];

  @override
  void initState() {
    super.initState();
    _loadPosts();
  }

  Future<void> _loadPosts() async {
    if (!mounted) return;
    setState(() => _isLoading = true);
    try {
      final service = context.read<SupabaseService>();
      final isFeedTab = _selectedTabIndex == 0;
      
      if (isFeedTab) {
        final posts = await service.getForumPosts();
        if (mounted) {
          setState(() {
            _posts = posts;
            _isLoading = false;
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _posts = [];
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      debugPrint('Error loading forum posts: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _calculateTitle(int? xp) {
    if (xp == null) return 'Novice Aspirant';
    final level = (sqrt(xp) / 5).floor() + 1;
    if (level < 5) return 'LVL $level • Novice Aspirant';
    if (level < 10) return 'LVL $level • Dedicated Scholar';
    if (level < 20) return 'LVL $level • Tactical Expert';
    if (level < 30) return 'LVL $level • Master Strategist';
    return 'LVL $level • Prep OS Legend';
  }

  String _formatTimeAgo(String isoDate) {
    final date = DateTime.tryParse(isoDate);
    if (date == null) return '';
    final diff = DateTime.now().difference(date);
    if (diff.inDays > 0) return '${diff.inDays}d ago';
    if (diff.inHours > 0) return '${diff.inHours}h ago';
    if (diff.inMinutes > 0) return '${diff.inMinutes}m ago';
    return 'Just now';
  }

  Future<void> _handleUpvote(String postId, int newCount) async {
    final service = context.read<SupabaseService>();
    await service.toggleForumUpvote(postId);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final themeController = Provider.of<ThemeController>(context);

    return Scaffold(
      backgroundColor: c.bg,
      appBar: MediaQuery.of(context).size.width > 850 ? null : AppBar(
        leading: context.canPop()
            ? IconButton(
                icon: Icon(Icons.arrow_back_ios_new_rounded, color: c.ink, size: 20),
                onPressed: () => context.pop(),
              )
            : null,
        title: Text(
          'Community',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: c.ink,
                fontWeight: FontWeight.w800,
                fontSize: 22,
                letterSpacing: -0.5,
              ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: c.ink2),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(
              themeController.themeMode == ThemeMode.dark
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
              color: c.ink2,
            ),
            onPressed: () {
              themeController.setThemeMode(
                themeController.themeMode == ThemeMode.dark
                    ? ThemeMode.light
                    : ThemeMode.dark,
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: _selectedTabIndex == 0
          ? FloatingActionButton(
              onPressed: () => context.push('/forum/create').then((_) => _loadPosts()),
              backgroundColor: c.accent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: const Icon(Icons.add),
            )
          : null,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            _buildTabSelector(),
            const SizedBox(height: 20),
            Expanded(
              child: _buildSelectedTabView(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabSelector() {
    final c = context.prep;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: Gap.pad),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(R.btn),
        border: Border.all(color: c.line),
      ),
      child: Row(
        children: [
          _buildTabButton('Feed', 0),
          _buildTabButton('Following', 1),
          _buildTabButton('Groups', 2),
        ],
      ),
    );
  }

  Widget _buildTabButton(String title, int index) {
    final c = context.prep;
    final isSelected = _selectedTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTabIndex = index;
          });
          _loadPosts();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: isSelected ? c.accentWeak : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isSelected ? c.accent : c.ink2,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                  fontSize: 13.5,
                ),
          ),
        ),
      ),
    );
  }

  Widget _buildSelectedTabView() {
    if (_isLoading) {
      return Center(child: CircularProgressIndicator(color: context.prep.accent));
    }

    switch (_selectedTabIndex) {
      case 1:
        return _buildFollowingPanel();
      case 2:
        return _buildGroupsPanel();
      default:
        return _buildFeedPanel();
    }
  }

  // ==========================================
  // TAB 1: FEED
  // ==========================================
  Widget _buildFeedPanel() {
    final c = context.prep;

    final List<Map<String, dynamic>> finalPosts = _posts.isNotEmpty
        ? _posts
        : [
            {
              'id': 'p1',
              'tag': 'General',
              'title': 'Testing',
              'content': 'Testing the new forum feature 👀',
              'upvote_count': 0,
              'comment_count': 0,
              'created_at': DateTime.now().toIso8601String(),
              'profiles': {'full_name': 'Shouryam Kumar', 'total_xp': 80}
            },
            {
              'id': 'p2',
              'tag': 'General',
              'title': 'Hey there!',
              'content': 'Hey everyone! I\'m new here and preparing for SSC CGL 2026. Any tips on building a daily routine?',
              'upvote_count': 7,
              'comment_count': 3,
              'created_at': DateTime.now().subtract(const Duration(hours: 4)).toIso8601String(),
              'profiles': {'full_name': 'Shouryam Kumar', 'total_xp': 80}
            },
            {
              'id': 'p3',
              'tag': 'Quant',
              'title': 'My 3-step trick for Time & Work',
              'content': 'Convert everything to "units of work per day" first — it makes the rest trivial. Sharing a worked example inside.',
              'upvote_count': 142,
              'comment_count': 36,
              'created_at': DateTime.now().subtract(const Duration(days: 1)).toIso8601String(),
              'profiles': {'full_name': 'Priya Nair', 'total_xp': 450}
            }
          ];

    return RefreshIndicator(
      onRefresh: _loadPosts,
      color: c.accent,
      child: ListView.separated(
        padding: EdgeInsets.zero,
        itemCount: finalPosts.length,
        physics: const AlwaysScrollableScrollPhysics(),
        separatorBuilder: (context, index) => Divider(height: 1, color: c.line),
        itemBuilder: (context, index) {
          final post = finalPosts[index];
          final String postId = post['id'] ?? '';
          final profiles = post['profiles'] as Map<String, dynamic>? ?? {};
          final userName = profiles['full_name'] ?? 'Aspirant';
          final userXp = profiles['total_xp'] as int?;
          final userTitle = _calculateTitle(userXp);
          final timeAgo = _formatTimeAgo(post['created_at']);
          final tag = post['tag'] ?? 'General';
          final title = post['title'] ?? '';
          final content = post['content'] ?? '';
          final upvotes = post['upvote_count'] ?? 0;
          final comments = post['comment_count'] ?? 0;

          return InkWell(
            onTap: () => context.push('/forum/post', extra: post).then((_) => _loadPosts()),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: c.accentWeak,
                        child: Text(
                          userName.isNotEmpty ? userName[0].toUpperCase() : 'A',
                          style: TextStyle(color: c.accent, fontWeight: FontWeight.w800, fontSize: 13.5),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  userName,
                                  style: TextStyle(
                                    color: c.ink,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14.5,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  timeAgo,
                                  style: TextStyle(
                                    color: c.ink3,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              userTitle,
                              style: TextStyle(
                                color: c.warn,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.more_vert, color: c.ink3, size: 20),
                        onPressed: () => _showOptionsSheet(context),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: c.bg2,
                      borderRadius: BorderRadius.circular(R.sm - 4),
                    ),
                    child: Text(
                      tag.toUpperCase(),
                      style: TextStyle(
                        color: c.ink2,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: c.ink,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        content,
                        style: TextStyle(
                          color: c.ink2,
                          fontSize: 14,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      VotePill(
                        initialCount: upvotes,
                        onVoteChanged: (newCount) => _handleUpvote(postId, newCount),
                      ),
                      const SizedBox(width: 14),
                      Container(
                        height: 38,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: c.surface2,
                          borderRadius: BorderRadius.circular(R.pill),
                          border: Border.all(color: c.line),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.chat_bubble_outline_rounded, size: 16, color: c.ink2),
                            const SizedBox(width: 6),
                            Text(
                              '$comments',
                              style: TextStyle(
                                color: c.ink2,
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: Icon(Icons.share_outlined, size: 20, color: c.ink2),
                        onPressed: () => _showShareSheet(context),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showOptionsSheet(BuildContext context) {
    final c = context.prep;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(R.card),
              topRight: Radius.circular(R.card),
            ),
            border: Border(top: BorderSide(color: c.line, width: 1.5)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: c.lineStrong,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              _buildSheetAction(context, Icons.notifications_off_outlined, 'Mute notifications'),
              _buildSheetAction(context, Icons.flag_outlined, 'Report post'),
              _buildSheetAction(context, Icons.block_outlined, 'Hide post', isDestructive: true),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  void _showShareSheet(BuildContext context) {
    final c = context.prep;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(R.card),
              topRight: Radius.circular(R.card),
            ),
            border: Border(top: BorderSide(color: c.line, width: 1.5)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: c.lineStrong,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              _buildSheetAction(context, Icons.link_rounded, 'Copy link'),
              _buildSheetAction(context, Icons.chat_bubble_outline_rounded, 'Share to study groups'),
              _buildSheetAction(context, Icons.send_rounded, 'Share to external apps'),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSheetAction(BuildContext context, IconData icon, String title, {bool isDestructive = false}) {
    final c = context.prep;
    return ListTile(
      leading: Icon(icon, color: isDestructive ? context.prep.bad : c.ink2),
      title: Text(
        title,
        style: TextStyle(
          color: isDestructive ? context.prep.bad : c.ink,
          fontWeight: FontWeight.w700,
          fontSize: 14.5,
        ),
      ),
      onTap: () => Navigator.pop(context),
      contentPadding: EdgeInsets.zero,
    );
  }

  // ==========================================
  // TAB 2: FOLLOWING
  // ==========================================
  Widget _buildFollowingPanel() {
    final c = context.prep;
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: c.accentWeak,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.person_add_outlined, color: c.accent, size: 32),
          ),
          const SizedBox(height: 24),
          Text(
            'Follow people you learn from',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: c.ink,
              fontWeight: FontWeight.w800,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'When you follow toppers and peers, their posts and tips show up here. Tap a name in the feed to follow.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: c.ink2,
              fontSize: 14,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () => setState(() => _selectedTabIndex = 0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: c.accentWeak,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Browse the feed',
                style: TextStyle(
                  color: c.accent,
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // TAB 3: GROUPS
  // ==========================================
  Widget _buildGroupsPanel() {
    final c = context.prep;
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(Gap.pad),
      children: [
        const SizedBox(height: 48),
        Icon(Icons.groups_outlined, size: 48, color: c.ink3),
        const SizedBox(height: 16),
        Text(
          'Study groups are coming soon',
          textAlign: TextAlign.center,
          style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        Text(
          'For now, ask and answer in the Feed.',
          textAlign: TextAlign.center,
          style: TextStyle(color: c.ink2, fontSize: 14),
        ),
      ],
    );
  }
}

// ==========================================
// VOTE PILL WITH POP ANIMATION ON TAP
// ==========================================
class VotePill extends StatefulWidget {
  final int initialCount;
  final bool initialIsUpvoted;
  final ValueChanged<int> onVoteChanged;

  const VotePill({
    super.key,
    required this.initialCount,
    this.initialIsUpvoted = false,
    required this.onVoteChanged,
  });

  @override
  State<VotePill> createState() => _VotePillState();
}

class _VotePillState extends State<VotePill> with SingleTickerProviderStateMixin {
  late int _count;
  late bool _isUpvoted;
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _count = widget.initialCount;
    _isUpvoted = widget.initialIsUpvoted;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 1.0, end: 1.3), weight: 50),
      TweenSequenceItem(tween: Tween<double>(begin: 1.3, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleUpvote() {
    setState(() {
      if (_isUpvoted) {
        _isUpvoted = false;
        _count--;
      } else {
        _isUpvoted = true;
        _count++;
        _controller.forward(from: 0.0);
      }
    });
    widget.onVoteChanged(_count);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: c.surface2,
        borderRadius: BorderRadius.circular(R.pill),
        border: Border.all(color: c.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ScaleTransition(
            scale: _scaleAnimation,
            child: IconButton(
              icon: Icon(
                Icons.arrow_upward_rounded,
                size: 16,
                color: _isUpvoted ? c.accent : c.ink2,
              ),
              onPressed: _toggleUpvote,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              splashRadius: 16,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '$_count',
            style: TextStyle(
              color: _isUpvoted ? c.accent : c.ink,
              fontWeight: FontWeight.w800,
              fontSize: 12.5,
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            icon: Icon(
              Icons.arrow_downward_rounded,
              size: 16,
              color: c.ink2,
            ),
            onPressed: () {
              if (_isUpvoted) {
                setState(() {
                  _isUpvoted = false;
                  _count--;
                });
                widget.onVoteChanged(_count);
              }
            },
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            splashRadius: 16,
          ),
        ],
      ),
    );
  }
}
