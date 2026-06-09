import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class ResultDetailScreen extends StatelessWidget {
  final Map<String, dynamic> args;
  const ResultDetailScreen({super.key, this.args = const {}});

  @override
  Widget build(BuildContext context) {
    final double score = (args['score'] as num?)?.toDouble() ?? 154.0;
    final int total = (args['total'] as num?)?.toInt() ?? 200;
    final int timeTakenSeconds = (args['timeTaken'] as num?)?.toInt() ?? 3504;
    final String title = args['title'] as String? ?? 'Mock Test Result';
    final Map<String, dynamic>? sectionStats = args['sectionStats'] as Map<String, dynamic>?;
    
    final percentage = total > 0 ? (score / total) * 100 : 0.0;
    
    // Formatting time
    final hours = timeTakenSeconds ~/ 3600;
    final minutes = (timeTakenSeconds % 3600) ~/ 60;
    final secs = timeTakenSeconds % 60;
    String timeStr = '';
    if (hours > 0) timeStr += '${hours.toString().padLeft(2, '0')}:';
    timeStr += '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
    
    final avgTimePerQ = total > 0 ? timeTakenSeconds ~/ total : 0;

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignSystem.padding),
        child: Column(
          children: [
            GlassCard(
              child: Column(
                children: [
                  const Text('Overall Score', style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text('${score.toInt()} / $total', style: const TextStyle(color: DesignSystem.accent, fontSize: 40, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('Accuracy: ${percentage.toStringAsFixed(1)}%', style: const TextStyle(color: Colors.white70, fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: DesignSystem.padding),
            
            if (sectionStats != null && sectionStats.isNotEmpty) ...[
              ...sectionStats.entries.map((entry) {
                final secName = entry.key;
                final data = entry.value as Map<String, int>;
                final c = data['correct'] ?? 0;
                final t = data['total'] ?? 1;
                final p = t > 0 ? c / t : 0.0;
                
                String label = 'Weak';
                if (p >= 0.9) label = 'Master';
                else if (p >= 0.75) label = 'Strong';
                else if (p >= 0.6) label = 'Average';
                
                return _buildSectionResult(context, secName, '$c/$t', p, label);
              }),
            ] else ...[
              _buildSectionResult(context, 'Quant', '42/50', 0.84, 'Strong'),
              _buildSectionResult(context, 'Reasoning', '48/50', 0.96, 'Master'),
              _buildSectionResult(context, 'English', '35/50', 0.70, 'Average'),
              _buildSectionResult(context, 'Gen. Awareness', '29/50', 0.58, 'Weak'),
            ],

            const SizedBox(height: DesignSystem.padding),
            Text('Time Analysis', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: DesignSystem.gap),
            GlassCard(
              child: Column(
                children: [
                  _TimeRow(label: 'Total Time Spent', value: timeStr),
                  const Divider(color: Colors.white10),
                  _TimeRow(label: 'Avg. Time per Q', value: '${avgTimePerQ}s'),
                ],
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.share),
              label: const Text('Share Result'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: DesignSystem.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionResult(BuildContext context, String title, String score, double progress, String label) {
    return Container(
      margin: const EdgeInsets.only(bottom: DesignSystem.gap),
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(label, style: TextStyle(color: _getColor(label), fontWeight: FontWeight.bold, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.white10,
                    color: _getColor(label),
                    minHeight: 6,
                  ),
                ),
                const SizedBox(width: 12),
                Text(score, style: const TextStyle(color: Colors.white, fontSize: 14)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getColor(String label) {
    switch (label) {
      case 'Master': return DesignSystem.accent;
      case 'Strong': return DesignSystem.primary;
      case 'Average': return DesignSystem.warning;
      case 'Weak': return DesignSystem.error;
      default: return DesignSystem.primary;
    }
  }
}

class _TimeRow extends StatelessWidget {
  final String label;
  final String value;

  const _TimeRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: DesignSystem.onSurfaceVariant)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
