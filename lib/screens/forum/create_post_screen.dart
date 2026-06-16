import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/services/supabase_service.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  String _selectedTag = 'General';
  final _tags = ['General', 'Strategy', 'Doubt', 'Exam News'];
  
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  bool _isPosting = false;

  Future<void> _handlePost() async {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();
    
    if (title.isEmpty || content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Title and content are required'), backgroundColor: DesignSystem.error),
      );
      return;
    }

    setState(() => _isPosting = true);
    
    try {
      final service = context.read<SupabaseService>();
      await service.createForumPost(title, content, _selectedTag);
      if (mounted) {
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to post: $e'), backgroundColor: DesignSystem.error),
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
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        backgroundColor: DesignSystem.surface,
        elevation: 0,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
        ),
        leadingWidth: 80,
        title: const Text('Create Post', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: _isPosting 
                ? const Center(child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: DesignSystem.primary)),
                  ))
                : TextButton(
                    onPressed: _handlePost,
                    child: const Text('Post', style: TextStyle(color: DesignSystem.primary, fontWeight: FontWeight.bold)),
                  ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Tag Selector
            Container(
              color: DesignSystem.surface,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _tags.map((tag) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(tag, style: TextStyle(color: _selectedTag == tag ? Colors.white : Colors.white54, fontSize: 12)),
                      selected: _selectedTag == tag,
                      onSelected: (selected) {
                        if (selected) setState(() => _selectedTag = tag);
                      },
                      backgroundColor: Colors.white.withValues(alpha: 0.05),
                      selectedColor: DesignSystem.primary.withValues(alpha: 0.3),
                      side: BorderSide(color: _selectedTag == tag ? DesignSystem.primary : Colors.transparent),
                    ),
                  )).toList(),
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
                      style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                      decoration: InputDecoration(
                        hintText: 'An interesting title',
                        hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.2), fontSize: 28, fontWeight: FontWeight.bold),
                        border: InputBorder.none,
                      ),
                      maxLines: null,
                    ),
                    
                    const Divider(color: Colors.white10, height: 32),
                    
                    // Body Input
                    TextField(
                      controller: _contentController,
                      style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.6),
                      decoration: InputDecoration(
                        hintText: 'Share your strategy, ask a doubt, or start a discussion...',
                        hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.2), fontSize: 16),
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
              decoration: const BoxDecoration(
                color: DesignSystem.surface,
                border: Border(top: BorderSide(color: Colors.white10)),
              ),
              child: Column(
                children: [
                  // Formatting Tools
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Row(
                      children: [
                        IconButton(icon: const Icon(Icons.format_bold, color: Colors.white70), onPressed: () {}),
                        IconButton(icon: const Icon(Icons.format_italic, color: Colors.white70), onPressed: () {}),
                        IconButton(icon: const Icon(Icons.strikethrough_s, color: Colors.white70), onPressed: () {}),
                        Container(width: 1, height: 24, color: Colors.white10, margin: const EdgeInsets.symmetric(horizontal: 8)),
                        IconButton(icon: const Icon(Icons.format_list_bulleted, color: Colors.white70), onPressed: () {}),
                        IconButton(icon: const Icon(Icons.format_list_numbered, color: Colors.white70), onPressed: () {}),
                        Container(width: 1, height: 24, color: Colors.white10, margin: const EdgeInsets.symmetric(horizontal: 8)),
                        IconButton(icon: const Icon(Icons.link, color: Colors.white70), onPressed: () {}),
                        IconButton(icon: const Icon(Icons.image_outlined, color: Colors.white70), onPressed: () {}),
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
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: DesignSystem.primary.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: DesignSystem.primary.withValues(alpha: 0.3)),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.attachment, color: DesignSystem.primary, size: 16),
                                SizedBox(width: 6),
                                Text('Attach Question', style: TextStyle(color: DesignSystem.primary, fontSize: 12, fontWeight: FontWeight.bold)),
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