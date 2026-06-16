import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/services/supabase_service.dart';

class ForumScreen extends StatefulWidget {
  const ForumScreen({super.key});

  @override
  State<ForumScreen> createState() => _ForumScreenState();
}

class _ForumScreenState extends State<ForumScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isLoading = true;
  List<Map<String, dynamic>> _posts = [];

  final List<String> _tabs = ['Feed', 'Following', 'Community'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_handleTabSelection);
    _loadPosts();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _handleTabSelection() {
    if (_tabController.indexIsChanging) return;
    _loadPosts();
  }

  Future<void> _loadPosts() async {
    setState(() => _isLoading = true);
    try {
      final service = context.read<SupabaseService>();
      // The first tab (Feed) should show all posts.
      // For now, we'll mock the 'Following' and 'Community' tabs as empty 
      // since we haven't built those relational features yet.
      final isFeedTab = _tabController.index == 0;
      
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

  Future<void> _handleUpvote(int index, String postId) async {
    final service = context.read<SupabaseService>();
    final newCount = await service.toggleForumUpvote(postId);
    if (newCount != null && mounted) {
      setState(() {
        _posts[index]['upvote_count'] = newCount;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text('Community Hub', style: DesignSystem.interFont.copyWith(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          indicatorColor: DesignSystem.primary,
          labelColor: DesignSystem.primary,
          unselectedLabelColor: Colors.white54,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          tabs: const [
            Tab(text: '🌐 Feed'),
            Tab(text: '👥 Following'),
            Tab(text: '🏫 Community'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/forum/create').then((_) => _loadPosts()),
        backgroundColor: DesignSystem.primary,
        icon: const Icon(Icons.edit, color: Colors.white),
        label: const Text('NEW POST', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: DesignSystem.primary))
          : RefreshIndicator(
              onRefresh: _loadPosts,
              color: DesignSystem.primary,
              child: _posts.isEmpty
                  ? ListView(
                      children: const [
                        SizedBox(height: 100),
                        Center(child: Text('No posts found in this category.', style: TextStyle(color: Colors.white54))),
                      ],
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.only(top: 16, bottom: 80),
                      itemCount: _posts.length,
                      separatorBuilder: (context, index) => const Divider(color: Colors.white10, height: 1),
                      itemBuilder: (context, index) {
                        final post = _posts[index];
                        final profiles = post['profiles'] as Map<String, dynamic>? ?? {};
                        final userName = profiles['full_name'] ?? 'Aspirant';
                        final userXp = profiles['total_xp'] as int?;
                        final userTitle = _calculateTitle(userXp);
                        
                        return InkWell(
                          onTap: () => context.push('/forum/post', extra: post).then((_) => _loadPosts()),
                          child: _buildStandardPost(
                            index: index,
                            postId: post['id'],
                            userName: userName,
                            userTitle: userTitle,
                            timeAgo: _formatTimeAgo(post['created_at']),
                            tag: post['tag'] ?? 'General',
                            title: post['title'] ?? '',
                            content: post['content'] ?? '',
                            upvotes: post['upvote_count'] ?? 0,
                            comments: post['comment_count'] ?? 0,
                          ),
                        );
                      },
                    ),
            ),
    );
  }

  Widget _buildStandardPost({
    required int index,
    required String postId,
    required String userName,
    required String userTitle,
    required String timeAgo,
    required String tag,
    required String title,
    required String content,
    required int upvotes,
    required int comments,
  }) {
    final isDoubt = tag == 'Doubt';
    final avatarColor = isDoubt ? DesignSystem.accent : DesignSystem.primary;

    return Container(
      padding: const EdgeInsets.all(16),
      color: DesignSystem.surface.withValues(alpha: 0.2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: avatarColor.withValues(alpha: 0.2),
                child: Text(userName.isNotEmpty ? userName[0].toUpperCase() : 'A', style: TextStyle(color: avatarColor, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(userName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                        const SizedBox(width: 8),
                        Text(timeAgo, style: const TextStyle(color: Colors.white38, fontSize: 12)),
                      ],
                    ),
                    Text(userTitle, style: const TextStyle(color: DesignSystem.warning, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const Icon(Icons.more_vert, color: Colors.white54, size: 20),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(tag.toUpperCase(), style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 14, height: 1.4)),
          const SizedBox(height: 16),
          _buildActionBar(index, postId, upvotes, comments, isDoubt),
        ],
      ),
    );
  }

  Widget _buildActionBar(int index, String postId, int upvotes, int comments, bool isDoubt) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white10),
          ),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_upward, size: 18, color: Colors.white54),
                onPressed: () => _handleUpvote(index, postId),
                visualDensity: VisualDensity.compact,
              ),
              Text('$upvotes', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
              IconButton(
                icon: const Icon(Icons.arrow_downward, size: 18, color: Colors.white54),
                onPressed: () => _handleUpvote(index, postId),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Row(
          children: [
            const Icon(Icons.chat_bubble_outline, size: 18, color: Colors.white54),
            const SizedBox(width: 6),
            Text('$comments', style: const TextStyle(color: Colors.white54, fontWeight: FontWeight.bold, fontSize: 13)),
          ],
        ),
        const Spacer(),
        if (isDoubt)
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.lightbulb_outline, size: 16, color: DesignSystem.accent),
            label: const Text('SOLVE', style: TextStyle(color: DesignSystem.accent, fontSize: 12, fontWeight: FontWeight.bold)),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: DesignSystem.accent.withValues(alpha: 0.5)),
              visualDensity: VisualDensity.compact,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          )
        else
          IconButton(
            icon: const Icon(Icons.share_outlined, size: 20, color: Colors.white54),
            onPressed: () {},
            visualDensity: VisualDensity.compact,
          ),
      ],
    );
  }
}
