import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:exam_prep_os/screens/main_scaffold.dart';
import 'package:exam_prep_os/screens/home_screen.dart';
import 'package:exam_prep_os/screens/planner_screen.dart';
import 'package:exam_prep_os/learn/explore_repository.dart';
import 'package:exam_prep_os/screens/explore_screen.dart';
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
import 'package:exam_prep_os/screens/auth_screen.dart';
import 'package:exam_prep_os/screens/topic_selection_screen.dart';
import 'package:exam_prep_os/screens/active_practice_screen.dart';
import 'package:exam_prep_os/screens/live_test_screen.dart';
import 'package:exam_prep_os/screens/concept_deck_screen.dart';
import 'package:exam_prep_os/screens/search_screen.dart';
import 'package:exam_prep_os/screens/learn_screen.dart';
import 'package:exam_prep_os/screens/lesson_screen.dart';
import 'package:exam_prep_os/screens/dev/design_preview_screen.dart';
import 'package:exam_prep_os/screens/notifications_screen.dart';

import 'package:exam_prep_os/screens/profile_setup_screen.dart';
import 'package:exam_prep_os/screens/generating_plan_screen.dart';
import 'package:exam_prep_os/screens/league_screen.dart';
import 'package:exam_prep_os/screens/feed/story_screen.dart';
import 'package:exam_prep_os/screens/feed/dash_screen.dart';
import 'package:exam_prep_os/learn/feed_builder.dart';
import 'package:exam_prep_os/screens/focus/focus_setup_screen.dart';
import 'package:exam_prep_os/screens/focus/focus_active_screen.dart';
import 'package:exam_prep_os/screens/focus/focus_completion_screen.dart';
import 'package:exam_prep_os/screens/focus/focus_analytics_screen.dart';
import 'package:exam_prep_os/screens/diagnostic_assessment_screen.dart';
import 'package:exam_prep_os/screens/question_feedback_screen.dart';
import 'package:exam_prep_os/screens/session_summary_screen.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/models/question.dart';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:exam_prep_os/screens/sandbox/mock_profile_screen.dart';
import 'package:exam_prep_os/screens/sandbox/mock_forum_screen.dart';
import 'package:exam_prep_os/screens/forum/forum_screen.dart';
import 'package:exam_prep_os/screens/forum/create_post_screen.dart';
import 'package:exam_prep_os/screens/forum/post_detail_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final GlobalKey<NavigatorState> _learnNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'learn');
final GlobalKey<NavigatorState> _practiceNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'practice');
final GlobalKey<NavigatorState> _testsNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'tests');
final GlobalKey<NavigatorState> _meNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'me');

/// Whether the user finished onboarding: true/false, or null when it can't be
/// checked. A completed onboarding is remembered on the device, so the router
/// doesn't hit the network on every navigation and the app opens offline.
Future<bool?> _onboardingCompleted(String userId) async {
  final key = 'onboarding_completed_$userId';
  final prefs = await SharedPreferences.getInstance();
  if (prefs.getBool(key) == true) return true;
  try {
    final response = await Supabase.instance.client
        .from('profiles')
        .select('onboarding_completed')
        .eq('id', userId)
        .maybeSingle()
        .timeout(const Duration(seconds: 5));
    final done = response != null && response['onboarding_completed'] == true;
    if (done) await prefs.setBool(key, true);
    return done;
  } catch (e) {
    debugPrint('Router: could not check onboarding status: $e');
    return null;
  }
}

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/auth',
  redirect: (context, state) async {
    final session = Supabase.instance.client.auth.currentSession;
    final isLoggingIn = state.matchedLocation == '/auth' || state.matchedLocation == '/onboarding';

    if (session == null && !isLoggingIn) {
      return '/auth';
    }
    
    if (session != null) {
      final isOnboardingScreen = state.matchedLocation == '/profile-setup' ||
          state.matchedLocation == '/generating-plan' ||
          state.matchedLocation == '/diagnostic-test' ||
          state.matchedLocation == '/onboarding';

      if (!isOnboardingScreen && state.matchedLocation != '/auth') {
        // Unknown (offline or slow network): let them stay where they are.
        final done = await _onboardingCompleted(session.user.id);
        if (done == false) return '/profile-setup';
      } else if (isLoggingIn) {
        // Unknown on startup: assume a returning user so cached data works offline.
        final done = await _onboardingCompleted(session.user.id);
        return done == false ? '/profile-setup' : '/home';
      }
    }
    return null;
  },
  routes: [
    GoRoute(
      path: '/dev/design',
      builder: (context, state) => const DesignPreviewScreen(),
    ),
    GoRoute(
      path: '/search',
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),
    GoRoute(
      path: '/sandbox/profile',
      builder: (context, state) => const MockProfileScreen(),
    ),
    GoRoute(
      path: '/sandbox/forum',
      builder: (context, state) => const MockForumScreen(),
    ),
    GoRoute(
      path: '/planner',
      builder: (context, state) => const PlannerScreen(),
    ),
    GoRoute(
      path: '/forum/create',
      builder: (context, state) => const CreatePostScreen(),
    ),
    GoRoute(
      path: '/forum/post',
      builder: (context, state) {
        final post = state.extra as Map<String, dynamic>;
        return PostDetailScreen(post: post);
      },
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/auth',
      builder: (context, state) => const AuthScreen(),
    ),
    GoRoute(
      path: '/profile-setup',
      builder: (context, state) => const ProfileSetupScreen(),
    ),
    GoRoute(
      path: '/generating-plan',
      builder: (context, state) => const GeneratingPlanScreen(),
    ),
    GoRoute(
      path: '/focus/setup',
      builder: (context, state) => const FocusSetupScreen(),
    ),
    GoRoute(
      path: '/focus/active',
      builder: (context, state) {
        final config = state.extra as Map<String, dynamic>? ?? {'duration': 25, 'sound': 'none'};
        return FocusActiveScreen(config: config);
      },
    ),
    GoRoute(
      path: '/focus/complete',
      builder: (context, state) {
        final results = state.extra as Map<String, dynamic>? ?? {};
        return FocusCompletionScreen(results: results);
      },
    ),
    GoRoute(
      path: '/focus/analytics',
      builder: (context, state) => const FocusAnalyticsScreen(),
    ),
    GoRoute(
      path: '/diagnostic-test',
      builder: (context, state) => const DiagnosticAssessmentScreen(),
    ),
    GoRoute(
      path: '/forum',
      builder: (context, state) => const ForumScreen(),
    ),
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
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) {
        final userId = state.uri.queryParameters['userId'];
        return ProfileScreen(targetUserId: userId);
      },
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
                GoRoute(
                  path: 'league',
                  builder: (context, state) => const LeagueScreen(),
                ),
                GoRoute(
                  path: 'dash',
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (context, state) => DashScreen(cards: state.extra as List<FeedCard>),
                ),
                GoRoute(
                  path: 'story',
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (context, state) => StoryScreen(args: state.extra as StoryArgs),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _practiceNavigatorKey,
          routes: [
            GoRoute(
              path: '/practice',
              builder: (context, state) => const ExploreScreen(),
              routes: [
                GoRoute(
                  path: 'explore',
                  builder: (context, state) => ExploreTopicScreen(node: state.extra as ExploreNode),
                ),
                GoRoute(
                  path: 'topics',
                  builder: (context, state) {
                    final extra = state.extra as Map<String, dynamic>?;
                    final isMixedDrill = extra?['isMixedDrill'] ?? false;
                    return TopicSelectionScreen(isMixedDrill: isMixedDrill);
                  },
                ),
                GoRoute(
                  path: 'active',
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (context, state) {
                    if (state.extra is Map<String, dynamic>) {
                      final map = state.extra as Map<String, dynamic>;
                      final rawTopic = map['topic'];
                      return ActivePracticeScreen(
                        topic: rawTopic is Topic
                            ? rawTopic
                            : Topic.fromJson(Map<String, dynamic>.from((rawTopic ?? map) as Map)),
                        preloadedQuestions: map['questions'] as List<Question>?,
                      );
                    }
                    final topic = state.extra as Topic;
                    return ActivePracticeScreen(topic: topic);
                  },
                ),
                GoRoute(
                  path: 'summary',
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (context, state) {
                    final data = state.extra as Map<String, dynamic>? ?? {};
                    return SessionSummaryScreen(summaryData: data);
                  },
                ),
                GoRoute(
                  path: 'feedback',
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (context, state) {
                    final extra = state.extra as Map<String, dynamic>?;
                    return QuestionFeedbackScreen(isCorrect: extra?['isCorrect'] ?? true);
                  },
                ),
                GoRoute(
                  path: 'concepts',
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (context, state) {
                    if (state.extra is Topic) {
                      return ConceptDeckScreen(topic: state.extra as Topic);
                    } else if (state.extra is Map<String, dynamic>) {
                      final map = state.extra as Map<String, dynamic>;
                      return ConceptDeckScreen(
                        topic: map['topic'] as Topic,
                        initialCapsuleId: map['capsuleId'] as String?,
                      );
                    } else if (state.extra is String) {
                      return ConceptDeckScreen(deckTitle: state.extra as String);
                    }
                    return const ConceptDeckScreen();
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _learnNavigatorKey,
          routes: [
            GoRoute(
              path: '/learn',
              builder: (context, state) => const LearnScreen(),
              routes: [
                GoRoute(
                  path: 'lesson',
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (context, state) => LessonScreen(args: state.extra as LessonArgs),
                ),
              ],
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
                  path: 'live-test',
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (context, state) {
                    final config = state.extra as Map<String, dynamic>? ?? {};
                    return LiveTestScreen(config: config);
                  },
                ),
                GoRoute(
                  path: 'result-detail',
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (context, state) {
                    final args = state.extra as Map<String, dynamic>? ?? {};
                    return ResultDetailScreen(args: args);
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _meNavigatorKey,
          routes: [
            GoRoute(
              path: '/me',
              builder: (context, state) => const ProfileScreen(isTab: true),
            ),
          ],
        ),
      ],
    ),
  ],
);
