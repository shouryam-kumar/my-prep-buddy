import 'dart:async';
import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

class QuestionPracticeScreen extends StatefulWidget {
  const QuestionPracticeScreen({super.key});

  @override
  State<QuestionPracticeScreen> createState() => _QuestionPracticeScreenState();
}

class _QuestionPracticeScreenState extends State<QuestionPracticeScreen> {
  int _selectedOption = -1;
  bool _isSubmitted = false;
  bool _isCorrect = false;
  int _timeRemaining = 120; // 2 minutes in seconds
  Timer? _timer;

  final String _question = "A shopkeeper sells an article at 20% profit. If he had sold it for Rs. 150 more, he would have gained 25%. Find the cost price of the article.";
  final List<String> _options = [
    "Rs. 3000",
    "Rs. 2400", 
    "Rs. 1800",
    "Rs. 1500"
  ];
  final int _correctAnswer = 0; // Rs. 3000 is correct

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        if (_timeRemaining > 0) {
          _timeRemaining--;
        } else {
          _timer?.cancel();
          _handleSubmit(); // Auto-submit when time expires
        }
      });
    });
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  void _handleSubmit() {
    if (_selectedOption == -1) return;
    
    setState(() {
      _isSubmitted = true;
      _isCorrect = _selectedOption == _correctAnswer;
      _timer?.cancel();
    });
  }

  void _handleNext() {
    setState(() {
      _selectedOption = -1;
      _isSubmitted = false;
      _isCorrect = false;
      _timeRemaining = 120;
    });
    _startTimer();
  }

  Color _getOptionColor(int index) {
    if (!_isSubmitted) {
      return _selectedOption == index ? AppTheme.primary : AppTheme.surface;
    }
    
    if (index == _correctAnswer) {
      return AppTheme.success;
    }
    
    if (index == _selectedOption && !_isCorrect) {
      return AppTheme.error;
    }
    
    return AppTheme.surface;
  }

  Color _getOptionTextColor(int index) {
    if (!_isSubmitted) {
      return _selectedOption == index ? Colors.white : AppTheme.onSurface;
    }
    
    if (index == _correctAnswer || (index == _selectedOption && !_isCorrect)) {
      return Colors.white;
    }
    
    return AppTheme.onSurface;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Practice Mode'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _timeRemaining < 30 ? AppTheme.error : AppTheme.success,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _formatTime(_timeRemaining),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(width: AppTheme.padding),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Question number and topic
            Row(
              children: [
                Chip(
                  label: const Text('Q 1 / 50'),
                  backgroundColor: AppTheme.primary,
                  labelStyle: const TextStyle(color: Colors.white),
                ),
                const SizedBox(width: AppTheme.gap),
                Chip(
                  label: const Text('Profit & Loss'),
                  backgroundColor: AppTheme.surface,
                  labelStyle: TextStyle(color: AppTheme.onSurface),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.padding),

            // Question text
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTheme.padding),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(AppTheme.radius),
                border: Border.all(color: AppTheme.primary.withValues(alpha: 0.3)),
              ),
              child: Text(
                _question,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: AppTheme.padding * 2),

            // Options
            Text('Select the correct answer:', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: AppTheme.gap),
            
            ...List.generate(_options.length, (index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppTheme.gap),
                child: GestureDetector(
                  onTap: _isSubmitted ? null : () {
                    setState(() {
                      _selectedOption = index;
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppTheme.padding),
                    decoration: BoxDecoration(
                      color: _getOptionColor(index),
                      borderRadius: BorderRadius.circular(AppTheme.radius),
                      border: Border.all(
                        color: _selectedOption == index && !_isSubmitted 
                            ? AppTheme.primary 
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _selectedOption == index && !_isSubmitted 
                                ? Colors.white 
                                : Colors.transparent,
                            border: Border.all(
                              color: _getOptionTextColor(index),
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              String.fromCharCode(65 + index), // A, B, C, D
                              style: TextStyle(
                                color: _selectedOption == index && !_isSubmitted 
                                    ? AppTheme.primary 
                                    : _getOptionTextColor(index),
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppTheme.padding),
                        Expanded(
                          child: Text(
                            _options[index],
                            style: TextStyle(
                              color: _getOptionTextColor(index),
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),

            const SizedBox(height: AppTheme.padding * 2),

            // Submit/Next button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSubmitted ? _handleNext : 
                           (_selectedOption != -1 ? _handleSubmit : null),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isSubmitted ? AppTheme.primary : 
                                (_selectedOption != -1 ? AppTheme.success : AppTheme.surface),
                  foregroundColor: _selectedOption != -1 || _isSubmitted 
                      ? Colors.white 
                      : AppTheme.onSurface,
                ),
                child: Text(
                  _isSubmitted ? 'Next Question' : 
                        (_selectedOption != -1 ? 'Submit Answer' : 'Select an Option'),
                ),
              ),
            ),

            // Feedback section (shown after submission)
            if (_isSubmitted) ...[
              const SizedBox(height: AppTheme.padding),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppTheme.padding),
                decoration: BoxDecoration(
                  color: _isCorrect ? AppTheme.success.withValues(alpha: 0.1) : AppTheme.error.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppTheme.radius),
                  border: Border.all(
                    color: _isCorrect ? AppTheme.success : AppTheme.error,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _isCorrect ? Icons.check_circle : Icons.cancel,
                          color: _isCorrect ? AppTheme.success : AppTheme.error,
                        ),
                        const SizedBox(width: AppTheme.gap),
                        Text(
                          _isCorrect ? 'Correct!' : 'Incorrect',
                          style: TextStyle(
                            color: _isCorrect ? AppTheme.success : AppTheme.error,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.gap),
                    Text(
                      'Explanation: Let the cost price be Rs. x. \n'
                      'Selling price at 20% profit = 1.2x\n'
                      'If sold for Rs. 150 more, SP = 1.2x + 150\n'
                      'This would give 25% profit: 1.25x\n'
                      'So, 1.2x + 150 = 1.25x\n'
                      '150 = 0.05x\n'
                      'x = 150 / 0.05 = Rs. 3000',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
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
