import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

/// There is no notification feed yet, so this shows an empty state rather
/// than sample items. Streak reminders arrive as system notifications.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;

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
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(Gap.pad),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.notifications_none_rounded, size: 48, color: c.ink3),
              const SizedBox(height: 16),
              Text(
                "You're all caught up",
                textAlign: TextAlign.center,
                style: TextStyle(color: c.ink, fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text(
                'Updates about your streak, revision and tests will show up here.',
                textAlign: TextAlign.center,
                style: TextStyle(color: c.ink2, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
