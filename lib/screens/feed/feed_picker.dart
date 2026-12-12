import 'dart:async';

import 'package:flutter/material.dart';

import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/feed/topic_search.dart';
import 'package:exam_prep_os/learn/course_style.dart';
import 'package:exam_prep_os/learn/revision_store.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

/// The "For you ▾" panel (M6.7): search, For you, Saved, and every subject
/// with its topics. Returns what to show, or null when dismissed. Search
/// matches names at once and, after a short pause, by meaning (M9).
Future<FeedSelection?> showFeedPicker(
  BuildContext context, {
  required List<List<FeedTopic>> subjects,
  required FeedSelection current,
  TopicSearch? search,
}) {
  return showGeneralDialog<FeedSelection>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close',
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (context, _, _) => _FeedPicker(subjects: subjects, current: current, search: search ?? TopicSearch()),
    transitionBuilder: (context, a, _, child) => SlideTransition(
      position: Tween(
        begin: const Offset(0, -0.08),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: a, curve: Curves.easeOut)),
      child: FadeTransition(opacity: a, child: child),
    ),
  );
}

class _FeedPicker extends StatefulWidget {
  final List<List<FeedTopic>> subjects;
  final FeedSelection current;
  final TopicSearch search;
  const _FeedPicker({required this.subjects, required this.current, required this.search});

  @override
  State<_FeedPicker> createState() => _FeedPickerState();
}

class _FeedPickerState extends State<_FeedPicker> {
  final _search = TextEditingController();
  String _query = '';
  int? _savedCount;
  String? _open;
  Timer? _wait;
  bool _searching = false;
  TopicSearchResult? _found;
  String _foundFor = '';

  @override
  void initState() {
    super.initState();
    final cur = widget.current;
    _open = switch (cur) {
      SubjectFeed(:final subject) => subject,
      TopicFeed(:final topic) => topic.subject,
      _ => null,
    };
    // The count is a nicety: without it the Saved row just shows no number.
    RevisionStore.instance
        .all()
        .then((all) {
          if (mounted) setState(() => _savedCount = all.values.where((m) => m.saved).length);
        })
        .catchError((Object _) {});
  }

  @override
  void dispose() {
    _wait?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _typed(String v) {
    setState(() => _query = v);
    _wait?.cancel();
    final q = v.trim();
    if (q.length < 2) {
      setState(() => _searching = false);
      return;
    }
    setState(() => _searching = true);
    _wait = Timer(const Duration(milliseconds: 450), () async {
      final found = await widget.search.search(q);
      if (!mounted || _search.text.trim() != q) return;
      setState(() {
        _found = found;
        _foundFor = q;
        _searching = false;
      });
    });
  }

  Widget _note(String text) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
    child: Text(text, style: TextStyle(color: context.prep.ink2, height: 1.35)),
  );

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
    child: Text(
      text.toUpperCase(),
      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1, color: context.prep.ink2),
    ),
  );

  List<Widget> _results(String shown, List<FeedTopic> byName) {
    final byId = {
      for (final s in widget.subjects)
        for (final t in s) t.id: t,
    };
    final found = _foundFor == shown.trim() ? _found : null;
    Widget row(FeedTopic t) => _item(TopicFeed(t), title: t.name, subtitle: t.subject);
    final q = shown.trim();

    if (found == null) {
      if (byName.isNotEmpty) return [for (final t in byName) row(t)];
      return [_note(_searching ? 'Searching…' : 'No topic matches "$q"')];
    }

    // Topics the app knows, in the server's order, without repeats.
    final seen = <String>{};
    List<FeedTopic> known(Iterable<String> ids) => [
      for (final id in ids)
        if (byId[id] != null && seen.add(id)) byId[id]!,
    ];
    final top = [...byName.where((t) => seen.add(t.id)), ...known(found.topicIds.take(found.matches))];
    final closeby = known(found.topicIds.skip(found.matches));
    final asked = found.corrected == null ? q : found.corrected!;

    return [
      if (found.corrected != null) _note('Showing results for "${found.corrected}"'),
      if (found.strength == SearchStrength.closest && top.isEmpty)
        _note('No topic called "$asked" yet. We\'ve noted it: what people search for decides what we write next.'),
      for (final t in top) row(t),
      if (closeby.isNotEmpty) _label(top.isEmpty ? 'Closeby topics' : 'Related topics'),
      for (final t in closeby) row(t),
    ];
  }

  bool _isCurrent(FeedSelection s) => switch ((s, widget.current)) {
    (ForYou(), ForYou()) || (SavedCards(), SavedCards()) => true,
    (SubjectFeed a, SubjectFeed b) => a.subject == b.subject,
    (TopicFeed a, TopicFeed b) => a.topic.id == b.topic.id,
    _ => false,
  };

  Widget _item(FeedSelection s, {required String title, String? subtitle, Widget? leading, double indent = 0}) {
    final c = context.prep;
    final on = _isCurrent(s);
    return ListTile(
      contentPadding: EdgeInsets.only(left: 16 + indent, right: 16),
      minVerticalPadding: 10,
      leading: leading,
      title: Text(
        title,
        style: TextStyle(fontWeight: on ? FontWeight.w800 : FontWeight.w600, fontSize: 15.5, color: c.ink),
      ),
      subtitle: subtitle == null ? null : Text(subtitle, style: TextStyle(fontSize: 13, color: c.ink2)),
      trailing: on ? Icon(Icons.check_rounded, color: c.ink) : null,
      onTap: () => Navigator.of(context).pop(s),
    );
  }

  Widget _dot(Color color, String letter) => Container(
    width: 34,
    height: 34,
    alignment: Alignment.center,
    decoration: BoxDecoration(color: color.withValues(alpha: 0.18), shape: BoxShape.circle),
    child: Text(
      letter,
      style: TextStyle(fontWeight: FontWeight.w800, color: color),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final top = MediaQuery.paddingOf(context).top;
    final q = _query.trim().toLowerCase();
    final matches = q.isEmpty
        ? const <FeedTopic>[]
        : [
            for (final s in widget.subjects)
              for (final t in s)
                if (t.name.toLowerCase().contains(q)) t,
          ];

    final List<Widget> list;
    if (q.isNotEmpty) {
      list = _results(_query, matches);
    } else {
      list = [
        _item(
          const ForYou(),
          title: 'For you',
          subtitle: 'Mixed subjects, picked for you',
          leading: Icon(Icons.auto_awesome_rounded, color: c.ink),
        ),
        _item(
          const SavedCards(),
          title: 'Saved',
          subtitle: _savedCount == null ? null : '$_savedCount ${_savedCount == 1 ? 'card' : 'cards'}',
          leading: Icon(Icons.bookmark_rounded, color: c.ink),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            'SUBJECTS',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1, color: c.ink2),
          ),
        ),
        for (final topics in widget.subjects)
          if (topics.isNotEmpty) _subject(topics),
      ];
    }

    return Align(
      alignment: Alignment.topCenter,
      child: Material(
        color: c.bg,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(22)),
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.86),
          child: Padding(
            padding: EdgeInsets.only(top: top + 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
                  child: TextField(
                    controller: _search,
                    onChanged: _typed,
                    textInputAction: TextInputAction.search,
                    style: TextStyle(color: c.ink),
                    decoration: InputDecoration(
                      hintText: 'Search any topic or idea',
                      hintStyle: TextStyle(color: c.ink3),
                      prefixIcon: Icon(Icons.search_rounded, color: c.ink2),
                      suffixIcon: _query.isEmpty
                          ? null
                          : IconButton(
                              icon: Icon(Icons.close_rounded, color: c.ink2),
                              tooltip: 'Clear',
                              onPressed: () {
                                _search.clear();
                                _typed('');
                              },
                            ),
                      filled: true,
                      fillColor: c.surface,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(R.btn),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                Flexible(
                  child: ListView(shrinkWrap: true, padding: const EdgeInsets.only(bottom: 12), children: list),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _subject(List<FeedTopic> topics) {
    final c = context.prep;
    final name = topics.first.subject;
    final color = courseColor(c, name);
    final open = _open == name;
    final children = <Widget>[_item(SubjectFeed(name), title: 'All of $name', indent: 34)];
    // A section heading only when it groups two or more topics; a topic
    // alone in its section needs no heading.
    final perSection = <String, int>{};
    for (final t in topics) {
      if (t.section != null) perSection.update(t.section!, (n) => n + 1, ifAbsent: () => 1);
    }
    String? section;
    for (final t in topics) {
      if (t.section != null && t.section != section && perSection[t.section]! > 1) {
        section = t.section;
        children.add(
          Padding(
            padding: const EdgeInsets.fromLTRB(66, 10, 16, 2),
            child: Text(
              section!.toUpperCase(),
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.9, color: c.ink3),
            ),
          ),
        );
      }
      children.add(_item(TopicFeed(t), title: t.name, indent: 34));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: _dot(color, courseInitial(name)),
          title: Text(
            name,
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15.5, color: c.ink),
          ),
          subtitle: Text('${topics.length} topics', style: TextStyle(fontSize: 13, color: c.ink2)),
          trailing: Icon(open ? Icons.expand_less_rounded : Icons.expand_more_rounded, color: c.ink2),
          onTap: () => setState(() => _open = open ? null : name),
        ),
        if (open) ...children,
      ],
    );
  }
}
