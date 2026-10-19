import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/learn/course_style.dart';
import 'package:exam_prep_os/learn/explore_repository.dart';
import 'package:exam_prep_os/learn/learn_repository.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// Explore (E5): search on top, subject chips, then each subject's topics as
/// a strict 3-column grid of illustrated tiles.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _repo = ExploreRepository();
  List<ExploreNode> _subjects = const [];
  String? _selectedId;
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (_subjects.isEmpty) {
      try {
        _show(await _repo.subjects(cachedOnly: true));
      } catch (_) {}
    }
    try {
      _show(await _repo.subjects());
    } catch (e) {
      debugPrint('Explore failed to load: $e');
      if (mounted) setState(() => _failed = _subjects.isEmpty);
    }
    if (mounted) setState(() => _loading = false);
  }

  void _show(List<ExploreNode> subjects) {
    if (!mounted || subjects.isEmpty) return;
    setState(() {
      // GA & GS first: it is the subject the Learn path teaches.
      _subjects = [...subjects.where((s) => s.name.contains('GA')), ...subjects.where((s) => !s.name.contains('GA'))];
      _failed = false;
      _loading = false;
      if (_selectedId == null || !subjects.any((s) => s.id == _selectedId)) _selectedId = _subjects.first.id;
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final selected = _subjects.where((s) => s.id == _selectedId).firstOrNull;
    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: c.bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: Gap.pad,
        title: Text('Explore', style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 22)),
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        color: c.accent,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            const _SearchField(),
            if (_subjects.isNotEmpty)
              SizedBox(
                height: 52,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.fromLTRB(Gap.pad, 8, Gap.pad, 6),
                  children: [
                    for (final s in _subjects)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: _Chip(
                          label: _subjectLabel(s.name),
                          selected: s.id == _selectedId,
                          onTap: () => setState(() => _selectedId = s.id),
                        ),
                      ),
                  ],
                ),
              ),
            if (_loading && _subjects.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 120),
                child: Center(child: CircularProgressIndicator(color: c.accent)),
              )
            else if (_failed)
              Padding(
                padding: const EdgeInsets.all(32),
                child: Text("Couldn't load topics. Pull down to try again.",
                    textAlign: TextAlign.center, style: TextStyle(color: c.ink2)),
              )
            else if (selected != null)
              _NodeBody(key: ValueKey(selected.id), node: selected, preview: true),
          ],
        ),
      ),
    );
  }

  static String _subjectLabel(String name) => switch (name) {
        'Quantitative Aptitude' => 'Quant',
        'Logical Reasoning' => 'Reasoning',
        'English Language' => 'English',
        _ => name,
      };
}

/// A topic's own page: the grid of what is inside it.
class ExploreTopicScreen extends StatelessWidget {
  final ExploreNode node;
  const ExploreTopicScreen({super.key, required this.node});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: c.bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(node.name, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 19)),
      ),
      body: ListView(
        padding: const EdgeInsets.only(top: 4, bottom: 24),
        children: [_NodeBody(node: node)],
      ),
    );
  }
}

/// The children of [node] that have sub-topics become titled sections, each
/// a grid of their own children; the rest share one grid at the top.
class _NodeBody extends StatefulWidget {
  final ExploreNode node;
  /// On the Explore root, sections show their first two rows; "Open" shows all.
  final bool preview;
  const _NodeBody({super.key, required this.node, this.preview = false});

  @override
  State<_NodeBody> createState() => _NodeBodyState();
}

class _NodeBodyState extends State<_NodeBody> {
  Map<String, double> _perf = const {};

  static bool _hasContent(ExploreNode n) => n.totalCards + n.totalQuestions > 0;

  List<ExploreNode> get _children => widget.node.isLeaf ? [widget.node] : widget.node.children.where(_hasContent).toList();

  @override
  void initState() {
    super.initState();
    _loadPerformance();
  }

  Future<void> _loadPerformance() async {
    final ids = <String>[
      for (final child in _children) ...[child.id, for (final g in child.children) g.id],
    ];
    if (ids.isEmpty) return;
    try {
      final perf = await context.read<SupabaseService>().getPerformanceForTopics(ids);
      if (mounted) setState(() => _perf = perf);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final loose = _children.where((n) => n.isLeaf).toList();
    final sections = _children.where((n) => !n.isLeaf).toList();
    final tint = courseColor(c, widget.node.name);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (loose.isNotEmpty) ...[
        _SectionHeader(title: widget.node.isLeaf ? 'Topic' : '${loose.length} topics'),
        _Grid(nodes: loose, perf: _perf, tint: tint),
      ],
      for (final section in sections) ...[
        _SectionHeader(
          title: section.name,
          count: section.children.where(_hasContent).length,
          onSeeAll: () => context.push('/practice/explore', extra: section),
        ),
        _Grid(
          nodes: [
            for (final (i, n) in section.children.where(_hasContent).indexed)
              if (!widget.preview || i < 6) n,
          ],
          perf: _perf,
          tint: courseColor(c, section.name) == c.accent ? tint : courseColor(c, section.name),
        ),
      ],
    ]);
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final int? count;
  final VoidCallback? onSeeAll;
  const _SectionHeader({required this.title, this.count, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Gap.pad, 18, 8, 8),
      child: Row(children: [
        Expanded(
          child: Text.rich(
            TextSpan(children: [
              TextSpan(text: title, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 17)),
              if (count != null) TextSpan(text: '  $count', style: TextStyle(color: c.ink3, fontWeight: FontWeight.w700, fontSize: 14)),
            ]),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (onSeeAll != null)
          TextButton(
            onPressed: onSeeAll,
            child: Text('Open', style: TextStyle(color: c.accent, fontWeight: FontWeight.w800)),
          ),
      ]),
    );
  }
}

/// Strict three columns; a short last row keeps empty slots.
class _Grid extends StatelessWidget {
  final List<ExploreNode> nodes;
  final Map<String, double> perf;
  final Color tint;
  const _Grid({required this.nodes, required this.perf, required this.tint});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
      child: Column(children: [
        for (var i = 0; i < nodes.length; i += 3)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              for (var j = i; j < i + 3; j++) ...[
                if (j > i) const SizedBox(width: 10),
                Expanded(child: j < nodes.length ? _Tile(node: nodes[j], perf: perf, tint: tint) : const SizedBox()),
              ],
            ]),
          ),
      ]),
    );
  }
}

class _Tile extends StatelessWidget {
  final ExploreNode node;
  final Map<String, double> perf;
  final Color tint;
  const _Tile({required this.node, required this.perf, required this.tint});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final attempts = perf['${node.id}-attempts'] ?? 0;
    final accuracy = attempts > 0 ? perf[node.id] : null;
    final meta = node.isLeaf
        ? [
            if (node.totalCards > 0) '${node.totalCards} cards',
            if (node.totalQuestions > 0) node.totalQuestions == 1 ? '1 Q' : '${node.totalQuestions} Qs',
          ].join(' · ')
        : node.children.length == 1
            ? '1 topic'
            : '${node.children.length} topics';
    return Semantics(
      button: true,
      label: node.name,
      child: GestureDetector(
        onTap: () => _open(context, node, tint),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          AspectRatio(
            aspectRatio: 1,
            child: Stack(fit: StackFit.expand, children: [
              _Cover(node: node, tint: tint, radius: 16),
              if (accuracy != null)
                Positioned(
                  right: 6,
                  bottom: 6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: accuracy >= 0.75 ? c.good : c.accent,
                      borderRadius: BorderRadius.circular(R.pill),
                    ),
                    child: Text('${(accuracy * 100).round()}%',
                        style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w800)),
                  ),
                ),
              if (!node.isLeaf)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Icon(Icons.layers_rounded, size: 16, color: Colors.white.withValues(alpha: 0.85),
                      shadows: const [Shadow(blurRadius: 4)]),
                ),
            ]),
          ),
          const SizedBox(height: 6),
          Text(node.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, fontSize: 12.5, height: 1.25)),
          if (meta.isNotEmpty)
            Text(meta, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.ink3, fontSize: 11)),
        ]),
      ),
    );
  }
}

/// The topic's first illustration, or a tinted initial when it has none.
class _Cover extends StatelessWidget {
  final ExploreNode node;
  final Color tint;
  final double radius;
  const _Cover({required this.node, required this.tint, required this.radius});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final image = node.cover;
    final fallback = Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [tint.withValues(alpha: 0.28), tint.withValues(alpha: 0.10)],
        ),
      ),
      alignment: Alignment.center,
      child: Text(courseInitial(node.name),
          style: TextStyle(color: tint, fontWeight: FontWeight.w800, fontSize: 30)),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        decoration: BoxDecoration(color: c.surface, border: Border.all(color: c.line)),
        child: image == null
            ? fallback
            : CachedNetworkImage(
                imageUrl: capsuleImageUrl(image),
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                memCacheWidth: 360,
                placeholder: (_, _) => Container(color: c.bg2),
                errorWidget: (_, _, _) => fallback,
              ),
      ),
    );
  }
}

/// A topic with sub-topics opens its own page; one holding a single topic
/// opens that topic straight away.
void _open(BuildContext context, ExploreNode node, Color tint) {
  var target = node;
  while (target.children.length == 1) {
    target = target.children.single;
  }
  target.isLeaf ? _openLeaf(context, target, tint) : context.push('/practice/explore', extra: target);
}

void _openLeaf(BuildContext context, ExploreNode node, Color tint) {
  final c = context.prep;
  final topic = node.toTopic();
  showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: c.surface,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (sheet) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Gap.pad, 12, Gap.pad, Gap.pad),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: c.line, borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(height: 170, child: _Cover(node: node, tint: tint, radius: 18)),
          const SizedBox(height: 14),
          Text(node.name, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 21)),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            if (node.cardCount > 0) Pill(label: '${node.cardCount} cards', icon: Icons.style_rounded),
            if (node.questionCount > 0)
              Pill(label: node.questionCount == 1 ? '1 question' : '${node.questionCount} questions', icon: Icons.quiz_rounded),
          ]),
          const SizedBox(height: 20),
          if (node.cardCount > 0)
            PressableButton(
              label: 'Learn the cards',
              icon: Icons.style_rounded,
              tone: node.questionCount > 0 ? PressableTone.secondary : PressableTone.primary,
              onPressed: () {
                Navigator.pop(sheet);
                context.push('/practice/concepts', extra: topic);
              },
            ),
          if (node.cardCount > 0 && node.questionCount > 0) const SizedBox(height: 12),
          if (node.questionCount > 0)
            PressableButton(
              label: 'Practise questions',
              icon: Icons.play_arrow_rounded,
              onPressed: () {
                Navigator.pop(sheet);
                context.push('/practice/active', extra: topic);
              },
            ),
        ]),
      ),
    ),
  );
}

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Gap.pad, 4, Gap.pad, 4),
      child: Material(
        color: c.bg2,
        borderRadius: BorderRadius.circular(R.pill),
        child: InkWell(
          borderRadius: BorderRadius.circular(R.pill),
          onTap: () => context.push('/search'),
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(R.pill),
              border: Border.all(color: c.line),
            ),
            child: Row(children: [
              Icon(Icons.search_rounded, color: c.ink3),
              const SizedBox(width: 10),
              Text('Search topics, cards, questions', style: TextStyle(color: c.ink3, fontSize: 15)),
            ]),
          ),
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _Chip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Material(
      color: selected ? c.ink : c.bg2,
      borderRadius: BorderRadius.circular(R.pill),
      child: InkWell(
        borderRadius: BorderRadius.circular(R.pill),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(R.pill),
            border: Border.all(color: selected ? c.ink : c.line),
          ),
          child: Text(label,
              style: TextStyle(color: selected ? c.bg : c.ink2, fontWeight: FontWeight.w800, fontSize: 13.5)),
        ),
      ),
    );
  }
}
