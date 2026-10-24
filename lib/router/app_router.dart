import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:exam_prep_os/screens/main_scaffold.dart';
import 'package:exam_prep_os/screens/tests_screen.dart';
import 'package:exam_prep_os/screens/analytics_screen.dart';
import 'package:exam_prep_os/screens/ai_assistant_screen.dart';
import 'package:exam_prep_os/screens/settings_screen.dart';
import 'package:exam_prep_os/screens/profile_screen.dart';
import 'package:exam_prep_os/screens/result_detail_screen.dart';
import 'package:exam_prep_os/screens/auth/password_screens.dart';
import 'package:exam_prep_os/screens/auth/phone_screen.dart';
import 'package:exam_prep_os/screens/auth/welcome_screen.dart';
import 'package:exam_prep_os/screens/auth/splash_screen.dart';
import 'package:exam_prep_os/screens/active_practice_screen.dart';
import 'package:exam_prep_os/screens/live_test_screen.dart';
import 'package:exam_prep_os/screens/concept_deck_screen.dart';
import 'package:exam_prep_os/screens/search_screen.dart';
import 'package:exam_prep_os/screens/dev/design_preview_screen.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/screens/community/community_screen.dart';
import 'package:exam_prep_os/screens/feed/feed_screen.dart';
import 'package:exam_prep_os/screens/me/interests_screen.dart';
import 'package:exam_prep_os/screens/me/me_screen.dart';
import 'package:exam_prep_os/screens/notifications_screen.dart';

import 'package:exam_prep_os/screens/auth/onboarding_screen.dart';
import 'package:exam_prep_os/screens/feed/story_screen.dart';
import 'package:exam_prep_os/screens/feed/dash_screen.dart';
import 'package:exam_prep_os/learn/feed_builder.dart';
import 'package:exam_prep_os/screens/focus/focus_setup_screen.dart';
import 'package:exam_prep_os/screens/focus/focus_active_screen.dart';
import 'package:exam_prep_os/screens/focus/focus_completion_screen.dart';
import 'package:exam_prep_os/screens/focus/focus_analytics_screen.dart';
import 'package:exam_prep_os/screens/session_summary_screen.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/models/question.dart';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:exam_prep_os/screens/forum/create_post_screen.dart';
import 'package:exam_prep_os/screens/forum/post_detail_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _feedNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'feed');
final GlobalKey<NavigatorState> _communityNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'community');
final GlobalKey<NavigatorState> _testsNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'tests');
final GlobalKey<NavigatorState> _meNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'me');

/// Whether the user finished onboarding: true/false, or null when it can't be
/// checked. A completed onboarding is remembered on the device, so the router
/// doesn't hit the network on every navigation and the app opens offline.
Future<bool?> onboardingCompleted(String userId) async {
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

const _legacyTabs = {'/home': '/feed', '/practice': '/feed', '/learn': '/feed', '/me-new': '/me', '/forum': '/community'};

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/splash',
  redirect: (context, state) async {
    // The splash decides where to go once startup is done.
    if (state.matchedLocation == '/splash') return null;
    // The tabs before M6.10 (Home, Explore, Learn, the trial Me tab) forward
    // to the new ones, so older links still land somewhere sensible.
    final legacy = _legacyTabs[state.matchedLocation];
    if (legacy != null) return legacy;
    final session = Supabase.instance.client.auth.currentSession;
    final isLoggingIn = state.matchedLocation.startsWith('/auth');

    if (session == null && !isLoggingIn) {
      return '/auth';
    }
    
    if (session != null) {
      final isOnboardingScreen = state.matchedLocation == '/onboarding';

      if (!isOnboardingScreen && !isLoggingIn) {
        // Unknown (offline or slow network): let them stay where they are.
        final done = await onboardingCompleted(session.user.id);
        if (done == false) return '/onboarding';
      } else if (isLoggingIn) {
        // Unknown on startup: assume a returning user so cached data works offline.
        final done = await onboardingCompleted(session.user.id);
        return done == false ? '/onboarding' : '/feed';
      }
    }
    return null;
  },
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/dev/design',
      builder: (context, state) => const DesignPreviewScreen(),
    ),
    // A topic's feed over the tabs (from a forum post about a card).
    GoRoute(
      path: '/topic',
      builder: (context, state) => FeedScreen(initial: state.extra as FeedSelection?),
    ),
    // A card's thread ("Discuss" on a card).
    GoRoute(
      path: '/thread',
      builder: (context, state) {
        final card = state.extra as Map<String, String>?;
        return CommunityScreen(cardId: card?['id'], cardTitle: card?['title']);
      },
    ),
    // Every card kind, for checking on a phone (hidden design page).
    GoRoute(
      path: '/samples',
      builder: (context, state) => const FeedScreen(samples: true),
    ),
    // Draft bundles and card text before they go live (hidden design page).
    GoRoute(
      path: '/preview',
      builder: (context, state) => const FeedScreen(preview: true),
    ),
    // Pages still opened from screens that remain (the full profile,
    // practice, search, the concept deck).
    GoRoute(
      path: '/home/ai-assistant',
      builder: (context, state) => const AIAssistantScreen(),
    ),
    GoRoute(
      path: '/home/dash',
      builder: (context, state) => DashScreen(cards: state.extra as List<FeedCard>),
    ),
    GoRoute(
      path: '/home/story',
      builder: (context, state) => StoryScreen(args: state.extra as StoryArgs),
    ),
    GoRoute(
      path: '/practice/active',
      builder: (context, state) {
        if (state.extra is Map<String, dynamic>) {
          final map = state.extra as Map<String, dynamic>;
          final rawTopic = map['topic'];
          return ActivePracticeScreen(
            topic: rawTopic is Topic ? rawTopic : Topic.fromJson(Map<String, dynamic>.from((rawTopic ?? map) as Map)),
            preloadedQuestions: map['questions'] as List<Question>?,
          );
        }
        final topic = state.extra as Topic;
        return ActivePracticeScreen(topic: topic);
      },
    ),
    GoRoute(
      path: '/practice/summary',
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>? ?? {};
        return SessionSummaryScreen(summaryData: data);
      },
    ),
    GoRoute(
      path: '/practice/concepts',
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
    GoRoute(
      path: '/interests',
      builder: (context, state) => const InterestsScreen(),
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
      path: '/forum/create',
      builder: (context, state) {
        final card = state.extra as Map<String, String>?;
        return CreatePostScreen(cardId: card?['id'], cardTitle: card?['title']);
      },
    ),
    GoRoute(
      path: '/forum/post',
      builder: (context, state) {
        final post = state.extra as Map<String, dynamic>;
        return PostDetailScreen(post: post);
      },
    ),
    GoRoute(
      path: '/auth',
      builder: (context, state) => const WelcomeScreen(),
      routes: [
        GoRoute(path: 'phone', builder: (context, state) => const PhoneScreen()),
        GoRoute(
          path: 'password',
          builder: (context, state) => PasswordSignInScreen(byUsername: state.uri.queryParameters['by'] == 'username'),
        ),
        GoRoute(path: 'signup', builder: (context, state) => const SignUpScreen()),
        GoRoute(path: 'forgot', builder: (context, state) => const ForgotPasswordScreen()),
      ],
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    // Accounts made before usernames pick one (once, after the splash).
    GoRoute(
      path: '/username',
      builder: (context, state) => const OnboardingScreen(usernameOnly: true),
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
      path: '/analytics',
      builder: (context, state) => const AnalyticsScreen(),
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
          navigatorKey: _feedNavigatorKey,
          routes: [
            GoRoute(
              path: '/feed',
              builder: (context, state) => const FeedScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _communityNavigatorKey,
          routes: [
            GoRoute(
              path: '/community',
              builder: (context, state) => const CommunityScreen(),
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
              builder: (context, state) => const MeScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
