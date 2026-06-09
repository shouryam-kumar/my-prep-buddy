import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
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

  Color _getQuestionColor(int index) {
    switch (_getQuestionStatus(index)) {
      case QuestionStatus.answered:
        return AppTheme.success;
      case QuestionStatus.markedForReview:
        return AppTheme.warning;
      case QuestionStatus.unanswered:
        return AppTheme.surface;
    }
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
    // Only allow going to question if it belongs to current section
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

  Future<void> _submitTest() async {
    _timer?.cancel();
    
    double score = 0;
    List<Map<String, dynamic>> attempts = [];
    final int totalMins = widget.config['timeLimit'] as int? ?? 60;
    int totalTimeAllowed = totalMins * 60;
    // Rough estimate for multi-section
    int timeTaken = _isFullMock ? (totalTimeAllowed) : (totalTimeAllowed - _timeRemaining);
    
    // Per-section tracking
    Map<String, Map<String, int>> sectionStats = {};

    for (int i = 0; i < _totalQuestions; i++) {
      final q = _mockQuestionsBundle[i];
      final selectedOptIndex = _answers[i];
      final isCorrect = selectedOptIndex != null && q['options'][selectedOptIndex] == q['correct_option'];
      
      final sectionName = q['section_name'] as String? ?? 'General';
      if (!sectionStats.containsKey(sectionName)) {
        sectionStats[sectionName] = {'correct': 0, 'total': 0};
      }
      
      sectionStats[sectionName]!['total'] = sectionStats[sectionName]!['total']! + 1;

      if (isCorrect) {
        score += 1;
        sectionStats[sectionName]!['correct'] = sectionStats[sectionName]!['correct']! + 1;
      }
      
      if (_testId != null) {
        attempts.add({
          'test_id': _testId,
          'question_id': q['id'],
          'selected_option': selectedOptIndex != null ? q['options'][selectedOptIndex] : null,
          'is_correct': isCorrect,
          'attempt_order': i + 1,
        });
      }
    }
    
    if (_testId != null) {
      final service = context.read<SupabaseService>();
      await service.submitMockTestResults(_testId!, score, timeTaken, attempts);
    }
    
    if (mounted) {
      context.pushReplacement('/tests/result-detail', extra: {
        'score': score,
        'total': _totalQuestions,
        'timeTaken': timeTaken,
        'title': widget.config['title'] ?? 'Mock Test',
        'sectionStats': sectionStats, // Passing dynamic section stats
      });
    }
  }

  void _showSectionSubmitDialog() {
    final bool isLastSection = !_isFullMock || _currentSectionIndex == _sections.length - 1;
    final sectionName = _isFullMock && _sections.isNotEmpty ? _sections[_currentSectionIndex] : 'Test';
    
    int answeredInSection = 0;
    for (int i in _currentSectionIndices) {
      if (_answeredQuestions.contains(i)) answeredInSection++;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surface,
        title: Text('Submit $sectionName?', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Committed in this section: $answeredInSection/${_currentSectionIndices.length}', style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 12),
            Text(
              isLastSection 
                ? 'Locking in finishes the entire sprint & routes to analysis.'
                : 'Warning: Strict Section Locking is ON. You cannot return to $sectionName once you proceed.', 
              style: const TextStyle(color: AppTheme.warning, fontSize: 12, fontWeight: FontWeight.bold)
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Resume', style: TextStyle(color: AppTheme.primary)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _submitSection();
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.error),
            child: Text(isLastSection ? 'Final Submit' : 'Lock Section', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: AppTheme.background,
        body: const Center(child: CircularProgressIndicator(color: AppTheme.primary)),
      );
    }
    
    if (_mockQuestionsBundle.isEmpty) {
      return Scaffold(
        backgroundColor: AppTheme.background,
        appBar: AppBar(backgroundColor: Colors.transparent),
        body: const Center(child: Text('Not enough questions available in the database.', style: TextStyle(color: Colors.white))),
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
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_isFullMock ? 'Section ${_currentSectionIndex + 1}/${_sections.length}: $activeSubject' : 'Endurance Mock Run', 
              style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 10, letterSpacing: 1.1)),
            Text('Item ${currentIndexInList + 1} of ${indices.length}', 
              style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
          ],
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: _timeRemaining < 300 ? AppTheme.error : AppTheme.success.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: _timeRemaining < 300 ? Colors.white : AppTheme.success),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.timer, color: _timeRemaining < 300 ? Colors.white : AppTheme.success, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    _formatTime(_timeRemaining),
                    style: TextStyle(
                      color: _timeRemaining < 300 ? Colors.white : AppTheme.success,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Navigation map palette for CURRENT SECTION
          Container(
            height: 135,
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.padding, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.surface.withValues(alpha: 0.3),
              border: const Border(bottom: BorderSide(color: Colors.white10)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _isFullMock ? 'Section Matrix Map' : 'Cross-Subject Matrix Map',
                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      activeSubject.toUpperCase(),
                      style: const TextStyle(color: AppTheme.primary, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1.1),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 12,
                      mainAxisSpacing: 4,
                      crossAxisSpacing: 4,
                      childAspectRatio: 1,
                    ),
                    itemCount: indices.length,
                    itemBuilder: (context, index) {
                      final globalIndex = indices[index];
                      final questionNumber = globalIndex + 1;
                      final isCurrent = questionNumber == _currentQuestion;
                      final statusColor = _getQuestionColor(globalIndex);
                      
                      return GestureDetector(
                        onTap: () => _goToQuestion(questionNumber),
                        child: Container(
                          decoration: BoxDecoration(
                            color: statusColor == AppTheme.surface ? Colors.white.withValues(alpha: 0.05) : statusColor,
                            border: isCurrent 
                                ? Border.all(color: Colors.white, width: 1.5)
                                : null,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Center(
                            child: Text(
                              '${index + 1}',
                              style: TextStyle(
                                color: statusColor == AppTheme.surface ? Colors.white60 : Colors.white,
                                fontSize: 9,
                                fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _legendItem('Committed', AppTheme.success),
                    _legendItem('Pending', Colors.white38),
                    _legendItem('Review Buffer', AppTheme.warning),
                  ],
                ),
              ],
            ),
          ),

          // Generated dynamic core body question view
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppTheme.padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      activeSubject,
                      style: const TextStyle(color: AppTheme.primary, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 12),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppTheme.surface.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                    ),
                    child: Text(
                      activeQuestionText,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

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
                            color: isSelected ? AppTheme.primary.withValues(alpha: 0.2) : Colors.white.withValues(alpha: 0.03),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected ? AppTheme.primary : Colors.white10,
                              width: isSelected ? 1.5 : 1.0,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 26,
                                height: 26,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isSelected ? AppTheme.primary : Colors.transparent,
                                  border: Border.all(
                                    color: isSelected ? AppTheme.primary : Colors.white38,
                                    width: 1.5,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    String.fromCharCode(65 + index),
                                    style: TextStyle(
                                      color: isSelected ? Colors.white : Colors.white54,
                                      fontWeight: FontWeight.bold,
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
                                    color: isSelected ? Colors.white : Colors.white70,
                                    fontSize: 14,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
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

          // Bottom Command Tray
          Container(
            padding: const EdgeInsets.all(AppTheme.padding),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              border: const Border(top: BorderSide(color: Colors.white10)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: OutlinedButton(
                        onPressed: currentIndexInList > 0 ? _previousQuestion : null,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: const BorderSide(color: Colors.white24),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        child: const Text('Prev', style: TextStyle(fontSize: 11)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 4,
                      child: OutlinedButton.icon(
                        onPressed: _toggleMarkForReview,
                        icon: Icon(
                          _markedForReview.contains(_currentQuestion - 1) 
                              ? Icons.bookmark 
                              : Icons.bookmark_border,
                          size: 14,
                          color: _markedForReview.contains(_currentQuestion - 1) 
                              ? AppTheme.warning 
                              : Colors.white60,
                        ),
                        label: Text(
                          _markedForReview.contains(_currentQuestion - 1) 
                              ? 'Marked' 
                              : 'Review',
                          style: const TextStyle(fontSize: 11),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: BorderSide(color: _markedForReview.contains(_currentQuestion - 1) ? AppTheme.warning : Colors.white24),
                          foregroundColor: _markedForReview.contains(_currentQuestion - 1) ? AppTheme.warning : Colors.white60,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 4,
                      child: ElevatedButton(
                        onPressed: _saveAndNext,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          backgroundColor: AppTheme.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        child: Text(
                          isLastInSection ? 'Review' : 'Save & Next',
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 38,
                  child: ElevatedButton(
                    onPressed: _showSectionSubmitDialog,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.error.withValues(alpha: 0.8),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text(
                      isLastSectionOverall ? 'SUBMIT SIMULATION SPRINT' : 'LOCK SECTION & PROCEED',
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.1)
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

  Widget _legendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(color: Colors.white60, fontSize: 9),
        ),
      ],
    );
  }
}
enum QuestionStatus { answered, unanswered, markedForReview }
