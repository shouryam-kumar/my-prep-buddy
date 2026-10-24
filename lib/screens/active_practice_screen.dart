import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/models/question.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import 'package:exam_prep_os/widgets/ai_tutor_bottom_sheet.dart';
import 'package:exam_prep_os/widgets/content_cards.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

class ActivePracticeScreen extends StatefulWidget {
  final Topic topic;
  final List<Question>? preloadedQuestions;
  const ActivePracticeScreen({super.key, required this.topic, this.preloadedQuestions});

  @override
  State<ActivePracticeScreen> createState() => _ActivePracticeScreenState();
}

class _ActivePracticeScreenState extends State<ActivePracticeScreen> {
  List<Question>? _questions;
  int _currentIndex = 0;
  int? _selectedOption;
  bool _isLoading = true;
  bool _loadFailed = false;
  bool _showFeedback = false;
  bool _isCurrentCorrect = false;
  bool _checking = false; // waiting for the server to grade the answer
  
  // Premium session statistics trackers
  int _correctCount = 0;
  int _totalSessionSeconds = 0;
  final List<Question> _incorrectQuestions = [];
  
  final Stopwatch _stopwatch = Stopwatch();
  Timer? _timer;
  int _secondsElapsed = 0;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadQuestions() async {
    // If targeted review items are preloaded, jump directly into customized session
    if (widget.preloadedQuestions != null && widget.preloadedQuestions!.isNotEmpty) {
      if (mounted) {
        setState(() {
          _questions = List.of(widget.preloadedQuestions!);
          _isLoading = false;
        });
        _startTimer();
      }
      return;
    }

    final service = context.read<SupabaseService>();
    List<Question> questions = [];
    final isMixed = widget.topic.name.contains('(Mixed)');
    
    try {
      if (isMixed) {
        // Fetch all subtopics for this root subject to pull their questions
        final subtopics = await service.getSubTopics(widget.topic.id);
        for (final sub in subtopics) {
          final subQuestions = await service.getQuestions(sub.id, throwOnError: true);
          questions.addAll(subQuestions);
        }
        questions.shuffle(); // Randomize topics within the same subject
      } else {
        questions = await service.getQuestions(widget.topic.id, throwOnError: true);
      }
    } catch (e) {
      debugPrint('Supabase question fetch error: $e');
      if (mounted) {
        setState(() {
          _questions = [];
          _loadFailed = true;
          _isLoading = false;
        });
      }
      return;
    }
    
    if (mounted) {
      setState(() {
        _questions = questions;
        _loadFailed = false;
        _isLoading = false;
      });
      if (questions.isNotEmpty) {
        _startTimer();
      }
    }
  }

  void _startTimer() {
    _secondsElapsed = 0;
    _stopwatch.reset();
    _stopwatch.start();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) setState(() => _secondsElapsed++);
    });
  }

  String _getDifficultyText(int difficulty) {
    switch (difficulty) {
      case 1: return 'EASY';
      case 2: return 'MEDIUM';
      case 3: return 'HARD';
      default: return 'PRACTICE';
    }
  }

  Color _getDifficultyColor(int difficulty) {
    final c = context.prep;
    switch (difficulty) {
      case 1: return c.accent;
      case 2: return c.warn;
      case 3: return c.warn;
      default: return c.accent;
    }
  }

  Future<void> _submitAnswer() async {
    if (_selectedOption == null || _checking) return;

    _stopwatch.stop();
    _timer?.cancel();

    final currentQuestion = _questions![_currentIndex];

    // How a wrong answer happened; the server keeps it only if it is wrong.
    String? mistakeCategory;
    if (_secondsElapsed < 5) {
      mistakeCategory = 'time_pressure';
    } else if (currentQuestion.difficulty == 1) {
      mistakeCategory = 'silly_error';
    }

    // The server grades the answer (and logs it); the key isn't on the device.
    setState(() => _checking = true);
    final AnswerCheck check;
    try {
      check = await context.read<SupabaseService>().checkAnswer(
            questionId: currentQuestion.id,
            selectedOption: _selectedOption!,
            timeTakenSeconds: _secondsElapsed,
            mistakeCategory: mistakeCategory,
          );
    } catch (e) {
      debugPrint('Checking the answer failed: $e');
      if (!mounted) return;
      setState(() => _checking = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Couldn't check your answer. Check your connection and try again.")),
      );
      return;
    }
    if (!mounted) return;

    final revealed = currentQuestion.revealed(check);
    if (check.correct) {
      _correctCount++;
    } else {
      _incorrectQuestions.add(revealed);
    }
    _totalSessionSeconds += _secondsElapsed;

    setState(() {
      _questions![_currentIndex] = revealed;
      _isCurrentCorrect = check.correct;
      _showFeedback = true;
      _checking = false;
    });
  }

  void _nextQuestion() async {
    if (_currentIndex < _questions!.length - 1) {
      setState(() {
        _showFeedback = false;
        _currentIndex++;
        _selectedOption = null;
        _startTimer();
      });
    } else {
      // Session complete!
      final accuracy = (_correctCount / _questions!.length);
      final avgTime = _totalSessionSeconds / _questions!.length;

      final service = context.read<SupabaseService>();
      
      // Update topic performance summary
      try {
        await service.saveTopicSessionPerformance(
          topicId: widget.topic.id,
          accuracy: accuracy,
          avgTime: avgTime,
          correctCount: _correctCount,
          totalCount: _questions!.length,
        );
        await service.completeTodayStudyPlan(widget.topic.id, executionOrder: 2);
      } catch (e) {
        debugPrint('Failed to save session performance: $e');
      }

      final xpEarned = _correctCount * 15 + (_correctCount == _questions!.length ? 50 : 0);
      
      final summaryData = {
        'topicName': widget.topic.name,
        'correctCount': _correctCount,
        'totalCount': _questions!.length,
        'xpEarned': xpEarned,
        'accuracy': accuracy * 100,
        'timeSeconds': _totalSessionSeconds,
        'incorrectQuestions': _incorrectQuestions,
      };
      
      if (mounted) context.push('/practice/summary', extra: summaryData);
    }
  }

  Widget _buildEmptyState(PrepColors c) {
    final title = _loadFailed ? "Couldn't load questions" : 'No questions here yet';
    final body = _loadFailed
        ? 'Check your internet connection and try again.'
        : "We're still adding practice questions for ${widget.topic.name}. You can read its cards in the meantime.";
    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: c.ink),
          onPressed: () => context.pop(),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(Gap.pad),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(_loadFailed ? Icons.wifi_off_rounded : Icons.inbox_outlined, size: 48, color: c.ink3),
              const SizedBox(height: 16),
              Text(title, textAlign: TextAlign.center, style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(body, textAlign: TextAlign.center, style: TextStyle(color: c.ink2, fontSize: 14)),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: _loadFailed
                      ? () {
                          setState(() => _isLoading = true);
                          _loadQuestions();
                        }
                      : () => context.pushReplacement('/practice/concepts', extra: widget.topic),
                  child: Text(_loadFailed ? 'Try again' : 'Read the cards'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => MedhaBusy(
        busy: _isLoading,
        loader: Scaffold(backgroundColor: context.prep.bg, body: const MedhaLoader()),
        builder: _loaded,
      );

  Widget _loaded(BuildContext context) {
    final c = context.prep;

    if (_questions!.isEmpty) return _buildEmptyState(c);

    final question = _questions![_currentIndex];
    final progress = (_currentIndex + 1) / _questions!.length;

    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        title: Text(
          widget.topic.name,
          style: TextStyle(fontSize: 16, color: c.ink, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: c.ink),
          onPressed: () => context.pop(),
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: c.line,
                    color: c.accent,
                    minHeight: 8,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.timer_outlined, color: c.ink3, size: 14),
                          const SizedBox(width: 4),
                          Text('$_secondsElapsed s', style: TextStyle(color: c.ink2)),
                          const SizedBox(width: 8),
                          const Spacer(),
                          Text(
                            _getDifficultyText(question.difficulty),
                            style: TextStyle(
                              color: _getDifficultyColor(question.difficulty),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        question.questionText,
                        style: TextStyle(
                          color: c.ink,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 32),
                      ...List.generate(
                        question.options.length,
                        (idx) => InteractiveChoiceCard(
                          text: question.options[idx],
                          isSelected: _selectedOption == idx,
                          // After grading: the chosen option shows right or
                          // wrong, and a wrong answer also shows the right one.
                          isCorrect: !_showFeedback
                              ? null
                              : idx == _selectedOption
                                  ? _isCurrentCorrect
                                  : (idx == question.correctOption ? true : null),
                          onTap: _showFeedback || _checking ? () {} : () => setState(() => _selectedOption = idx),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (!_showFeedback)
                Padding(
                  padding: const EdgeInsets.all(Gap.pad),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      // While checking it keeps its colour, so the loader shows, but ignores taps.
                      onPressed: _selectedOption == null ? null : (_checking ? () {} : _submitAnswer),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: c.accent,
                        disabledBackgroundColor: c.line,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                      ),
                      child: _checking
                          ? MedhaLoader.inline(color: c.onAccent)
                          : Text(
                              'CHECK ANSWER',
                              style: TextStyle(
                                color: _selectedOption != null ? c.onAccent : c.ink3,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                ),
            ],
          ),
          if (_showFeedback)
            Align(
              alignment: Alignment.bottomCenter,
              child: FeedbackTray(
                isCorrect: _isCurrentCorrect,
                explanation: question.explanation ?? 'Great job on this one!',
                onContinue: _nextQuestion,
                onAskAI: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => AITutorBottomSheet(
                      question: question,
                      selectedOption: _selectedOption,
                      isCorrect: _isCurrentCorrect,
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
