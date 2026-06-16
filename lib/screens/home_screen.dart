import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/models/profile.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Profile? _profile;
  Map<String, dynamic>? _stats;
  List<Map<String, dynamic>> _missions = [];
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
    
    if (mounted) {
      setState(() {
        _profile = profile;
        _stats = stats;
        _missions = missions;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: DesignSystem.background,
        body: Center(child: CircularProgressIndicator(color: DesignSystem.primary)),
      );
    }

    final userName = _profile?.fullName?.split(' ').first ?? 'Soldier';

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 8),
          child: IconButton(
            icon: const CircleAvatar(
              radius: 16,
              backgroundColor: DesignSystem.primary,
              child: Icon(Icons.person, size: 18, color: Colors.white),
            ),
            onPressed: () => context.push('/profile'),
          ),
        ),
        title: Text('Exam Prep OS', style: DesignSystem.interFont.copyWith(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                // XP Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: DesignSystem.accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: DesignSystem.accent.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.stars, color: DesignSystem.accent, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        '${_profile?.totalXp ?? 0}',
                        style: const TextStyle(color: DesignSystem.accent, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                InkWell(
                  onTap: () => context.push('/home/leaderboard'),
                  child: Row(
                    children: [
                      const Icon(Icons.local_fire_department, color: DesignSystem.warning),
                      const SizedBox(width: 4),
                      Text(
                        '${_stats?['streak'] ?? 0}',
                        style: const TextStyle(color: DesignSystem.warning, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: DesignSystem.padding),
              ],
            ),
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadDashboardData,
        color: DesignSystem.primary,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(DesignSystem.padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good morning, $userName.',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: DesignSystem.gap),
              const Text(
                'Your personalized training loop is ready.',
                style: TextStyle(color: DesignSystem.onSurfaceVariant),
              ),
              const SizedBox(height: DesignSystem.padding),

              // Gamified Active Daily Progression Banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      DesignSystem.warning.withValues(alpha: 0.15),
                      DesignSystem.warning.withValues(alpha: 0.05),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: DesignSystem.warning.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: DesignSystem.warning.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.local_fire_department_rounded, color: DesignSystem.warning, size: 28),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '${_stats?['streak'] ?? 1} Day Daily Streak Active!',
                                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(color: DesignSystem.warning, borderRadius: BorderRadius.circular(4)),
                                child: const Text(
                                  '+10 XP',
                                  style: TextStyle(color: DesignSystem.background, fontWeight: FontWeight.w900, fontSize: 9),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Complete active drills or learn rules today to shield your streak.',
                            style: TextStyle(color: Colors.white70, fontSize: 11, height: 1.3),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: DesignSystem.padding * 1.5),

              // AI Mission Card
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              const Icon(Icons.auto_awesome, color: DesignSystem.primary, size: 20),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  'AI MISSION INSIGHT',
                                  style: DesignSystem.interFont.copyWith(
                                    color: DesignSystem.primary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                    letterSpacing: 1.2,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () => context.push('/deep-focus'),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          icon: const Icon(Icons.shield, size: 14, color: DesignSystem.accent),
                          label: const Text('DEEP FOCUS', style: TextStyle(color: DesignSystem.accent, fontSize: 10, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'You have solved ${_stats?['solved'] ?? 0} questions with ${_stats?['accuracy'] ?? 0}% accuracy. Let\'s push those numbers today!',
                      style: const TextStyle(color: Colors.white, height: 1.4, fontSize: 15),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: DesignSystem.padding),
              
              // Community Hub Entry
              InkWell(
                onTap: () => context.push('/forum'),
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: DesignSystem.accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: DesignSystem.accent.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: DesignSystem.accent.withValues(alpha: 0.2), shape: BoxShape.circle),
                        child: const Icon(Icons.forum, color: DesignSystem.accent),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Community Hub', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                            SizedBox(height: 4),
                            Text('Discuss strategies and get doubts solved', style: TextStyle(color: Colors.white70, fontSize: 12)),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right, color: Colors.white54),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: DesignSystem.padding),

              // Card-Based Learning Decks Carousel
              Text('CONTINUE YOUR PROGRESS', style: DesignSystem.interFont.copyWith(color: DesignSystem.onSurfaceVariant, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.2)),
              const SizedBox(height: DesignSystem.gap),
              SizedBox(
                height: 140,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildLearningDeckCard(context, '📐 Geometry Formulas', '15 Cards • Core Swipes', DesignSystem.primary),
                    _buildLearningDeckCard(context, '🧠 Syllogism Rules', '12 Cards • Logic Bounds', DesignSystem.accent),
                    _buildLearningDeckCard(context, '📈 Sovereign Yields', '8 Cards • Stat Blocks', DesignSystem.warning),
                  ],
                ),
              ),
              const SizedBox(height: DesignSystem.padding * 1.5),

              // Today's Tasks
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('DAILY MISSIONS', style: DesignSystem.interFont.copyWith(color: DesignSystem.onSurfaceVariant, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.2)),
                  const Text('View Planner', style: TextStyle(color: DesignSystem.primary, fontSize: 12)),
                ],
              ),
              const SizedBox(height: DesignSystem.gap),
              ..._missions.map((mission) => _buildTaskCard(
                context, 
                mission['title'] as String, 
                mission['subtitle'] as String, 
                false, 
                isCritical: mission['isCritical'] as bool? ?? false,
                onTap: () {
                  if (mission['topic'] != null) {
                    context.push('/practice/active', extra: mission['topic']);
                  } else if (mission['title'] == 'Diagnostic Assessment') {
                    context.push('/diagnostic-test');
                  }
                }
              )),

              const SizedBox(height: DesignSystem.padding),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () => context.push('/home/ai-assistant'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: DesignSystem.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Consult AI Coach', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, String title, String subtitle, bool isCompleted, {bool isCritical = false, VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: DesignSystem.gap),
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        onTap: onTap,
        child: Row(
          children: [
            Icon(
              isCompleted ? Icons.check_circle : Icons.circle_outlined,
              color: isCompleted ? DesignSystem.accent : DesignSystem.onSurfaceVariant,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isCompleted ? DesignSystem.onSurfaceVariant : Colors.white,
                      fontWeight: FontWeight.bold,
                      decoration: isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  Text(subtitle, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12)),
                ],
              ),
            ),
            if (isCritical) const Icon(Icons.warning_amber_rounded, color: DesignSystem.warning, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLearningDeckCard(BuildContext context, String title, String subtitle, Color accentColor) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: DesignSystem.gap),
      child: InkWell(
        onTap: () => context.push('/practice/concepts', extra: title),
        borderRadius: BorderRadius.circular(24),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              colors: [
                accentColor.withValues(alpha: 0.25),
                DesignSystem.surface.withValues(alpha: 0.6),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: accentColor.withValues(alpha: 0.4), width: 1.5),
            boxShadow: [
              BoxShadow(color: accentColor.withValues(alpha: 0.1), blurRadius: 20, offset: const Offset(0, 8)),
            ],
          ),
          child: Stack(
            children: [
              // Massive faint background watermark graphic
              Positioned(
                right: -15,
                bottom: -10,
                child: Icon(
                  title.contains('Geometry') ? Icons.architecture : (title.contains('Syllogism') ? Icons.all_inclusive : Icons.style),
                  size: 90,
                  color: accentColor.withValues(alpha: 0.08),
                ),
              ),
              // Main structured UI text layers
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: accentColor.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.auto_awesome_mosaic, color: accentColor, size: 16),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: DesignSystem.surface,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Text(
                            'STORY DECK',
                            style: TextStyle(color: accentColor, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 0.8),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: -0.3),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 10)),
                            Row(
                              children: [
                                Text('START', style: TextStyle(color: accentColor, fontSize: 9, fontWeight: FontWeight.bold)),
                                const SizedBox(width: 2),
                                Icon(Icons.arrow_forward, color: accentColor, size: 10),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
