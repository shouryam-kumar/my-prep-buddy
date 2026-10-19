import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/models/question.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:provider/provider.dart';

class LiveTestScreen extends StatefulWidget {
  final Map<String, dynamic> config;
  const LiveTestScreen({super.key, this.config = const {}});

  @override
  State<LiveTestScreen> createState() => _LiveTestScreenState();
}

class _LiveTestScreenState extends State<LiveTestScreen> {
  int _currentQuestion = 1;
  int _totalQuestions = 10;
  int _timeRemaining = 3600; 
  Timer? _timer;
  
  bool _isLoading = true;
  String? _testId;
  
  // Section Locking State
  bool _isFullMock = false;
  List<String> _sections = [];
  int _currentSectionIndex = 0;
  
  // Question selection states
  int _selectedOption = -1;
  final Map<int, int> _answers = {}; // questionIndex -> selectedOption
  final Set<int> _markedForReview = {};
  final Set<int> _answeredQuestions = {};

  List<Map<String, dynamic>> _mockQuestionsBundle = [];

  List<int> get _currentSectionIndices {
    if (!_isFullMock || _sections.isEmpty) {
      return List.generate(_totalQuestions, (i) => i);
    }
    final sec = _sections[_currentSectionIndex];
    List<int> indices = [];
    for (int i = 0; i < _mockQuestionsBundle.length; i++) {
      if (_mockQuestionsBundle[i]['section_name'] == sec) {
        indices.add(i);
      }
    }
    return indices;
  }

  @override
  void initState() {
    super.initState();
    _totalQuestions = widget.config['questionCount'] as int? ?? 10;
    _isFullMock = widget.config['subject'] == null;
    
    _initializeTest();
  }

  Future<void> _initializeTest() async {
    final service = context.read<SupabaseService>();
    final title = widget.config['title'] as String? ?? 'Custom Mock Run';
    final subject = widget.config['subject'] as String?;
    final tag = widget.config['tag'] as String?;
    
    _testId = await service.createMockTestSession(title, _totalQuestions);
    _mockQuestionsBundle = await service.generateMockTestQuestions(_totalQuestions, subject: subject, tag: tag);
    
    if (_mockQuestionsBundle.length < _totalQuestions) {
      _totalQuestions = _mockQuestionsBundle.length;
    }
    
    if (_isFullMock) {
      for (var q in _mockQuestionsBundle) {
        final sec = q['section_name'] as String?;
        if (sec != null && !_sections.contains(sec)) {
          _sections.add(sec);
        }
      }
    }

    _resetTimerForSection();
    
    if (mounted) {
      setState(() {
        _isLoading = false;
        if (_totalQuestions > 0) {
          if (_currentSectionIndices.isNotEmpty) {
            _currentQuestion = _currentSectionIndices.first + 1;
          }
          _startTimer();
        }
      });
    }
  }

  void _resetTimerForSection() {
    final int totalMins = widget.config['timeLimit'] as int? ?? 60;
    if (_isFullMock && _sections.isNotEmpty) {
      _timeRemaining = (totalMins * 60) ~/ _sections.length;
    } else {
      _timeRemaining = totalMins * 60;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_timeRemaining > 0) {
          _timeRemaining--;
        } else {
          _handleTimeUp();
        }
      });
    });
  }

  void _handleTimeUp() {
    if (_isFullMock && _currentSectionIndex < _sections.length - 1) {
      _submitSection(); 
    } else {
      _timer?.cancel();
      _submitTest();
    }
  }

  String _formatTime(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  QuestionStatus _getQuestionStatus(int index) {
    if (_markedForReview.contains(index)) {
      return QuestionStatus.markedForReview;
    }
    if (_answeredQuestions.contains(index)) {
      return QuestionStatus.answered;
    }
    return QuestionStatus.unanswered;
  }

  void _selectOption(int option) {
    setState(() {
      _selectedOption = option;
    });
  }

  void _saveAndNext() {
    if (_selectedOption != -1) {
      setState(() {
        _answers[_currentQuestion - 1] = _selectedOption;
        _answeredQuestions.add(_currentQuestion - 1);
      });
    }
    
    final indices = _currentSectionIndices;
    final currentIndexInList = indices.indexOf(_currentQuestion - 1);
    
    if (currentIndexInList < indices.length - 1) {
      setState(() {
        _currentQuestion = indices[currentIndexInList + 1] + 1;
        _selectedOption = _answers[_currentQuestion - 1] ?? -1;
      });
    } else {
      _showSectionSubmitDialog();
    }
  }

  void _previousQuestion() {
    final indices = _currentSectionIndices;
    final currentIndexInList = indices.indexOf(_currentQuestion - 1);
    
    if (currentIndexInList > 0) {
      setState(() {
        _currentQuestion = indices[currentIndexInList - 1] + 1;
        _selectedOption = _answers[_currentQuestion - 1] ?? -1;
      });
    }
  }

  void _toggleMarkForReview() {
    setState(() {
      if (_markedForReview.contains(_currentQuestion - 1)) {
        _markedForReview.remove(_currentQuestion - 1);
      } else {
        _markedForReview.add(_currentQuestion - 1);
      }
    });
  }

  void _goToQuestion(int questionNumber) {
    if (_currentSectionIndices.contains(questionNumber - 1)) {
      setState(() {
        _currentQuestion = questionNumber;
        _selectedOption = _answers[_currentQuestion - 1] ?? -1;
      });
    }
  }

  void _submitSection() {
    if (_isFullMock && _currentSectionIndex < _sections.length - 1) {
      setState(() {
        _currentSectionIndex++;
        _resetTimerForSection();
        _currentQuestion = _currentSectionIndices.first + 1;
        _selectedOption = _answers[_currentQuestion - 1] ?? -1;
      });
    } else {
      _submitTest();
    }
  }

  bool _submitting = false;

  /// The server grades the test (the key isn't on the device), saves the
  /// attempts and the score, and returns a review. Offline, the answers stay
  /// on screen with a retry.
  Future<void> _submitTest() async {
    if (_submitting) return;
    _submitting = true;
    _timer?.cancel();

    final int totalMins = widget.config['timeLimit'] as int? ?? 60;
    int totalTimeAllowed = totalMins * 60;
    int timeTaken = _isFullMock ? (totalTimeAllowed) : (totalTimeAllowed - _timeRemaining);

    final answers = [
      for (int i = 0; i < _totalQuestions; i++)
        {'question_id': _mockQuestionsBundle[i]['id'], 'selected_option': _answers[i]},
    ];

    setState(() => _isLoading = true);
    final service = context.read<SupabaseService>();
    final MockResult result;
    try {
      _testId ??= await service.createMockTestSession(
          widget.config['title'] as String? ?? 'Custom Mock Run', _totalQuestions);
      if (_testId == null) throw StateError('No test session');
      result = await service.submitMock(_testId!, answers, timeTaken);
    } catch (e) {
      debugPrint('Submitting the mock failed: $e');
      _submitting = false;
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: const Text("Couldn't submit your test. Your answers are kept; check your connection."),
        duration: const Duration(seconds: 10),
        action: SnackBarAction(label: 'Retry', onPressed: _submitTest),
      ));
      return;
    }

    final sectionOf = {
      for (final q in _mockQuestionsBundle.take(_totalQuestions))
        q['id'] as String: q['section_name'] as String? ?? 'General',
    };
    final Map<String, Map<String, int>> sectionStats = {};
    for (final r in result.review) {
      final stats = sectionStats.putIfAbsent(sectionOf[r.questionId] ?? 'General', () => {'correct': 0, 'total': 0});
      stats['total'] = stats['total']! + 1;
      if (r.correct) stats['correct'] = stats['correct']! + 1;
    }

    if (mounted) {
      context.pushReplacement('/tests/result-detail', extra: {
        'score': result.score.toDouble(),
        'total': result.total,
        'timeTaken': timeTaken,
        'title': widget.config['title'] ?? 'Mock Test',
        'sectionStats': sectionStats,
      });
    }
  }

  void _showSectionSubmitDialog() {
    final c = context.prep;
    final bool isLastSection = !_isFullMock || _currentSectionIndex == _sections.length - 1;
    final sectionName = _isFullMock && _sections.isNotEmpty ? _sections[_currentSectionIndex] : 'Test';
    
    int answeredInSection = 0;
    for (int i in _currentSectionIndices) {
      if (_answeredQuestions.contains(i)) answeredInSection++;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: c.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.card)),
        title: Text(
          'Submit $sectionName?', 
          style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 18),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Committed in this section: $answeredInSection/${_currentSectionIndices.length}', 
              style: TextStyle(color: c.ink2, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 12),
            Text(
              isLastSection 
                ? 'Locking in finishes the entire sprint & routes to analysis.'
                : 'Warning: Strict Section Locking is ON. You cannot return to $sectionName once you proceed.', 
              style: TextStyle(color: c.warn, fontSize: 13, fontWeight: FontWeight.w800),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Resume', style: TextStyle(color: c.accent, fontWeight: FontWeight.bold)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _submitSection();
            },
            style: ElevatedButton.styleFrom(backgroundColor: c.warn),
            child: Text(
              isLastSection ? 'Final Submit' : 'Lock Section', 
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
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
    
    if (_mockQuestionsBundle.isEmpty) {
      return Scaffold(
        backgroundColor: c.bg,
        appBar: AppBar(backgroundColor: Colors.transparent),
        body: Center(child: Text('No questions available in the database.', style: TextStyle(color: c.ink3))),
      );
    }

    final currentQData = _mockQuestionsBundle[_currentQuestion - 1];
    final String activeSubject = currentQData['section_name'] ?? currentQData['topics']?['subject'] ?? 'General';
    final String activeQuestionText = currentQData['question_text'] as String;
    final List<String> activeOptions = (currentQData['options'] as List).map((e) => e.toString()).toList();
    
    final indices = _currentSectionIndices;
    final currentIndexInList = indices.indexOf(_currentQuestion - 1);
    final bool isLastInSection = currentIndexInList == indices.length - 1;
    final bool isLastSectionOverall = !_isFullMock || _currentSectionIndex == _sections.length - 1;

    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: c.ink, size: 20),
          onPressed: () {
            // Confirm exit dialog
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                backgroundColor: c.surface,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.card)),
                title: Text('Exit mock test?', style: TextStyle(color: c.ink, fontWeight: FontWeight.w800)),
                content: Text('Your progress will not be saved. Are you sure you want to exit?', style: TextStyle(color: c.ink2)),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Cancel', style: TextStyle(color: c.accent, fontWeight: FontWeight.bold)),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      context.pop();
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: c.warn),
                    child: const Text('Exit', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            );
          },
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _isFullMock ? 'Section ${_currentSectionIndex + 1}/${_sections.length}: $activeSubject' : 'Sectional Mock', 
              style: TextStyle(color: c.ink3, fontSize: 10.5, fontWeight: FontWeight.w700, letterSpacing: 0.8),
            ),
            Text(
              'Question ${currentIndexInList + 1} of ${indices.length}', 
              style: TextStyle(color: c.ink, fontSize: 14.5, fontWeight: FontWeight.w800),
            ),
          ],
        ),
        actions: [
          // Timer Widget Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            margin: const EdgeInsets.only(right: Gap.pad),
            decoration: BoxDecoration(
              color: _timeRemaining < 300 ? c.warnWeak : c.accentWeak,
              borderRadius: BorderRadius.circular(R.pill),
              border: Border.all(color: _timeRemaining < 300 ? c.warn.withOpacity(0.5) : c.accent.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Icon(Icons.timer, color: _timeRemaining < 300 ? c.warn : c.accent, size: 14),
                const SizedBox(width: 4),
                Text(
                  _formatTime(_timeRemaining),
                  style: TextStyle(
                    color: _timeRemaining < 300 ? c.warn : c.accent,
                    fontWeight: FontWeight.w800,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // REDESIGNED SECTION MATRIX MAP (Unified grid layout matching prototype)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 12),
            decoration: BoxDecoration(
              color: c.surface2,
              border: Border(bottom: BorderSide(color: c.line, width: 1)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Questions',
                      style: TextStyle(color: c.ink, fontSize: 12, fontWeight: FontWeight.w800),
                    ),
                    Text(
                      activeSubject.toUpperCase(),
                      style: TextStyle(color: c.accent, fontSize: 9.5, fontWeight: FontWeight.w800, letterSpacing: 0.5),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 38,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: indices.length,
                    itemBuilder: (context, index) {
                      final globalIndex = indices[index];
                      final questionNumber = globalIndex + 1;
                      final isCurrent = questionNumber == _currentQuestion;
                      final status = _getQuestionStatus(globalIndex);
                      
                      Color itemBg = Colors.transparent;
                      Color borderCol = c.line;
                      Color textCol = c.ink3;
                      
                      if (status == QuestionStatus.answered) {
                        itemBg = c.accent;
                        borderCol = c.accent;
                        textCol = Colors.white;
                      } else if (status == QuestionStatus.markedForReview) {
                        itemBg = c.accentWeak;
                        borderCol = c.accent;
                        textCol = c.accent;
                      }

                      if (isCurrent) {
                        borderCol = c.ink;
                      }

                      return GestureDetector(
                        onTap: () => _goToQuestion(questionNumber),
                        child: Container(
                          width: 32,
                          height: 32,
                          margin: const EdgeInsets.only(right: 6),
                          decoration: BoxDecoration(
                            color: itemBg,
                            border: Border.all(
                              color: borderCol,
                              width: isCurrent ? 2 : 1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              '${index + 1}',
                              style: TextStyle(
                                color: textCol,
                                fontSize: 12,
                                fontWeight: isCurrent || status != QuestionStatus.unanswered ? FontWeight.w800 : FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                // Legend
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _legendItem(context, 'Answered', c.accent),
                    _legendItem(context, 'Unanswered', c.lineStrong),
                    _legendItem(context, 'Marked', c.accentWeak),
                  ],
                ),
              ],
            ),
          ),

          // Question Card & Options Scrollable Container
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(Gap.pad),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Redesigned Question card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: prepCard(context, radius: R.card),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              activeSubject.toUpperCase(),
                              style: TextStyle(color: c.accent, fontSize: 10.5, fontWeight: FontWeight.w800, letterSpacing: 0.8),
                            ),
                            const Spacer(),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          activeQuestionText,
                          style: TextStyle(
                            color: c.ink,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Option selections
                  ...List.generate(activeOptions.length, (index) {
                    final isSelected = _selectedOption == index;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: GestureDetector(
                        onTap: () => _selectOption(index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: isSelected ? c.accentWeak : c.surface,
                            borderRadius: BorderRadius.circular(R.sm),
                            border: Border.all(
                              color: isSelected ? c.accent : c.line,
                              width: isSelected ? 2.0 : 1.0,
                            ),
                          ),
                          child: Row(
                            children: [
                              // Circular key indicator (A, B, C, D)
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isSelected ? c.accent : Colors.transparent,
                                  border: Border.all(
                                    color: isSelected ? c.accent : c.lineStrong,
                                    width: 2,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    String.fromCharCode(65 + index),
                                    style: TextStyle(
                                      color: isSelected ? Colors.white : c.ink2,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  activeOptions[index],
                                  style: TextStyle(
                                    color: isSelected ? c.ink : c.ink2,
                                    fontSize: 14,
                                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),

          // Redesigned Footer control bar (timer + prev/next + bookmark review)
          Container(
            padding: const EdgeInsets.all(Gap.pad),
            decoration: BoxDecoration(
              color: c.surface,
              border: Border(top: BorderSide(color: c.line, width: 1)),
            ),
            child: Column(
              children: [
                // Submit Link
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: GestureDetector(
                    onTap: _showSectionSubmitDialog,
                    child: RichText(
                      text: TextSpan(
                        text: 'Done with the test? ',
                        style: TextStyle(color: c.ink3, fontSize: 12.5, fontWeight: FontWeight.w500),
                        children: [
                          TextSpan(
                            text: 'Submit now',
                            style: TextStyle(color: c.accent, fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    // Mark for review button
                    OutlinedButton(
                      onPressed: _toggleMarkForReview,
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.sm)),
                        padding: const EdgeInsets.all(14),
                        minimumSize: Size.zero,
                        side: BorderSide(
                          color: _markedForReview.contains(_currentQuestion - 1) ? c.accent : c.lineStrong,
                        ),
                      ),
                      child: Icon(
                        _markedForReview.contains(_currentQuestion - 1) ? Icons.bookmark : Icons.bookmark_border,
                        color: _markedForReview.contains(_currentQuestion - 1) ? c.accent : c.ink3,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Prev Button
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: OutlinedButton(
                          onPressed: currentIndexInList > 0 ? _previousQuestion : null,
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.sm)),
                          ),
                          child: const Text('Previous'),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Next / Save Button
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: FilledButton(
                          onPressed: _saveAndNext,
                          style: FilledButton.styleFrom(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.sm)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(isLastInSection ? 'Review' : 'Next'),
                              const SizedBox(width: 4),
                              Icon(Icons.arrow_forward, size: 14, color: c.surface),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _legendItem(BuildContext context, String label, Color color) {
    final c = context.prep;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(color: c.ink3, fontSize: 10.5, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
enum QuestionStatus { answered, unanswered, markedForReview }
