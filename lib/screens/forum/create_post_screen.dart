import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/supabase_service.dart';

class CreatePostScreen extends StatefulWidget {
  /// The card this post is about ("Discuss" on a card), if any.
  final String? cardId;
  final String? cardTitle;
  const CreatePostScreen({super.key, this.cardId, this.cardTitle});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  late String _selectedTag = widget.cardId != null ? 'Doubt' : 'General';
  final _tags = ['General', 'Study tips', 'Doubt', 'News'];
  
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  bool _isPosting = false;

  Future<void> _handlePost() async {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();
    final c = context.prep;
    
    if (title.isEmpty || content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Title and content are required'),
          backgroundColor: c.warn,
        ),
      );
      return;
    }

    setState(() => _isPosting = true);
    
    try {
      final service = context.read<SupabaseService>();
      await service.createForumPost(title, content, _selectedTag, cardId: widget.cardId);
      if (mounted) {
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to post: $e'),
            backgroundColor: c.warn,
          ),
        );
        setState(() => _isPosting = false);
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;

    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: c.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            'Cancel',
            style: TextStyle(color: c.ink2, fontWeight: FontWeight.w700),
          ),
        ),
        leadingWidth: 80,
        title: Text(
          'Create Post',
          style: TextStyle(
            color: c.ink,
            fontWeight: FontWeight.w800,
            fontSize: 16,
            letterSpacing: -0.3,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: _isPosting 
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: c.accent,
                        ),
                      ),
                    ),
                  )
                : TextButton(
                    onPressed: _handlePost,
                    child: Text(
                      'Post',
                      style: TextStyle(
                        color: c.accent,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.cardTitle != null)
              Container(
                color: c.surface,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Row(children: [
                  Icon(Icons.style_outlined, size: 18, color: c.ink2),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('About: ${widget.cardTitle}',
                        maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
                  ),
                ]),
              ),
            // Tag Selector
            Container(
              decoration: BoxDecoration(
                color: c.surface,
                border: Border(bottom: BorderSide(color: c.line)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _tags.map((tag) {
                    final isSelected = _selectedTag == tag;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(
                          tag,
                          style: TextStyle(
                            color: isSelected ? c.onAccent : c.ink2,
                            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                            fontSize: 12,
                          ),
                        ),
                        selected: isSelected,
                        onSelected: (selected) {
                          if (selected) setState(() => _selectedTag = tag);
                        },
                        backgroundColor: c.bg,
                        selectedColor: c.accent,
                        checkmarkColor: c.onAccent,
                        side: BorderSide(
                          color: isSelected ? c.accent : c.line,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(R.pill),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            
            // Editor Area
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title Input
                    TextField(
                      controller: _titleController,
                      style: TextStyle(
                        color: c.ink,
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                      decoration: InputDecoration(
                        hintText: 'An interesting title',
                        hintStyle: TextStyle(
                          color: c.ink3,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                        border: InputBorder.none,
                      ),
                      maxLines: null,
                    ),
                    
                    Divider(color: c.line, height: 32),
                    
                    // Body Input
                    TextField(
                      controller: _contentController,
                      style: TextStyle(
                        color: c.ink,
                        fontSize: 16,
                        height: 1.5,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Share your strategy, ask a doubt, or start a discussion...',
                        hintStyle: TextStyle(
                          color: c.ink3,
                          fontSize: 16,
                        ),
                        border: InputBorder.none,
                      ),
                      maxLines: null,
                      minLines: 10,
                    ),
                  ],
                ),
              ),
            ),
            
            // Rich Text Toolbar
            Container(
              decoration: BoxDecoration(
                color: c.surface,
                border: Border(top: BorderSide(color: c.line)),
              ),
              child: Column(
                children: [
                  // Formatting Tools
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.format_bold, color: c.ink2),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: Icon(Icons.format_italic, color: c.ink2),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: Icon(Icons.strikethrough_s, color: c.ink2),
                          onPressed: () {},
                        ),
                        Container(
                          width: 1,
                          height: 24,
                          color: c.line,
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                        ),
                        IconButton(
                          icon: Icon(Icons.format_list_bulleted, color: c.ink2),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: Icon(Icons.format_list_numbered, color: c.ink2),
                          onPressed: () {},
                        ),
                        Container(
                          width: 1,
                          height: 24,
                          color: c.line,
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                        ),
                        IconButton(
                          icon: Icon(Icons.link, color: c.ink2),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: Icon(Icons.image_outlined, color: c.ink2),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                  // Bottom Actions
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // Attach Question Button
                        InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(R.sm),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: c.accentWeak,
                              borderRadius: BorderRadius.circular(R.sm),
                              border: Border.all(
                                color: c.accent.withOpacity(0.3),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.attachment, color: c.accent, size: 16),
                                const SizedBox(width: 6),
                                Text(
                                  'Attach Question',
                                  style: TextStyle(
                                    color: c.accent,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}