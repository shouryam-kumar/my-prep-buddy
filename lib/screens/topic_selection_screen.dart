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
  // Level 1: Root Subjects (Sections like GA & GS)
  List<Topic>? _subjects;
  Topic? _selectedSubject;

  // Level 2: Parent Topics (Subjects like Geography)
  List<Topic>? _topics;
  Topic? _selectedTopic;

  // Level 3: Topics (e.g. Atmosphere and Weather)
  List<Topic>? _subtopics;
  Topic? _selectedSubtopic;

  // Level 4: Terminal Subtopics (e.g. Heat Budget, Humidity and Clouds)
  List<Topic>? _terminalSubtopics;
  
  final Map<String, double> _performanceMap = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSubjects();
  }

  Future<void> _loadSubjects() async {
    final service = context.read<SupabaseService>();
    List<Topic> subjects = await service.getSubjects();
    if (!mounted) return;
    
    // DUMMY FALLBACK DATA FOR LEVEL 1
    if (subjects.isEmpty) {
      subjects = [
        Topic(id: 'root-subject-gs', name: 'GA & GS', description: 'General Awareness, Geography, Core History & Polity Sciences'),
        Topic(id: 'root-subject-quant', name: 'Quantitative Mathematics', description: 'Number Systems, Geometry Bounds, Algebra & Data Streams'),
        Topic(id: 'root-subject-reasoning', name: 'Logical Reasoning', description: 'Deductive Syllogisms, Dynamic Constraints & Seating Rules'),
        Topic(id: 'root-subject-english', name: 'English Language', description: 'Passage Inferences, Lexical Contexts & Grammatical Syntaxes'),
      ];
    }

    setState(() {
      _subjects = subjects;
    });

    final performance = await service.getPerformanceForTopics(subjects.map((s) => s.id).toList());
    if (!mounted) return;
    
    setState(() {
      _performanceMap.addAll(performance);
      _isLoading = false;
    });
  }

  Future<void> _loadTopics(Topic subject) async {
    setState(() {
      _selectedSubject = subject;
      _isLoading = true;
    });
    final service = context.read<SupabaseService>();
    List<Topic> topics = [];
    try {
      topics = await service.getSubTopics(subject.id, parentName: subject.name);
    } catch (e) {
      debugPrint('Supabase topic fetch error: $e');
    }
    if (!mounted) return;
    
    // DUMMY FALLBACK DATA FOR LEVEL 2
    if (topics.isEmpty) {
      if (subject.name.contains('GA')) {
        topics = [
          Topic(id: 'gs-top-geography', parentId: subject.id, name: 'Geography', description: 'Earth formations, astronomical orbits, and mapping geodesy'),
          Topic(id: 'gs-top-history', parentId: subject.id, name: 'Modern History', description: 'National resistance trajectories and treaty agreements'),
        ];
      } else if (subject.name.contains('Math')) {
        topics = [
          Topic(id: 'quant-top-advanced', parentId: subject.id, name: 'Advanced Pure Math', description: 'Geometric dimensions and integer limits'),
        ];
      } else if (subject.name.contains('Reasoning')) {
        topics = [
          Topic(id: 'reasoning-top-deductive', parentId: subject.id, name: 'Deductive Sciences', description: 'Logical dependencies and relational maps'),
        ];
      } else {
        topics = [
          Topic(id: 'english-top-comprehension', parentId: subject.id, name: 'Comprehension Analysis', description: 'Contextual decoding and critical tone evaluation'),
        ];
      }
    }

    setState(() {
      _topics = topics;
    });

    final performance = await service.getPerformanceForTopics(topics.map((t) => t.id).toList());
    if (!mounted) return;

    setState(() {
      _performanceMap.addAll(performance);
      _isLoading = false;
    });
  }

  Future<void> _loadSubtopics(Topic topic) async {
    setState(() {
      _selectedTopic = topic;
      _isLoading = true;
    });
    final service = context.read<SupabaseService>();
    List<Topic> subtopics = [];
    try {
      subtopics = await service.getSubTopics(topic.id, parentName: topic.name);
    } catch (e) {
      debugPrint('Supabase subtopic fetch error: $e');
    }
    if (!mounted) return;
    
    // DUMMY FALLBACK DATA FOR LEVEL 3
    if (subtopics.isEmpty) {
      if (topic.name.contains('Geography') || topic.name.contains('Solar') || topic.name.contains('Geodesy')) {
        subtopics = [
          Topic(id: 'gs-sub-universe', parentId: topic.id, name: 'Universe and Solar System', description: 'Planetary structures, nebular origin cores, and sun metrics'),
          Topic(id: 'gs-sub-rocks', parentId: topic.id, name: 'Rocks, Volcanoes, Continents and Oceans', description: 'Rock formations and continental dynamics'),
        ];
      } else if (topic.name.contains('Math')) {
        subtopics = [
          Topic(id: 'quant-sub-geometry', parentId: topic.id, name: 'Geometry', description: 'Triangle chords, right angles, and boundary vectors'),
          Topic(id: 'quant-sub-numbers', parentId: topic.id, name: 'Number Theory', description: 'Prime logic, divisibility parity, and modulus cycles'),
        ];
      } else if (topic.name.contains('Deductive')) {
        subtopics = [
          Topic(id: 'reasoning-sub-syllogism', parentId: topic.id, name: 'Syllogism Premises', description: 'Unidirectional conditions and bidirectional Venn layouts'),
        ];
      } else {
        subtopics = [
          Topic(id: 'fallback-sub-001', parentId: topic.id, name: 'Inference Engines', description: 'Passage extraction parameters and contextual assertions'),
        ];
      }
    }

    setState(() {
      _subtopics = subtopics;
    });

    final performance = await service.getPerformanceForTopics(subtopics.map((s) => s.id).toList());
    if (!mounted) return;

    setState(() {
      _performanceMap.addAll(performance);
      _isLoading = false;
    });
  }

  Future<void> _loadTerminalSubtopics(Topic subtopic) async {
    setState(() {
      _selectedSubtopic = subtopic;
      _isLoading = true;
    });
    final service = context.read<SupabaseService>();
    List<Topic> terminalSubtopics = [];
    try {
      terminalSubtopics = await service.getSubTopics(subtopic.id, parentName: subtopic.name);
    } catch (e) {
      debugPrint('Supabase terminal subtopic fetch error: $e');
    }
    if (!mounted) return;
    
    // DUMMY FALLBACK DATA FOR LEVEL 4
    if (terminalSubtopics.isEmpty) {
      if (subtopic.name.contains('Rocks')) {
        terminalSubtopics = [
          Topic(id: 'gs-term-rock-types', parentId: subtopic.id, name: 'Rock Types and Rock Cycle', description: 'Igneous, sedimentary, and metamorphic formations'),
          Topic(id: 'gs-term-volcanoes', parentId: subtopic.id, name: 'Volcanoes and Volcanic Features', description: 'Types of volcanic eruptions and landforms'),
        ];
      } else {
        terminalSubtopics = [
          Topic(id: 'fallback-term-001', parentId: subtopic.id, name: '${subtopic.name} Basics', description: 'Core principles and fundamental exercises'),
        ];
      }
    }

    setState(() {
      _terminalSubtopics = terminalSubtopics;
    });

    final performance = await service.getPerformanceForTopics(terminalSubtopics.map((s) => s.id).toList());
    if (!mounted) return;

    setState(() {
      _performanceMap.addAll(performance);
      _isLoading = false;
    });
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
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text(widget.isMixedDrill 
          ? 'Select Subject (Mixed)' 
          : _selectedSubtopic != null 
              ? _selectedSubtopic!.name
              : _selectedTopic != null 
                  ? _selectedTopic!.name 
                  : _selectedSubject != null 
                      ? _selectedSubject!.name 
                      : 'Select Subject'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: (_selectedSubject != null && !widget.isMixedDrill)
          ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                setState(() {
                  if (_selectedSubtopic != null) {
                    // Back from Level 4 to Level 3
                    _selectedSubtopic = null;
                    _terminalSubtopics = null;
                  } else if (_selectedTopic != null) {
                    // Back from Level 3 to Level 2
                    _selectedTopic = null;
                    _subtopics = null;
                  } else {
                    // Back from Level 2 to Level 1
                    _selectedSubject = null;
                    _topics = null;
                  }
                });
              },
            )
          : null,
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator(color: DesignSystem.primary))
        : _selectedSubject == null || widget.isMixedDrill
          ? _buildSubjectList() 
          : _selectedTopic == null 
            ? _buildTopicList() 
            : _selectedSubtopic == null
              ? _buildSubtopicList()
              : _buildTerminalSubtopicList(),
    );
  }

  // Level 1 Renderer
  Widget _buildSubjectList() {
    return ListView.builder(
      padding: const EdgeInsets.all(DesignSystem.padding),
      itemCount: _subjects?.length ?? 0,
      itemBuilder: (context, index) {
        final subject = _subjects![index];
        return _buildTopicCard(
          subject, 
          onTap: () {
            if (widget.isMixedDrill) {
              final mixedTopic = Topic(
                id: subject.id,
                name: '${subject.name} (Mixed)',
                description: 'Randomized drill across all child paths',
              );
              context.push('/practice/active', extra: mixedTopic).then((_) => _loadSubjects());
            } else {
              _loadTopics(subject);
            }
          },
          icon: _getIconForSubject(subject.name),
        );
      },
    );
  }

  // Level 2 Renderer
  Widget _buildTopicList() {
    return ListView.builder(
      padding: const EdgeInsets.all(DesignSystem.padding),
      itemCount: _topics?.length ?? 0,
      itemBuilder: (context, index) {
        final topic = _topics![index];
        return _buildTopicCard(
          topic, 
          onTap: () => _loadSubtopics(topic),
          icon: Icons.layers_outlined,
        );
      },
    );
  }

  // Level 3 Renderer
  Widget _buildSubtopicList() {
    return ListView.builder(
      padding: const EdgeInsets.all(DesignSystem.padding),
      itemCount: _subtopics?.length ?? 0,
      itemBuilder: (context, index) {
        final subtopic = _subtopics![index];
        return _buildTopicCard(
          subtopic, 
          onTap: () => _loadTerminalSubtopics(subtopic),
          icon: Icons.account_tree_outlined,
        );
      },
    );
  }

  // Level 4 Terminal Renderer
  Widget _buildTerminalSubtopicList() {
    return ListView.builder(
      padding: const EdgeInsets.all(DesignSystem.padding),
      itemCount: _terminalSubtopics?.length ?? 0,
      itemBuilder: (context, index) {
        final terminalSubtopic = _terminalSubtopics![index];
        return _buildTopicCard(
          terminalSubtopic, 
          onTap: () => context.push('/practice/active', extra: terminalSubtopic).then((_) {
            _refreshFromCache();
            if (_selectedSubtopic != null) _loadTerminalSubtopics(_selectedSubtopic!);
          }),
          isTerminal: true, // Triggers ultimate actions layer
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
