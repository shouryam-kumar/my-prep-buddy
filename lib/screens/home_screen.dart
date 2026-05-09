import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exam Prep OS'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.padding),
            child: Row(
              children: [
                const Icon(Icons.local_fire_department, color: AppTheme.warning),
                const SizedBox(width: 4),
                Text(
                  '12 Day Streak',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppTheme.warning),
                ),
              ],
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good morning, Shouryam.',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: AppTheme.gap),
            Text(
              'What should I do TODAY to maximize my score?',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppTheme.padding * 1.5),

            // Progress Section
            Container(
              padding: const EdgeInsets.all(AppTheme.padding),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(AppTheme.radius),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('SSC CGL Syllabus', style: Theme.of(context).textTheme.bodyLarge),
                      Text('42%', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: AppTheme.gap),
                  LinearProgressIndicator(
                    value: 0.42,
                    backgroundColor: AppTheme.background,
                    color: AppTheme.success,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.padding * 1.5),

            // Today's Tasks
            Text('Today\'s Plan', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 18)),
            const SizedBox(height: AppTheme.gap),
            _buildTaskCard(context, 'Number System (Quant)', 'Practice 50 questions', true),
            _buildTaskCard(context, 'Blood Relations (Reasoning)', 'Learn concepts & formulas', false),
            _buildTaskCard(context, 'Full Mock Test #12', '100 Questions • 60 Mins', false, isCritical: true),

            const SizedBox(height: AppTheme.padding * 2),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Start Next Task'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, String title, String subtitle, bool isCompleted, {bool isCritical = false}) {
    return Card(
      child: ListTile(
        leading: Icon(
          isCompleted ? Icons.check_circle : Icons.circle_outlined,
          color: isCompleted ? AppTheme.success : AppTheme.onSurfaceVariant,
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            decoration: isCompleted ? TextDecoration.lineThrough : null,
            color: isCompleted ? AppTheme.onSurfaceVariant : AppTheme.onSurface,
          ),
        ),
        subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        trailing: isCritical ? const Icon(Icons.warning_amber_rounded, color: AppTheme.warning) : null,
      ),
    );
  }
}
