import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Practice Zone'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Choose a practice mode', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: AppTheme.gap),
            // Mode tiles
            _modeTile(context, Icons.list_alt, 'Topic‑wise Practice', 'Select a subject and drill questions'),
            _modeTile(context, Icons.shuffle, 'Mixed Practice', 'Randomized set across all topics'),
            _modeTile(context, Icons.warning, 'Weak‑Area Focus', 'Prioritize topics where you struggle'),
            const SizedBox(height: AppTheme.padding),
            // Start button placeholder
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Start Practice'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _modeTile(BuildContext context, IconData icon, String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primary),
        title: Text(title, style: Theme.of(context).textTheme.bodyLarge),
        subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }
}
