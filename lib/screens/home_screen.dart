import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/learn/course_style.dart';
import 'package:exam_prep_os/learn/feed_builder.dart';
import 'package:exam_prep_os/learn/feed_repository.dart';
import 'package:exam_prep_os/learn/learn_repository.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';
import 'package:exam_prep_os/learn/revision_store.dart';
import 'package:exam_prep_os/screens/feed/feed_posts.dart';
import 'package:exam_prep_os/screens/feed/story_screen.dart';
import 'package:exam_prep_os/screens/learn_screen.dart';
import 'package:exam_prep_os/services/streak_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// Home (E5): a fixed top bar, a stories rail, then the feed: today's lesson
/// pinned, card and quiz posts in a fixed rhythm, and a clear end.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _feedRepo = FeedRepository();
  final _learn = LearnRepository();
  FeedData? _feed;
  Map<String, CardMemory> _memory = const {};
  List<CourseSummary> _courses = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    // Saved feed first (instant, works offline), then a fresh one.
    if (_feed == null) {
      try {
        final saved = await _feedRepo.load(cachedOnly: true);
        if (mounted && saved.items.isNotEmpty) await _show(saved);
      } catch (_) {}
      try {
        final courses = await _learn.courses(cachedOnly: true);
        if (mounted) setState(() => _courses = courses);
      } catch (_) {}
    }
    try {
      final fresh = await _feedRepo.load();
      if (mounted) await _show(fresh);
    } catch (e) {
      debugPrint('Feed failed to load: $e');
      if (mounted) setState(() => _loading = false);
    }
    try {
      final courses = await _learn.courses();
      if (mounted) setState(() => _courses = courses);
    } catch (_) {}
  }

  Future<void> _refresh() async {
    await Future.wait([_load(), context.read<StreakService>().sync()]);
  }

  Future<void> _show(FeedData data) async {
    final memory = await RevisionStore.instance.all();
    if (!mounted) return;
    setState(() {
      _feed = data;
      _memory = memory;
      _loading = false;
    });
  }

  List<FeedCard> get _feedCards => [
        ...?_feed?.dueCards,
        for (final item in _feed?.items ?? const <FeedItem>[])
          if (item is CardPost) item.card else if (item is QuizPost) item.card,
      ];

  void _startPinned() {
    final p = _feed?.pinned;
    if (p == null) return;
    context
        .push('/learn/lesson', extra: LessonArgs(unit: p.unit, lessonIndex: p.lessonIndex, courseName: p.courseName))
        .then((_) => _load());
  }

  Future<void> _openCourseStory(CourseSummary course) async {
    try {
      final loaded = await _learn.loadCourse(course, cachedOnly: false);
      final unit = loaded.units[loaded.suggestedUnit];
      final cards = await _learn.unitCards(unit.topicId);
      final lessons = LessonEngine.splitIntoLessons(cards);
      final pick = lessons.isEmpty ? cards : lessons[unit.isDone ? 0 : unit.nextLesson];
      if (!mounted || pick.isEmpty) return;
      context.push('/home/story',
          extra: StoryArgs(
            title: '${course.name} · ${unit.name}',
            cards: [
              for (final card in pick)
                FeedCard(card: card, topicId: unit.topicId, topicName: unit.name, course: course.name),
            ],
          ));
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Couldn't open this story offline yet. Open it once online.")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final streak = context.watch<StreakService>().state;
    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: c.bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: Gap.pad,
        title: Text.rich(TextSpan(children: [
          TextSpan(text: 'medha', style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 25, letterSpacing: -1)),
          TextSpan(text: '.', style: TextStyle(color: c.flame, fontWeight: FontWeight.w800, fontSize: 25)),
        ])),
        actions: [
          StreakFlame(days: streak.streak),
          const SizedBox(width: 12),
          XpPill(xp: streak.totalXp),
          const SizedBox(width: 10),
          _GoalRing(done: streak.activeToday),
          const SizedBox(width: Gap.pad),
        ],
        bottom: PreferredSize(preferredSize: const Size.fromHeight(1), child: Divider(height: 1, color: c.line)),
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        color: c.accent,
        child: _loading && _feed == null
            ? ListView(children: [
                const SizedBox(height: 120),
                Center(child: CircularProgressIndicator(color: c.accent)),
              ])
            : ListView(
                padding: const EdgeInsets.only(bottom: 24),
                children: [
                  _StoriesRail(
                    dueCount: _feed?.dueCount ?? 0,
                    courses: _courses,
                    onDue: () => context
                        .push('/home/story', extra: StoryArgs(title: 'Due today', cards: _feed!.dueCards))
                        .then((_) => _load()),
                    onDash: () => context.push('/home/dash', extra: _feedCards),
                    onCourse: _openCourseStory,
                  ),
                  if (streak.atRisk || streak.freezeUsedYesterday)
                    const Padding(
                      padding: EdgeInsets.fromLTRB(Gap.pad, 0, Gap.pad, 14),
                      child: StreakCard(),
                    ),
                  if (_feed?.pinned != null) TodayLessonCard(lesson: _feed!.pinned!, onStart: _startPinned),
                  if ((_feed?.items ?? const []).isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(Gap.pad),
                      child: Text("Your feed fills up as you learn. Start today's lesson in Learn.",
                          textAlign: TextAlign.center, style: TextStyle(color: c.ink2)),
                    ),
                  for (final item in _feed?.items ?? const <FeedItem>[])
                    switch (item) {
                      CardPost p => CardPostView(
                          key: ValueKey('card-${p.card.card.id}'),
                          post: p,
                          saved: _memory[p.card.card.id]?.saved ?? false,
                        ),
                      QuizPost q => QuizPostView(key: ValueKey('quiz-${q.card.card.id}'), post: q),
                      LeagueNudgePost _ => const LeagueNudgeView(),
                      CaughtUpPost _ => CaughtUpView(pinned: _feed?.pinned),
                    },
                ],
              ),
      ),
    );
  }
}

/// Filled when today counts towards the streak.
class _GoalRing extends StatelessWidget {
  final bool done;
  const _GoalRing({required this.done});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Tooltip(
      message: done ? "Today's goal done" : "Today's goal: one lesson",
      child: SizedBox(
        width: 28,
        height: 28,
        child: Stack(alignment: Alignment.center, children: [
          CircularProgressIndicator(value: done ? 1 : 0, strokeWidth: 3, color: c.good, backgroundColor: c.line),
          Icon(done ? Icons.check_rounded : Icons.flag_outlined, size: 14, color: done ? c.good : c.ink3),
        ]),
      ),
    );
  }
}

class _StoriesRail extends StatelessWidget {
  final int dueCount;
  final List<CourseSummary> courses;
  final VoidCallback onDue;
  final VoidCallback onDash;
  final void Function(CourseSummary) onCourse;

  const _StoriesRail({
    required this.dueCount,
    required this.courses,
    required this.onDue,
    required this.onDash,
    required this.onCourse,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    // Captions under the circles: allow some growth with the font size, then
    // let them ellipsize.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.15,
      child: SizedBox(
        height: 108,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(Gap.pad - 4, 12, Gap.pad, 8),
          children: [
            _Story(
              label: 'Due today',
              ring: dueCount > 0 ? [c.accent, c.accent] : [c.line, c.line],
              onTap: dueCount > 0 ? onDue : null,
              child: Text('$dueCount',
                  style: TextStyle(color: dueCount > 0 ? c.accent : c.ink3, fontWeight: FontWeight.w800, fontSize: 18)),
            ),
            _Story(
              label: '90-sec dash',
              ring: [c.flame, c.xp, c.accent],
              onTap: onDash,
              child: Icon(Icons.bolt_rounded, color: c.xp, size: 28),
            ),
            for (final course in courses)
              _Story(
                label: course.name.replaceFirst('Indian ', ''),
                ring: [courseColor(c, course.name), courseColor(c, course.name)],
                onTap: () => onCourse(course),
                child: Text(courseInitial(course.name),
                    style: TextStyle(color: courseColor(c, course.name), fontWeight: FontWeight.w800, fontSize: 20)),
              ),
            _Story(
              label: 'Focus',
              ring: [c.line, c.line],
              onTap: () => context.push('/focus/setup'),
              child: Icon(Icons.psychology_rounded, color: c.accent),
            ),
            _Story(
              label: 'Coach',
              ring: [c.line, c.line],
              onTap: () => context.push('/home/ai-assistant'),
              child: Icon(Icons.auto_awesome, color: c.accent),
            ),
          ],
        ),
      ),
    );
  }
}

class _Story extends StatelessWidget {
  final String label;
  final List<Color> ring;
  final Widget child;
  final VoidCallback? onTap;
  const _Story({required this.label, required this.ring, required this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: SizedBox(
          width: 66,
          child: Column(children: [
            Container(
              width: 60,
              height: 60,
              padding: const EdgeInsets.all(2.5),
              decoration: BoxDecoration(shape: BoxShape.circle, gradient: SweepGradient(colors: [...ring, ring.first])),
              child: Container(
                decoration: BoxDecoration(shape: BoxShape.circle, color: c.surface, border: Border.all(color: c.bg, width: 2.5)),
                alignment: Alignment.center,
                child: child,
              ),
            ),
            const SizedBox(height: 5),
            Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: c.ink2, fontSize: 11.5, fontWeight: FontWeight.w600)),
          ]),
        ),
      ),
    );
  }
}
