import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/models/profile.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// The centre tab. Until the lesson path (M2) lands, it offers one topic for
/// today in two steps: read its cards, then practise its questions.
class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  bool _loading = true;
  Topic? _topic;
  ({int cards, int questions})? _counts;
  Profile? _profile;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final service = context.read<SupabaseService>();
    setState(() => _loading = true);
    final results = await Future.wait([
      service.getLearnTopic(),
      service.getProfile().catchError((_) => null),
    ]);
    final topic = results[0] as Topic?;
    ({int cards, int questions})? counts;
    if (topic != null) {
      try {
        counts = await service.getTopicContentCounts(topic.id);
      } catch (e) {
        debugPrint('Learn: could not count topic content: $e');
      }
    }
    if (!mounted) return;
    setState(() {
      _topic = topic;
      _counts = counts;
      _profile = results[1] as Profile?;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text('Learn',
            style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 22, letterSpacing: -0.5)),
        actions: [
          if (_profile != null) ...[
            StreakFlame(days: _profile!.streakCount),
            const SizedBox(width: 12),
            XpPill(xp: _profile!.totalXp),
            const SizedBox(width: Gap.pad),
          ],
        ],
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator(color: c.accent))
          : RefreshIndicator(
              onRefresh: _load,
              color: c.accent,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(Gap.pad, 8, Gap.pad, 32),
                children: _topic == null ? _buildEmpty(c) : _buildToday(c, _topic!),
              ),
            ),
    );
  }

  List<Widget> _buildEmpty(PrepColors c) => [
        const SizedBox(height: 48),
        Icon(Icons.wifi_off_rounded, size: 44, color: c.ink3),
        const SizedBox(height: 12),
        Text("Couldn't load today's topic",
            textAlign: TextAlign.center,
            style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 6),
        Text('Pull down to try again, or pick any topic in Explore.',
            textAlign: TextAlign.center, style: TextStyle(color: c.ink2, fontSize: 14)),
        const SizedBox(height: 20),
        PressableButton(label: 'Open Explore', onPressed: () => context.go('/practice')),
      ];

  List<Widget> _buildToday(PrepColors c, Topic topic) {
    final cards = _counts?.cards;
    final questions = _counts?.questions;
    final hasQuestions = (questions ?? 0) > 0;
    return [
      Text("TODAY'S TOPIC",
          style: TextStyle(color: c.ink3, fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 1.2)),
      const SizedBox(height: 10),
      SoftCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(topic.name,
                style: TextStyle(color: c.ink, fontSize: 22, fontWeight: FontWeight.w800, height: 1.2, letterSpacing: -0.4)),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: [
              if (cards != null) Pill(label: '$cards cards', icon: Icons.style_outlined),
              if (questions != null) Pill(label: '$questions questions', icon: Icons.quiz_outlined),
            ]),
          ],
        ),
      ),
      const SizedBox(height: 20),
      _Step(
        number: 1,
        title: 'Read the cards',
        subtitle: cards == null ? 'Short visual cards on the key ideas' : '$cards short cards · about ${(cards * 0.5).ceil()} min',
        child: PressableButton(
          label: 'Start reading',
          icon: Icons.play_arrow_rounded,
          onPressed: (cards ?? 1) > 0 ? () => context.push('/practice/concepts', extra: topic) : null,
        ),
      ),
      const SizedBox(height: 12),
      _Step(
        number: 2,
        title: 'Practise',
        subtitle: questions == null
            ? 'Past-year questions on this topic'
            : hasQuestions
                ? '$questions past-year questions'
                : 'No practice questions for this topic yet',
        child: PressableButton(
          label: 'Practise questions',
          tone: PressableTone.secondary,
          onPressed: (questions ?? 1) > 0 ? () => context.push('/practice/active', extra: topic) : null,
        ),
      ),
      const SizedBox(height: 24),
      Center(
        child: TextButton(
          onPressed: () => context.go('/practice'),
          child: Text('Pick another topic in Explore',
              style: TextStyle(color: c.accent, fontWeight: FontWeight.w800)),
        ),
      ),
    ];
  }
}

class _Step extends StatelessWidget {
  final int number;
  final String title;
  final String subtitle;
  final Widget child;

  const _Step({required this.number, required this.title, required this.subtitle, required this.child});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              width: 30,
              height: 30,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: c.accentWeak, shape: BoxShape.circle),
              child: Text('$number', style: TextStyle(color: c.accent, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: TextStyle(color: c.ink, fontSize: 16, fontWeight: FontWeight.w800)),
                Text(subtitle, style: TextStyle(color: c.ink2, fontSize: 13)),
              ]),
            ),
          ]),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}
