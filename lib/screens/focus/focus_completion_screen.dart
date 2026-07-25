import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/models/focus_session.dart';
import 'package:exam_prep_os/models/focus_preferences.dart';
import 'package:exam_prep_os/services/focus_service.dart';

class FocusCompletionScreen extends StatefulWidget {
  final Map<String, dynamic> results;

  const FocusCompletionScreen({
    super.key,
    required this.results,
  });

  @override
  State<FocusCompletionScreen> createState() => _FocusCompletionScreenState();
}

class _FocusCompletionScreenState extends State<FocusCompletionScreen> with SingleTickerProviderStateMixin {
  late AnimationController _confettiController;
  late Animation<double> _confettiAnimation;
  late FocusSession? session;
  late int xpEarned, focusScore, baseXp, distractionXp, completionBonus;

  @override
  void initState() {
    super.initState();
    session = widget.results['session'] as FocusSession?;
    xpEarned = widget.results['xp_earned'] ?? 0;
    focusScore = widget.results['focus_score'] ?? 0;
    baseXp = widget.results['base_xp'] ?? 0;
    distractionXp = widget.results['distraction_xp'] ?? 0;
    completionBonus = widget.results['completion_bonus'] ?? 0;

    _confettiController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _confettiAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _confettiController, curve: Curves.elasticOut),
    );

    if (session?.completed == true) {
      _confettiController.forward();
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Container(
      decoration: prepCard(context),
      padding: const EdgeInsets.all(Gap.gap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: context.prep.ink2)),
          const SizedBox(height: 8),
          Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final prep = context.prep;
    
    if (session == null) {
      return Scaffold(
        backgroundColor: prep.surface,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: prep.warn),
              const SizedBox(height: 16),
              Text('Failed to save session data.', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => context.go('/home'),
                style: FilledButton.styleFrom(backgroundColor: prep.accent),
                child: const Text('Return Home'),
              ),
            ],
          ),
        ),
      );
    }

    final mins = session!.actualDurationSeconds ~/ 60;
    
    return Scaffold(
      backgroundColor: context.prep.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Gap.pad),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              if (session!.completed) ...[
                ScaleTransition(
                  scale: _confettiAnimation,
                  child: const Text("🎉", style: TextStyle(fontSize: 64)),
                ),
                const SizedBox(height: 16),
                Text("Congratulations!", style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, color: context.prep.ink)),
                const SizedBox(height: 8),
                Text("Session completed successfully.", style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: context.prep.ink2)),
              ] else ...[
                Text("Session Ended Early", style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, color: context.prep.ink)),
                const SizedBox(height: 8),
                Text("You completed $mins of ${session!.plannedDurationMinutes} minutes.\nThat's still meaningful progress. Every minute counts.", textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: context.prep.ink2)),
              ],
              const SizedBox(height: 40),
              
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: Gap.gap,
                crossAxisSpacing: Gap.gap,
                childAspectRatio: 1.2,
                children: [
                  _buildStatCard("Focus Time", "$mins mins", context.prep.ink),
                  _buildStatCard("Distractions Resisted", "${session!.distractionsResisted}", context.prep.ink),
                  _buildStatCard("Focus Score", "$focusScore/100", context.prep.good),
                  _buildStatCard("Focus XP", "+$xpEarned", context.prep.accent),
                ],
              ),
              const SizedBox(height: Gap.pad),
              
              Container(
                decoration: prepCard(context),
                padding: const EdgeInsets.all(Gap.pad),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("XP Breakdown", style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: context.prep.ink)),
                    const SizedBox(height: 16),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Base XP", style: TextStyle(color: context.prep.ink2)), Text("+$baseXp", style: TextStyle(fontWeight: FontWeight.bold, color: context.prep.ink))]),
                    const SizedBox(height: 8),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Distraction Resist Bonus", style: TextStyle(color: context.prep.ink2)), Text("+$distractionXp", style: TextStyle(fontWeight: FontWeight.bold, color: context.prep.ink))]),
                    if (completionBonus > 0) ...[
                      const SizedBox(height: 8),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Completion Bonus", style: TextStyle(color: context.prep.ink2)), Text("+$completionBonus", style: TextStyle(fontWeight: FontWeight.bold, color: context.prep.ink))]),
                    ],
                    const Divider(height: 32),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Total XP Earned", style: TextStyle(fontWeight: FontWeight.bold, color: context.prep.ink)), Text("+$xpEarned", style: TextStyle(fontWeight: FontWeight.bold, color: context.prep.accent))]),
                  ],
                ),
              ),
              
              const SizedBox(height: Gap.pad),
              
              if (session!.completed) ...[
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: context.prep.accent, foregroundColor: context.prep.surface, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn))),
                    onPressed: () => context.go('/home'),
                    child: const Text("Continue Studying"),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(foregroundColor: context.prep.ink, side: BorderSide(color: context.prep.line), padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn))),
                    onPressed: () => context.go('/focus/setup'),
                    child: const Text("Start Another"),
                  ),
                ),
              ] else ...[
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: context.prep.surface2, foregroundColor: context.prep.ink, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn))),
                    onPressed: () => context.go('/home'),
                    child: const Text("Resume Later"),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(foregroundColor: context.prep.ink, side: BorderSide(color: context.prep.line), padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn))),
                        onPressed: () => context.go('/focus/setup'),
                        child: const Text("Start New Session"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(foregroundColor: context.prep.ink, side: BorderSide(color: context.prep.line), padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn))),
                        onPressed: () => context.go('/focus/analytics'),
                        child: const Text("View Analytics"),
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
