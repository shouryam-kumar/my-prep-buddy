import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

class TestsScreen extends StatelessWidget {
  const TestsScreen({super.key});

  // Dummy data for question palette – in a real app this would come from state
  final List<_QuestionStatus> _questionStatuses = const [
    _QuestionStatus.answered,
    _QuestionStatus.unanswered,
    _QuestionStatus.unanswered,
    _QuestionStatus.markForReview,
    _QuestionStatus.unanswered,
    _QuestionStatus.unanswered,
    _QuestionStatus.unanswered,
    _QuestionStatus.unanswered,
    _QuestionStatus.unanswered,
    _QuestionStatus.unanswered,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mock Test'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          // ---- Header: Timer + Question Counter ----
          Container(
            color: AppTheme.surface,
            padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.padding, vertical: AppTheme.gap),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Q 1 / 100',
                    style: Theme.of(context).textTheme.bodyLarge),
                Text('00:00',
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(color: AppTheme.success)),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1),
          // ---- Question Palette (grid of numbers) ----
          Padding(
            padding: const EdgeInsets.all(AppTheme.padding),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1.5,
              ),
              itemCount: _questionStatuses.length,
              itemBuilder: (context, index) {
                final status = _questionStatuses[index];
                Color bg;
                Color fg = Colors.white;
                switch (status) {
                  case _QuestionStatus.answered:
                    bg = AppTheme.success;
                    break;
                  case _QuestionStatus.unanswered:
                    bg = AppTheme.surface;
                    fg = AppTheme.onSurface;
                    break;
                  case _QuestionStatus.markForReview:
                    bg = AppTheme.warning;
                    break;
                }
                return Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(AppTheme.radius),
                  ),
                  child: Text('${index + 1}',
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(color: fg)),
                );
              },
            ),
          ),
          const Divider(height: 1, thickness: 1),
          // ---- Placeholder for Question Content ----
          Expanded(
            child: Center(
              child: Text('Question content appears here',
                  style: Theme.of(context).textTheme.bodyMedium),
            ),
          ),
          // ---- Bottom Navigation Buttons ----
          Padding(
            padding: const EdgeInsets.all(AppTheme.padding),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Prev'),
                ),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Next'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum _QuestionStatus { answered, unanswered, markForReview }
