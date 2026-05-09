import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:exam_prep_os/screens/main_scaffold.dart';
import 'package:exam_prep_os/screens/home_screen.dart';
import 'package:exam_prep_os/screens/planner_screen.dart';
import 'package:exam_prep_os/screens/practice_screen.dart';
import 'package:exam_prep_os/screens/tests_screen.dart';
import 'package:exam_prep_os/screens/analytics_screen.dart';
import 'package:exam_prep_os/screens/revision_screen.dart';
import 'package:exam_prep_os/screens/mock_test_screen.dart';
import 'package:exam_prep_os/screens/strategy_screen.dart';
import 'package:exam_prep_os/screens/ai_assistant_screen.dart';
import 'package:exam_prep_os/screens/settings_screen.dart';
import 'package:exam_prep_os/screens/onboarding_screen.dart';
import 'package:exam_prep_os/screens/profile_screen.dart';
import 'package:exam_prep_os/screens/result_detail_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final GlobalKey<NavigatorState> _plannerNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'planner');
final GlobalKey<NavigatorState> _practiceNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'practice');
final GlobalKey<NavigatorState> _testsNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'tests');
final GlobalKey<NavigatorState> _analyticsNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'analytics');

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/onboarding',
  routes: [
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainScaffold(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          navigatorKey: _homeNavigatorKey,
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
              routes: [
                GoRoute(
                  path: 'revision',
                  builder: (context, state) => const RevisionScreen(),
                ),
                GoRoute(
                  path: 'ai-assistant',
                  builder: (context, state) => const AIAssistantScreen(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _plannerNavigatorKey,
          routes: [
            GoRoute(
              path: '/planner',
              builder: (context, state) => const PlannerScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _practiceNavigatorKey,
          routes: [
            GoRoute(
              path: '/practice',
              builder: (context, state) => const PracticeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _testsNavigatorKey,
          routes: [
            GoRoute(
              path: '/tests',
              builder: (context, state) => const TestsScreen(),
              routes: [
                GoRoute(
                  path: 'mock-test',
                  builder: (context, state) => const MockTestScreen(),
                ),
                GoRoute(
                  path: 'result-detail',
                  builder: (context, state) => const ResultDetailScreen(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _analyticsNavigatorKey,
          routes: [
            GoRoute(
              path: '/analytics',
              builder: (context, state) => const AnalyticsScreen(),
              routes: [
                GoRoute(
                  path: 'strategy',
                  builder: (context, state) => const StrategyScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);

