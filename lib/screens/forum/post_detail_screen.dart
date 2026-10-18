import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/widgets/content_cards.dart';

class PostDetailScreen extends StatefulWidget {
  final Map<String, dynamic> post;
  
  const PostDetailScreen({super.key, required this.post});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  bool _isLoading = true;
  List<Map<String, dynamic>> _comments = [];
  final _commentController = TextEditingController();
  bool _isPosting = false;

  @override
  void initState() {
    super.initState();
    _loadComments();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _loadComments() async {
    setState(() => _isLoading = true);
    try {
      final service = context.read<SupabaseService>();
      final comments = await service.getForumComments(widget.post['id']);
      if (mounted) {
        setState(() {
          _comments = comments;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading comments: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _handlePostComment() async {
    final content = _commentController.text.trim();
    if (content.isEmpty) return;

    setState(() => _isPosting = true);
    try {
      final service = context.read<SupabaseService>();
      await service.addForumComment(widget.post['id'], content);
      
      _commentController.clear();
      FocusScope.of(context).unfocus();
      
      // Reload comments to show the new one
      await _loadComments();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to post comment: $e'), backgroundColor: context.prep.bad),
        );
      }
    } finally {
      if (mounted) setState(() => _isPosting = false);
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

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final profiles = widget.post['profiles'] as Map<String, dynamic>? ?? {};
    final userName = profiles['full_name'] ?? 'Aspirant';
    final userXp = profiles['total_xp'] as int?;
    final userTitle = _calculateTitle(userXp);
    final tag = widget.post['tag'] ?? 'General';
    final upvotes = widget.post['upvote_count'] ?? 0;

    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        title: Text(
          'Discussion',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: c.ink,
                fontWeight: FontWeight.w800,
                fontSize: 19,
                letterSpacing: -0.3,
              ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: c.ink2, size: 18),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.more_horiz_rounded, color: c.ink2),
            onPressed: () => _showOptionsSheet(context),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: RefreshIndicator(
              onRefresh: _loadComments,
              color: c.accent,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  // OP Post details
                  Container(
                    decoration: BoxDecoration(
                      color: c.surface,
                      border: Border(
                        bottom: BorderSide(color: c.line, width: 1),
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: c.accentWeak,
                              child: Text(
                                userName.isNotEmpty ? userName[0].toUpperCase() : 'A',
                                style: TextStyle(color: c.accent, fontWeight: FontWeight.w800, fontSize: 14.5),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    userName,
                                    style: TextStyle(
                                      color: c.ink,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${_formatTimeAgo(widget.post['created_at'])} · SSC CGL',
                                    style: TextStyle(
                                      color: c.ink3,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: c.accentWeak,
                                borderRadius: BorderRadius.circular(R.pill),
                              ),
                              child: Text(
                                'Rank ${(userXp ?? 0) ~/ 100 + 1}',
                                style: TextStyle(
                                  color: c.accent,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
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
                        const SizedBox(height: 14),
                        Text(
                          widget.post['title'] ?? '',
                          style: TextStyle(
                            color: c.ink,
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          widget.post['content'] ?? '',
                          style: TextStyle(
                            color: c.ink2,
                            fontSize: 15,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            VotePill(
                              initialCount: upvotes,
                              onVoteChanged: (newCount) {
                                final service = context.read<SupabaseService>();
                                service.toggleForumUpvote(widget.post['id']);
                              },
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
                                    '${_comments.length}',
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

                  // Divider
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top: 16, bottom: 12),
                    child: Text(
                      '${_comments.length} replies · sorted by top',
                      style: TextStyle(
                        color: c.ink3,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  // Comments stack
                  if (_isLoading)
                    Padding(
                      padding: const EdgeInsets.all(40.0),
                      child: Center(child: CircularProgressIndicator(color: c.accent)),
                    )
                  else if (_comments.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(40.0),
                      child: Center(
                        child: Text(
                          'No replies yet. Be the first to reply!',
                          style: TextStyle(color: c.ink3, fontWeight: FontWeight.w600),
                        ),
                      ),
                    )
                  else
                    Container(
                      decoration: BoxDecoration(
                        color: c.surface,
                        border: Border(
                          top: BorderSide(color: c.line, width: 1),
                        ),
                      ),
                      child: Column(
                        children: List.generate(_comments.length, (index) {
                          final comment = _comments[index];
                          final cProfiles = comment['profiles'] as Map<String, dynamic>? ?? {};
                          final cName = cProfiles['full_name'] ?? 'Aspirant';
                          final cXp = cProfiles['total_xp'] as int?;
                          final cTitle = _calculateTitle(cXp);
                          final isAccepted = comment['is_accepted_answer'] == true;

                          // Seed dummy upvote count for comments visually
                          final seedVotes = (comment['content'].toString().length % 30) + 2;

                          return Container(
                            decoration: BoxDecoration(
                              color: isAccepted ? c.accentWeak : Colors.transparent,
                              border: Border(
                                bottom: BorderSide(color: c.line, width: 1),
                              ),
                            ),
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  radius: 15,
                                  backgroundColor: c.accentWeak,
                                  child: Text(
                                    cName.isNotEmpty ? cName[0].toUpperCase() : 'A',
                                    style: TextStyle(color: c.accent, fontWeight: FontWeight.w800, fontSize: 11.5),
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
                                            cName,
                                            style: TextStyle(
                                              color: c.ink,
                                              fontWeight: FontWeight.w800,
                                              fontSize: 13.5,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          if (cTitle.contains('Topper') || cXp != null && cXp > 300)
                                            Container(
                                              margin: const EdgeInsets.only(right: 6),
                                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: c.goodWeak,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              child: Text(
                                                'Topper',
                                                style: TextStyle(
                                                  color: c.good,
                                                  fontWeight: FontWeight.w800,
                                                  fontSize: 9.5,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        comment['content'] ?? '',
                                        style: TextStyle(
                                          color: c.ink,
                                          fontSize: 14,
                                          height: 1.45,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Row(
                                        children: [
                                          IconUpvoteButton(initialVotes: seedVotes),
                                          const SizedBox(width: 14),
                                          GestureDetector(
                                            onTap: () {},
                                            child: Text(
                                              'Reply',
                                              style: TextStyle(
                                                color: c.ink3,
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 14),
                                          Text(
                                            _formatTimeAgo(comment['created_at']),
                                            style: TextStyle(
                                              color: c.ink3,
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ),
                ],
              ),
            ),
          ),
          
          // Comment Composer
          Container(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 12,
              bottom: MediaQuery.of(context).padding.bottom + 12,
            ),
            decoration: BoxDecoration(
              color: c.surface,
              border: Border(
                top: BorderSide(color: c.line, width: 1.5),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: c.bg2,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: c.line),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextField(
                      controller: _commentController,
                      style: TextStyle(color: c.ink, fontSize: 14.5),
                      maxLines: null,
                      decoration: InputDecoration(
                        hintText: 'Add your reply…',
                        hintStyle: TextStyle(color: c.ink3, fontSize: 14.5),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                _isPosting
                    ? SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2, color: c.accent),
                      )
                    : GestureDetector(
                        onTap: _handlePostComment,
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: c.accentWeak,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.send_rounded, color: c.accent, size: 18),
                        ),
                      ),
              ],
            ),
          ),
        ],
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
}

// ==========================================
// VOTE PILL FOR OP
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

// ==========================================
// ACCENTED UPVOTE BUTTON FOR REPLIES
// ==========================================
class IconUpvoteButton extends StatefulWidget {
  final int initialVotes;

  const IconUpvoteButton({super.key, required this.initialVotes});

  @override
  State<IconUpvoteButton> createState() => _IconUpvoteButtonState();
}

class _IconUpvoteButtonState extends State<IconUpvoteButton> with SingleTickerProviderStateMixin {
  late int _votes;
  bool _isUpvoted = false;
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _votes = widget.initialVotes;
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

  void _toggle() {
    setState(() {
      if (_isUpvoted) {
        _isUpvoted = false;
        _votes--;
      } else {
        _isUpvoted = true;
        _votes++;
        _controller.forward(from: 0.0);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return GestureDetector(
      onTap: _toggle,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ScaleTransition(
            scale: _scaleAnimation,
            child: Icon(
              Icons.arrow_upward_rounded,
              size: 14,
              color: _isUpvoted ? c.accent : c.ink3,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '$_votes',
            style: TextStyle(
              color: _isUpvoted ? c.accent : c.ink3,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}