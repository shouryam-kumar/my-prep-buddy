import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/services/srs_service.dart';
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

  // Interactive study view modes: true = Flashcard mode (flip card), false = Study Sheet mode (scroll sheet)
  bool _isFlashcardMode = false;
  bool _isCardFlipped = false;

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
    
    if (topicId != null && topicId.startsWith('fallback') && widget.topic?.parentId != null) {
      topicId = widget.topic?.parentId;
    }
    
    if (topicId != null && topicId.isNotEmpty) {
      final remoteData = await service.fetchDeckContent(topicId, topicName: widget.topic?.name);
      if (remoteData.isNotEmpty) {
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
              'title': 'Totient Theorem',
              'subtitle': 'Euler\'s totient function counts the positive integers up to a given integer n that are relatively prime to n.',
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
    final c = context.prep;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: c.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.menu_book_rounded, color: c.accent, size: 20),
            const SizedBox(width: 8),
            Text('Glossary Term', style: TextStyle(color: c.accent, fontSize: 13, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              term.toUpperCase(),
              style: TextStyle(color: c.ink, fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: 0.5),
            ),
            const SizedBox(height: 8),
            Text(
              definition,
              style: TextStyle(color: c.ink2, fontSize: 13, height: 1.4),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('DISMISS', style: TextStyle(color: c.accent, fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _launchRuleDrill(String targetDrillName) {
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

  void _nextCard() async {
    if (_currentIndex < _deckCards.length && widget.topic != null) {
      final card = _deckCards[_currentIndex];
      if (card['isQuiz'] != true) {
        final cardTitle = card['title'] as String;
        final topicId = widget.topic!.id;
        final supabaseService = context.read<SupabaseService>();
        await SrsService.rateCard(
          prefs: _prefs,
          topicId: topicId,
          cardTitle: cardTitle,
          quality: 4, // Auto-advance SRS schedule under-the-hood on completion
          supabaseService: supabaseService,
        );
      }
    }

    if (widget.topic != null) {
      final service = context.read<SupabaseService>();
      final progress = (_currentIndex + 1).toDouble() / _deckCards.length.toDouble();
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
    _isCardFlipped = false;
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

  // Parses description to inject underlined glossary terms
  Widget _buildGlossaryText(String fullText, String targetTerm, String definition) {
    final c = context.prep;
    final lowerText = fullText.toLowerCase();
    final lowerTerm = targetTerm.toLowerCase();
    final startIndex = lowerText.indexOf(lowerTerm);

    if (startIndex == -1 || targetTerm.isEmpty) {
      return Text(
        fullText,
        style: TextStyle(color: c.ink2, fontSize: 14.5, height: 1.45),
      );
    }

    final beforeText = fullText.substring(0, startIndex);
    final termText = fullText.substring(startIndex, startIndex + targetTerm.length);
    final afterText = fullText.substring(startIndex + targetTerm.length);

    return RichText(
      text: TextSpan(
        style: TextStyle(color: c.ink2, fontSize: 14.5, height: 1.45, fontFamily: 'Plus Jakarta Sans'),
        children: [
          TextSpan(text: beforeText),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: GestureDetector(
              onTap: () => _showGlossaryDialog(targetTerm, definition),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: c.accentWeak,
                  borderRadius: BorderRadius.circular(4),
                  border: Border(bottom: BorderSide(color: c.accent, width: 1.5)),
                ),
                child: Text(
                  termText,
                  style: TextStyle(
                    color: c.accent,
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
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
    final c = context.prep;
    
    if (_isLoading) {
      return Scaffold(
        backgroundColor: c.bg,
        body: Center(child: CircularProgressIndicator(color: c.accent)),
      );
    }
    
    if (_deckCards.isEmpty) {
      return Scaffold(
        backgroundColor: c.bg,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.layers_clear_rounded, color: c.ink3, size: 48),
              const SizedBox(height: 12),
              Text('No concepts found in this deck', style: TextStyle(color: c.ink2, fontSize: 14)),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => context.canPop() ? context.pop() : context.go('/home'),
                child: const Text('Return Home'),
              ),
            ],
          ),
        ),
      );
    }

    final card = _deckCards[_currentIndex];

    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: c.ink, size: 20),
          onPressed: () => context.canPop() ? context.pop() : context.go('/home'),
        ),
        title: Row(
          children: [
            // Linear Segmented Progress Bar matching mockups
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(R.pill),
                child: LinearProgressIndicator(
                  value: (_currentIndex + 1) / _deckCards.length,
                  backgroundColor: c.line,
                  valueColor: AlwaysStoppedAnimation<Color>(c.accent),
                  minHeight: 8,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Text(
              '${_currentIndex + 1} / ${_deckCards.length}',
              style: TextStyle(color: c.ink2, fontSize: 13, fontWeight: FontWeight.w800),
            ),
          ],
        ),
        actions: const [],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(Gap.pad),
                    child: _isQuizCard
                        ? _buildQuizCheckpoint(card)
                        : (_isFlashcardMode ? _buildFlashcardView(card) : _buildStudySheetView(card)),
                  ),
                ),
              ],
            ),
            
            // Completion Overlay
            if (_showSuccessOverlay)
              Positioned.fill(
                child: Container(
                  color: c.bg.withOpacity(0.95),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: c.accentWeak,
                            shape: BoxShape.circle,
                            border: Border.all(color: c.accent, width: 2),
                          ),
                          child: Icon(Icons.workspace_premium_rounded, color: c.accent, size: 64),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'MODULE CONQUERED!',
                          style: TextStyle(color: c.ink, fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: 1.5),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(color: c.good, borderRadius: BorderRadius.circular(12)),
                          child: const Text(
                            '+50 Mastery XP',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // 1. FLASHCARD REDESIGN (Duolingo flip card with 3D Y-axis rotation)
  Widget _buildFlashcardView(Map<String, dynamic> card) {
    final c = context.prep;
    
    return Column(
      children: [
        Expanded(
          child: Center(
            child: GestureDetector(
              onTap: () => setState(() => _isCardFlipped = !_isCardFlipped),
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: _isCardFlipped ? pi : 0),
                duration: const Duration(milliseconds: 400),
                builder: (context, angle, child) {
                  final isBack = angle >= pi / 2;
                  return Transform(
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001) // perspective
                      ..rotateY(angle),
                    alignment: Alignment.center,
                    child: isBack
                        ? Transform(
                            transform: Matrix4.identity()..rotateY(pi),
                            alignment: Alignment.center,
                            child: _buildFlashcardBack(card),
                          )
                        : _buildFlashcardFront(card),
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        // Flashcard controls
        _isCardFlipped
            ? Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: _nextCard,
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(R.btn),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(_currentIndex == _deckCards.length - 1 ? 'Finish' : 'Next Card'),
                          const SizedBox(width: 6),
                          Icon(Icons.arrow_forward, size: 16, color: c.surface),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            : Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () => setState(() => _isCardFlipped = true),
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(R.btn),
                        ),
                      ),
                      child: const Text('Reveal Answer'),
                    ),
                  ),
                ],
              ),
      ],
    );
  }

  Widget _buildFlashcardFront(Map<String, dynamic> card) {
    final c = context.prep;
    return Container(
      width: double.infinity,
      height: 320,
      padding: const EdgeInsets.all(24),
      decoration: prepCard(context, radius: R.card),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                (widget.deckTitle ?? 'Quant').toUpperCase(),
                style: TextStyle(color: c.ink3, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.8),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: c.accentWeak, borderRadius: BorderRadius.circular(R.pill)),
                child: Text('Card', style: TextStyle(color: c.accent, fontSize: 10, fontWeight: FontWeight.w800)),
              ),
            ],
          ),
          const Spacer(),
          Text(
            card['title'] as String,
            style: TextStyle(color: c.ink, fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: -0.5),
          ),
          const SizedBox(height: 10),
          Text(
            'Inquire and learn this concept rule.',
            style: TextStyle(color: c.ink3, fontSize: 13.5, fontWeight: FontWeight.w500),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.touch_app_rounded, size: 16, color: c.accent),
              const SizedBox(width: 6),
              Text('Tap to reveal answer', style: TextStyle(color: c.accent, fontSize: 12.5, fontWeight: FontWeight.w800)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFlashcardBack(Map<String, dynamic> card) {
    final c = context.prep;
    return Container(
      width: double.infinity,
      height: 320,
      padding: const EdgeInsets.all(24),
      decoration: prepCard(context, radius: R.card).copyWith(
        border: Border.all(color: c.accent.withOpacity(0.4), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'EXPLANATION',
                style: TextStyle(color: c.accent, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.8),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: c.accentWeak, borderRadius: BorderRadius.circular(R.pill)),
                child: Text('Card', style: TextStyle(color: c.accent, fontSize: 10, fontWeight: FontWeight.w800)),
              ),
            ],
          ),
          const Spacer(),
          Text(
            card['subtitle'] as String,
            style: TextStyle(color: c.ink, fontSize: 15.5, height: 1.45, fontWeight: FontWeight.w600),
          ),
          if (card['formula'] != null && (card['formula'] as String).isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: c.bg2, borderRadius: BorderRadius.circular(8)),
              child: Text(
                card['formula'] as String,
                style: TextStyle(color: c.accent, fontWeight: FontWeight.bold, fontSize: 13.5),
              ),
            ),
          ],
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Tap to flip back', style: TextStyle(color: c.ink3, fontSize: 12, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  // 2. STUDY SHEET REDESIGN (Scrollable study sheet view)
  Widget _buildStudySheetView(Map<String, dynamic> card) {
    final c = context.prep;
    final subjectName = widget.topic?.subject ?? widget.deckTitle ?? 'General';
    final topicName = widget.topic?.name ?? 'Prehistory';

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Info chips
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _buildChip(subjectName),
                    _buildChip(topicName),
                    _buildChip('Focus', isOutline: true),
                  ],
                ),
                const SizedBox(height: 16),
                // Title
                Text(
                  card['title'] as String,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: c.ink,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                // Subtitle / Intro text
                _buildGlossaryText(
                  card['subtitle'] as String,
                  card['glossaryTerm'] as String,
                  card['glossaryDef'] as String,
                ),
                const SizedBox(height: 20),

                // Audio Player
                _buildAudioPlayerCard(),
                const SizedBox(height: 20),

                // Infographic / Image Slot
                if (card['imageUrl'] != null && (card['imageUrl'] as String).isNotEmpty) ...[
                  _buildInfographic(card['imageUrl'] as String, card['figureCaption'] as String),
                  const SizedBox(height: 20),
                ],

                // Callouts (Memory Hook & Exam Trap)
                if (card['tip'] != null && (card['tip'] as String).isNotEmpty) ...[
                  _buildCallout(
                    context,
                    label: 'Remember this',
                    body: card['tip'] as String,
                    isTrap: false,
                  ),
                  const SizedBox(height: 12),
                ],

                if (card['formula'] != null && (card['formula'] as String).isNotEmpty) ...[
                  _buildCallout(
                    context,
                    label: 'Exam trap',
                    body: card['formula'] as String,
                    isTrap: true,
                  ),
                  const SizedBox(height: 12),
                ],

                // Deep Dive Accordion
                if (card['deepDive'] != null && (card['deepDive'] as String).isNotEmpty)
                  DeepDiveAccordion(text: card['deepDive'] as String),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        // Next buttons / Footer CTA
        Container(
          padding: const EdgeInsets.only(top: 12),
          child: Row(
            children: [
              if (_currentIndex > 0) ...[
                OutlinedButton(
                  onPressed: _prevCard,
                  style: OutlinedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(14),
                    minimumSize: Size.zero,
                  ),
                  child: Icon(Icons.arrow_back_rounded, color: c.ink, size: 20),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: FilledButton(
                  onPressed: _nextCard,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_currentIndex == _deckCards.length - 1 ? 'Finish' : 'Next Card'),
                      const SizedBox(width: 6),
                      Icon(Icons.arrow_forward, size: 16, color: c.surface),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChip(String label, {bool isOutline = false}) {
    final c = context.prep;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: isOutline ? Colors.transparent : c.bg2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isOutline ? c.accent.withOpacity(0.5) : c.line),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isOutline ? c.accent : c.ink2,
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildAudioPlayerCard() {
    final c = context.prep;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: prepCard(context, radius: R.card),
      child: Row(
        children: [
          GestureDetector(
            onTap: _toggleAudio,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: c.accent,
                shape: BoxShape.circle,
              ),
              child: Icon(
                _isPlayingAudio ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Listen to this concept',
                      style: TextStyle(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w800),
                    ),
                    Text(
                      '0:${(_audioProgress * 30).toInt().toString().padLeft(2, '0')} / 0:30', 
                      style: TextStyle(color: c.ink3, fontSize: 11, fontWeight: FontWeight.bold)
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: _audioProgress,
                    backgroundColor: c.bg2,
                    valueColor: AlwaysStoppedAnimation<Color>(c.accent),
                    minHeight: 4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfographic(String imageUrl, String caption) {
    final c = context.prep;
    String normalizedUrl = imageUrl.trim();
    if (normalizedUrl.contains('/capsule_graphics/')) {
      normalizedUrl = normalizedUrl.split('/capsule_graphics/').last;
    }
    
    final finalUrl = normalizedUrl.startsWith('http') 
        ? normalizedUrl 
        : Supabase.instance.client.storage.from('capsule_graphics').getPublicUrl(normalizedUrl);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => Scaffold(
                backgroundColor: Colors.black,
                appBar: AppBar(
                  backgroundColor: Colors.black,
                  elevation: 0,
                  iconTheme: const IconThemeData(color: Colors.white),
                ),
                body: Center(
                  child: InteractiveViewer(
                    maxScale: 4.0,
                    child: Image.network(
                      finalUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Center(
                        child: Icon(Icons.broken_image_rounded, color: Colors.white54, size: 48),
                      ),
                    ),
                  ),
                ),
              ),
            ));
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                color: c.surface2,
                border: Border.all(color: c.line),
              ),
              child: Image.network(
                finalUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.broken_image_rounded, color: c.ink3, size: 28),
                      const SizedBox(height: 6),
                      Text('Timeline Infographic Slot', style: TextStyle(color: c.ink3, fontSize: 12, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        if (caption.isNotEmpty) ...[
          const SizedBox(height: 6),
          Center(
            child: Text(
              caption,
              style: TextStyle(color: c.ink3, fontSize: 11.5, fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCallout(BuildContext context, {required String label, required String body, required bool isTrap}) {
    final c = context.prep;
    final color = isTrap ? c.warn : c.accent;
    final bgColor = isTrap ? c.warnWeak : c.accentWeak;
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: prepCard(context, radius: R.card).copyWith(
        border: Border.all(color: color.withOpacity(0.25)),
        color: bgColor.withOpacity(0.08),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: bgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isTrap ? Icons.warning_amber_rounded : Icons.lightbulb_outline_rounded,
              color: color,
              size: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: TextStyle(color: color, fontSize: 10.5, fontWeight: FontWeight.w800, letterSpacing: 0.5),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: TextStyle(color: c.ink, fontSize: 13.5, height: 1.4, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 3. KNOWLEDGE CHECKPOINT REDESIGN (Active Recall Checkpoint)
  Widget _buildQuizCheckpoint(Map<String, dynamic> card) {
    final c = context.prep;
    final subjectName = widget.topic?.subject ?? widget.deckTitle ?? 'General Studies';
    final topicName = widget.topic?.name ?? 'Vedic Society';
    final isSkipped = card.containsKey('quizId') && _answeredQuizzes.contains(card['quizId']);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Info chips
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _buildChip(subjectName),
                    _buildChip(topicName),
                    _buildChip('Focus', isOutline: true),
                  ],
                ),
                const SizedBox(height: 20),
                // Kicker
                Row(
                  children: [
                    Icon(Icons.query_stats_rounded, color: c.accent, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      'ACTIVE RECALL',
                      style: TextStyle(color: c.accent, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.8),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Question text
                Text(
                  _getMaskedQuestion(card['subtitle'] as String, card['title'] as String),
                  style: TextStyle(
                    color: c.ink,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 20),

                if (isSkipped && !_isAnswerRevealed) ...[
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton(
                      onPressed: _nextCard,
                      child: const Text('Skip (Already Answered)'),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],

                // Option Choice Items
                ...List.generate(_currentQuizOptions.length, (index) {
                  final option = _currentQuizOptions[index];
                  final isSelected = _selectedOptionIndex == index;
                  final isCorrectOption = option == card['title'];
                  
                  Color borderColor = c.line;
                  Color bgColor = c.surface;
                  Color textColor = c.ink;
                  
                  if (_isAnswerRevealed) {
                    if (isCorrectOption) {
                      borderColor = c.good;
                      bgColor = c.goodWeak;
                      textColor = c.good;
                    } else if (isSelected) {
                      borderColor = c.warn;
                      bgColor = c.warnWeak;
                      textColor = c.warn;
                    } else {
                      borderColor = c.line.withOpacity(0.3);
                      textColor = c.ink3;
                    }
                  } else if (isSelected) {
                    borderColor = c.accent;
                    bgColor = c.accentWeak;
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
                      borderRadius: BorderRadius.circular(R.sm),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: bgColor,
                          border: Border.all(
                            color: borderColor,
                            width: isSelected || (isCorrectOption && _isAnswerRevealed) ? 2 : 1,
                          ),
                          borderRadius: BorderRadius.circular(R.sm),
                        ),
                        child: Row(
                          children: [
                            // Key Index circle placeholder
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isSelected || (isCorrectOption && _isAnswerRevealed) ? borderColor : Colors.transparent,
                                border: Border.all(color: borderColor, width: 2),
                              ),
                              child: Center(
                                child: Text(
                                  String.fromCharCode(65 + index),
                                  style: TextStyle(
                                    color: isSelected || (isCorrectOption && _isAnswerRevealed) ? Colors.white : borderColor,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                option,
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 14.5,
                                  fontWeight: isSelected || (isCorrectOption && _isAnswerRevealed) ? FontWeight.w800 : FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),

                // Explanation Block (Revealed after selection)
                if (_isAnswerRevealed) ...[
                  const SizedBox(height: 24),
                  Divider(color: c.line),
                  const SizedBox(height: 16),
                  Text(
                    'EXPLANATION',
                    style: TextStyle(color: c.ink3, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.8),
                  ),
                  const SizedBox(height: 12),
                  _buildCallout(
                    context,
                    label: 'Explanation Summary',
                    body: 'The correct answer is "${card['title']}". ${card['subtitle']}',
                    isTrap: false,
                  ),
                  const SizedBox(height: 12),
                  if (card['tip'] != null && (card['tip'] as String).isNotEmpty) ...[
                    _buildCallout(
                      context,
                      label: 'Memory hook',
                      body: card['tip'] as String,
                      isTrap: false,
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (card['formula'] != null && (card['formula'] as String).isNotEmpty) ...[
                    _buildCallout(
                      context,
                      label: 'Exam trap',
                      body: card['formula'] as String,
                      isTrap: true,
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              ],
            ),
          ),
        ),
        
        // Next buttons
        Container(
          padding: const EdgeInsets.only(top: 12),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _launchRuleDrill(card['drillTopicName'] as String),
                  child: const Text('Drill deeper'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: !_isAnswerRevealed ? null : _nextCard,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_currentIndex == _deckCards.length - 1 ? 'Finish' : 'Next Card'),
                      const SizedBox(width: 6),
                      Icon(Icons.arrow_forward, size: 16, color: c.surface),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _getMaskedQuestion(String subtitle, String title) {
    if (title.isEmpty) return subtitle;
    final regex = RegExp(RegExp.escape(title), caseSensitive: false);
    return subtitle.replaceAll(regex, '_______');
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
    final c = context.prep;
    return Container(
      decoration: prepCard(context, radius: R.sm).copyWith(
        border: Border.all(color: c.accent.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: _handleTap,
            borderRadius: BorderRadius.circular(R.sm),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Icon(Icons.star_rounded, color: c.accent, size: 18),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Explore deep dive', 
                      style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w800),
                    ),
                  ),
                  RotationTransition(
                    turns: _iconTurns,
                    child: Icon(Icons.keyboard_arrow_down_rounded, color: c.ink3, size: 20),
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
                      style: TextStyle(color: c.ink2, fontSize: 13, height: 1.5, fontWeight: FontWeight.w500),
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}