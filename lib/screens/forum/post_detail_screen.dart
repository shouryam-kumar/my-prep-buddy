import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/services/supabase_service.dart';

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
          SnackBar(content: Text('Failed to post comment: $e'), backgroundColor: DesignSystem.error),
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
    final profiles = widget.post['profiles'] as Map<String, dynamic>? ?? {};
    final userName = profiles['full_name'] ?? 'Aspirant';
    final userXp = profiles['total_xp'] as int?;
    final userTitle = _calculateTitle(userXp);
    final isDoubt = widget.post['tag'] == 'Doubt';
    final avatarColor = isDoubt ? DesignSystem.accent : DesignSystem.primary;

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: const Text('Thread'),
        backgroundColor: DesignSystem.surface,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: RefreshIndicator(
              onRefresh: _loadComments,
              color: DesignSystem.primary,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  // OP (Original Post) Header
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: DesignSystem.surface,
                      border: Border(bottom: BorderSide(color: Colors.white10)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: avatarColor.withValues(alpha: 0.2),
                              child: Text(userName.isNotEmpty ? userName[0].toUpperCase() : 'A', style: TextStyle(color: avatarColor, fontWeight: FontWeight.bold, fontSize: 16)),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(userName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                                      const SizedBox(width: 8),
                                      Text(_formatTimeAgo(widget.post['created_at']), style: const TextStyle(color: Colors.white38, fontSize: 12)),
                                    ],
                                  ),
                                  Text(userTitle, style: const TextStyle(color: DesignSystem.warning, fontSize: 11, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text((widget.post['tag'] ?? 'General').toUpperCase(), style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
                        ),
                        const SizedBox(height: 12),
                        Text(widget.post['title'] ?? '', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Text(widget.post['content'] ?? '', style: const TextStyle(color: Colors.white70, fontSize: 16, height: 1.5)),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Icon(Icons.arrow_upward, size: 16, color: DesignSystem.primary),
                            const SizedBox(width: 4),
                            Text('${widget.post['upvote_count'] ?? 0} Upvotes', style: const TextStyle(color: DesignSystem.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                            const SizedBox(width: 16),
                            Icon(Icons.chat_bubble_outline, size: 16, color: Colors.white54),
                            const SizedBox(width: 4),
                            Text('${_comments.length} Comments', style: const TextStyle(color: Colors.white54, fontWeight: FontWeight.bold, fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  // Comments Section
                  if (_isLoading)
                    const Padding(
                      padding: EdgeInsets.all(40.0),
                      child: Center(child: CircularProgressIndicator(color: DesignSystem.primary)),
                    )
                  else if (_comments.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(40.0),
                      child: Center(child: Text('No comments yet. Be the first to reply!', style: TextStyle(color: Colors.white54))),
                    )
                  else
                    ..._comments.map((comment) {
                      final cProfiles = comment['profiles'] as Map<String, dynamic>? ?? {};
                      final cName = cProfiles['full_name'] ?? 'Aspirant';
                      final cXp = cProfiles['total_xp'] as int?;
                      final cTitle = _calculateTitle(cXp);
                      final isAccepted = comment['is_accepted_answer'] == true;

                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isAccepted ? DesignSystem.accent.withValues(alpha: 0.05) : Colors.transparent,
                          border: const Border(bottom: BorderSide(color: Colors.white10)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (isAccepted)
                              Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: DesignSystem.accent.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.check_circle, color: DesignSystem.accent, size: 12),
                                    SizedBox(width: 4),
                                    Text('ACCEPTED ANSWER', style: TextStyle(color: DesignSystem.accent, fontSize: 10, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  radius: 14,
                                  backgroundColor: Colors.white10,
                                  child: Text(cName.isNotEmpty ? cName[0].toUpperCase() : 'A', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(cName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                                          const SizedBox(width: 8),
                                          Text(_formatTimeAgo(comment['created_at']), style: const TextStyle(color: Colors.white38, fontSize: 11)),
                                        ],
                                      ),
                                      Text(cTitle, style: const TextStyle(color: DesignSystem.warning, fontSize: 10, fontWeight: FontWeight.bold)),
                                      const SizedBox(height: 8),
                                      Text(comment['content'] ?? '', style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.4)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }),
                ],
              ),
            ),
          ),
          
          // Comment Input Field
          Container(
            padding: EdgeInsets.only(
              left: 16, 
              right: 16, 
              top: 12, 
              bottom: MediaQuery.of(context).padding.bottom + 12
            ),
            decoration: const BoxDecoration(
              color: DesignSystem.surface,
              border: Border(top: BorderSide(color: Colors.white10)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    style: const TextStyle(color: Colors.white),
                    maxLines: 5,
                    minLines: 1,
                    decoration: InputDecoration(
                      hintText: 'Add a comment...',
                      hintStyle: const TextStyle(color: Colors.white38),
                      filled: true,
                      fillColor: Colors.white.withValues(alpha: 0.05),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                _isPosting 
                  ? const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2, color: DesignSystem.primary)),
                    )
                  : IconButton(
                      icon: const Icon(Icons.send, color: DesignSystem.primary),
                      onPressed: _handlePostComment,
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}