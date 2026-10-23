import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:exam_prep_os/learn/course_style.dart';
import 'package:exam_prep_os/learn/feed_builder.dart';
import 'package:exam_prep_os/learn/feed_repository.dart';
import 'package:exam_prep_os/learn/learn_repository.dart';
import 'package:exam_prep_os/learn/revision_store.dart';
import 'package:exam_prep_os/screens/feed/story_screen.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

/// One ring per subject: the share of its cards read (card_reads).
class SubjectMasteryRings extends StatefulWidget {
  const SubjectMasteryRings({super.key});

  @override
  State<SubjectMasteryRings> createState() => _SubjectMasteryRingsState();
}

class _SubjectMasteryRingsState extends State<SubjectMasteryRings> {
  final _learn = LearnRepository();
  List<LearnCourse> _courses = const [];
  /// Topic id -> cards read in it (from card_reads; lessons are gone).
  Map<String, int> _readByTopic = const {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final client = Supabase.instance.client;
    final key = 'profile_reads_by_topic_${client.auth.currentUser?.id}';
    final saved = prefs.getString(key);
    if (saved != null && mounted) {
      setState(() => _readByTopic = Map<String, int>.from(jsonDecode(saved) as Map));
    }
    // The saved structure first (instant, offline), then a fresh one.
    for (final cachedOnly in [true, false]) {
      try {
        final summaries = await _learn.courses(cachedOnly: cachedOnly);
        final courses = <LearnCourse>[];
        for (final s in summaries) {
          courses.add(await _learn.loadCourse(s, cachedOnly: cachedOnly));
        }
        if (mounted && courses.isNotEmpty) setState(() => _courses = courses);
      } catch (_) {}
    }
    try {
      final rows = await client
          .from('card_reads')
          .select('knowledge_capsules(topic_id)')
          .eq('user_id', client.auth.currentUser!.id);
      final counts = <String, int>{};
      for (final r in rows as List) {
        final topic = (r['knowledge_capsules'] as Map?)?['topic_id'] as String?;
        if (topic != null) counts.update(topic, (n) => n + 1, ifAbsent: () => 1);
      }
      await prefs.setString(key, jsonEncode(counts));
      if (mounted) setState(() => _readByTopic = counts);
    } catch (e) {
      debugPrint('Profile: cards read from the saved copy ($e)');
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    if (_courses.isEmpty) return const SizedBox.shrink();
    // The ring plus two lines of text, which grow with the font size.
    final text = MediaQuery.textScalerOf(context);
    return SizedBox(
      height: 68 + 8 + text.scale(12) * 1.4 + text.scale(11) * 1.4 + 4,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _courses.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (context, i) {
          final course = _courses[i];
          final color = courseColor(c, course.name);
          final total = course.units.fold<int>(0, (n, u) => n + u.cardCount);
          final read = course.units.fold<int>(0, (n, u) => n + (_readByTopic[u.topicId] ?? 0));
          final progress = total == 0 ? 0.0 : (read / total).clamp(0.0, 1.0);
          final pct = (progress * 100).round();
          return Semantics(
            label: '${course.name}: $read of $total cards read',
            child: SizedBox(
              width: 80,
              child: Column(children: [
                SizedBox(
                  width: 68,
                  height: 68,
                  child: Stack(fit: StackFit.expand, children: [
                    CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 6,
                      strokeCap: StrokeCap.round,
                      color: color,
                      backgroundColor: color.withValues(alpha: 0.15),
                    ),
                    Center(
                      child: Text('$pct%', style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 15)),
                    ),
                  ]),
                ),
                const SizedBox(height: 8),
                Text(course.name.replaceFirst('Indian ', ''),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: c.ink2, fontSize: 12, fontWeight: FontWeight.w700)),
                Text('$read/$total', style: TextStyle(color: c.ink3, fontSize: 11)),
              ]),
            ),
          );
        },
      ),
    );
  }
}

enum _Shelf { saved, mistakes, mastered }

/// Saved / Mistakes / Mastered cards from the revision store, as a 3-column
/// grid. A card opens a revision story that starts with it.
class MyCardsSection extends StatefulWidget {
  const MyCardsSection({super.key});

  @override
  State<MyCardsSection> createState() => _MyCardsSectionState();
}

class _MyCardsSectionState extends State<MyCardsSection> {
  static const _shown = 9;
  final _feed = FeedRepository();
  _Shelf _shelf = _Shelf.saved;
  Map<_Shelf, List<String>> _ids = const {};
  Map<String, FeedCard> _cards = const {};
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _load();
    RevisionStore.instance.changes.addListener(_load);
  }

  @override
  void dispose() {
    RevisionStore.instance.changes.removeListener(_load);
    super.dispose();
  }

  Future<void> _load() async {
    final memory = (await RevisionStore.instance.all()).values.toList()..sort((a, b) => a.due.compareTo(b.due));
    final ids = {
      _Shelf.saved: [for (final m in memory) if (m.saved) m.cardId],
      _Shelf.mistakes: [for (final m in memory) if (m.isMistake) m.cardId],
      _Shelf.mastered: [for (final m in memory) if (m.mastered) m.cardId],
    };
    if (!mounted) return;
    setState(() {
      _ids = ids;
      // Open on the first shelf with something on it.
      if (!_loaded) _shelf = _Shelf.values.firstWhere((s) => ids[s]!.isNotEmpty, orElse: () => _Shelf.saved);
    });
    final wanted = {for (final list in ids.values) ...list}.toList();
    for (final cachedOnly in [true, false]) {
      try {
        final cards = await _feed.cardsByIds(wanted, cachedOnly: cachedOnly);
        if (mounted) setState(() => _cards = {for (final c in cards) c.card.id: c});
      } catch (_) {}
    }
    if (mounted) setState(() => _loaded = true);
  }

  List<FeedCard> _cardsOn(_Shelf shelf) => [
        for (final id in _ids[shelf] ?? const <String>[])
          if (_cards[id] != null) _cards[id]!,
      ];

  void _openStory(List<FeedCard> cards, int start) {
    final title = switch (_shelf) {
      _Shelf.saved => 'Saved cards',
      _Shelf.mistakes => 'Your mistakes',
      _Shelf.mastered => 'Mastered cards',
    };
    context.push('/home/story',
        extra: StoryArgs(title: title, cards: [...cards.sublist(start), ...cards.sublist(0, start)]));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final cards = _cardsOn(_shelf);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(color: c.bg2, borderRadius: BorderRadius.circular(R.pill), border: Border.all(color: c.line)),
        child: Row(children: [
          for (final shelf in _Shelf.values)
            Expanded(
              child: _ShelfTab(
                label: switch (shelf) {
                  _Shelf.saved => 'Saved',
                  _Shelf.mistakes => 'Mistakes',
                  _Shelf.mastered => 'Mastered',
                },
                count: _ids[shelf]?.length ?? 0,
                selected: shelf == _shelf,
                onTap: () => setState(() => _shelf = shelf),
              ),
            ),
        ]),
      ),
      const SizedBox(height: 14),
      if (cards.isEmpty)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
          child: Text(
            !_loaded && (_ids[_shelf]?.isNotEmpty ?? false)
                ? 'Loading cards…'
                : switch (_shelf) {
                    _Shelf.saved => 'Tap Save on a card in your feed to keep it here.',
                    _Shelf.mistakes => 'Cards you miss in lessons and stories show up here until you know them.',
                    _Shelf.mastered => 'Cards you keep knowing, three weeks apart, land here.',
                  },
            textAlign: TextAlign.center,
            style: TextStyle(color: c.ink3, fontSize: 13.5, height: 1.4),
          ),
        )
      else ...[
        for (var i = 0; i < cards.length && i < _shown; i += 3)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              for (var j = i; j < i + 3; j++) ...[
                if (j > i) const SizedBox(width: 10),
                Expanded(
                  child: j < cards.length && j < _shown
                      ? _CardTile(card: cards[j], onTap: () => _openStory(cards, j))
                      : const SizedBox(),
                ),
              ],
            ]),
          ),
        TextButton.icon(
          onPressed: () => _openStory(cards, 0),
          icon: Icon(Icons.play_circle_outline_rounded, color: c.accent),
          label: Text(
            cards.length > _shown ? 'Revise all ${cards.length}' : 'Revise these',
            style: TextStyle(color: c.accent, fontWeight: FontWeight.w800),
          ),
        ),
      ],
    ]);
  }
}

class _ShelfTab extends StatelessWidget {
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;
  const _ShelfTab({required this.label, required this.count, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: selected ? c.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(R.pill),
            border: Border.all(color: selected ? c.line : Colors.transparent),
          ),
          alignment: Alignment.center,
          child: Text.rich(
            TextSpan(children: [
              TextSpan(text: label),
              TextSpan(text: ' $count', style: TextStyle(color: selected ? c.accent : c.ink3)),
            ]),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: selected ? c.ink : c.ink2, fontWeight: FontWeight.w800, fontSize: 13),
          ),
        ),
      ),
    );
  }
}

class _CardTile extends StatelessWidget {
  final FeedCard card;
  final VoidCallback onTap;
  const _CardTile({required this.card, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final image = card.card.imageUrl;
    return Semantics(
      button: true,
      label: card.card.title,
      child: GestureDetector(
        onTap: onTap,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          AspectRatio(
            aspectRatio: 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Container(
                decoration: BoxDecoration(color: c.surface, border: Border.all(color: c.line)),
                child: image == null || image.trim().isEmpty
                    ? Center(child: Icon(Icons.style_rounded, color: c.ink3))
                    : CachedNetworkImage(
                        imageUrl: capsuleImageUrl(image),
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                        memCacheWidth: 360,
                        placeholder: (_, _) => Container(color: c.bg2),
                        errorWidget: (_, _, _) => Center(child: Icon(Icons.style_rounded, color: c.ink3)),
                      ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(card.card.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, fontSize: 12.5, height: 1.25)),
        ]),
      ),
    );
  }
}
