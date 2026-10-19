import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/learn/learn_repository.dart';
import 'package:exam_prep_os/learn/lesson_engine.dart';
import 'package:exam_prep_os/models/profile.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// What the lesson route needs to play one lesson.
class LessonArgs {
  final LearnUnit unit;
  final int lessonIndex;
  final String courseName;
  const LessonArgs({required this.unit, required this.lessonIndex, required this.courseName});
}

/// The Learn tab: a course path. The path suggests the next lesson but never
/// locks units (owner decision): any unit can be opened from the list.
/// Lessons inside a unit are taken in order.
class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  final _repo = LearnRepository();
  bool _loading = true;
  String? _error;
  List<CourseSummary> _courses = [];
  LearnCourse? _course;
  int _focused = 0;
  List<LessonCard>? _focusedCards;
  Profile? _profile;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load({String? courseId}) async {
    final service = context.read<SupabaseService>();
    setState(() {
      _loading = _course == null;
      _error = null;
    });
    // Paint the saved path at once (instant offline), then refresh it.
    if (_course == null) await _loadSaved(courseId);
    try {
      final profileFuture = service.getProfile().catchError((_) => null);
      _courses = await _repo.courses();
      if (_courses.isEmpty) throw 'No courses with cards';
      final wanted = courseId ?? await _repo.selectedCourseId();
      final summary = _courses.firstWhere((c) => c.id == wanted, orElse: () => _courses.first);
      final course = await _repo.loadCourse(summary);
      final profile = await profileFuture;
      if (!mounted) return;
      setState(() {
        _course = course;
        _profile = profile;
        _focused = course.suggestedUnit;
        _loading = false;
      });
      _loadFocusedCards();
    } catch (e) {
      debugPrint('Learn path failed to load: $e');
      if (!mounted) return;
      setState(() {
        _loading = false;
        // With a saved path on screen, a failed refresh changes nothing.
        if (_course == null) _error = "Couldn't load your path. Check your connection and pull down to retry.";
      });
    }
  }

  Future<void> _loadSaved(String? courseId) async {
    try {
      final courses = await _repo.courses(cachedOnly: true);
      final wanted = courseId ?? await _repo.selectedCourseId();
      final summary = courses.firstWhere((c) => c.id == wanted, orElse: () => courses.first);
      final course = await _repo.loadCourse(summary, cachedOnly: true);
      if (!mounted) return;
      setState(() {
        _courses = courses;
        _course = course;
        _focused = course.suggestedUnit;
        _loading = false;
      });
      _loadFocusedCards();
    } catch (_) {
      // Nothing saved yet: the network load below shows the spinner.
    }
  }

  Future<void> _loadFocusedCards() async {
    final unit = _course?.units.elementAtOrNull(_focused);
    if (unit == null) return;
    setState(() => _focusedCards = null);
    try {
      final cards = await _repo.unitCards(unit.topicId);
      if (mounted && _course?.units.elementAtOrNull(_focused)?.topicId == unit.topicId) {
        setState(() => _focusedCards = cards);
        _precacheNextLesson(unit, cards);
      }
    } catch (_) {
      // Preview text is optional; the lesson screen reports real failures.
    }
  }

  /// Downloads the next lesson's images to disk so it also works offline.
  void _precacheNextLesson(LearnUnit unit, List<LessonCard> cards) {
    final lessons = LessonEngine.splitIntoLessons(cards);
    if (lessons.isEmpty) return;
    final next = lessons[unit.isDone ? 0 : unit.nextLesson.clamp(0, lessons.length - 1)];
    for (final card in next) {
      final path = card.imageUrl;
      if (path == null || path.isEmpty) continue;
      precacheImage(CachedNetworkImageProvider(capsuleImageUrl(path)), context).catchError((_) {});
    }
  }

  void _focus(int index) {
    setState(() => _focused = index);
    _loadFocusedCards();
  }

  Future<void> _startLesson(LearnUnit unit, int lessonIndex) async {
    await context.push('/learn/lesson',
        extra: LessonArgs(unit: unit, lessonIndex: lessonIndex, courseName: _course!.name));
    if (mounted) _load(courseId: _course?.id); // progress, XP and streak may have changed
  }

  void _pickCourse() {
    final c = context.prep;
    showModalBottomSheet(
      context: context,
      backgroundColor: c.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Text('Choose a course', style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 17)),
            const SizedBox(height: 8),
            for (final course in _courses)
              ListTile(
                leading: _CourseBadge(name: course.name, size: 32),
                title: Text(course.name, style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
                trailing: course.id == _course?.id ? Icon(Icons.check_rounded, color: c.accent) : null,
                onTap: () {
                  Navigator.pop(sheetContext);
                  _repo.selectCourse(course.id);
                  setState(() => _course = null);
                  _load(courseId: course.id);
                },
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: c.bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: Gap.pad,
        title: _course == null
            ? Text('Learn', style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 22))
            : InkWell(
                onTap: _pickCourse,
                borderRadius: BorderRadius.circular(R.pill),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(12, 6, 8, 6),
                  decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(R.pill), border: Border.all(color: c.line)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Flexible(
                      child: Text(_course!.name,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 16)),
                    ),
                    Icon(Icons.expand_more_rounded, color: c.ink2),
                  ]),
                ),
              ),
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
              onRefresh: () => _load(courseId: _course?.id),
              color: c.accent,
              child: _course == null ? _buildError(c) : _buildPath(c, _course!),
            ),
    );
  }

  Widget _buildError(PrepColors c) => ListView(
        padding: const EdgeInsets.all(Gap.pad),
        children: [
          const SizedBox(height: 60),
          Icon(Icons.wifi_off_rounded, size: 44, color: c.ink3),
          const SizedBox(height: 12),
          Text(_error ?? '', textAlign: TextAlign.center, style: TextStyle(color: c.ink2, fontSize: 14.5)),
        ],
      );

  Widget _buildPath(PrepColors c, LearnCourse course) {
    final focused = course.units.elementAtOrNull(_focused);
    String? lastSection;
    return ListView(
      padding: const EdgeInsets.fromLTRB(Gap.pad, 4, Gap.pad, 32),
      children: [
        _CourseHeader(course: course, suggested: course.suggestedUnit),
        const SizedBox(height: 18),
        if (focused != null)
          _UnitTimeline(
            unit: focused,
            unitNumber: _focused + 1,
            cards: _focusedCards,
            isSuggested: _focused == course.suggestedUnit,
            onStart: (i) => _startLesson(focused, i),
          ),
        const SizedBox(height: 24),
        Text('ALL UNITS',
            style: TextStyle(color: c.ink3, fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 1.2)),
        const SizedBox(height: 4),
        Text('Every unit is open. Tap one to learn it next.', style: TextStyle(color: c.ink2, fontSize: 13)),
        const SizedBox(height: 10),
        for (var i = 0; i < course.units.length; i++) ...[
          if (course.units[i].sectionName != null && course.units[i].sectionName != lastSection) ...[
            Padding(
              padding: const EdgeInsets.only(top: 14, bottom: 6),
              child: Text((lastSection = course.units[i].sectionName)!,
                  style: TextStyle(color: c.ink2, fontWeight: FontWeight.w800, fontSize: 13)),
            ),
          ],
          _UnitRow(
            unit: course.units[i],
            number: i + 1,
            selected: i == _focused,
            onTap: () => _focus(i),
          ),
        ],
      ],
    );
  }
}

Color _courseColor(PrepColors c, String name) {
  final n = name.toLowerCase();
  if (n.contains('geograph')) return c.geo;
  if (n.contains('polity')) return c.pol;
  if (n.contains('histor')) return c.his;
  if (n.contains('econom')) return c.eco;
  return c.accent;
}

class _CourseBadge extends StatelessWidget {
  final String name;
  final double size;
  const _CourseBadge({required this.name, this.size = 40});

  @override
  Widget build(BuildContext context) {
    final color = _courseColor(context.prep, name);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(size * 0.3)),
      child: Text(name.isEmpty ? '?' : name.replaceFirst('Indian ', '')[0],
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: size * 0.45)),
    );
  }
}

class _CourseHeader extends StatelessWidget {
  final LearnCourse course;
  final int suggested;
  const _CourseHeader({required this.course, required this.suggested});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final color = _courseColor(c, course.name);
    final left = course.lessonCount - course.lessonsDone;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(R.card),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color, Color.lerp(color, c.accent, 0.45)!],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('COURSE · SSC CGL ${course.name.toUpperCase()}',
              style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontWeight: FontWeight.w800, fontSize: 11, letterSpacing: 1)),
          const SizedBox(height: 6),
          Text('Unit ${suggested + 1} of ${course.units.length}',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 22)),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(R.pill),
            child: LinearProgressIndicator(
              value: course.progress,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.3),
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Row(children: [
            Text('${(course.progress * 100).round()}% complete',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
            const Spacer(),
            Text('$left lessons left',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontWeight: FontWeight.w700, fontSize: 13)),
          ]),
        ],
      ),
    );
  }
}

/// The focused unit as a vertical timeline of its lessons.
class _UnitTimeline extends StatelessWidget {
  final LearnUnit unit;
  final int unitNumber;
  final List<LessonCard>? cards;
  final bool isSuggested;
  final void Function(int lessonIndex) onStart;

  const _UnitTimeline({
    required this.unit,
    required this.unitNumber,
    required this.cards,
    required this.isSuggested,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final lessons = cards == null ? null : LessonEngine.splitIntoLessons(cards!);
    final next = unit.isDone ? -1 : unit.nextLesson;
    return SoftCard(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(
              child: Text('Unit $unitNumber · ${unit.name}',
                  style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 16.5, height: 1.25)),
            ),
            const SizedBox(width: 8),
            Pill(
              label: unit.isDone ? 'Done' : (isSuggested ? 'Up next' : '${unit.lessonsDone}/${unit.lessonCount}'),
              tone: unit.isDone ? PillTone.good : PillTone.accent,
            ),
          ]),
          if (unit.sectionName != null) ...[
            const SizedBox(height: 2),
            Text(unit.sectionName!, style: TextStyle(color: c.ink3, fontSize: 12.5, fontWeight: FontWeight.w600)),
          ],
          const SizedBox(height: 12),
          for (var i = 0; i < unit.lessonCount; i++)
            _LessonNode(
              index: i,
              isLast: i == unit.lessonCount - 1,
              stars: unit.stars[i],
              isNext: i == next,
              preview: lessons == null || i >= lessons.length ? null : lessons[i].map((c) => c.title).take(3).join(', '),
              cardCount: lessons == null || i >= lessons.length ? null : lessons[i].length,
              onStart: () => onStart(i),
              canReplay: unit.stars.containsKey(i),
            ),
        ],
      ),
    );
  }
}

class _LessonNode extends StatefulWidget {
  final int index;
  final bool isLast;
  final int? stars;
  final bool isNext;
  final bool canReplay;
  final String? preview;
  final int? cardCount;
  final VoidCallback onStart;

  const _LessonNode({
    required this.index,
    required this.isLast,
    required this.stars,
    required this.isNext,
    required this.canReplay,
    required this.preview,
    required this.cardCount,
    required this.onStart,
  });

  @override
  State<_LessonNode> createState() => _LessonNodeState();
}

class _LessonNodeState extends State<_LessonNode> with SingleTickerProviderStateMixin {
  late final AnimationController _breathe =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 2200));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.isNext && !Motion.reduced(context)) {
      _breathe.repeat(reverse: true);
    } else {
      _breathe.stop();
    }
  }

  @override
  void dispose() {
    _breathe.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final done = widget.stars != null;
    final Widget node = AnimatedBuilder(
      animation: _breathe,
      builder: (context, child) => Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: done ? c.good : (widget.isNext ? c.accent : c.surface2),
          border: done || widget.isNext ? null : Border.all(color: c.lineStrong, width: 2),
          boxShadow: widget.isNext
              ? [BoxShadow(color: c.accent.withValues(alpha: 0.25), spreadRadius: 4 + 4 * _breathe.value)]
              : null,
        ),
        child: child,
      ),
      child: done
          ? const Icon(Icons.check_rounded, color: Colors.white, size: 20)
          : Text('${widget.index + 1}',
              style: TextStyle(color: widget.isNext ? c.onAccent : c.ink3, fontWeight: FontWeight.w800)),
    );

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 36,
            child: Column(children: [
              node,
              if (!widget.isLast)
                Expanded(child: Container(width: 3, margin: const EdgeInsets.symmetric(vertical: 4), color: done ? c.good : c.line)),
            ]),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 6, bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Text('Lesson ${widget.index + 1}',
                        style: TextStyle(
                            color: done || widget.isNext ? c.ink : c.ink2, fontWeight: FontWeight.w800, fontSize: 15)),
                    if (done) ...[
                      const SizedBox(width: 8),
                      Text('★' * widget.stars! + '☆' * (3 - widget.stars!),
                          style: TextStyle(color: c.xpInk, fontWeight: FontWeight.w800)),
                    ],
                  ]),
                  if (widget.preview != null)
                    Text(
                      '${widget.cardCount} cards · ${widget.preview}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: c.ink2, fontSize: 13),
                    ),
                  if (widget.isNext) ...[
                    const SizedBox(height: 10),
                    PressableButton(
                      label: done ? 'Practise again' : 'Start lesson',
                      icon: Icons.play_arrow_rounded,
                      onPressed: widget.onStart,
                    ),
                  ] else if (widget.canReplay) ...[
                    TextButton(
                      style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(0, 32)),
                      onPressed: widget.onStart,
                      child: Text('Practise again', style: TextStyle(color: c.accent, fontWeight: FontWeight.w800)),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UnitRow extends StatelessWidget {
  final LearnUnit unit;
  final int number;
  final bool selected;
  final VoidCallback onTap;

  const _UnitRow({required this.unit, required this.number, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final started = unit.lessonsDone > 0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: selected ? c.accentWeak : c.surface,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(children: [
              SizedBox(
                width: 30,
                height: 30,
                child: unit.isDone
                    ? CircleAvatar(backgroundColor: c.good, child: const Icon(Icons.check_rounded, color: Colors.white, size: 18))
                    : started
                        ? CircularProgressIndicator(
                            value: unit.lessonsDone / unit.lessonCount,
                            strokeWidth: 4,
                            backgroundColor: c.line,
                            color: c.accent,
                          )
                        : CircleAvatar(
                            backgroundColor: c.bg2,
                            child: Text('$number', style: TextStyle(color: c.ink2, fontWeight: FontWeight.w800, fontSize: 12)),
                          ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(unit.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, fontSize: 14.5)),
              ),
              const SizedBox(width: 8),
              Text('${unit.lessonsDone}/${unit.lessonCount}',
                  style: TextStyle(color: c.ink3, fontWeight: FontWeight.w700, fontSize: 12.5)),
            ]),
          ),
        ),
      ),
    );
  }
}
