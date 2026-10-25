import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  Timer? _debounce;
  bool _isSearching = false;
  bool _searchFailed = false;
  List<Topic> _topics = [];
  List<Map<String, dynamic>> _cards = [];

  // Suggestions, not usage data: each one matches real cards.
  static const List<String> _suggestions = [
    'Monsoon',
    'Fundamental Rights',
    'Mughal',
    'Inflation',
    'Himalayas',
    'Gupta',
  ];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onQueryChanged);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onQueryChanged() {
    final query = _searchController.text.trim();
    if (query == _query) return;
    setState(() => _query = query);
    _debounce?.cancel();
    if (query.length < 2) {
      setState(() {
        _topics = [];
        _cards = [];
        _isSearching = false;
        _searchFailed = false;
      });
      return;
    }
    setState(() => _isSearching = true);
    _debounce = Timer(const Duration(milliseconds: 300), () => _runSearch(query));
  }

  Future<void> _runSearch(String query) async {
    final service = context.read<SupabaseService>();
    try {
      final result = await service.searchContent(query);
      if (!mounted || query != _query) return;
      setState(() {
        _topics = result.topics;
        _cards = result.cards;
        _isSearching = false;
        _searchFailed = false;
      });
    } catch (e) {
      debugPrint('Search failed: $e');
      if (!mounted || query != _query) return;
      setState(() {
        _topics = [];
        _cards = [];
        _isSearching = false;
        _searchFailed = true;
      });
    }
  }

  // Both open the topic's feed (the old concept deck was removed 25 Oct).
  void _openTopic(Topic topic) =>
      context.push('/topic', extra: TopicFeed(FeedTopic(id: topic.id, name: topic.name, subject: topic.subject ?? '')));

  void _openCard(Map<String, dynamic> card) =>
      _openTopic(Topic.fromJson(Map<String, dynamic>.from(card['topics'] as Map)));

  @override
  Widget build(BuildContext context) {
    final c = context.prep;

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
          'Search',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: c.ink,
            letterSpacing: -0.4,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Input Bar
          Container(
            height: 48,
            margin: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 4),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(R.btn),
              border: Border.all(color: c.lineStrong, width: 1.5),
            ),
            child: Row(
              children: [
                Icon(Icons.search_rounded, color: c.ink3, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    autofocus: true,
                    textInputAction: TextInputAction.search,
                    style: TextStyle(
                      fontSize: 15,
                      color: c.ink,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Topics and cards…',
                      hintStyle: TextStyle(color: c.ink3),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                if (_query.isNotEmpty)
                  GestureDetector(
                    onTap: () => _searchController.clear(),
                    child: Icon(Icons.close_rounded, color: c.ink3, size: 18),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _query.length < 2 ? _buildSuggestions(c) : _buildResults(c),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildSuggestions(PrepColors c) {
    return [
      _sectionLabel(c, 'TRY SEARCHING'),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
        child: Wrap(
          spacing: 9,
          runSpacing: 9,
          children: _suggestions.map((chipText) {
            return GestureDetector(
              onTap: () {
                _searchController.text = chipText;
                _searchController.selection = TextSelection.fromPosition(
                  TextPosition(offset: chipText.length),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: BorderRadius.circular(R.pill),
                  border: Border.all(color: c.line, width: 1.5),
                ),
                child: Text(
                  chipText,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: c.ink2,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    ];
  }

  List<Widget> _buildResults(PrepColors c) {
    if (_isSearching) {
      return [
        Padding(
          padding: const EdgeInsets.all(32),
          child: const MedhaLoader(),
        ),
      ];
    }
    if (_searchFailed) {
      return [_message(c, "Couldn't search right now. Check your connection and try again.")];
    }
    if (_topics.isEmpty && _cards.isEmpty) {
      return [_message(c, 'No topics or cards match "$_query"')];
    }
    return [
      if (_topics.isNotEmpty) ...[
        _sectionLabel(c, 'TOPICS'),
        _resultGroup(
          c,
          _topics
              .map((topic) => _ResultRow(
                    icon: Icons.menu_book_rounded,
                    isAccent: true,
                    title: topic.name,
                    subtitle: 'Read the cards',
                    label: 'Topic',
                    onTap: () => _openTopic(topic),
                  ))
              .toList(),
        ),
        const SizedBox(height: 20),
      ],
      if (_cards.isNotEmpty) ...[
        _sectionLabel(c, 'CARDS'),
        _resultGroup(
          c,
          _cards
              .map((card) => _ResultRow(
                    icon: Icons.style_outlined,
                    isAccent: false,
                    title: card['title'] as String? ?? '',
                    subtitle: (card['topics'] as Map)['name'] as String? ?? '',
                    label: 'Card',
                    onTap: () => _openCard(card),
                  ))
              .toList(),
        ),
      ],
    ];
  }

  Widget _sectionLabel(PrepColors c, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.1,
          color: c.ink3,
        ),
      ),
    );
  }

  Widget _message(PrepColors c, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 24),
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(color: c.ink3, fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget _resultGroup(PrepColors c, List<_ResultRow> rows) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
      child: Container(
        decoration: prepCard(context, radius: R.card),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) Divider(height: 1, color: c.line),
              rows[i],
            ],
          ],
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final IconData icon;
  final bool isAccent;
  final String title;
  final String subtitle;
  final String label;
  final VoidCallback onTap;

  const _ResultRow({
    required this.icon,
    required this.isAccent,
    required this.title,
    required this.subtitle,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isAccent ? c.accentWeak : c.surface2,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(icon, color: isAccent ? c.accent : c.ink2, size: 19),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: c.ink, fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: c.ink2, fontSize: 12.5, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(
                color: c.ink3,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
