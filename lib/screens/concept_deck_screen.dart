import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ConceptDeckScreen extends StatefulWidget {
  final Topic? topic;
  final String? deckTitle;
  
  const ConceptDeckScreen({super.key, this.topic, this.deckTitle});

  @override
  State<ConceptDeckScreen> createState() => _ConceptDeckScreenState();
}

class _ConceptDeckScreenState extends State<ConceptDeckScreen> {
  int _currentIndex = 0;
  final Set<int> _bookmarkedCards = {};
  final Map<int, String> _itemNotes = {};
  bool _showSuccessOverlay = false;
  bool _isLoading = true;
  bool _isAnswerRevealed = false;
  late SharedPreferences _prefs;
  final Set<String> _answeredQuizzes = {};

  bool get _isQuizCard => _deckCards.isNotEmpty && _currentIndex < _deckCards.length && _deckCards[_currentIndex]['isQuiz'] == true;

  int get _currentKnowledgeCardIndex {
    int count = 0;
    for (int i = 0; i <= _currentIndex && i < _deckCards.length; i++) {
      if (_deckCards[i]['isQuiz'] != true) count++;
    }
    return count;
  }

  int get _totalKnowledgeCards {
    int count = 0;
    for (var card in _deckCards) {
      if (card['isQuiz'] != true) count++;
    }
    return count;
  }
  
  // MCQ Quiz State
  int? _selectedOptionIndex;
  List<String> _currentQuizOptions = [];
  
  // Simulated Audio Tracker State
  bool _isPlayingAudio = false;
  double _audioProgress = 0.0;
  Timer? _audioTimer;

  List<Map<String, dynamic>> _deckCards = [];

  @override
  void initState() {
    super.initState();
    _initPrefsAndLoad();
  }

  Future<void> _initPrefsAndLoad() async {
    _prefs = await SharedPreferences.getInstance();
    final keys = _prefs.getKeys();
    for (var key in keys) {
      if (key.startsWith('quiz_')) {
        _answeredQuizzes.add(key);
      }
    }
    _loadRemoteCurriculum();
  }

  List<Map<String, dynamic>> _buildDeckWithQuizzes(List<Map<String, dynamic>> rawCards, {bool skipQuizzes = false}) {
    List<Map<String, dynamic>> processed = [];
    int conceptCount = 0;
    final random = Random();
    
    for (int i = 0; i < rawCards.length; i++) {
      conceptCount++;
      processed.add({...rawCards[i], 'isQuiz': false});
      
      // Inject 2 consecutive quizzes every 3 knowledge cards
      if (!skipQuizzes && conceptCount > 0 && conceptCount % 3 == 0) {
        // Pool is the last 3 cards
        int startIdx = i >= 2 ? i - 2 : 0;
        List<Map<String, dynamic>> recentCards = List.from(rawCards.sublist(startIdx, i + 1));
        
        if (recentCards.length >= 2) {
          recentCards.shuffle(random);
          processed.add({...recentCards[0], 'isQuiz': true, 'quizId': 'quiz_${widget.topic?.id}_${recentCards[0]['title']}'});
          processed.add({...recentCards[1], 'isQuiz': true, 'quizId': 'quiz_${widget.topic?.id}_${recentCards[1]['title']}'});
        }
      }
    }
    return processed;
  }

  Future<void> _loadRemoteCurriculum() async {
    final service = context.read<SupabaseService>();
    String? topicId = widget.topic?.id;
    
    // If the UI generated a fallback terminal child, its true content lies with its parent
    if (topicId != null && topicId.startsWith('fallback') && widget.topic?.parentId != null) {
      topicId = widget.topic?.parentId;
    }
    
    if (topicId != null && topicId.isNotEmpty) {
      final remoteData = await service.fetchDeckContent(topicId, topicName: widget.topic?.name);
      if (remoteData.isNotEmpty) {
        // Fetch current progress to resume from last card
        final perfMap = await service.getPerformanceForTopics([topicId]);
        final progress = perfMap['$topicId-learned'] ?? 0.0;

        if (mounted) {
          setState(() {
            final rawMapped = remoteData.map((row) => {
              'title': row['title'] ?? 'Core Knowledge Block',
              'subtitle': row['subtitle'] ?? '',
              'formula': row['formula_text'] ?? '',
              'tip': row['tip_text'] ?? '',
              'figureCaption': row['figure_caption'] ?? '',
              'glossaryTerm': row['glossary_term'] ?? '',
              'glossaryDef': row['glossary_definition'] ?? '',
              'drillTopicName': row['target_drill_name'] ?? 'General Drill',
              'imageUrl': row['image_url'],
              'deepDive': row['deep_dive_text'] ?? '',
            }).toList();
            
            _deckCards = _buildDeckWithQuizzes(rawMapped, skipQuizzes: progress >= 0.8);
            
            // Resume logic: jump to the card corresponding to the current progress
            // Note: Since _deckCards now contains quizzes (if not mastered), progress tracking gets a bit tricky.
            // We just map the raw progress percentage to the full length including quizzes.
            if (progress > 0 && progress < 1.0) {
              _currentIndex = (progress * _deckCards.length).floor();
              if (_currentIndex >= _deckCards.length) {
                _currentIndex = _deckCards.length - 1;
              }
            }
            
            _isLoading = false;
            _resetCardInteractions();
          });
          return;
        }
      }
    }

    // High-speed fallback to ensure 100% offline operational capacity
    final name = widget.topic?.name ?? widget.deckTitle ?? 'Universal Foundations';
    
    if (mounted) {
      setState(() {
        if (name.contains('Geometry')) {
          _deckCards = _buildDeckWithQuizzes([
            {
              'title': 'The Pythagoras Foundation',
              'subtitle': 'In any right-angled triangle, the area of the square whose side is the hypotenuse equals the sum of the areas of the squares on the other two sides.',
              'formula': 'a² + b² = c²',
              'tip': 'Verify integer multipliers (e.g., 3-4-5, 5-12-13) before executing manual roots.',
              'figureCaption': 'Fig 1.1: Right-angled bounds mapping segment c.',
              'glossaryTerm': 'hypotenuse',
              'glossaryDef': 'The longest side of a right-angled triangle, opposite the right angle.',
              'drillTopicName': 'Pythagoras Triplets',
            },
            {
              'title': 'Apollonius Median Bounds',
              'subtitle': 'Maps absolute median lengths to the surrounding triangle boundaries, enabling direct calculation of internal dividing nodes.',
              'formula': 'AB² + AC² = 2(AD² + BD²)',
              'tip': 'AD represents the internal median bisecting base BC.',
              'figureCaption': 'Fig 1.2: Median segment AD bisecting base BC.',
              'glossaryTerm': 'median',
              'glossaryDef': 'A line segment joining a vertex to the midpoint of the opposing side.',
              'drillTopicName': 'Median Vector Proportions',
            },
            {
              'title': 'Cyclic Chord Intersections',
              'subtitle': 'Intersecting internal chords split segments such that their individual sub-products balance symmetrically.',
              'formula': 'AE × EB = CE × ED',
              'tip': 'Ensures instant verification of circle secants without trigonometric functions.',
              'figureCaption': 'Fig 1.3: Chords intersecting cleanly at interior node E.',
              'glossaryTerm': 'secants',
              'glossaryDef': 'A straight line cutting a curve or bounding circle at two distinct points.',
              'drillTopicName': 'Intersecting Chords Theorem',
            },
          ]);
        } else if (name.contains('Syllogism')) {
          _deckCards = _buildDeckWithQuizzes([
            {
              'title': 'Universal Identity Premise',
              'subtitle': 'A true statement of "All A are B" mandates unidirectional inclusion. The reverse container mapping remains undefined.',
              'formula': 'A ⊆ B does NOT imply B ⊆ A',
              'tip': 'Never mark reverse constraints true unless supported by symmetric Venn exclusions.',
              'figureCaption': 'Fig 2.1: Concentric layout mapping outer boundary set B.',
              'glossaryTerm': 'unidirectional',
              'glossaryDef': 'Operating or moving in a single designated direction of deduction.',
              'drillTopicName': 'Unidirectional Deductions',
            },
            {
              'title': 'Symmetric Overlap Condition',
              'subtitle': 'A premise declaring "Some A are B" guarantees continuous bidirectional intersection zones.',
              'formula': 'A ∩ B ≠ ∅',
              'tip': 'Validates intermediate cross-chain deduction chains immediately.',
              'figureCaption': 'Fig 2.2: Venn regions isolating shared target set properties.',
              'glossaryTerm': 'intersection',
              'glossaryDef': 'The set containing all elements common to both input parameters.',
              'drillTopicName': 'Symmetric Venn Overlaps',
            },
          ]);
        } else {
          _deckCards = _buildDeckWithQuizzes([
            {
              'title': 'Fallback: $name',
              'subtitle': 'Topic ID: ${widget.topic?.id}. Remote data was empty.',
              'formula': 'φ(n) = n ∏ (1 - 1/p)',
              'tip': 'Accelerates modular division processing nodes without manual remainder iterations.',
              'figureCaption': 'Fig 3.1: Prime modulo distribution map across integer parameters.',
              'glossaryTerm': 'totient',
              'glossaryDef': 'The count of integers smaller than n that are coprime to n.',
              'drillTopicName': 'Modular Division Totients',
            },
            {
              'title': 'Divisibility Conformance',
              'subtitle': 'Alternating numerical position subtractions isolate factors of 11 accurately.',
              'formula': '|(∑ Even) - (∑ Odd)| mod 11 = 0',
              'tip': 'Resolves multi-digit banking cipher keys instantly.',
              'figureCaption': 'Fig 3.2: Alternating digit index graph tracking parity signs.',
              'glossaryTerm': 'parity',
              'glossaryDef': 'The property of an integer indicating whether it is even or odd.',
              'drillTopicName': 'Cipher Parity Division',
            },
          ]);
        }
        _isLoading = false;
        _resetCardInteractions();
      });
    }
  }

  @override
  void dispose() {
    _audioTimer?.cancel();
    super.dispose();
  }

  // ignore: unused_element
  void _toggleBookmark(int index) {
    setState(() {
      if (_bookmarkedCards.contains(index)) {
        _bookmarkedCards.remove(index);
      } else {
        _bookmarkedCards.add(index);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.star_rounded, color: DesignSystem.warning, size: 18),
                const SizedBox(width: 8),
                Text(
                  'Added to Day 1 Priority Review Hub!',
                  style: TextStyle(color: DesignSystem.background, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
            backgroundColor: DesignSystem.surface,
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    });
  }

  void _toggleAudio() {
    setState(() {
      _isPlayingAudio = !_isPlayingAudio;
      if (_isPlayingAudio) {
        if (_audioProgress >= 1.0) _audioProgress = 0.0;
        _audioTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
          setState(() {
            _audioProgress += 0.02;
            if (_audioProgress >= 1.0) {
              _audioProgress = 1.0;
              _isPlayingAudio = false;
              timer.cancel();
            }
          });
        });
      } else {
        _audioTimer?.cancel();
      }
    });
  }

  void _showGlossaryDialog(String term, String definition) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: DesignSystem.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.menu_book_rounded, color: DesignSystem.primary, size: 20),
            const SizedBox(width: 8),
            Text('Glossary Term', style: TextStyle(color: DesignSystem.primary, fontSize: 13, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              term.toUpperCase(),
              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: 0.5),
            ),
            const SizedBox(height: 8),
            Text(
              definition,
              style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('DISMISS', style: TextStyle(color: DesignSystem.primary, fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  // ignore: unused_element
  void _showAddNoteDialog() {
    final TextEditingController controller = TextEditingController(text: _itemNotes[_currentIndex]);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: DesignSystem.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Add Custom Rule Note', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white, fontSize: 13),
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Type your study note or memory shortcut here...',
            hintStyle: const TextStyle(color: Colors.white38, fontSize: 12),
            filled: true,
            fillColor: DesignSystem.background.withValues(alpha: 0.5),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL', style: TextStyle(color: Colors.white54, fontSize: 11)),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                if (controller.text.trim().isNotEmpty) {
                  _itemNotes[_currentIndex] = controller.text.trim();
                } else {
                  _itemNotes.remove(_currentIndex);
                }
              });
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: DesignSystem.primary,
              foregroundColor: DesignSystem.background,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('SAVE NOTE', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
          ),
        ],
      ),
    );
  }

  void _launchRuleDrill(String targetDrillName) {
    // Dispatch student straight to active practice tailored for this constraint
    context.push(
      '/practice/active',
      extra: Topic(
        id: 'rule_target',
        name: targetDrillName,
        subject: 'Rule Mastery',
      ),
    );
  }

  void _prevCard() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
        _resetCardInteractions();
      });
    }
  }

  void _nextCard() {
    // Record incremental progress
    if (widget.topic != null) {
      final service = context.read<SupabaseService>();
      final progress = (_currentIndex + 1).toDouble() / _deckCards.length.toDouble();
      debugPrint('DEBUG DECK: Card ${_currentIndex + 1}/${_deckCards.length} = ${(progress * 100).toStringAsFixed(0)}% for topic ${widget.topic!.id}');
      service.saveTopicLearningProgress(widget.topic!.id, progress);
    }

    if (_isQuizCard && _selectedOptionIndex != null) {
      final card = _deckCards[_currentIndex];
      final option = _currentQuizOptions[_selectedOptionIndex!];
      if (option == card['title']) {
        if (card.containsKey('quizId')) {
          _answeredQuizzes.add(card['quizId'] as String);
          _prefs.setBool(card['quizId'] as String, true);
        }
      }
    }

    if (_currentIndex < _deckCards.length - 1) {
      setState(() {
        _currentIndex++;
        _resetCardInteractions();
      });
    } else {
      if (widget.topic != null) {
        final service = context.read<SupabaseService>();
        service.completeTodayStudyPlan(widget.topic!.id, executionOrder: 1);
      }
      setState(() {
        _showSuccessOverlay = true;
      });
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted) {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go('/home');
          }
        }
      });
    }
  }

  void _resetCardInteractions() {
    _isPlayingAudio = false;
    _audioProgress = 0.0;
    _isAnswerRevealed = false;
    _selectedOptionIndex = null;
    _audioTimer?.cancel();
    
    if (_isQuizCard && _deckCards.isNotEmpty) {
      final currentTitle = _deckCards[_currentIndex]['title'] as String;
      final otherTitles = _deckCards
          .where((c) => c['isQuiz'] != true)
          .map((c) => c['title'] as String)
          .where((t) => t != currentTitle)
          .toList()
        ..shuffle();
      
      _currentQuizOptions = [currentTitle];
      _currentQuizOptions.addAll(otherTitles.take(3));
      _currentQuizOptions.shuffle();
    }
  }

  // Parses body description to inject underlined tappable glossary widgets
  // ignore: unused_element
  Widget _buildGlossaryText(String fullText, String targetTerm, String definition) {
    final lowerText = fullText.toLowerCase();
    final lowerTerm = targetTerm.toLowerCase();
    final startIndex = lowerText.indexOf(lowerTerm);

    if (startIndex == -1) {
      return Text(
        fullText,
        style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
      );
    }

    final beforeText = fullText.substring(0, startIndex);
    final termText = fullText.substring(startIndex, startIndex + targetTerm.length);
    final afterText = fullText.substring(startIndex + targetTerm.length);

    return RichText(
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4, fontFamily: 'Inter'),
        children: [
          TextSpan(text: beforeText),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: GestureDetector(
              onTap: () => _showGlossaryDialog(targetTerm, definition),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
                decoration: BoxDecoration(
                  color: DesignSystem.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                  border: Border(bottom: BorderSide(color: DesignSystem.primary, width: 1.5)),
                ),
                child: Text(
                  termText,
                  style: TextStyle(
                    color: DesignSystem.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ),
          TextSpan(text: afterText),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: DesignSystem.background,
        body: Center(child: CircularProgressIndicator(color: DesignSystem.primary)),
      );
    }
    
    if (_deckCards.isEmpty) {
      return Scaffold(
        backgroundColor: DesignSystem.background,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.auto_awesome_mosaic_rounded, color: Colors.white24, size: 48),
              const SizedBox(height: 12),
              const Text('Module Content Streaming Offline', style: TextStyle(color: Colors.white54, fontSize: 13)),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => context.canPop() ? context.pop() : context.go('/home'),
                style: ElevatedButton.styleFrom(backgroundColor: DesignSystem.primary),
                child: const Text('RETURN TO HUB', style: TextStyle(color: DesignSystem.background, fontSize: 11, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      );
    }

    final card = _deckCards[_currentIndex];
    final primaryAccent = DesignSystem.primary;

    return Scaffold(
      backgroundColor: DesignSystem.background,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Minimalist Progress Track
                // Top Header Text
                Padding(
                  padding: const EdgeInsets.only(top: 16, bottom: 8),
                  child: Center(
                    child: Text(
                      (widget.deckTitle ?? widget.topic?.subject ?? 'CONCEPT MODULE').toUpperCase(),
                      style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.2),
                    ),
                  ),
                ),
                // Minimalist Progress Track
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: Row(
                    children: [
                      _isQuizCard 
                        ? Text(
                            'KNOWLEDGE CHECKPOINT',
                            style: const TextStyle(color: DesignSystem.accent, fontSize: 11, fontWeight: FontWeight.bold),
                          )
                        : Text(
                            '$_currentKnowledgeCardIndex/$_totalKnowledgeCards',
                            style: const TextStyle(color: Colors.white54, fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Row(
                          children: List.generate(_totalKnowledgeCards, (index) {
                            final isCompleted = index < _currentKnowledgeCardIndex;
                            return Expanded(
                              child: Container(
                                height: 4,
                                margin: EdgeInsets.only(right: index == _totalKnowledgeCards - 1 ? 0 : 4),
                                decoration: BoxDecoration(
                                  color: isCompleted ? primaryAccent : Colors.white.withValues(alpha: 0.05),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                      const SizedBox(width: 16),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white54, size: 20),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        onPressed: () {
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go('/home');
                          }
                        },
                      ),
                    ],
                  ),
                ),

                // Scroll-Free Rigid Viewport-Locked Container
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) => FadeTransition(opacity: animation, child: child),
                    child: Padding(
                      key: ValueKey('$_currentIndex-$_isAnswerRevealed'),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: _isQuizCard ? _buildQuizCard(card) : _buildKnowledgeCard(card),
                    ),
                  ),
                ),
              ],
            ),
            // Immersive Completion Graphics Overlay Layer
            if (_showSuccessOverlay)
              Positioned.fill(
                child: TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOutBack,
                  tween: Tween<double>(begin: 0, end: 1),
                  builder: (context, scale, _) => Container(
                    decoration: BoxDecoration(
                      color: DesignSystem.background.withValues(alpha: 0.95),
                    ),
                    child: Center(
                      child: Transform.scale(
                        scale: scale,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: DesignSystem.primary.withValues(alpha: 0.2),
                                shape: BoxShape.circle,
                                border: Border.all(color: DesignSystem.primary, width: 2),
                              ),
                              child: const Icon(Icons.workspace_premium_rounded, color: DesignSystem.primary, size: 64),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'MODULE CONQUERED!',
                              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: 1.5),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(color: DesignSystem.warning, borderRadius: BorderRadius.circular(12)),
                              child: const Text(
                                '+50 Mastery XP',
                                style: TextStyle(color: DesignSystem.background, fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
  Widget _buildTopicChips() {
    final String subjectName = widget.topic?.subject ?? widget.deckTitle ?? 'General';
    final String topicName = widget.topic?.name ?? 'Concept';
    return Row(
      children: [
        Flexible(
          child: _buildChip(subjectName),
        ),
        const SizedBox(width: 6),
        Expanded(
          flex: 2,
          child: Align(
            alignment: Alignment.centerLeft,
            child: _buildChip(topicName),
          ),
        ),
        const SizedBox(width: 6),
        _buildChip('Focus', isOutline: true),
      ],
    );
  }

  Widget _buildChip(String label, {bool isOutline = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isOutline ? Colors.transparent : DesignSystem.innerBlock,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isOutline ? DesignSystem.accent.withValues(alpha: 0.5) : DesignSystem.border),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isOutline ? DesignSystem.accent : DesignSystem.onSurfaceVariant,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildAudioDictationBlock() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: DesignSystem.innerBlock.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: DesignSystem.border),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: _toggleAudio,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: DesignSystem.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                _isPlayingAudio ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: DesignSystem.background,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Concept Audio', style: TextStyle(color: DesignSystem.onSurface, fontSize: 13, fontWeight: FontWeight.bold)),
                    Text(
                      '0:${(_audioProgress * 30).toInt().toString().padLeft(2, '0')} / 0:30', 
                      style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 10)
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: _audioProgress,
                  backgroundColor: DesignSystem.background,
                  color: DesignSystem.primary,
                  minHeight: 4,
                  borderRadius: BorderRadius.circular(2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKnowledgeCard(Map<String, dynamic> card) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: DesignSystem.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: DesignSystem.border),
      ),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTopicChips(),
                  const SizedBox(height: 16),
                  Text(
                    card['title'] as String,
                    style: DesignSystem.interFont.copyWith(
                      color: DesignSystem.onSurface,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    card['subtitle'] as String,
                    style: const TextStyle(
                      color: DesignSystem.onSurfaceVariant,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  _buildAudioDictationBlock(),
                  const SizedBox(height: 20),
                  
                  if (card['imageUrl'] != null && (card['imageUrl'] as String).isNotEmpty) ...[
                    _buildImageBlock(card['imageUrl'] as String),
                    const SizedBox(height: 20),
                  ] else if ((card['title'] as String).toLowerCase().contains('aditya')) ...[
                    _buildComparisonBlock(card),
                    const SizedBox(height: 20),
                  ],
                  
                  if (card['tip'] != null && (card['tip'] as String).isNotEmpty)
                    _buildInfoBlock('MEMORY HOOK', card['tip'] as String, DesignSystem.accent),
                  
                  const SizedBox(height: 12),
                  
                  if (card['formula'] != null && (card['formula'] as String).isNotEmpty) ...[
                    _buildInfoBlock('EXAM TRAP', card['formula'] as String, DesignSystem.warning),
                    const SizedBox(height: 12),
                  ],
                  
                  if (card['deepDive'] != null && (card['deepDive'] as String).isNotEmpty)
                    DeepDiveAccordion(text: card['deepDive'] as String),
                ],
              ),
            ),
          ),
          
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: DesignSystem.border)),
            ),
            child: Row(
              children: [
                if (_currentIndex > 0) ...[
                  GestureDetector(
                    onTap: _prevCard,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: DesignSystem.border),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_back_rounded, color: DesignSystem.onSurfaceVariant, size: 20),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: ElevatedButton(
                    onPressed: _nextCard,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: DesignSystem.warning,
                      foregroundColor: DesignSystem.background,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: Text(
                      _currentIndex == _deckCards.length - 1 ? 'Finish' : 'Got It - Next',
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getMaskedQuestion(String subtitle, String titleRaw) {
    final title = titleRaw.trim();
    if (title.isEmpty) return subtitle;
    
    String masked = subtitle;
    
    // 1. Try exact case-insensitive match first
    final exactPattern = RegExp(RegExp.escape(title), caseSensitive: false);
    if (exactPattern.hasMatch(masked)) {
      return masked.replaceAll(exactPattern, '_________');
    }
    
    // 2. Split by " and ", "&", ",", "or"
    final parts = title.split(RegExp(r'\s+(and|&|or|,)\s+', caseSensitive: false));
    bool maskedAny = false;
    for (var part in parts) {
      if (part.trim().length > 3) {
        final partPattern = RegExp(RegExp.escape(part.trim()), caseSensitive: false);
        if (partPattern.hasMatch(masked)) {
          masked = masked.replaceAll(partPattern, '_________');
          maskedAny = true;
        }
      }
    }
    if (maskedAny) return masked;
    
    // 3. Fallback: mask significant words (length > 4) from the title
    final words = title.split(RegExp(r'\s+'));
    for (var word in words) {
      word = word.replaceAll(RegExp(r'[^a-zA-Z0-9]'), ''); // remove punctuation
      if (word.length > 4) {
        final wordPattern = RegExp(r'\b' + RegExp.escape(word) + r'\b', caseSensitive: false);
        if (wordPattern.hasMatch(masked)) {
          masked = masked.replaceAll(wordPattern, '_____');
        }
      }
    }
    
    return masked;
  }

  Widget _buildQuizCard(Map<String, dynamic> card) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: DesignSystem.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: DesignSystem.border),
      ),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTopicChips(),
                  const SizedBox(height: 24),
                  const Text('ACTIVE RECALL', style: TextStyle(color: DesignSystem.primary, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                  const SizedBox(height: 12),
                  Text(
                    _getMaskedQuestion(card['subtitle'] as String, card['title'] as String),
                    style: DesignSystem.interFont.copyWith(
                      color: DesignSystem.onSurface,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  if (card.containsKey('quizId') && _answeredQuizzes.contains(card['quizId']))
                    Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.fast_forward_rounded, size: 18),
                          label: const Text('Skip (Already Answered)'),
                          onPressed: _nextCard,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: DesignSystem.accent,
                            side: const BorderSide(color: DesignSystem.accent),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                    )
                  else
                    const SizedBox(height: 16),
                  
                  // Options List
                  ...List.generate(_currentQuizOptions.length, (index) {
                    final option = _currentQuizOptions[index];
                    final isSelected = _selectedOptionIndex == index;
                    final isCorrectOption = option == card['title'];
                    
                    Color borderColor = DesignSystem.border;
                    Color bgColor = Colors.transparent;
                    Color iconColor = DesignSystem.onSurfaceVariant;
                    IconData iconData = Icons.radio_button_unchecked_rounded;
                    
                    if (_isAnswerRevealed) {
                      if (isCorrectOption) {
                        borderColor = DesignSystem.accent;
                        bgColor = DesignSystem.accent.withValues(alpha: 0.1);
                        iconColor = DesignSystem.accent;
                        iconData = Icons.check_circle_rounded;
                      } else if (isSelected) {
                        borderColor = DesignSystem.error;
                        bgColor = DesignSystem.error.withValues(alpha: 0.1);
                        iconColor = DesignSystem.error;
                        iconData = Icons.cancel_rounded;
                      } else {
                        borderColor = DesignSystem.border.withValues(alpha: 0.3);
                        iconColor = DesignSystem.onSurfaceVariant.withValues(alpha: 0.3);
                      }
                    } else if (isSelected) {
                      borderColor = DesignSystem.primary;
                      bgColor = DesignSystem.primary.withValues(alpha: 0.1);
                      iconColor = DesignSystem.primary;
                      iconData = Icons.radio_button_checked_rounded;
                    }
                    
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: InkWell(
                        onTap: _isAnswerRevealed ? null : () {
                          setState(() {
                            _selectedOptionIndex = index;
                            _isAnswerRevealed = true;
                          });
                        },
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: bgColor,
                            border: Border.all(color: borderColor, width: isSelected || (isCorrectOption && _isAnswerRevealed) ? 2 : 1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Icon(iconData, color: iconColor, size: 20),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  option,
                                  style: TextStyle(
                                    color: _isAnswerRevealed && !isCorrectOption && !isSelected 
                                      ? DesignSystem.onSurfaceVariant.withValues(alpha: 0.5) 
                                      : DesignSystem.onSurface,
                                    fontSize: 15,
                                    fontWeight: isSelected || (isCorrectOption && _isAnswerRevealed) ? FontWeight.bold : FontWeight.normal,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                  
                  if (_isAnswerRevealed) ...[
                    const SizedBox(height: 24),
                    const Divider(color: DesignSystem.border),
                    const SizedBox(height: 24),
                    const Text('EXPLANATION', style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                    const SizedBox(height: 16),
                    if (card['imageUrl'] != null && (card['imageUrl'] as String).isNotEmpty)
                      _buildImageBlock(card['imageUrl'] as String)
                    else if ((card['title'] as String).toLowerCase().contains('aditya'))
                      _buildComparisonBlock(card)
                    else
                      _buildFallbackImageBlock(card),
                    const SizedBox(height: 20),
                    if (card['tip'] != null && (card['tip'] as String).isNotEmpty)
                      _buildInfoBlock('MEMORY HOOK', card['tip'] as String, DesignSystem.accent),
                    const SizedBox(height: 12),
                    if (card['formula'] != null && (card['formula'] as String).isNotEmpty)
                      _buildInfoBlock('EXAM TRAP', card['formula'] as String, DesignSystem.warning),
                  ],
                ],
              ),
            ),
          ),
          
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: DesignSystem.border)),
            ),
            child: Row(
              children: [
                if (_currentIndex > 0 && _isAnswerRevealed) ...[
                  GestureDetector(
                    onTap: _prevCard,
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        border: Border.all(color: DesignSystem.border),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_back_rounded, color: DesignSystem.onSurfaceVariant, size: 20),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                       _launchRuleDrill(card['drillTopicName'] as String);
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: DesignSystem.border),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Drill Deeper', style: TextStyle(color: DesignSystem.onSurface, fontSize: 14, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: !_isAnswerRevealed ? null : () {
                      _nextCard();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: DesignSystem.primary,
                      foregroundColor: DesignSystem.background,
                      disabledBackgroundColor: DesignSystem.border,
                      disabledForegroundColor: DesignSystem.onSurfaceVariant,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: Text(
                      _currentIndex == _deckCards.length - 1 ? 'Finish' : 'Next Card', 
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoBlock(String title, String content, Color accentColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accentColor.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(title == 'EXAM TRAP' ? Icons.warning_amber_rounded : Icons.lightbulb_outline_rounded, color: accentColor, size: 16),
              const SizedBox(width: 6),
              Text(title, style: TextStyle(color: accentColor, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
            ],
          ),
          const SizedBox(height: 6),
          Text(content, style: TextStyle(color: DesignSystem.onSurface, fontSize: 13, height: 1.4)),
        ],
      ),
    );
  }

  Widget _buildFallbackImageBlock(Map<String, dynamic> card) {
    return Container(
      width: double.infinity,
      height: 80,
      decoration: BoxDecoration(
        color: DesignSystem.background.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.auto_awesome_mosaic_outlined, color: Colors.white24, size: 24),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              card['figureCaption'] != null && (card['figureCaption'] as String).isNotEmpty
                  ? card['figureCaption'] as String
                  : 'Theoretical Core Concept',
              style: const TextStyle(color: Colors.white54, fontSize: 11, fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageBlock(String imageUrl) {
    String normalizedUrl = imageUrl.trim();
    if (normalizedUrl.contains('/capsule_graphics/')) {
      normalizedUrl = normalizedUrl.split('/capsule_graphics/').last;
    }
    
    final finalUrl = normalizedUrl.startsWith('http') 
        ? normalizedUrl 
        : Supabase.instance.client.storage.from('capsule_graphics').getPublicUrl(normalizedUrl);

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              backgroundColor: Colors.black,
              iconTheme: const IconThemeData(color: Colors.white),
            ),
            body: Center(
              child: InteractiveViewer(
                child: Image.network(
                  finalUrl,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ));
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          height: 180,
          decoration: BoxDecoration(
            color: DesignSystem.innerBlock,
            border: Border.all(color: DesignSystem.border),
          ),
          child: Image.network(
            finalUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.image_not_supported_rounded, color: DesignSystem.onSurfaceVariant.withValues(alpha: 0.5), size: 32),
                    const SizedBox(height: 8),
                    Text('Asset unavailable', style: TextStyle(color: DesignSystem.onSurfaceVariant.withValues(alpha: 0.5), fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildComparisonBlock(Map<String, dynamic> card) {
    if (!(card['title'] as String).toLowerCase().contains('aditya')) return const SizedBox.shrink();
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: DesignSystem.innerBlock,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: DesignSystem.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Quick Comparison', style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: DesignSystem.warning.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: DesignSystem.warning.withValues(alpha: 0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('ADITYA-L1', style: TextStyle(color: DesignSystem.warning, fontSize: 10, fontWeight: FontWeight.bold)),
                          const Icon(Icons.wb_sunny_rounded, color: DesignSystem.warning, size: 16),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text('Destination: Sun-Earth L1\\nType: Solar Observatory', style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 10, height: 1.4)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: DesignSystem.primary.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: DesignSystem.primary.withValues(alpha: 0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('CHANDRAYAAN-3', style: TextStyle(color: DesignSystem.primary, fontSize: 10, fontWeight: FontWeight.bold)),
                          const Icon(Icons.nightlight_round, color: DesignSystem.primary, size: 16),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text('Destination: Moon\\nType: Lunar Mission', style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 10, height: 1.4)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

}

class DeepDiveAccordion extends StatefulWidget {
  final String text;

  const DeepDiveAccordion({super.key, required this.text});

  @override
  State<DeepDiveAccordion> createState() => _DeepDiveAccordionState();
}

class _DeepDiveAccordionState extends State<DeepDiveAccordion> with SingleTickerProviderStateMixin {
  bool _isExpanded = false;
  late AnimationController _controller;
  late Animation<double> _iconTurns;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 300), vsync: this);
    _iconTurns = Tween<double>(begin: 0.0, end: 0.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DesignSystem.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: DesignSystem.primary.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: _handleTap,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome, color: DesignSystem.primary, size: 18),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text('Explore Deep Dive', style: TextStyle(color: DesignSystem.onSurface, fontSize: 13, fontWeight: FontWeight.bold)),
                  ),
                  RotationTransition(
                    turns: _iconTurns,
                    child: const Icon(Icons.keyboard_arrow_down_rounded, color: DesignSystem.onSurfaceVariant, size: 20),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: _isExpanded
                ? Padding(
                    padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
                    child: Text(
                      widget.text,
                      style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 13, height: 1.5),
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}