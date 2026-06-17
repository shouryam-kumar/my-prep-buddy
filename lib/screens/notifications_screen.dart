import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // Simple state to simulate clearing/reading notifications
  bool _allRead = false;

  @override
  Widget build(BuildContext context) {
    final c = context.prep;

    final todayNotifications = [
      {
        'id': '1',
        'title': 'Keep your streak alive 🔥',
        'subtitle': 'Finish one lesson before midnight to reach 13 days.',
        'time': '2h',
        'isUnread': !_allRead,
        'icon': Icons.local_fire_department_rounded,
        'iconColor': c.accent,
        'iconBg': c.accentWeak,
      },
      {
        'id': '2',
        'title': 'Your Mock #15 results are ready',
        'subtitle': 'You scored 148/200 — your best yet. Tap to review.',
        'time': '3h',
        'isUnread': !_allRead,
        'icon': Icons.bar_chart_rounded,
        'iconColor': c.good,
        'iconBg': c.goodWeak,
      },
      {
        'id': '3',
        'isRich': true,
        'titleSpan': TextSpan(
          style: TextStyle(
            color: c.ink,
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
            height: 1.35,
          ),
          children: [
            TextSpan(
              text: 'Megha R.',
              style: TextStyle(fontWeight: FontWeight.w900, color: c.accent),
            ),
            const TextSpan(text: ' replied to your question'),
          ],
        ),
        'subtitle': '"Attempt all of arithmetic first — it\'s the highest-yield…"',
        'time': '5h',
        'isUnread': !_allRead,
        'icon': Icons.reply_rounded,
        'iconColor': const Color(0xFF5B53E8),
        'iconBg': const Color(0xFF5B53E8).withOpacity(0.14),
      },
    ];

    final earlierNotifications = [
      {
        'id': '4',
        'title': 'New full-length mock available',
        'subtitle': 'SSC CGL Mock #16 just dropped. Ready when you are.',
        'time': '1d',
        'isUnread': false,
        'icon': Icons.assignment_outlined,
        'iconColor': c.accent,
        'iconBg': c.accentWeak,
      },
      {
        'id': '5',
        'title': 'Achievement unlocked: Top 10%',
        'subtitle': 'You\'re in the top 10% of SSC CGL aspirants this week.',
        'time': '2d',
        'isUnread': false,
        'icon': Icons.star_rounded,
        'iconColor': const Color(0xFF7C3AED),
        'iconBg': const Color(0xFF7C3AED).withOpacity(0.14),
      },
    ];

    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: c.ink, size: 20),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Notifications',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: c.ink,
            letterSpacing: -0.4,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.check_rounded, color: c.ink, size: 22),
            tooltip: 'Mark all read',
            onPressed: () {
              setState(() {
                _allRead = true;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('All notifications marked as read'),
                  backgroundColor: c.good,
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (todayNotifications.any((n) => n['isUnread'] as bool)) ...[
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 12, bottom: 4),
                child: Text(
                  'TODAY',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                    color: c.ink3,
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: c.line, width: 1),
                    bottom: BorderSide(color: c.line, width: 1),
                  ),
                ),
                child: Column(
                  children: todayNotifications.map((notif) {
                    final isLast = todayNotifications.last == notif;
                    return Column(
                      children: [
                        _buildNotifRow(context, notif),
                        if (!isLast) Divider(height: 1, color: c.line),
                      ],
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 12),
            ] else ...[
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 12, bottom: 4),
                child: Text(
                  'TODAY',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                    color: c.ink3,
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: c.line, width: 1),
                    bottom: BorderSide(color: c.line, width: 1),
                  ),
                ),
                child: Column(
                  children: todayNotifications.map((notif) {
                    final isLast = todayNotifications.last == notif;
                    return Column(
                      children: [
                        _buildNotifRow(context, {
                          ...notif,
                          'isUnread': false,
                        }),
                        if (!isLast) Divider(height: 1, color: c.line),
                      ],
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 12),
            ],
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 12, bottom: 4),
              child: Text(
                'EARLIER',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                  color: c.ink3,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: c.line, width: 1),
                  bottom: BorderSide(color: c.line, width: 1),
                ),
              ),
              child: Column(
                children: earlierNotifications.map((notif) {
                  final isLast = earlierNotifications.last == notif;
                  return Column(
                    children: [
                      _buildNotifRow(context, notif),
                      if (!isLast) Divider(height: 1, color: c.line),
                    ],
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildNotifRow(BuildContext context, Map<String, dynamic> notif) {
    final c = context.prep;
    final isUnread = notif['isUnread'] as bool? ?? false;

    return Container(
      color: isUnread ? c.accentWeak : Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon Box
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: notif['iconBg'] as Color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              notif['icon'] as IconData,
              color: notif['iconColor'] as Color,
              size: 21,
            ),
          ),
          const SizedBox(width: 14),
          // Body
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (notif['isRich'] == true)
                  RichText(text: notif['titleSpan'] as TextSpan)
                else
                  Text(
                    notif['title'] as String,
                    style: TextStyle(
                      color: c.ink,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                    ),
                  ),
                const SizedBox(height: 3),
                Text(
                  notif['subtitle'] as String,
                  style: TextStyle(
                    color: c.ink2,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Time
          Text(
            notif['time'] as String,
            style: TextStyle(
              color: c.ink3,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
