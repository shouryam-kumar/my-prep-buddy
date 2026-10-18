import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/models/profile.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Missions hold the topic as raw JSON (they are cached in SharedPreferences),
  // but the practice route expects a Topic.
  Topic? _missionTopic(Map<String, dynamic> mission) {
    final raw = mission['topic'];
    if (raw is Topic) return raw;
    if (raw is Map) return Topic.fromJson(Map<String, dynamic>.from(raw));
    return null;
  }

  Profile? _profile;
  Map<String, dynamic>? _stats;
  List<Map<String, dynamic>> _missions = [];
  List<Map<String, dynamic>> _revisions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  Future<void> _loadDashboardData() async {
    final service = context.read<SupabaseService>();
    final profile = await service.getProfile();
    final stats = await service.getDashboardStats();
    final missions = await service.getDailyMissions();
    final revisions = await service.getScheduledRevisionTasks();
    
    if (mounted) {
      setState(() {
        _profile = profile;
        _stats = stats;
        _missions = missions;
        _revisions = revisions;
        _isLoading = false;
      });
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

    final userName = _profile?.fullName?.split(' ').first ?? 'Soldier';
    final streakDays = _stats?['streak'] ?? 0;

    return Scaffold(
      backgroundColor: c.bg,
      appBar: MediaQuery.of(context).size.width > 850 ? null : AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Row(
          children: [
            // Graduation Cap/Prep Logo Icon
            Icon(Icons.school_rounded, color: c.accent, size: 24),
            const SizedBox(width: 8),
            Text(
              'Prep',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                fontSize: 20,
                color: c.ink,
              ),
            ),
          ],
        ),
        actions: [
          // Search Icon Button
          IconButton(
            icon: Icon(Icons.search_rounded, color: c.ink, size: 24),
            onPressed: () => context.push('/search'),
          ),
          const SizedBox(width: 2),
          // Notifications Icon Button with Badge
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                icon: Icon(Icons.notifications_none_rounded, color: c.ink, size: 24),
                onPressed: () => context.push('/notifications'),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: c.accent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 6),
          // User Avatar Button
          GestureDetector(
            onTap: () => context.push('/profile'),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: c.accent,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
            ),
          ),
          const SizedBox(width: Gap.pad),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadDashboardData,
        color: c.accent,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good morning',
                      style: TextStyle(color: c.ink3, fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Ready for today,\n$userName?',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        height: 1.15,
                        color: c.ink,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'You\'re $streakDays days on your target study pace.',
                      style: TextStyle(color: c.ink2, fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: Gap.gap),

              // Streak Banner
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
                child: GestureDetector(
                  onTap: () => context.push('/home/leaderboard'),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: prepCard(context, radius: R.card).copyWith(
                      border: Border.all(color: c.accent.withOpacity(0.3), width: 1),
                      gradient: LinearGradient(
                        colors: [c.accent.withOpacity(0.06), c.accent.withOpacity(0.01)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Row(
                      children: [
                        // Flame icon inside circle
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: c.accentWeak,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.local_fire_department_rounded, color: c.accent, size: 24),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '$streakDays-day streak',
                                    style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 16),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: c.accent,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: const Text(
                                      '+10 XP today',
                                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 9),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Finish one lesson before midnight to keep it alive.',
                                style: TextStyle(color: c.ink2, fontSize: 12.5, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Focus Quick Action Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
                child: GestureDetector(
                  onTap: () => context.push('/focus/setup'),
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: prepCard(context, radius: R.card).copyWith(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF7C3AED).withOpacity(0.08),
                          const Color(0xFF7C3AED).withOpacity(0.02),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(color: const Color(0xFF7C3AED).withOpacity(0.2), width: 1),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF7C3AED).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(R.sm),
                          ),
                          child: const Icon(Icons.psychology_rounded, color: Color(0xFF7C3AED), size: 24),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Medha Focus',
                                style: TextStyle(
                                  color: c.ink,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.1,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                'Build deep focus, one session at a time',
                                style: TextStyle(color: c.ink2, fontSize: 13, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF7C3AED),
                            borderRadius: BorderRadius.circular(R.pill),
                          ),
                          child: const Text(
                            'Start',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Today's Focus Section
              _buildSectionHeader(context, "Today's focus"),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: prepCard(context, radius: R.card),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(11),
                            decoration: BoxDecoration(
                              color: c.accentWeak,
                              borderRadius: BorderRadius.circular(R.sm),
                            ),
                            child: Icon(Icons.access_time_rounded, color: c.accent, size: 22),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _missions.isNotEmpty ? _missions[0]['title'] as String : 'Percentages & Ratios',
                                  style: TextStyle(
                                    color: c.ink,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.1,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  'A 5-card warm-up to find your level',
                                  style: TextStyle(color: c.ink2, fontSize: 13, fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: FilledButton(
                          onPressed: () {
                            final topic = _missions.isNotEmpty ? _missionTopic(_missions[0]) : null;
                            if (topic != null) {
                              context.push('/practice/active', extra: topic);
                            } else {
                              context.push('/practice');
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text('Start warm-up'),
                              const SizedBox(width: 6),
                              Icon(Icons.arrow_forward, size: 16, color: c.surface),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Pick Up Where You Left Off Decks
              _buildSectionHeader(
                context, 
                "Pick up where you left off",
                actionText: "See all",
                onAction: () => context.push('/practice'),
              ),
              SizedBox(
                height: 154,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
                  children: [
                    _buildDeckCard(
                      context, 
                      'Percentages', 
                      '18 of 40 cards mastered', 
                      0.45, 
                      'Quant', 
                      kDeckQuant, 
                      Icons.menu_book_rounded,
                    ),
                    _buildDeckCard(
                      context, 
                      'Coding–Decoding', 
                      '9 of 30 cards mastered', 
                      0.30, 
                      'Reasoning', 
                      kDeckReasoning, 
                      Icons.grid_3x3_rounded,
                    ),
                    _buildDeckCard(
                      context, 
                      'Vocabulary', 
                      '52 of 120 cards mastered', 
                      0.43, 
                      'English', 
                      kDeckEnglish, 
                      Icons.bookmark_added_rounded,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Spaced Repetition Review Queue Tracker
              _buildReviewQueueTracker(context),
              if (_revisions.isNotEmpty) const SizedBox(height: 24),

              // Daily Goals / Missions
              _buildSectionHeader(
                context, 
                "Today's goals",
                actionText: "See plan",
                onAction: () => context.push('/planner'),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
                child: Container(
                  decoration: prepCard(context, radius: R.card),
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _missions.length,
                    separatorBuilder: (context, index) => Divider(height: 1, color: c.line),
                    itemBuilder: (context, index) {
                      final mission = _missions[index];
                      final isCompleted = index == 0; // Simulate first task completed to match prototype
                      return _buildTaskRow(
                        context,
                        mission['title'] as String,
                        mission['subtitle'] as String,
                        isCompleted,
                        onTap: () {
                          final topic = _missionTopic(mission);
                          if (topic != null) {
                            context.push('/practice/active', extra: topic);
                          } else if (mission['title'] == 'Diagnostic Assessment') {
                            context.push('/diagnostic-test');
                          }
                        },
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // From the Community Teaser Post
              _buildSectionHeader(
                context, 
                "From the community",
                actionText: "Open",
                onAction: () => context.push('/forum'),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
                child: GestureDetector(
                  onTap: () => context.push('/forum'),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: prepCard(context, radius: R.card),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 14,
                              backgroundColor: c.accent,
                              child: const Text('A', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  RichText(
                                    text: TextSpan(
                                      text: 'Aditya R. ',
                                      style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 13.5),
                                      children: [
                                        TextSpan(
                                          text: '· Lvl 5',
                                          style: TextStyle(color: c.accent, fontWeight: FontWeight.w800),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    'asked 2h ago · Quant',
                                    style: TextStyle(color: c.ink3, fontSize: 11, fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Best strategy for Quant in the final 30 days before CGL?',
                          style: TextStyle(
                            color: c.ink,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.1,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(Icons.arrow_upward, size: 14, color: c.ink3),
                            const SizedBox(width: 3),
                            Text('24', style: TextStyle(color: c.ink3, fontSize: 12, fontWeight: FontWeight.bold)),
                            const SizedBox(width: 14),
                            Text('18 replies', style: TextStyle(color: c.ink3, fontSize: 12, fontWeight: FontWeight.bold)),
                            const Spacer(),
                            Text(
                              'Join in →',
                              style: TextStyle(color: c.accent, fontSize: 12.5, fontWeight: FontWeight.w800),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),

              // Consult Coach Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton(
                    onPressed: () => context.push('/home/ai-assistant'),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.auto_awesome, size: 18, color: c.ink),
                        const SizedBox(width: 8),
                        const Text('Consult AI Coach'),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, {String? actionText, VoidCallback? onAction}) {
    final c = context.prep;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Gap.pad, 0, Gap.pad, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title.toUpperCase(),
            style: TextStyle(
              color: c.ink3,
              fontWeight: FontWeight.w800,
              fontSize: 11,
              letterSpacing: 1.1,
            ),
          ),
          if (actionText != null && onAction != null)
            GestureDetector(
              onTap: onAction,
              child: Text(
                actionText,
                style: TextStyle(
                  color: c.accent,
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDeckCard(
    BuildContext context, 
    String title, 
    String meta, 
    double progress, 
    String tag, 
    List<Color> gradient, 
    IconData icon,
  ) {
    final c = context.prep;
    return GestureDetector(
      onTap: () => context.push('/practice/concepts', extra: title),
      child: Container(
        width: 190,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(R.card),
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: Theme.of(context).brightness == Brightness.dark ? kCardShadowDark : kCardShadowLight,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top tag + icon
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: Colors.white.withOpacity(0.85), size: 18),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(R.pill),
                  ),
                  child: Text(
                    tag,
                    style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
            const Spacer(),
            // Title + progress text + progress bar
            Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 15.5, fontWeight: FontWeight.w800, letterSpacing: -0.2),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              meta,
              style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.white.withOpacity(0.2),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                minHeight: 5,
              ),
            ),
            const SizedBox(height: 8),
            // "Continue" label
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Continue',
                  style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 11, fontWeight: FontWeight.w800),
                ),
                const SizedBox(width: 2),
                Icon(Icons.arrow_forward, size: 12, color: Colors.white.withOpacity(0.9)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskRow(BuildContext context, String title, String subtitle, bool isCompleted, {VoidCallback? onTap}) {
    final c = context.prep;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Check indicator circle
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isCompleted ? c.good : c.lineStrong,
                  width: 2,
                ),
                color: isCompleted ? c.good : Colors.transparent,
              ),
              child: isCompleted
                  ? const Icon(Icons.check, size: 12, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isCompleted ? c.ink3 : c.ink,
                      fontWeight: FontWeight.w800,
                      fontSize: 14.5,
                      decoration: isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(color: c.ink3, fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            if (!isCompleted)
              Icon(Icons.chevron_right, size: 18, color: c.ink3),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewQueueTracker(BuildContext context) {
    final c = context.prep;
    if (_revisions.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
      child: _ReviewQueuePulse(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: prepCard(context, radius: R.card).copyWith(
            border: Border.all(color: c.accent.withOpacity(0.4), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: c.accent.withOpacity(0.08),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: c.accentWeak,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.alarm_on_rounded, color: c.accent, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Review Queue',
                      style: TextStyle(
                        color: c.ink,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_revisions.length} concepts are decaying! Review now to lock them in memory.',
                      style: TextStyle(
                        color: c.ink2,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: () => context.push('/home/revision'),
                style: FilledButton.styleFrom(
                  backgroundColor: c.accent,
                  foregroundColor: c.bg,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Review'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReviewQueuePulse extends StatefulWidget {
  final Widget child;
  const _ReviewQueuePulse({required this.child});

  @override
  State<_ReviewQueuePulse> createState() => _ReviewQueuePulseState();
}

class _ReviewQueuePulseState extends State<_ReviewQueuePulse> {
  double _scale = 1.0;
  
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: _scale == 1.0 ? 0.98 : 1.0, end: _scale),
      duration: const Duration(milliseconds: 1200),
      curve: Curves.easeInOut,
      onEnd: () {
        setState(() {
          _scale = _scale == 1.0 ? 0.98 : 1.0;
        });
      },
      builder: (context, val, child) {
        return Transform.scale(scale: val, child: widget.child);
      },
    );
  }
}
