import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

class TopicSelectionScreen extends StatefulWidget {
  final bool isMixedDrill;
  const TopicSelectionScreen({super.key, this.isMixedDrill = false});

  @override
  State<TopicSelectionScreen> createState() => _TopicSelectionScreenState();
}

class _TopicSelectionScreenState extends State<TopicSelectionScreen> {
  List<Topic>? _currentList;
  final List<Topic> _navigationBreadcrumbs = [];
  
  final Map<String, double> _performanceMap = {};
  bool _isLoading = true;
  String _selectedSubjectFilter = 'Quant'; // Active subject tab/chip

  @override
  void initState() {
    super.initState();
    _loadLevel(null);
  }

  Future<void> _loadLevel(Topic? parent) async {
    setState(() {
      _isLoading = true;
    });
    
    final service = context.read<SupabaseService>();
    List<Topic> topics;
    
    try {
      if (parent == null) {
        final rootTopics = await service.getSubjects();
        topics = [];
        for (var t in rootTopics) {
          if (t.id == 'c969517b-9203-4790-a06b-ce74b6885cf9' || t.name.toLowerCase().contains('ga') || t.name.toLowerCase().contains('general')) {
            final children = await service.getSubTopics(t.id);
            for (var child in children) {
              if (child.id == '11db7fb4-d02f-4a4d-976e-bb886d041ff2' || child.name.toLowerCase() == 'history') {
                final histChildren = await service.getSubTopics(child.id);
                for (var hc in histChildren) {
                  topics.add(Topic(
                    id: hc.id,
                    parentId: hc.parentId,
                    subject: 'General Studies',
                    name: hc.name,
                    weightage: hc.weightage,
                    isActive: hc.isActive,
                    description: hc.description,
                    hasChildren: hc.hasChildren,
                  ));
                }
              } else {
                topics.add(Topic(
                  id: child.id,
                  parentId: child.parentId,
                  subject: 'General Studies',
                  name: child.name,
                  weightage: child.weightage,
                  isActive: child.isActive,
                  description: child.description,
                  hasChildren: child.hasChildren,
                ));
              }
            }
          } else {
            topics.add(t);
          }
        }
      } else {
        topics = await service.getSubTopics(parent.id);
      }
    } catch (e) {
      debugPrint('Supabase fetch error: $e');
      topics = [];
    }
    
    if (!mounted) return;

    setState(() {
      _currentList = topics;
      _isLoading = false;
    });

    if (topics.isNotEmpty) {
      final performance = await service.getPerformanceForTopics(topics.map((t) => t.id).toList());
      if (!mounted) return;
      setState(() {
        _performanceMap.addAll(performance);
      });
    }
  }

  void _navigateUp() {
    if (_navigationBreadcrumbs.isEmpty) return;
    setState(() {
      _navigationBreadcrumbs.removeLast();
    });
    final parent = _navigationBreadcrumbs.isEmpty ? null : _navigationBreadcrumbs.last;
    _loadLevel(parent);
  }

  void _navigateDown(Topic topic) {
    setState(() {
      _navigationBreadcrumbs.add(topic);
    });
    _loadLevel(topic);
  }

  void _refreshFromCache() {
    final service = context.read<SupabaseService>();
    final cachedPerf = service.getCachedPerformance();
    if (cachedPerf.isNotEmpty && mounted) {
      setState(() {
        _performanceMap.addAll(cachedPerf);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final isRoot = _navigationBreadcrumbs.isEmpty;
    final title = widget.isMixedDrill
        ? 'Select Subject (Mixed)'
        : isRoot
            ? 'Explore'
            : _navigationBreadcrumbs.last.name;

    // The subject → topic → sub-topic levels live in this widget's state, so
    // Android back has to go up a level here instead of leaving Practice.
    return PopScope(
      canPop: isRoot || widget.isMixedDrill,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _navigateUp();
      },
      child: Scaffold(
      backgroundColor: c.bg,
      appBar: MediaQuery.of(context).size.width > 850 && isRoot
          ? null
          : AppBar(
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            fontSize: 20,
            color: c.ink,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: (!isRoot && !widget.isMixedDrill)
            ? IconButton(
                icon: Icon(Icons.arrow_back, color: c.ink),
                onPressed: _navigateUp,
              )
            : null,
        actions: [
          IconButton(
            icon: Icon(Icons.search_rounded, color: c.ink),
            tooltip: 'Search',
            onPressed: () => context.push('/search'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator(color: c.accent))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Subject Filter Chips (Only shown on root level to match the prototype tabs)
                if (isRoot) _buildSubjectFilterRow(),

                // Header details
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 12),
                  child: Text(
                    isRoot 
                        ? '$_selectedSubjectFilter MODULES · ${_getTopicsCountForSubject()} TOPICS'
                        : '${_navigationBreadcrumbs.last.name.toUpperCase()} · ${_currentList?.length ?? 0} TOPICS',
                    style: TextStyle(
                      color: c.ink3,
                      fontWeight: FontWeight.w800,
                      fontSize: 10.5,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),

                // Topics list
                Expanded(child: _buildDynamicList()),
              ],
            ),
      ),
    );
  }
  int _getTopicsCountForSubject() {
    if (_currentList == null) return 0;
    return _currentList!
        .where(_matchesActiveSubjectFilter)
        .length;
  }

  bool _matchesActiveSubjectFilter(Topic t) {
    final filter = _selectedSubjectFilter.toLowerCase();
    final name = t.name.toLowerCase();
    final subject = t.subject?.toLowerCase() ?? '';
    if (filter == 'quant' && (name.contains('math') || name.contains('quant') || name.contains('foundations') || subject.contains('quant'))) {
      return true;
    }
    if (filter == 'reasoning' && (name.contains('reasoning') || subject.contains('reasoning'))) {
      return true;
    }
    if (filter == 'english' && (name.contains('english') || subject.contains('english'))) {
      return true;
    }
    if (filter == 'ga/gs' && (
      subject.contains('general studies') ||
      subject.contains('ga/gs') ||
      name.contains('economy') ||
      name.contains('geography') ||
      name.contains('history') ||
      name.contains('polity') ||
      name.contains('studies') ||
      name.contains('general')
    )) {
      return true;
    }
    return false;
  }

  Widget _buildSubjectFilterRow() {
    final c = context.prep;
    final subjects = ['Quant', 'Reasoning', 'English', 'GA/GS'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 6),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: subjects.map((subj) {
            final isSelected = _selectedSubjectFilter == subj;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(
                  subj,
                  style: TextStyle(
                    color: isSelected ? Colors.white : c.ink2,
                    fontWeight: FontWeight.w800,
                    fontSize: 12.5,
                  ),
                ),
                selected: isSelected,
                selectedColor: c.accent,
                backgroundColor: c.bg2,
                disabledColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(R.pill),
                  side: BorderSide(color: isSelected ? Colors.transparent : c.line),
                ),
                showCheckmark: false,
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _selectedSubjectFilter = subj;
                    });
                  }
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildDynamicList() {
    if (_currentList == null || _currentList!.isEmpty) {
      return Center(
        child: Text('No topics found.', style: TextStyle(color: context.prep.ink3)),
      );
    }
    
    final isRoot = _navigationBreadcrumbs.isEmpty;
    final filteredList = isRoot
        ? _currentList!.where(_matchesActiveSubjectFilter).toList()
        : _currentList!;

    if (filteredList.isEmpty) {
      return Center(
        child: Text('No topics in this section.', style: TextStyle(color: context.prep.ink3)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
      itemCount: filteredList.length,
      itemBuilder: (context, index) {
        final topic = filteredList[index];
        final isTerminal = !topic.hasChildren;
        
        return _buildRedesignedTopicCard(
          topic,
          onTap: () {
            if (widget.isMixedDrill) {
              final mixedTopic = Topic(
                id: topic.id,
                name: '${topic.name} (Mixed)',
                description: 'Randomized drill across all child paths',
              );
              context.push('/practice/active', extra: mixedTopic).then((_) => _refreshFromCache());
            } else {
              if (isTerminal) {
                context.push('/practice/active', extra: topic).then((_) => _refreshFromCache());
              } else {
                _navigateDown(topic);
              }
            }
          },
          isTerminal: isTerminal && !widget.isMixedDrill,
        );
      },
    );
  }

  Widget _buildRedesignedTopicCard(Topic topic, {required VoidCallback onTap, bool isTerminal = false}) {
    final c = context.prep;
    
    final rawAccuracy = _performanceMap[topic.id];
    final attempts = _performanceMap['${topic.id}-attempts'] ?? 0.0;
    final accuracy = (rawAccuracy != null && attempts > 0) ? rawAccuracy : 0.0;
    
    final learningProgress = _performanceMap['${topic.id}-learned'] ?? 0.0;
    final isLearned = learningProgress >= 1.0;

    // Decide status pill based on progress
    String pillText = 'Not started';
    Color pillColor = c.line;
    Color pillTextCol = c.ink3;
    if (learningProgress > 0 || accuracy > 0) {
      if (accuracy >= 0.75 || isLearned) {
        pillText = 'Strong';
        pillColor = c.goodWeak;
        pillTextCol = c.good;
      } else {
        pillText = 'Needs work';
        pillColor = c.accentWeak;
        pillTextCol = c.accent;
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: Gap.gap),
      decoration: prepCard(context, radius: R.card),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: title + status pill
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    topic.name,
                    style: TextStyle(
                      color: c.ink,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.2,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: pillColor,
                    borderRadius: BorderRadius.circular(R.pill),
                  ),
                  child: Text(
                    pillText,
                    style: TextStyle(color: pillTextCol, fontSize: 11, fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Double progress rows (Accuracy and Theory)
            Column(
              children: [
                // Accuracy Bar
                Row(
                  children: [
                    Icon(Icons.check, size: 14, color: accuracy >= 0.75 ? c.good : c.ink3),
                    const SizedBox(width: 6),
                    Text(
                      'Accuracy',
                      style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: c.ink2),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: accuracy,
                          backgroundColor: c.bg2,
                          valueColor: AlwaysStoppedAnimation<Color>(accuracy >= 0.75 ? c.good : c.accent),
                          minHeight: 8,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      accuracy > 0 ? '${(accuracy * 100).toInt()}%' : '—',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: accuracy > 0 ? (accuracy >= 0.75 ? c.good : c.accent) : c.ink3,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Theory Cards Bar
                Row(
                  children: [
                    Icon(Icons.menu_book_rounded, size: 14, color: c.ink3),
                    const SizedBox(width: 6),
                    Text(
                      'Theory',
                      style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: c.ink2),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: learningProgress,
                          backgroundColor: c.bg2,
                          valueColor: AlwaysStoppedAnimation<Color>(c.accent),
                          minHeight: 8,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${(learningProgress * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: c.ink2,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Action Buttons for Terminal Topics
            if (isTerminal) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 40,
                      child: OutlinedButton(
                        onPressed: () => context.push('/practice/concepts', extra: topic).then((_) => _refreshFromCache()),
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 40),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.sm)),
                          textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                        ),
                        child: const Text('Learn'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: 40,
                      child: FilledButton(
                        onPressed: onTap,
                        style: FilledButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 40),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.sm)),
                          textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                        ),
                        child: const Text('Practice'),
                      ),
                    ),
                  ),
                ],
              ),
            ] else ...[
              const SizedBox(height: 12),
              GestureDetector(
                onTap: onTap,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('View sub-topics', style: TextStyle(color: c.accent, fontSize: 12.5, fontWeight: FontWeight.w800)),
                    const SizedBox(width: 2),
                    Icon(Icons.chevron_right, size: 14, color: c.accent),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
