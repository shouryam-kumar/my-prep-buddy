import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

class LiveTestScreen extends StatefulWidget {
  const LiveTestScreen({super.key});

  @override
  State<LiveTestScreen> createState() => _LiveTestScreenState();
}

class _LiveTestScreenState extends State<LiveTestScreen> {
  int _currentQuestion = 1;
  final int _totalQuestions = 100;
  int _timeRemaining = 3600; // 1 hour in seconds
  Timer? _timer;
  
  // Question selection states
  int _selectedOption = -1;
  final Map<int, int> _answers = {}; // questionIndex -> selectedOption
  final Set<int> _markedForReview = {};
  final Set<int> _answeredQuestions = {};

  // Generated dynamic bundle of 100 subject questions
  late final List<Map<String, dynamic>> _mockQuestionsBundle;

  @override
  void initState() {
    super.initState();
    // Dynamically spawn 100 distinct testing items segregated by exam subject bands
    _mockQuestionsBundle = List.generate(_totalQuestions, (index) {
      final qNum = index + 1;
      if (qNum <= 30) {
        // Quantitative Aptitude
        final speed = (qNum * 2) + 40;
        final time = qNum + 10;
        return {
          'subject': 'Quantitative Aptitude',
          'text': "Question #$qNum: A freight train moving at a constant speed of $speed km/h crosses a secondary tunnel in precisely $time seconds. Calculate the absolute absolute length of the structure.",
          'options': [
            "${(qNum * 12) + 110} meters",
            "${(qNum * 12) + 130} meters",
            "${(qNum * 12) + 150} meters",
            "Data inadequate"
          ],
        };
      } else if (qNum <= 60) {
        // Logical Reasoning
        return {
          'subject': 'Logical Reasoning',
          'text': "Question #$qNum: In a standardized matrix encryption, if symbol series ALPHA yields weight ${qNum * 3} and series BETA yields ${qNum * 4}, what is the mapped absolute output for symbol sequence DELTA?",
          'options': [
            "CIPHER-${qNum * 6}",
            "CIPHER-${(qNum * 6) + 3}",
            "CIPHER-${(qNum * 6) + 5}",
            "None of the derived sequences"
          ],
        };
      } else if (qNum <= 85) {
        // Verbal Ability
        return {
          'subject': 'Verbal Ability',
          'text': "Question #$qNum: Select the contextually optimized synonym structural equivalent for the underlined segment: 'The corporate mandate was proven to be absolutely implacable.'",
          'options': [
            "Uncompromising",
            "Benevolent",
            "Sporadic",
            "Vulnerable"
          ],
        };
      } else {
        // General Awareness
        return {
          'subject': 'General Awareness',
          'text': "Question #$qNum: Which primary legislative regulatory act governed the statutory inter-bank capital allocation ratios authorized during the recent summit convention?",
          'options': [
            "Apex Credit Directive",
            "Sovereign Equity Ordinance",
            "Statutory Solvency Tier",
            "Liquidity Validation Provision"
          ],
        };
      }
    });

    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_timeRemaining > 0) {
          _timeRemaining--;
        } else {
          _timer?.cancel();
          _submitTest();
        }
      });
    });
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
    
    if (_currentQuestion < _totalQuestions) {
      setState(() {
        _currentQuestion++;
        _selectedOption = _answers[_currentQuestion - 1] ?? -1;
      });
    } else {
      // Prompt finishing dialog
      _showSubmitDialog();
    }
  }

  void _previousQuestion() {
    if (_currentQuestion > 1) {
      setState(() {
        _currentQuestion--;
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
    setState(() {
      _currentQuestion = questionNumber;
      _selectedOption = _answers[_currentQuestion - 1] ?? -1;
    });
  }

  void _submitTest() {
    _timer?.cancel();
    // Dispatch seamlessly to final test result dashboard
    context.push('/tests/result-detail');
  }

  void _showSubmitDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surface,
        title: const Text('Submit Simulation Sprint?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Questions committed: ${_answeredQuestions.length}/$_totalQuestions', style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 4),
            Text('Marked for review buffers: ${_markedForReview.length}', style: const TextStyle(color: AppTheme.warning)),
            const SizedBox(height: 12),
            const Text('Locking in finishes active timers & routes directly to granular performance analysis matrices.', style: TextStyle(color: AppTheme.onSurfaceVariant, fontSize: 12)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Resume Sprint', style: TextStyle(color: AppTheme.primary)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _submitTest();
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.error),
            child: const Text('Confirm Lock-in', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Read actively pointed dynamic runtime payload
    final currentQData = _mockQuestionsBundle[_currentQuestion - 1];
    final String activeSubject = currentQData['subject'] as String;
    final String activeQuestionText = currentQData['text'] as String;
    final List<String> activeOptions = currentQData['options'] as List<String>;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Endurance Mock Run', style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 10, letterSpacing: 1.1)),
            Text('Item $_currentQuestion of $_totalQuestions', style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
          ],
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
          const SizedBox(width: AppTheme.padding),
        ],
      ),
      body: Column(
        children: [
          // Collapsible Navigation map palette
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
                    const Text(
                      'Cross-Subject Matrix Map',
                      style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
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
                    itemCount: _totalQuestions,
                    itemBuilder: (context, index) {
                      final questionNumber = index + 1;
                      final isCurrent = questionNumber == _currentQuestion;
                      final statusColor = _getQuestionColor(index);
                      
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
                              '$questionNumber',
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
                  // Active category badge header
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

                  // Tailored dynamic statement string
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

                  // Option triggers selection loops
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
                        onPressed: _currentQuestion > 1 ? _previousQuestion : null,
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
                          _currentQuestion == _totalQuestions ? 'Finish' : 'Save & Next',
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
                    onPressed: _showSubmitDialog,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.error.withValues(alpha: 0.8),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('SUBMIT SIMULATION SPRINT', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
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
