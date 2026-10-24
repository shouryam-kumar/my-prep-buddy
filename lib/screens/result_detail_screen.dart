import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/content_cards.dart';

class ResultDetailScreen extends StatelessWidget {
  final Map<String, dynamic> args;
  const ResultDetailScreen({super.key, this.args = const {}});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;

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
      backgroundColor: c.bg,
      appBar: AppBar(
        title: Text(title, style: TextStyle(color: c.ink, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: c.ink),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(Gap.pad),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GlassCard(
              child: Column(
                children: [
                  Text('Overall Score', style: TextStyle(color: c.ink2, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text('${score.toInt()} / $total', style: TextStyle(color: c.accent, fontSize: 40, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('Accuracy: ${percentage.toStringAsFixed(1)}%', style: TextStyle(color: c.ink, fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: Gap.pad),
            
            if (sectionStats != null && sectionStats.isNotEmpty) ...[
              ...sectionStats.entries.map((entry) {
                final secName = entry.key;
                final data = entry.value as Map<String, int>;
                final cs = data['correct'] ?? 0;
                final ts = data['total'] ?? 1;
                final p = ts > 0 ? cs / ts : 0.0;
                
                String label = 'Weak';
                if (p >= 0.9) label = 'Master';
                else if (p >= 0.75) label = 'Strong';
                else if (p >= 0.6) label = 'Average';
                
                return _buildSectionResult(context, secName, '$cs/$ts', p, label);
              }),
            ] else ...[
              _buildSectionResult(context, 'Quant', '42/50', 0.84, 'Strong'),
              _buildSectionResult(context, 'Reasoning', '48/50', 0.96, 'Master'),
              _buildSectionResult(context, 'English', '35/50', 0.70, 'Average'),
              _buildSectionResult(context, 'Gen. Awareness', '29/50', 0.58, 'Weak'),
            ],

            const SizedBox(height: Gap.pad),
            Text(
              'Time Analysis', 
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: c.ink, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: Gap.gap),
            GlassCard(
              child: Column(
                children: [
                  _TimeRow(label: 'Total Time Spent', value: timeStr),
                  Divider(color: c.line),
                  _TimeRow(label: 'Avg. Time per Q', value: '${avgTimePerQ}s'),
                ],
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                final box = context.findRenderObject() as RenderBox?;
                SharePlus.instance.share(ShareParams(
                  text: 'I scored ${score.toInt()}/$total (${percentage.toStringAsFixed(0)}%) on $title in Medha.',
                  subject: title,
                  // iPad needs a point to anchor the share sheet to.
                  sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size,
                ));
              },
              icon: const Icon(Icons.share),
              label: const Text('Share Result'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: c.accent,
                foregroundColor: c.onAccent,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionResult(BuildContext context, String title, String score, double progress, String label) {
    final c = context.prep;
    return Container(
      margin: const EdgeInsets.only(bottom: Gap.gap),
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: TextStyle(color: c.ink, fontWeight: FontWeight.bold)),
                Text(label, style: TextStyle(color: _getColor(context, label), fontWeight: FontWeight.bold, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: c.bg2,
                    color: _getColor(context, label),
                    minHeight: 6,
                  ),
                ),
                const SizedBox(width: 12),
                Text(score, style: TextStyle(color: c.ink, fontSize: 14)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getColor(BuildContext context, String label) {
    final c = context.prep;
    switch (label) {
      case 'Master': return c.good;
      case 'Strong': return c.accent;
      case 'Average': return c.warn;
      case 'Weak': return c.warn;
      default: return c.accent;
    }
  }
}

class _TimeRow extends StatelessWidget {
  final String label;
  final String value;

  const _TimeRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: c.ink2)),
          Text(value, style: TextStyle(color: c.ink, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
