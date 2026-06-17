import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:provider/provider.dart';

import 'package:exam_prep_os/services/notification_service.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  @override
  void initState() {
    super.initState();
    _logSessionStart();
  }

  void _logSessionStart() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<SupabaseService>().logActivity('app_open');
      }
    });
  }

  void _goBranch(int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Consumer<NotificationService>(
      builder: (context, notifService, child) {
        final activeNotif = notifService.activeNotification;
        return Scaffold(
          body: Stack(
            children: [
              widget.navigationShell,
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutBack,
                top: activeNotif != null ? MediaQuery.of(context).padding.top + 10 : -100,
                left: 16,
                right: 16,
                child: activeNotif != null
                    ? _buildInAppNotificationBanner(context, activeNotif, notifService)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
          bottomNavigationBar: SafeArea(
            bottom: true,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Container(
                height: 72,
                decoration: BoxDecoration(
                  color: c.surface.withOpacity(0.86),
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: c.line, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(26),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildNavItem(0, Icons.home_outlined, Icons.home, 'Home'),
                        _buildNavItem(1, Icons.people_alt_outlined, Icons.people_alt, 'Community'),
                        _buildNavItem(2, Icons.menu_book_outlined, Icons.menu_book, 'Practice'),
                        _buildNavItem(3, Icons.quiz_outlined, Icons.quiz, 'Tests'),
                        _buildNavItem(4, Icons.bar_chart_outlined, Icons.bar_chart, 'Progress'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem(int index, IconData icon, IconData selectedIcon, String label) {
    final c = context.prep;
    final isSelected = widget.navigationShell.currentIndex == index;
    final accent = context.prep.accent;
    
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _goBranch(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              scale: isSelected ? 1.1 : 1.0,
              duration: const Duration(milliseconds: 200),
              child: Icon(
                isSelected ? selectedIcon : icon,
                color: isSelected ? accent : c.ink3,
                size: 24,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? accent : c.ink3,
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInAppNotificationBanner(
    BuildContext context,
    LocalNotification notification,
    NotificationService service,
  ) {
    final c = context.prep;
    
    return Dismissible(
      key: Key(notification.scheduledTime.toIso8601String()),
      onDismissed: (_) {
        service.dismissActiveNotification();
      },
      child: Material(
        color: Colors.transparent,
        elevation: 8,
        shadowColor: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(R.sm),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(R.sm),
            border: Border.all(color: c.accent.withOpacity(0.5), width: 1.5),
          ),
          child: Row(
            children: [
              Icon(
                notification.type == 'srs'
                    ? Icons.alarm_on_rounded
                    : Icons.local_fire_department_rounded,
                color: c.accent,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,
                      style: TextStyle(
                        color: c.ink,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      notification.body,
                      style: TextStyle(
                        color: c.ink2,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: Icon(Icons.close, color: c.ink3, size: 16),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: () {
                  service.dismissActiveNotification();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
