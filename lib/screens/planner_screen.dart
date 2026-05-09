import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

class PlannerScreen extends StatelessWidget {
  const PlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Planner'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Weekly Overview
            Text('Weekly Overview', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: AppTheme.gap),
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 7,
                itemBuilder: (context, index) {
                  final day = DateTime.now().add(Duration(days: index));
                  final label = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'][day.weekday - 1];
                  return Container(
                    width: 80,
                    margin: const EdgeInsets.only(right: AppTheme.gap),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(AppTheme.radius),
                    ),
                    child: Center(
                      child: Text(label, style: Theme.of(context).textTheme.bodyLarge),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppTheme.padding),
            // Daily Tasks
            Text('Today\'s Tasks', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: AppTheme.gap),
            _taskCard(context, 'Learn: Number System', false),
            _taskCard(context, 'Practice: Reasoning – Series', true),
            _taskCard(context, 'Mock Test #13', false, isCritical: true),
          ],
        ),
      ),
    );
  }

  Widget _taskCard(BuildContext context, String title, bool completed, {bool isCritical = false}) {
    return Card(
      child: ListTile(
        leading: Icon(
          completed ? Icons.check_circle : Icons.circle_outlined,
          color: completed ? AppTheme.success : AppTheme.onSurfaceVariant,
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            decoration: completed ? TextDecoration.lineThrough : null,
            color: completed ? AppTheme.onSurfaceVariant : AppTheme.onSurface,
          ),
        ),
        trailing: isCritical ? const Icon(Icons.warning_amber_rounded, color: AppTheme.warning) : null,
      ),
    );
  }
}
