import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class MockForumScreen extends StatefulWidget {
  const MockForumScreen({super.key});

  @override
  State<MockForumScreen> createState() => _MockForumScreenState();
}

class _MockForumScreenState extends State<MockForumScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showCreatePostScreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const MockCreatePostScreen(),
        fullscreenDialog: true, // Slides up from bottom like a modal
      ),
    );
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
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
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
        onPressed: () => _showCreatePostScreen(context),
        backgroundColor: DesignSystem.primary,
        icon: const Icon(Icons.edit, color: Colors.white),
        label: const Text('NEW POST', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildFeed([
            _buildEmbeddedPost(
              userName: 'Anjali K.',
              userTitle: 'LVL 12 • Tactical Expert',
              timeAgo: '2h ago',
              title: 'Can someone explain this Geometry concept?',
              content: 'I keep getting this wrong. Why is the circumcenter of a right-angled triangle always on the hypotenuse?',
              upvotes: 45,
              comments: 12,
            ),
            _buildStandardPost(
              userName: 'Vikram R.',
              userTitle: 'LVL 24 • Master Strategist',
              timeAgo: '5h ago',
              tag: 'STRATEGY',
              title: 'How I increased my Mock Score by 40 points in 2 weeks',
              content: 'Hey everyone, I wanted to share my strategy. Instead of doing full mocks every day, I switched to the Prep OS "Recovery Mode" and focused entirely on my bottom 3 topics...',
              upvotes: 128,
              comments: 34,
            ),
            _buildStandardPost(
              userName: 'Rahul S.',
              userTitle: 'LVL 5 • Novice Aspirant',
              timeAgo: '1d ago',
              tag: 'EXAM NEWS',
              title: 'SSC CGL 2025 Notification Expected Next Week!',
              content: 'Just saw a tweet from a reliable source. Are we expecting any pattern changes this year?',
              upvotes: 89,
              comments: 56,
            ),
          ]),
          _buildFeed([
            _buildEmbeddedPost(
              userName: 'Anjali K.',
              userTitle: 'LVL 12 • Tactical Expert',
              timeAgo: '2h ago',
              title: 'Can someone explain this Geometry concept?',
              content: 'I keep getting this wrong. Why is the circumcenter of a right-angled triangle always on the hypotenuse?',
              upvotes: 45,
              comments: 12,
            ),
          ]),
          _buildFeed([
            _buildStandardPost(
              userName: 'Vikram R.',
              userTitle: 'LVL 24 • Master Strategist',
              timeAgo: '5h ago',
              tag: 'STRATEGY',
              title: 'How I increased my Mock Score by 40 points in 2 weeks',
              content: 'Hey everyone, I wanted to share my strategy. Instead of doing full mocks every day, I switched to the Prep OS "Recovery Mode" and focused entirely on my bottom 3 topics...',
              upvotes: 128,
              comments: 34,
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildFeed(List<Widget> posts) {
    return ListView.separated(
      padding: const EdgeInsets.only(top: 16, bottom: 80),
      itemCount: posts.length,
      separatorBuilder: (context, index) => const Divider(color: Colors.white10, height: 1),
      itemBuilder: (context, index) => posts[index],
    );
  }

  Widget _buildStandardPost({
    required String userName,
    required String userTitle,
    required String timeAgo,
    required String tag,
    required String title,
    required String content,
    required int upvotes,
    required int comments,
  }) {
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
                backgroundColor: DesignSystem.primary.withValues(alpha: 0.2),
                child: Text(userName[0], style: const TextStyle(color: DesignSystem.primary, fontWeight: FontWeight.bold, fontSize: 12)),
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
            child: Text(tag, style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 14, height: 1.4), maxLines: 3, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 16),
          _buildActionBar(upvotes, comments),
        ],
      ),
    );
  }

  Widget _buildEmbeddedPost({
    required String userName,
    required String userTitle,
    required String timeAgo,
    required String title,
    required String content,
    required int upvotes,
    required int comments,
  }) {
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
                backgroundColor: DesignSystem.accent.withValues(alpha: 0.2),
                child: Text(userName[0], style: const TextStyle(color: DesignSystem.accent, fontWeight: FontWeight.bold, fontSize: 12)),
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
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 14, height: 1.4)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(12),
              border: const Border(
                top: BorderSide(color: Colors.white10),
                right: BorderSide(color: Colors.white10),
                bottom: BorderSide(color: Colors.white10),
                left: BorderSide(color: DesignSystem.primary, width: 4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Question Attached:', style: TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text(
                  'In a right-angled triangle ABC, right-angled at B, if the length of the hypotenuse is 10cm, what is the distance from B to the circumcenter?',
                  style: TextStyle(color: Colors.white70, fontSize: 13, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    _buildOptionChip('A) 5 cm', isSelected: true),
                    _buildOptionChip('B) 10 cm'),
                    _buildOptionChip('C) 2.5 cm'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildActionBar(upvotes, comments),
        ],
      ),
    );
  }

  Widget _buildOptionChip(String text, {bool isSelected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? DesignSystem.error.withValues(alpha: 0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: isSelected ? DesignSystem.error : Colors.white10),
      ),
      child: Text(text, style: TextStyle(color: isSelected ? DesignSystem.error : Colors.white54, fontSize: 11)),
    );
  }

  Widget _buildActionBar(int upvotes, int comments) {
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
                onPressed: () {},
                visualDensity: VisualDensity.compact,
              ),
              Text('$upvotes', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
              IconButton(
                icon: const Icon(Icons.arrow_downward, size: 18, color: Colors.white54),
                onPressed: () {},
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
        IconButton(
          icon: const Icon(Icons.share_outlined, size: 20, color: Colors.white54),
          onPressed: () {},
          visualDensity: VisualDensity.compact,
        ),
      ],
    );
  }
}

class MockCreatePostScreen extends StatefulWidget {
  const MockCreatePostScreen({super.key});

  @override
  State<MockCreatePostScreen> createState() => _MockCreatePostScreenState();
}

class _MockCreatePostScreenState extends State<MockCreatePostScreen> {
  String _selectedTag = 'General';
  final _tags = ['General', 'Strategy', 'Doubt', 'Exam News'];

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
            child: TextButton(
              onPressed: () => Navigator.pop(context),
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
