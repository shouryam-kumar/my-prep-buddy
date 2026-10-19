import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/models/question.dart';
import 'package:exam_prep_os/widgets/content_cards.dart';

class DiagnosticAssessmentScreen extends StatefulWidget {
  const DiagnosticAssessmentScreen({super.key});

  @override
  State<DiagnosticAssessmentScreen> createState() => _DiagnosticAssessmentScreenState();
}

class _DiagnosticAssessmentScreenState extends State<DiagnosticAssessmentScreen> {
  int _currentIdx = 0;
  int? _selectedIdx;
  bool _isLocked = false;
  bool _checking = false; // waiting for the server to grade the answer
  bool _isLoading = true;
  
  List<Question> _questions = [];
  final Map<String, List<bool>> _subjectResults = {};

  @override
  void initState() {
    super.initState();
    _loadDiagnostic();
  }

  Future<void> _loadDiagnostic() async {
    final service = context.read<SupabaseService>();
    final questions = await service.getDiagnosticQuestions();
    if (mounted) {
      setState(() {
        _questions = questions;
        _isLoading = false;
      });
    }
  }

  Future<void> _onOptionSelected(int idx) async {
    if (_isLocked || _checking) return;
    setState(() {
      _selectedIdx = idx;
      _checking = true;
    });

    // The server grades the answer; the key isn't on the device.
    final q = _questions[_currentIdx];
    final AnswerCheck check;
    try {
      check = await context.read<SupabaseService>().checkAnswer(
            questionId: q.id,
            selectedOption: idx,
            timeTakenSeconds: 0,
          );
    } catch (e) {
      debugPrint('Checking the answer failed: $e');
      if (!mounted) return;
      setState(() {
        _selectedIdx = null;
        _checking = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Couldn't check your answer. Check your connection and try again.")),
      );
      return;
    }
    if (!mounted) return;

    setState(() {
      _questions[_currentIdx] = q.revealed(check);
      _isLocked = true;
      _checking = false;
      // We'll try to find the subject from tags or fallback
      _subjectResults.putIfAbsent(_getSubject(q), () => []).add(check.correct);
    });
  }

  String _getSubject(Question q) {
    if (q.tags.isEmpty) return 'General Studies';
    
    final tags = q.tags.map((t) => t.toLowerCase()).toList();
    
    if (tags.any((t) => t.contains('math') || t.contains('arithmetic') || t.contains('quant'))) {
      return 'Mathematics';
    }
    if (tags.any((t) => t.contains('english') || t.contains('vocabulary') || t.contains('grammar') || t.contains('spelling') || t.contains('reading'))) {
      return 'English';
    }
    if (tags.any((t) => t.contains('reasoning') || t.contains('logic') || t.contains('syllogism') || t.contains('aptitude'))) {
      return 'Reasoning';
    }
    if (tags.any((t) => t.contains('gs') || t.contains('geography') || t.contains('history') || t.contains('polity') || t.contains('science') || t.contains('current affairs'))) {
      return 'General Studies';
    }
    
    return 'General Studies'; // Fallback
  }

  Future<void> _finalize() async {
    setState(() => _isLoading = true);
    
    final Map<String, double> finalScores = {};
    _subjectResults.forEach((subject, results) {
      final correctCount = results.where((r) => r).length;
      finalScores[subject] = correctCount / results.length;
    });

    final service = context.read<SupabaseService>();
    await service.saveDiagnosticResults(finalScores);
    
    if (mounted) {
      context.go('/generating-plan');
    }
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

    if (_questions.isEmpty) {
      return Scaffold(
        backgroundColor: c.bg,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('No diagnostic questions found.', style: TextStyle(color: c.ink)),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: () => context.go('/home'), child: const Text('Back to Home')),
            ],
          ),
        ),
      );
    }

    final question = _questions[_currentIdx];
    final progress = (_currentIdx + 1) / _questions.length;

    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        title: Text(
          'Baseline Diagnostic',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: c.ink),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: c.line),
              ),
              child: Text(
                'Q${_currentIdx + 1} / ${_questions.length}', 
                style: TextStyle(color: c.accent, fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Premium Animated Progress Strip
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _getSubject(question).toUpperCase(),
                        style: TextStyle(color: c.ink2, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: c.bg2,
                      color: c.accent,
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            ),
            
            // Dynamic Interactive Canvas
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(Gap.pad),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),
                    Text(
                      question.questionText,
                      style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.bold, height: 1.4),
                    ),
                    const SizedBox(height: 24),

                    // Duolingo Tactile Options Rendering
                    ...List.generate(question.options.length, (idx) {
                      final isSelected = _selectedIdx == idx;
                      bool? isCorrectState;
                      
                      if (_isLocked) {
                        if (idx == question.correctOption) {
                          isCorrectState = true;
                        } else if (isSelected) {
                          isCorrectState = false;
                        }
                      }

                      return InteractiveChoiceCard(
                        text: question.options[idx],
                        isSelected: isSelected,
                        isCorrect: isCorrectState,
                        onTap: () => _onOptionSelected(idx),
                      );
                    }),

                    // Contextual live diagnostic feedback tray
                    if (_isLocked) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: _selectedIdx == question.correctOption 
                            ? c.goodWeak 
                            : c.warnWeak,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: _selectedIdx == question.correctOption 
                              ? c.good 
                              : c.warn,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  _selectedIdx == question.correctOption ? Icons.check_circle : Icons.lightbulb_outline,
                                  color: _selectedIdx == question.correctOption ? c.good : c.warn,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  _selectedIdx == question.correctOption ? 'Correct Analysis' : 'Diagnostic Reference',
                                  style: TextStyle(
                                    color: _selectedIdx == question.correctOption ? c.good : c.warn,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              question.explanation ?? 'Analyze the logic behind this calibration step.',
                              style: TextStyle(color: c.ink, fontSize: 13, height: 1.4),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Continuous pipeline routing action
            Padding(
              padding: const EdgeInsets.all(Gap.pad),
              child: SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLocked ? () {
                    if (_currentIdx < _questions.length - 1) {
                      setState(() {
                        _currentIdx++;
                        _selectedIdx = null;
                        _isLocked = false;
                      });
                    } else {
                      _finalize();
                    }
                  } : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: c.accent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                    elevation: 0,
                    disabledBackgroundColor: c.line,
                  ),
                  child: Text(
                    _currentIdx < _questions.length - 1 ? 'PROCEED TO NEXT' : 'FINALIZE CALIBRATION',
                    style: TextStyle(
                      color: _isLocked ? Colors.white : c.ink3,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      letterSpacing: 1.1,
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
}
