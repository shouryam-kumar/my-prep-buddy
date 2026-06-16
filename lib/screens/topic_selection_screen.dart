import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';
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
        topics = await service.getSubjects();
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

  /// Refresh performance from the local cache without requiring a DB call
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
    final isRoot = _navigationBreadcrumbs.isEmpty;
    final title = widget.isMixedDrill
        ? 'Select Subject (Mixed)'
        : isRoot
            ? 'Select Subject'
            : _navigationBreadcrumbs.last.name;

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: (!isRoot && !widget.isMixedDrill)
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _navigateUp,
              )
            : null,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: DesignSystem.primary))
          : _buildDynamicList(),
    );
  }

  Widget _buildDynamicList() {
    if (_currentList == null || _currentList!.isEmpty) {
      return const Center(
        child: Text('No topics found.', style: TextStyle(color: DesignSystem.onSurfaceVariant)),
      );
    }
    
    final isRoot = _navigationBreadcrumbs.isEmpty;
    
    return ListView.builder(
      padding: const EdgeInsets.all(DesignSystem.padding),
      itemCount: _currentList!.length,
      itemBuilder: (context, index) {
        final topic = _currentList![index];
        final isTerminal = !topic.hasChildren;
        
        return _buildTopicCard(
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
          icon: isRoot ? _getIconForSubject(topic.name) : (isTerminal ? Icons.description_outlined : Icons.folder_outlined),
          isTerminal: isTerminal && !widget.isMixedDrill,
        );
      },
    );
  }

  Widget _buildTopicCard(Topic topic, {required VoidCallback onTap, IconData? icon, bool isTerminal = false}) {
    final rawAccuracy = _performanceMap[topic.id];
    final attempts = _performanceMap['${topic.id}-attempts'] ?? 0.0;
    
    // Only display accuracy if they have actively practiced the topic in drills (attempts > 0)
    final accuracy = (rawAccuracy != null && attempts > 0) ? rawAccuracy : null;
    
    final learningProgress = _performanceMap['${topic.id}-learned'] ?? 0.0;
    final isLearned = learningProgress >= 1.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: isTerminal ? null : onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: DesignSystem.surface.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1), width: 1.5),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 20, offset: const Offset(0, 10)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (icon != null) ...[
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: DesignSystem.primary.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(12)),
                      child: Icon(icon, color: DesignSystem.primary, size: 20),
                    ),
                    const SizedBox(width: 14),
                  ],
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(child: Text(topic.name, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold))),
                        if (isLearned)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: DesignSystem.primary.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: DesignSystem.primary.withValues(alpha: 0.5)),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.check_circle, color: DesignSystem.primary, size: 10),
                                SizedBox(width: 4),
                                Text('MASTERED', style: TextStyle(color: DesignSystem.primary, fontSize: 8, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (!isTerminal)
                    const Icon(Icons.chevron_right, color: DesignSystem.onSurfaceVariant),
                ],
              ),
              const SizedBox(height: 16),
              
              // THEORY PROGRESS (Knowledge Cards)
              Row(
                children: [
                  const Icon(Icons.menu_book_rounded, color: DesignSystem.onSurfaceVariant, size: 12),
                  const SizedBox(width: 6),
                  Text('THEORY', style: DesignSystem.interFont.copyWith(color: DesignSystem.onSurfaceVariant, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
                  const Spacer(),
                  Text('${(learningProgress * 100).toInt()}%', style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: LinearProgressIndicator(
                  value: learningProgress,
                  backgroundColor: Colors.white.withValues(alpha: 0.05),
                  color: DesignSystem.primary,
                  minHeight: 2,
                ),
              ),
              
              const SizedBox(height: 14),
              
              // PRACTICE PROGRESS (Drills)
              Row(
                children: [
                  const Icon(Icons.gps_fixed_rounded, color: DesignSystem.onSurfaceVariant, size: 12),
                  const SizedBox(width: 6),
                  Text('PRACTICE', style: DesignSystem.interFont.copyWith(color: DesignSystem.onSurfaceVariant, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
                  const Spacer(),
                  Text(
                    accuracy == null ? 'NOT ATTEMPTED' : '${(accuracy * 100).toInt()}% ACCURACY',
                    style: TextStyle(
                      color: accuracy == null ? DesignSystem.onSurfaceVariant : _getProgressColor(accuracy),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: accuracy ?? 0.0,
                  backgroundColor: Colors.white.withValues(alpha: 0.05),
                  color: accuracy == null ? Colors.transparent : _getProgressColor(accuracy),
                  minHeight: 6,
                ),
              ),

              if (isTerminal) ...[
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => context.push('/practice/concepts', extra: topic).then((_) => _refreshFromCache()),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: BorderSide(color: DesignSystem.accent.withValues(alpha: 0.4)),
                          foregroundColor: DesignSystem.accent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        icon: const Icon(Icons.style, size: 14),
                        label: const Text('Learn Concepts', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: onTap,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          backgroundColor: DesignSystem.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        icon: const Icon(Icons.rocket_launch, size: 14, color: Colors.white),
                        label: const Text('Launch Drill', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  IconData _getIconForSubject(String name) {
    if (name.contains('Math')) return Icons.functions;
    if (name.contains('Reasoning')) return Icons.psychology;
    if (name.contains('English')) return Icons.translate;
    if (name.contains('GA') || name.contains('General')) return Icons.public;
    return Icons.book;
  }

  Color _getProgressColor(double value) {
    if (value < 0.4) return DesignSystem.error;
    if (value < 0.7) return DesignSystem.warning;
    return DesignSystem.accent;
  }
}
