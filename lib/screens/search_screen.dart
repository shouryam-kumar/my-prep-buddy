import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _query = _searchController.text.trim();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Mock database of search items
  final List<Map<String, dynamic>> _allItems = [
    {
      'type': 'topic',
      'title': 'Percentages & Ratios',
      'subtitle': 'Quant · 40 cards · 18 mastered',
      'label': 'Topic',
      'keywords': ['percentage', 'percent', 'ratio', 'quant'],
      'icon': Icons.menu_book_rounded,
      'isAccent': true,
    },
    {
      'type': 'quiz',
      'title': 'Percentage — quick quiz',
      'subtitle': '10 questions · 8 min',
      'label': 'Quiz',
      'keywords': ['percentage', 'percent', 'quiz', 'quant'],
      'icon': Icons.access_time_rounded,
      'isAccent': false,
    },
    {
      'type': 'post',
      'title': 'Fastest way to do percentage sums?',
      'subtitle': 'Community · 18 replies',
      'label': 'Post',
      'keywords': ['percentage', 'percent', 'post', 'community', 'sums'],
      'icon': Icons.chat_bubble_outline_rounded,
      'isAccent': false,
    },
    {
      'type': 'topic',
      'title': 'Time & Distance',
      'subtitle': 'Quant · 30 cards · 12 mastered',
      'label': 'Topic',
      'keywords': ['time', 'distance', 'speed', 'quant'],
      'icon': Icons.menu_book_rounded,
      'isAccent': true,
    },
    {
      'type': 'topic',
      'title': 'Syllogism',
      'subtitle': 'Reasoning · 25 cards · 15 mastered',
      'label': 'Topic',
      'keywords': ['syllogism', 'reasoning'],
      'icon': Icons.menu_book_rounded,
      'isAccent': true,
    },
    {
      'type': 'topic',
      'title': 'Profit & Loss',
      'subtitle': 'Quant · 35 cards · 10 mastered',
      'label': 'Topic',
      'keywords': ['profit', 'loss', 'quant'],
      'icon': Icons.menu_book_rounded,
      'isAccent': true,
    },
  ];

  final List<String> _trendingSearches = [
    'Time & Distance',
    'Syllogism',
    'Current affairs',
    'SSC CGL pattern',
    'Profit & loss',
  ];

  @override
  Widget build(BuildContext context) {
    final c = context.prep;

    // Filter items based on query
    final filtered = _allItems.where((item) {
      if (_query.isEmpty) return false;
      final queryLower = _query.toLowerCase();
      final titleMatch = item['title'].toString().toLowerCase().contains(queryLower);
      final keywordMatch = (item['keywords'] as List<String>).any((k) => k.contains(queryLower));
      return titleMatch || keywordMatch;
    }).toList();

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
                    style: TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      fontSize: 15,
                      color: c.ink,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Topics, questions, tests…',
                      hintStyle: TextStyle(color: c.ink3),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                if (_query.isNotEmpty)
                  GestureDetector(
                    onTap: () {
                      _searchController.clear();
                    },
                    child: Icon(Icons.close_rounded, color: c.ink3, size: 18),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Scrollable results or trending section
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_query.isNotEmpty) ...[
                    // Search Results Header
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 8),
                      child: Text(
                        'RESULTS FOR "$_query"',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.1,
                          color: c.ink3,
                        ),
                      ),
                    ),
                    if (filtered.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 24),
                        child: Center(
                          child: Text(
                            'No results found for "$_query"',
                            style: TextStyle(color: c.ink3, fontSize: 14, fontWeight: FontWeight.w500),
                          ),
                        ),
                      )
                    else
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
                        child: Container(
                          decoration: prepCard(context, radius: R.card),
                          child: ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: filtered.length,
                            separatorBuilder: (context, index) => Divider(height: 1, color: c.line),
                            itemBuilder: (context, index) {
                              final item = filtered[index];
                              return InkWell(
                                onTap: () {
                                  if (item['type'] == 'topic') {
                                    context.push('/practice/concepts', extra: item['title']);
                                  } else if (item['type'] == 'quiz') {
                                    context.push('/tests');
                                  } else if (item['type'] == 'post') {
                                    context.push('/forum');
                                  }
                                },
                                borderRadius: BorderRadius.vertical(
                                  top: index == 0 ? const Radius.circular(R.card) : Radius.zero,
                                  bottom: index == filtered.length - 1 ? const Radius.circular(R.card) : Radius.zero,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                                  child: Row(
                                    children: [
                                      // Icon type
                                      Container(
                                        width: 40,
                                        height: 40,
                                        decoration: BoxDecoration(
                                          color: item['isAccent'] == true ? c.accentWeak : c.surface2,
                                          borderRadius: BorderRadius.circular(11),
                                        ),
                                        child: Icon(
                                          item['icon'] as IconData,
                                          color: item['isAccent'] == true ? c.accent : c.ink2,
                                          size: 19,
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      // Text info
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item['title'] as String,
                                              style: TextStyle(
                                                color: c.ink,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              item['subtitle'] as String,
                                              style: TextStyle(
                                                color: c.ink2,
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      // Label tag
                                      Text(
                                        item['label'] as String,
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
                            },
                          ),
                        ),
                      ),
                  ] else ...[
                    // Trending Searches Header
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 8),
                      child: Text(
                        'TRENDING SEARCHES',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.1,
                          color: c.ink3,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
                      child: Wrap(
                        spacing: 9,
                        runSpacing: 9,
                        children: _trendingSearches.map((chipText) {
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
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
