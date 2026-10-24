import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:exam_prep_os/me/me_repository.dart';
import 'package:exam_prep_os/screens/me/edit_profile_sheet.dart';
import 'package:exam_prep_os/services/streak_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

/// The new Me tab (M6.9a, design/feed_mockups/feed_v2.html): streak, what
/// you read most, XP, activity, then links. Me is the profile: the older
/// Profile page (cards by subject, my cards, achievements) was removed 25 Oct.
/// No user levels, no league, no daily goal (decided 22 Oct).
class MeScreen extends StatefulWidget {
  const MeScreen({super.key});

  @override
  State<MeScreen> createState() => _MeScreenState();
}

class _MeScreenState extends State<MeScreen> {
  final _repo = MeRepository();
  MeSnapshot? _me;

  @override
  void initState() {
    super.initState();
    _repo.cached().then((s) {
      if (mounted && s != null && _me == null) setState(() => _me = s);
    });
    _refresh();
  }

  Future<void> _refresh() async {
    try {
      final s = await _repo.load();
      if (mounted) setState(() => _me = s);
    } catch (e) {
      debugPrint('Me: offline, showing the saved copy ($e)');
    }
    await StreakService.instance?.sync();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final streak = context.watch<StreakService>().state;
    final me = _me ?? const MeSnapshot();
    return Scaffold(
      backgroundColor: c.bg,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _refresh,
          color: c.ink,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(Gap.pad, 8, Gap.pad, 28),
            children: [
              Row(children: [
                if (Navigator.of(context).canPop())
                  IconButton(
                    icon: Icon(Icons.arrow_back_rounded, color: c.ink),
                    tooltip: 'Back',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                Text('Me', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: -0.5, color: c.ink)),
              ]),
              const SizedBox(height: 14),
              _Header(
                me: me,
                freezes: streak.freezes,
                onEdit: () async {
                  if (await showEditProfileSheet(context, name: me.name, username: me.username)) _refresh();
                },
              ),
              const SizedBox(height: 16),
              _StreakCard(streak: streak.streak, best: streak.maxStreak, activeToday: streak.activeToday, activeDays: me.activeDays),
              const SizedBox(height: 12),
              _ReadMostCard(me: me),
              const SizedBox(height: 12),
              _XpCard(total: streak.totalXp, xpByDay: me.xpByDay),
              const SizedBox(height: 12),
              _ActivityCard(activeDays: me.activeDays),
              const SizedBox(height: 12),
              _Links(),
            ],
          ),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final String title;
  final String? aside;
  final Widget child;
  const _Card({required this.title, this.aside, required this.child});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final label = TextStyle(fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1, color: c.ink2);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(child: Text(title.toUpperCase(), style: label)),
            if (aside != null) Text(aside!, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: c.ink2)),
          ]),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final MeSnapshot me;
  final int freezes;
  final VoidCallback onEdit;
  const _Header({required this.me, required this.freezes, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final name = me.name.isEmpty ? 'Learner' : me.name;
    Widget stat(String value, String label) => Expanded(
          child: Column(children: [
            Text(value, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: c.ink)),
            Text(label, style: TextStyle(fontSize: 12, color: c.ink2)),
          ]),
        );
    return Column(
      children: [
        Row(children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: c.surface2,
            child: Text(name[0].toUpperCase(), style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: c.ink)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(name, style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: c.ink)),
              if (me.username != null) Text('@${me.username}', style: TextStyle(fontSize: 13.5, color: c.ink2)),
              if (me.joined != null)
                Text('Learning since ${DateFormat('MMM yyyy').format(me.joined!.toLocal())}',
                    style: TextStyle(fontSize: 13.5, color: c.ink2)),
            ]),
          ),
          IconButton(
            tooltip: 'Edit name and username',
            onPressed: onEdit,
            icon: Icon(Icons.edit_outlined, color: c.ink2, size: 22),
          ),
        ]),
        const SizedBox(height: 14),
        Row(children: [
          stat('${me.posts}', 'Posts'),
          stat('${me.mocks}', 'Mocks'),
          stat('$freezes', freezes == 1 ? 'Streak freeze' : 'Streak freezes'),
        ]),
      ],
    );
  }
}

/// Monday-first days of the current week, as India's dates (yyyy-mm-dd).
List<String> _thisWeek() {
  final now = DateTime.now().toUtc().add(const Duration(hours: 5, minutes: 30)); // India's clock
  final monday = DateTime.utc(now.year, now.month, now.day - (now.weekday - 1));
  return [for (var i = 0; i < 7; i++) DateFormat('yyyy-MM-dd').format(monday.add(Duration(days: i)))];
}

class _StreakCard extends StatelessWidget {
  final int streak;
  final int best;
  final bool activeToday;
  final Set<String> activeDays;
  const _StreakCard({required this.streak, required this.best, required this.activeToday, required this.activeDays});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final week = _thisWeek();
    final today = indiaDay(DateTime.now());
    const letters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    return _Card(
      title: 'Streak',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(Icons.local_fire_department_rounded, size: 40, color: streak > 0 ? c.flame : c.ink3),
            const SizedBox(width: 10),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('$streak', style: TextStyle(fontSize: 40, fontWeight: FontWeight.w800, height: 1, color: c.ink)),
              Text('day streak', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: c.ink2)),
            ]),
            const Spacer(),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('$best', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: c.ink)),
              Text('best', style: TextStyle(fontSize: 12.5, color: c.ink2)),
            ]),
          ]),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var i = 0; i < 7; i++)
                Column(children: [
                  Text(letters[i],
                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: week[i] == today ? c.ink : c.ink2)),
                  const SizedBox(height: 6),
                  _Day(done: activeDays.contains(week[i]) || (week[i] == today && activeToday), today: week[i] == today),
                ]),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            activeToday ? 'Today counts. Two cards a day keep the streak going.' : 'Read 2 cards today to keep your streak.',
            style: TextStyle(fontSize: 13.5, height: 1.4, color: c.ink2),
          ),
        ],
      ),
    );
  }
}

class _Day extends StatelessWidget {
  final bool done;
  final bool today;
  const _Day({required this.done, required this.today});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: done ? c.flame : null,
        border: done ? null : Border.all(color: today ? c.flame : c.lineStrong, width: 2),
      ),
      child: done ? Icon(Icons.check_rounded, size: 16, color: c.on(c.flame)) : null,
    );
  }
}

class _ReadMostCard extends StatelessWidget {
  final MeSnapshot me;
  const _ReadMostCard({required this.me});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final rows = me.readByInterest.take(5).toList();
    final total = rows.fold<int>(0, (n, r) => n + r.$2);
    return _Card(
      title: 'What you read most',
      aside: 'last 30 days',
      child: rows.isEmpty
          ? Text('Read a few cards in the feed and this fills in.', style: TextStyle(fontSize: 13.5, color: c.ink2))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (name, n) in rows) ...[
                  Row(children: [
                    Expanded(child: Text(name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: c.ink))),
                    Text('${(100 * n / total).round()}%', style: TextStyle(fontSize: 13, color: c.ink2)),
                  ]),
                  const SizedBox(height: 4),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: n / rows.first.$2,
                      minHeight: 8,
                      color: c.ink,
                      backgroundColor: c.surface2,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                if (me.topTopic != null && me.topTopic!.isNotEmpty)
                  Text.rich(
                    TextSpan(children: [
                      const TextSpan(text: 'Most read topic: '),
                      TextSpan(text: me.topTopic, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
                    ]),
                    style: TextStyle(fontSize: 13.5, color: c.ink2),
                  ),
              ],
            ),
    );
  }
}

class _XpCard extends StatelessWidget {
  final int total;
  final Map<String, int> xpByDay;
  const _XpCard({required this.total, required this.xpByDay});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final week = _thisWeek();
    final today = indiaDay(DateTime.now());
    final values = [for (final d in week) xpByDay[d] ?? 0];
    final weekXp = values.fold<int>(0, (a, b) => a + b);
    final most = values.fold<int>(1, (a, b) => b > a ? b : a);
    final n = NumberFormat.decimalPattern('en_IN');
    const letters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    Widget figure(String value, String label, {bool end = false}) => Column(
          crossAxisAlignment: end ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(value, style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, height: 1, letterSpacing: -0.8, color: c.ink)),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: c.ink2)),
          ],
        );
    Widget chip(String text) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
          decoration: BoxDecoration(border: Border.all(color: c.line), borderRadius: BorderRadius.circular(99)),
          child: Text(text, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: c.ink2)),
        );
    return _Card(
      title: 'XP',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [figure(n.format(total), 'total XP'), figure(n.format(weekXp), 'this week', end: true)],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 92,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < 7; i++)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // The tallest bar fills what's left after the number,
                          // so large text doesn't push the day letter down.
                          Expanded(
                            child: LayoutBuilder(builder: (context, box) {
                              final number = MediaQuery.textScalerOf(context).scale(10.5) * 1.4 + 3;
                              final room = max(6.0, min(52.0, box.maxHeight - number));
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  if (values[i] > 0)
                                    Text('${values[i]}',
                                        maxLines: 1,
                                        style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: c.ink)),
                                  const SizedBox(height: 3),
                                  Container(
                                    height: values[i] == 0 ? 6 : 6 + (room - 6) * values[i] / most,
                                    decoration: BoxDecoration(
                                      color: values[i] == 0 ? c.surface2 : c.ink,
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ),
                          const SizedBox(height: 4),
                          Text(letters[i],
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: week[i] == today ? c.ink : c.ink2)),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Wrap(spacing: 6, runSpacing: 6, children: [chip('Card read +2'), chip('Right answer +5'), chip('Community: later')]),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final Set<String> activeDays;
  const _ActivityCard({required this.activeDays});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final now = DateTime.now();
    final days = [for (var i = 44; i >= 0; i--) indiaDay(now.subtract(Duration(days: i)))];
    return _Card(
      title: 'Activity',
      aside: 'last 45 days',
      child: GridView.count(
        crossAxisCount: 15,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          for (final d in days)
            Container(
              decoration: BoxDecoration(
                color: activeDays.contains(d) ? c.ink : c.surface2,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
        ],
      ),
    );
  }
}

class _Links extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    Widget link(IconData icon, String title, String sub, String route) => ListTile(
          leading: Icon(icon, color: c.ink),
          title: Text(title, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: c.ink)),
          subtitle: Text(sub, style: TextStyle(fontSize: 12.5, color: c.ink2)),
          trailing: Icon(Icons.chevron_right_rounded, color: c.ink2),
          // Community is a tab: switch to it; the rest open over Me.
          onTap: () => route == '/community' ? context.go(route) : context.push(route),
        );
    return Container(
      decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: Column(children: [
        link(Icons.interests_outlined, 'Your interests', 'What For you leans towards', '/interests'),
        Divider(height: 1, color: c.line),
        link(Icons.insights_rounded, 'Your progress', 'Accuracy and pace in tests', '/analytics'),
        Divider(height: 1, color: c.line),
        link(Icons.forum_outlined, 'Your posts', 'In Community', '/community'),
        Divider(height: 1, color: c.line),
        link(Icons.settings_outlined, 'Settings', 'Theme, notifications, account', '/settings'),
      ]),
    );
  }
}
