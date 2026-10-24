import 'package:flutter/material.dart';

import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/learn/course_style.dart';
import 'package:exam_prep_os/learn/revision_store.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

/// The "For you ▾" panel (M6.7): search, For you, Saved, and every subject
/// with its topics. Returns what to show, or null when dismissed.
Future<FeedSelection?> showFeedPicker(BuildContext context,
    {required List<List<FeedTopic>> subjects, required FeedSelection current}) {
  return showGeneralDialog<FeedSelection>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close',
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (context, _, _) => _FeedPicker(subjects: subjects, current: current),
    transitionBuilder: (context, a, _, child) => SlideTransition(
      position: Tween(begin: const Offset(0, -0.08), end: Offset.zero).animate(CurvedAnimation(parent: a, curve: Curves.easeOut)),
      child: FadeTransition(opacity: a, child: child),
    ),
  );
}

class _FeedPicker extends StatefulWidget {
  final List<List<FeedTopic>> subjects;
  final FeedSelection current;
  const _FeedPicker({required this.subjects, required this.current});

  @override
  State<_FeedPicker> createState() => _FeedPickerState();
}

class _FeedPickerState extends State<_FeedPicker> {
  final _search = TextEditingController();
  String _query = '';
  int? _savedCount;
  String? _open;

  @override
  void initState() {
    super.initState();
    final cur = widget.current;
    _open = switch (cur) {
      SubjectFeed(:final subject) => subject,
      TopicFeed(:final topic) => topic.subject,
      _ => null,
    };
    RevisionStore.instance.all().then((all) {
      if (mounted) setState(() => _savedCount = all.values.where((m) => m.saved).length);
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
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
      title: Text(title, style: TextStyle(fontWeight: on ? FontWeight.w800 : FontWeight.w600, fontSize: 15.5, color: c.ink)),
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
        child: Text(letter, style: TextStyle(fontWeight: FontWeight.w800, color: color)),
      );

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final top = MediaQuery.paddingOf(context).top;
    final q = _query.trim().toLowerCase();
    final matches = q.isEmpty
        ? const <FeedTopic>[]
        : [for (final s in widget.subjects) for (final t in s) if (t.name.toLowerCase().contains(q)) t];

    final List<Widget> list;
    if (q.isNotEmpty) {
      list = matches.isEmpty
          ? [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Text('No topic matches "${_query.trim()}"', style: TextStyle(color: c.ink2)),
              ),
            ]
          : [for (final t in matches) _item(TopicFeed(t), title: t.name, subtitle: t.subject)];
    } else {
      list = [
        _item(const ForYou(),
            title: 'For you',
            subtitle: 'Mixed subjects, picked for you',
            leading: Icon(Icons.auto_awesome_rounded, color: c.ink)),
        _item(const SavedCards(),
            title: 'Saved',
            subtitle: _savedCount == null ? null : '$_savedCount ${_savedCount == 1 ? 'card' : 'cards'}',
            leading: Icon(Icons.bookmark_rounded, color: c.ink)),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text('SUBJECTS',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1, color: c.ink2)),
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
                    onChanged: (v) => setState(() => _query = v),
                    textInputAction: TextInputAction.search,
                    style: TextStyle(color: c.ink),
                    decoration: InputDecoration(
                      hintText: 'Search a topic: monsoon, inflation…',
                      hintStyle: TextStyle(color: c.ink3),
                      prefixIcon: Icon(Icons.search_rounded, color: c.ink2),
                      suffixIcon: _query.isEmpty
                          ? null
                          : IconButton(
                              icon: Icon(Icons.close_rounded, color: c.ink2),
                              tooltip: 'Clear',
                              onPressed: () => setState(() {
                                _search.clear();
                                _query = '';
                              }),
                            ),
                      filled: true,
                      fillColor: c.surface,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(R.btn), borderSide: BorderSide.none),
                    ),
                  ),
                ),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(bottom: 12),
                    children: list,
                  ),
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
    final children = <Widget>[
      _item(SubjectFeed(name), title: 'All of $name', indent: 34),
    ];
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
        children.add(Padding(
          padding: const EdgeInsets.fromLTRB(66, 10, 16, 2),
          child: Text(section!.toUpperCase(),
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.9, color: c.ink3)),
        ));
      }
      children.add(_item(TopicFeed(t), title: t.name, indent: 34));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: _dot(color, courseInitial(name)),
          title: Text(name, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15.5, color: c.ink)),
          subtitle: Text('${topics.length} topics', style: TextStyle(fontSize: 13, color: c.ink2)),
          trailing: Icon(open ? Icons.expand_less_rounded : Icons.expand_more_rounded, color: c.ink2),
          onTap: () => setState(() => _open = open ? null : name),
        ),
        if (open) ...children,
      ],
    );
  }
}
