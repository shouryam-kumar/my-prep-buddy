import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/models/profile.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';

import 'package:exam_prep_os/services/notification_service.dart';
import 'package:exam_prep_os/widgets/focus_mini_bar.dart';
import 'package:exam_prep_os/services/focus_service.dart';
import 'package:exam_prep_os/screens/focus/focus_urge_overlay.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> with WidgetsBindingObserver {
  Profile? _profile;
  AudioPlayer? _warningPlayer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _logSessionStart();
    _loadProfile();
    
    // Preload the warning sound safely
    try {
      _warningPlayer = AudioPlayer();
      _warningPlayer!.setAsset('assets/audio/warning_beep.wav').catchError((e) {
        debugPrint('Audio preload error: $e');
        return null;
      });
    } catch (e) {
      debugPrint('Audio initialization error: $e');
    }

    // Register the blocked app callback
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final focusService = context.read<FocusService>();
      focusService.onAppBlockedCallback = () async {
        final intervention = await focusService.triggerUrge();
        if (!mounted) return;
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => FocusUrgeOverlay(
            interventionType: intervention,
            focusService: focusService,
          ),
        );
      };
    });
  }

  @override
  void dispose() {
    _warningPlayer?.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (kIsWeb) {
      if (state == AppLifecycleState.paused || state == AppLifecycleState.hidden) {
        final focusService = context.read<FocusService>();
        if (focusService.hasActiveSession && !focusService.isPaused) {
          
          // Trigger visual and auditory web warnings
          SystemChrome.setApplicationSwitcherDescription(
            const ApplicationSwitcherDescription(
              label: '🚨 COME BACK! Session Paused',
              primaryColor: 0xFFFF0000,
            ),
          );
          _warningPlayer?.seek(Duration.zero);
          _warningPlayer?.play();
          
          focusService.pauseSession();
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            final intervention = await focusService.triggerUrge();
            if (!mounted) return;
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => FocusUrgeOverlay(
                interventionType: intervention,
                focusService: focusService,
              ),
            );
          });
        }
      } else if (state == AppLifecycleState.resumed) {
        // Restore title when returning
        SystemChrome.setApplicationSwitcherDescription(
          const ApplicationSwitcherDescription(
            label: 'Medha',
            primaryColor: 0xFF0F172A,
          ),
        );
      }
    }
  }

  void _logSessionStart() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<SupabaseService>().logActivity('app_open');
      }
    });
  }

  Future<void> _loadProfile() async {
    try {
      final profile = await context.read<SupabaseService>().getProfile();
      if (mounted) {
        setState(() {
          _profile = profile;
        });
      }
    } catch (e) {
      debugPrint('Error loading profile in MainScaffold: $e');
    }
  }

  void _goBranch(int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return 'Dashboard';
      case 1:
        return 'Community';
      case 2:
        return 'Practice';
      case 3:
        return 'Mock tests';
      case 4:
        return 'Your progress';
      default:
        return 'Medha';
    }
  }

  String _getSubtitle(int index) {
    switch (index) {
      case 0:
        return "Welcome back, ${_profile?.fullName ?? 'Aarav'} — here's your plan for today.";
      case 1:
        return "Learn together — ask, answer, and share tips.";
      case 2:
        return "Target your weak topics, one set at a time.";
      case 3:
        return "Full-length and sectional tests that match the real exam.";
      case 4:
        return "Track readiness, accuracy, and pace.";
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isDesktop = screenWidth > 850;

    return Consumer<NotificationService>(
      builder: (context, notifService, child) {
        final activeNotif = notifService.activeNotification;

        if (isDesktop) {
          // --- DESKTOP SIDEBAR + TOPBAR LAYOUT ---
          return Scaffold(
            backgroundColor: c.bg,
            body: PopScope(
              canPop: false,
              onPopInvoked: (didPop) async {
                if (didPop) return;
                final shouldPop = await _onWillPop(context);
                if (shouldPop && context.mounted) {
                  // Actually pop
                }
              },
              child: Column(
                children: [
                  const FocusMiniBar(),
                  Expanded(
                    child: Row(
                      children: [
                // 1. Sidebar Left
                Container(
                  width: 260,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
                  decoration: BoxDecoration(
                    color: c.surface,
                    border: Border(right: BorderSide(color: c.line, width: 1.5)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Brand Logo
                      Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: c.accent,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: c.accent.withValues(alpha: 0.13),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                )
                              ],
                            ),
                            child: const Icon(Icons.school_rounded, color: Colors.white, size: 21),
                          ),
                          const SizedBox(width: 11),
                          Text(
                            'Medha',
                            style: TextStyle(
                              color: c.ink,
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      // Navigation links
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _buildDesktopNavItem(0, Icons.home_outlined, Icons.home, 'Dashboard'),
                              _buildDesktopNavItem(1, Icons.people_alt_outlined, Icons.people_alt, 'Community'),
                              _buildDesktopNavItem(2, Icons.menu_book_outlined, Icons.menu_book, 'Practice'),
                              _buildDesktopNavItem(3, Icons.quiz_outlined, Icons.quiz, 'Mock tests'),
                              _buildDesktopNavItem(4, Icons.bar_chart_outlined, Icons.bar_chart, 'Progress'),
                            ],
                          ),
                        ),
                      ),
                      // Foot widgets (Streak + Profile)
                      Column(
                        children: [
                          // Streak Card
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
                            decoration: BoxDecoration(
                              color: c.accentWeak,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: c.accent,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(Icons.local_fire_department_rounded, color: Colors.white, size: 18),
                                ),
                                const SizedBox(width: 11),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '${_profile?.streakCount ?? 0}-day streak',
                                        style: TextStyle(
                                          color: c.accent,
                                          fontWeight: FontWeight.w800,
                                          fontSize: 15,
                                        ),
                                      ),
                                      Text(
                                        '${_profile?.totalXp ?? 0} XP',
                                        style: TextStyle(
                                          color: c.ink2,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          Container(height: 1, color: c.line, margin: const EdgeInsets.symmetric(horizontal: 8)),
                          const SizedBox(height: 14),
                          // User profile info
                          Row(
                            children: [
                              Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [c.accent, Colors.pinkAccent],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    (_profile?.fullName ?? 'Aarav').substring(0, 1).toUpperCase(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 11),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      _profile?.fullName ?? 'Aarav Sharma',
                                      style: TextStyle(
                                        color: c.ink,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      _profile?.targetExam ?? 'SSC CGL 2026',
                                      style: TextStyle(
                                        color: c.ink3,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // 2. Right Pane (Topbar + Content Shell)
                Expanded(
                  child: Column(
                    children: [
                      // Topbar
                      Container(
                        height: 80,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        decoration: BoxDecoration(
                          color: c.surface,
                          border: Border(bottom: BorderSide(color: c.line, width: 1.5)),
                        ),
                        child: Row(
                          children: [
                            // Title & Subtitle
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  _getTitle(widget.navigationShell.currentIndex),
                                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                        color: c.ink,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 22,
                                        letterSpacing: -0.5,
                                      ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _getSubtitle(widget.navigationShell.currentIndex),
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: c.ink2,
                                        fontSize: 12,
                                      ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            // Search bar
                            Container(
                              width: 260,
                              height: 40,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: c.bg,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: c.line),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.search, color: c.ink3, size: 18),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: TextField(
                                      decoration: InputDecoration(
                                        hintText: 'Search topics, tests, questions…',
                                        hintStyle: TextStyle(color: c.ink3, fontSize: 13, fontWeight: FontWeight.w500),
                                        border: InputBorder.none,
                                        isDense: true,
                                      ),
                                      style: TextStyle(color: c.ink, fontSize: 13),
                                      onSubmitted: (val) {
                                        if (val.trim().isNotEmpty) {
                                          context.push('/search?q=${Uri.encodeComponent(val)}');
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            // Accent Picker
                            Consumer<ThemeController>(
                              builder: (context, controller, child) {
                                return _buildAccentPicker(controller);
                              },
                            ),
                            const SizedBox(width: 16),
                            // Theme Toggle
                            Consumer<ThemeController>(
                              builder: (context, controller, child) {
                                final isDark = Theme.of(context).brightness == Brightness.dark;
                                return IconButton(
                                  icon: Icon(
                                    isDark ? Icons.wb_sunny_outlined : Icons.nightlight_round_outlined,
                                    color: c.ink,
                                    size: 20,
                                  ),
                                  onPressed: () {
                                    controller.setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);
                                  },
                                );
                              },
                            ),
                            // Notifications
                            IconButton(
                              icon: Icon(Icons.notifications_none_rounded, color: c.ink, size: 20),
                              onPressed: () => context.push('/notifications'),
                            ),
                          ],
                        ),
                      ),
                      // Main Content Area
                      Expanded(
                        child: Stack(
                          children: [
                            widget.navigationShell,
                            AnimatedPositioned(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOutBack,
                              top: activeNotif != null ? 16 : -100,
                              left: 16,
                              right: 16,
                              child: activeNotif != null
                                  ? _buildInAppNotificationBanner(context, activeNotif, notifService)
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
        } else {
          // --- MOBILE DOCKED BOTTOM NAV LAYOUT ---
          return Scaffold(
            backgroundColor: c.bg,
            body: PopScope(
              canPop: false,
              onPopInvoked: (didPop) async {
                if (didPop) return;
                final shouldPop = await _onWillPop(context);
                if (shouldPop && context.mounted) {
                  // Can't manually pop easily with go_router without knowing where we are,
                  // but usually they just close the app from the system back button.
                }
              },
              child: SafeArea(
                bottom: false,
                maintainBottomViewPadding: true,
                child: Column(
                  children: [
                    const FocusMiniBar(),
                    Expanded(
                      child: Stack(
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
                    ),
                  ],
                ),
              ),
            ),
            bottomNavigationBar: SafeArea(
              bottom: true,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Container(
                  height: 72,
                  decoration: BoxDecoration(
                    color: c.surface.withValues(alpha: 0.86),
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(color: c.line, width: 1.5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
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
        }
      },
    );
  }

  Future<bool> _onWillPop(BuildContext context) async {
    final focusService = context.read<FocusService>();
    if (focusService.hasActiveSession) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: context.prep.surface,
          title: Text('Exit App?', style: TextStyle(color: context.prep.ink)),
          content: Text('You have an active focus session. Exiting the app will end it and you will lose your progress.', style: TextStyle(color: context.prep.ink2)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text('Cancel', style: TextStyle(color: context.prep.ink3)),
            ),
            TextButton(
              onPressed: () {
                focusService.succumbToUrge(); // End session
                Navigator.pop(context, true);
              },
              child: Text('End Session & Exit', style: TextStyle(color: context.prep.warn)),
            ),
          ],
        ),
      );
      return confirm ?? false;
    }
    return true;
  }

  Widget _buildDesktopNavItem(int index, IconData icon, IconData selectedIcon, String label) {
    final c = context.prep;
    final isSelected = widget.navigationShell.currentIndex == index;
    final accent = c.accent;

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: InkWell(
        onTap: () => _goBranch(index),
        borderRadius: BorderRadius.circular(13),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
          decoration: BoxDecoration(
            color: isSelected ? c.accentWeak : Colors.transparent,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Row(
            children: [
              Icon(
                isSelected ? selectedIcon : icon,
                color: isSelected ? accent : c.ink2,
                size: 21,
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: isSelected ? accent : c.ink2,
                    fontSize: 15,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  ),
                ),
              ),
              if (index == 1) // Community badge matching web prototype
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: accent,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    '3',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAccentPicker(ThemeController controller) {
    final List<Color> accents = [
      const Color(0xFFF97316),
      const Color(0xFF4F46E5),
      const Color(0xFF14B8A6),
      const Color(0xFF7C3AED),
    ];

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: accents.map((color) {
        final isSelected = controller.accent.value == color.value;
        return GestureDetector(
          onTap: () => controller.setAccent(color),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
              border: isSelected
                  ? Border.all(color: Colors.white, width: 2)
                  : Border.all(color: Colors.transparent, width: 2),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: color.withValues(alpha: 0.4),
                        blurRadius: 6,
                        spreadRadius: 1,
                      )
                    ]
                  : null,
            ),
          ),
        );
      }).toList(),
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
            // Shrink rather than wrap when the system font size is large.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: TextStyle(
                    color: isSelected ? accent : c.ink3,
                    fontSize: 11,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                  ),
                ),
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
        shadowColor: Colors.black.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(R.sm),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(R.sm),
            border: Border.all(color: c.accent.withValues(alpha: 0.5), width: 1.5),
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
