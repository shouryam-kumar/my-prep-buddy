import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/models/focus_event.dart'; // Assumes FocusExitReason is here

class FocusExitSurveySheet extends StatefulWidget {
  const FocusExitSurveySheet({super.key});

  static Future<String?> show(BuildContext context) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const FocusExitSurveySheet(),
    );
  }

  @override
  State<FocusExitSurveySheet> createState() => _FocusExitSurveySheetState();
}

class _FocusExitSurveySheetState extends State<FocusExitSurveySheet> {
  FocusExitReason? _selectedReason;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Gap.pad),
      decoration: BoxDecoration(
        color: context.prep.bg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: context.prep.line,
                borderRadius: BorderRadius.circular(R.pill),
              ),
            ),
            const SizedBox(height: 24),
            Text("What interrupted you today?", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: context.prep.ink)),
            const SizedBox(height: 8),
            Text("This helps us personalize your sessions", style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: context.prep.ink2)),
            const SizedBox(height: 24),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: Gap.gap,
                mainAxisSpacing: Gap.gap,
                childAspectRatio: 0.85,
              ),
              itemCount: FocusExitReason.values.length,
              itemBuilder: (context, index) {
                final reason = FocusExitReason.values[index];
                final isSelected = _selectedReason == reason;
                return GestureDetector(
                  onTap: () => setState(() => _selectedReason = reason),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: isSelected ? context.prep.accentWeak : context.prep.surface,
                      borderRadius: BorderRadius.circular(R.sm),
                      border: Border.all(
                        color: isSelected ? context.prep.accent : context.prep.line,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(reason.emoji, style: const TextStyle(fontSize: 32)),
                        const SizedBox(height: 8),
                        Text(
                          reason.label,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: isSelected ? context.prep.accent : context.prep.ink,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: context.prep.accent,
                  foregroundColor: context.prep.surface,
                  disabledBackgroundColor: context.prep.surface2,
                  disabledForegroundColor: context.prep.ink3,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
                ),
                onPressed: _selectedReason != null ? () => Navigator.pop(context, _selectedReason!.name) : null,
                child: const Text("Submit"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
