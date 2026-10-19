import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/profile.dart';
import '../models/topic.dart';
import '../models/question.dart';
import '../models/study_plan.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:intl/intl.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  // Local cache for optimistic updates
  final Map<String, double> _performanceCache = {};
  Map<String, double> get performanceCache => _performanceCache;
  String? _cachedUserId;

  /// Returns a snapshot of the local performance cache for instant UI reads
  Map<String, double> getCachedPerformance() => Map<String, double>.from(_performanceCache);

  Future<void> init() async {
    await _loadCache();
  }

  Future<void> _loadCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _cachedUserId = prefs.getString('cached_user_id');
      
      final currentId = _client.auth.currentUser?.id;
      if (currentId != null && _cachedUserId != currentId) {
        _performanceCache.clear();
        await prefs.remove('performance_cache');
        _cachedUserId = currentId;
        await prefs.setString('cached_user_id', currentId);
        return;
      }

      final cacheStr = prefs.getString('performance_cache');
      if (cacheStr != null) {
        final Map<String, dynamic> decoded = json.decode(cacheStr);
        decoded.forEach((key, value) {
          _performanceCache[key] = (value as num).toDouble();
        });
        debugPrint('DEBUG: Local performance cache loaded (${_performanceCache.length} items)');
      }
    } catch (e) {
      debugPrint('ERROR loading local cache: $e');
    }
  }

  Future<void> _saveCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('performance_cache', json.encode(_performanceCache));
    } catch (e) {
      debugPrint('ERROR saving local cache: $e');
    }
  }

  // Auth Streams
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;
  User? get currentUser => _client.auth.currentUser;

  // Profile Operations
  Future<Profile?> getProfile() async {
    try {
      final userId = effectiveUserId;

      final response = await _client
          .from('profiles')
          .select()
          .eq('id', userId)
          .maybeSingle();
      
      if (response == null) return null;
      return Profile.fromJson(response);
    } catch (e) {
      debugPrint('ERROR in getProfile: $e');
      return null;
    }
  }

  Future<void> updateProfile(Profile profile) async {
    try {
      await _client.from('profiles').upsert(profile.toJson());
    } catch (e) {
      debugPrint('ERROR in updateProfile: $e');
    }
  }

  // Auth Operations
  Future<AuthResponse> signIn({required String email, required String password}) async {
    return await _client.auth.signInWithPassword(email: email, password: password);
  }

  Future<AuthResponse> signInAnonymously() async {
    return await _client.auth.signInAnonymously();
  }

  Future<AuthResponse> signUp({required String email, required String password}) async {
    return await _client.auth.signUp(email: email, password: password);
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
    _performanceCache.clear();
    _cachedUserId = null;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('performance_cache');
      await prefs.remove('cached_user_id');
    } catch (e) {
      debugPrint('ERROR clearing cache on sign out: $e');
    }
  }

  Future<void> signInWithPhone(String phone) async {
    await _client.auth.signInWithOtp(
      phone: phone,
    );
  }

  Future<AuthResponse> verifyPhoneOTP({required String phone, required String token}) async {
    return await _client.auth.verifyOTP(
      type: OtpType.sms,
      phone: phone,
      token: token,
    );
  }

  Future<AuthResponse> signInWithGoogle() async {
    final webClientId = dotenv.env['GOOGLE_WEB_CLIENT_ID'];

    if (webClientId == null) throw 'Google Web Client ID not found in .env';

    final GoogleSignIn googleSignIn = GoogleSignIn(
      serverClientId: webClientId,
    );

    final googleUser = await googleSignIn.signIn();
    if (googleUser == null) throw 'Google Sign-In was cancelled.';

    final googleAuth = await googleUser.authentication;
    final accessToken = googleAuth.accessToken;
    final idToken = googleAuth.idToken;

    if (idToken == null) throw 'No ID Token found.';

    return await _client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: accessToken,
    );
  }

  // --- Content Operations ---

  Future<Set<String>> _getAllParentIds() async {
    try {
      final response = await _client.from('topics').select('parent_id').not('parent_id', 'is', null);
      return (response as List).map((row) => row['parent_id'] as String).toSet();
    } catch (_) {
      return {};
    }
  }

  /// Fetch all root subjects
  Future<List<Topic>> getSubjects() async {
    try {
      final response = await _client
          .from('topics')
          .select()
          .filter('parent_id', 'is', null)
          .eq('is_active', true);
      
      final parentIds = await _getAllParentIds();
      
      return (response as List).map((json) {
        final topic = Topic.fromJson(json);
        return Topic(
          id: topic.id,
          parentId: topic.parentId,
          subject: topic.subject,
          name: topic.name,
          weightage: topic.weightage,
          isActive: topic.isActive,
          description: topic.description,
          hasChildren: parentIds.contains(topic.id),
        );
      }).toList();
    } catch (e) {
      debugPrint('ERROR in getSubjects: $e');
      return [];
    }
  }

  /// Fetch subtopics for a given subject/topic
  Future<List<Topic>> getSubTopics(String parentId, {String? parentName}) async {
    try {
      var response = await _client
          .from('topics')
          .select()
          .eq('parent_id', parentId)
          .eq('is_active', true);
          
      final parentIds = await _getAllParentIds();
      
      return (response as List).map((json) {
        final topic = Topic.fromJson(json);
        return Topic(
          id: topic.id,
          parentId: topic.parentId,
          subject: topic.subject,
          name: topic.name,
          weightage: topic.weightage,
          isActive: topic.isActive,
          description: topic.description,
          hasChildren: parentIds.contains(topic.id),
        );
      }).toList();
    } catch (_) {
      return [];
    }
  }

  /// Fetch questions for a topic
  /// Active questions for a topic. Returns an empty list on failure unless
  /// [throwOnError] is set, so callers can tell "offline" from "no questions".
  Future<List<Question>> getQuestions(String topicId, {bool throwOnError = false}) async {
    try {
      final response = await _client
          .from('questions')
          .select()
          .eq('topic_id', topicId)
          .eq('is_active', true);
      
      return (response as List).map((json) => Question.fromJson(json)).toList();
    } catch (_) {
      if (throwOnError) rethrow;
      return [];
    }
  }

  // --- Revision / Spaced Repetition Operations ---

  /// Fetch all topics currently due for revision
  Future<List<Map<String, dynamic>>> getScheduledRevisionTasks() async {
    final userId = effectiveUserId;
    final prefs = await SharedPreferences.getInstance();
    final cacheKey = 'scheduled_revisions_$userId';

    try {
      final today = DateTime.now().toIso8601String().split('T').first;

      final response = await _client
          .from('topic_revision')
          .select('*, topics(id, name, subject)')
          .eq('user_id', userId)
          .lte('next_revision_date', today)
          .order('next_revision_date', ascending: true);

      final tasks = List<Map<String, dynamic>>.from(response as List);
      await prefs.setString(cacheKey, jsonEncode(tasks));
      return tasks;
    } catch (e) {
      debugPrint('ERROR in getScheduledRevisionTasks: $e');
      final cachedStr = prefs.getString(cacheKey);
      if (cachedStr != null) {
        try {
          return List<Map<String, dynamic>>.from(jsonDecode(cachedStr));
        } catch (_) {}
      }
      return [];
    }
  }

  /// Schedule/update revision date for a topic in Supabase
  Future<void> upsertTopicRevision(String topicId, String nextRevisionDate, int cycleCount) async {
    final userId = effectiveUserId;
    try {
      await _client.from('topic_revision').upsert({
        'user_id': userId,
        'topic_id': topicId,
        'next_revision_date': nextRevisionDate,
        'cycle_count': cycleCount,
      });
      debugPrint('Successfully upserted topic_revision for topic $topicId to $nextRevisionDate (cycle: $cycleCount)');
    } catch (e) {
      debugPrint('Error upserting topic_revision: $e');
    }
  }

  // --- Practice Operations ---

  /// Log a practice attempt
  Future<void> logAttempt({
    required String questionId,
    required bool isCorrect,
    required int timeTakenSeconds,
    String? sessionId,
    String? mistakeCategory,
  }) async {
    final userId = effectiveUserId;
    
    // Validate UUIDs to prevent crashes with dummy/fallback data
    final uuidRegex = RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$', caseSensitive: false);
    if (!uuidRegex.hasMatch(questionId)) {
      debugPrint('Skipping logAttempt: invalid UUID for questionId: $questionId');
      return;
    }
    if (sessionId != null && !uuidRegex.hasMatch(sessionId)) {
      debugPrint('Skipping logAttempt: invalid UUID for sessionId: $sessionId');
      return;
    }

    try {
      await _client.from('user_attempts').insert({
        'user_id': userId,
        'question_id': questionId,
        'session_id': sessionId,
        'is_correct': isCorrect,
        'time_taken_seconds': timeTakenSeconds,
        'mistake_category': mistakeCategory,
      });
    } catch (e) {
      debugPrint('ERROR: logAttempt failed: $e');
    }
  }

  /// Get high-level dashboard stats
  Future<Map<String, dynamic>> getDashboardStats() async {
    final userId = effectiveUserId;
    final prefs = await SharedPreferences.getInstance();
    final cacheKey = 'dashboard_stats_$userId';
    
    try {
      // 1. Fetch solved questions
      final response = await _client
          .from('user_topic_performance')
          .select('total_attempts, correct_attempts')
          .eq('user_id', userId);

      int totalSolved = 0;
      int totalCorrect = 0;
      
      if ((response as List).isNotEmpty) {
        for (var item in (response as List)) {
          totalSolved += (item['total_attempts'] as num).toInt();
          totalCorrect += (item['correct_attempts'] as num).toInt();
        }
      }

      double accuracy = totalSolved > 0 ? (totalCorrect / totalSolved) * 100 : 0;

      // 2. Fetch current streak from user_streaks
      int streak = 0;
      try {
        final streakRes = await _client
            .from('user_streaks')
            .select('current_streak')
            .eq('user_id', userId)
            .maybeSingle();
        if (streakRes != null) {
          streak = (streakRes['current_streak'] as num).toInt();
        }
      } catch (_) {}

      // 3. Fetch count of completed mock tests
      int mockTestsCount = 0;
      try {
        final testsRes = await _client
            .from('tests')
            .select('id')
            .eq('user_id', userId)
            .gt('time_taken_seconds', 0);
        mockTestsCount = (testsRes as List).length;
      } catch (_) {}

      final data = {
        'accuracy': accuracy.toStringAsFixed(1),
        'solved': totalSolved,
        'streak': streak,
        'mockTestsCount': mockTestsCount,
      };

      await prefs.setString(cacheKey, jsonEncode(data));
      return data;
    } catch (e) {
      debugPrint('ERROR in getDashboardStats: $e');
      final cachedStr = prefs.getString(cacheKey);
      if (cachedStr != null) {
        try {
          return Map<String, dynamic>.from(jsonDecode(cachedStr));
        } catch (_) {}
      }
      return {
        'accuracy': '0.0',
        'solved': 0,
        'streak': 0,
        'mockTestsCount': 0,
      };
    }
  }

  /// Fetch top profiles for the global leaderboard
  Future<List<Profile>> getLeaderboardProfiles() async {
    try {
      final response = await _client
          .from('profiles')
          .select()
          .order('total_xp', ascending: false)
          .limit(20);
      
      return (response as List).map((row) => Profile.fromJson(row)).toList();
    } catch (e) {
      debugPrint('ERROR in getLeaderboardProfiles: $e');
      return [];
    }
  }

  /// Fetch comprehensive public profile data for any user
  Future<Map<String, dynamic>> getPublicProfileData(String targetUserId) async {
    try {
      // 1. Fetch basic profile
      final profileRes = await _client.from('profiles').select().eq('id', targetUserId).maybeSingle();
      if (profileRes == null) throw Exception('Profile not found');
      
      final profile = Profile.fromJson(profileRes);

      // 2. Fetch stats (Streak, Mock Tests Count)
      int streak = 0;
      try {
        final streakRes = await _client.from('user_streaks').select('current_streak').eq('user_id', targetUserId).maybeSingle();
        if (streakRes != null) streak = (streakRes['current_streak'] as num).toInt();
      } catch (_) {}

      int mockCount = 0;
      try {
        final testsRes = await _client.from('tests').select('id').eq('user_id', targetUserId).gt('time_taken_seconds', 0);
        mockCount = (testsRes as List).length;
      } catch (_) {}

      // 3. Fetch Combat Record (Top Strength / Weakness)
      final perfRes = await _client
          .from('user_topic_performance')
          .select('accuracy, total_attempts, topics(name, subject)')
          .eq('user_id', targetUserId)
          .gt('total_attempts', 5);

      Map<String, dynamic>? topStrength;
      Map<String, dynamic>? topWeakness;

      if ((perfRes as List).isNotEmpty) {
        final sortedList = List<Map<String, dynamic>>.from(perfRes);
        sortedList.sort((a, b) => (a['accuracy'] as num).compareTo(b['accuracy'] as num));
        
        final weakest = sortedList.first;
        final strongest = sortedList.last;

        topWeakness = {
          'subject': weakest['topics']?['subject'] ?? 'General',
          'topic': weakest['topics']?['name'] ?? 'Unknown',
          'accuracy': weakest['accuracy'],
        };
        
        topStrength = {
          'subject': strongest['topics']?['subject'] ?? 'General',
          'topic': strongest['topics']?['name'] ?? 'Unknown',
          'accuracy': strongest['accuracy'],
        };
      }

      return {
        'profile': profile,
        'streak': streak,
        'mockCount': mockCount,
        'created_at': profileRes['created_at'],
        'topStrength': topStrength,
        'topWeakness': topWeakness,
      };
    } catch (e) {
      debugPrint('ERROR in getPublicProfileData: $e');
      rethrow;
    }
  }

  /// Fetch activity intensity map for the last [days] days
  Future<Map<String, double>> getActivityHeatmap(String targetUserId, {int days = 30}) async {
    try {
      final thirtyDaysAgo = DateTime.now().subtract(Duration(days: days)).toIso8601String();
      final response = await _client
          .from('user_activity')
          .select('created_at, activity_type')
          .eq('user_id', targetUserId)
          .gte('created_at', thirtyDaysAgo);

      final Map<String, double> heatmap = {};
      
      for (var act in (response as List)) {
        final dateStr = (act['created_at'] as String).split('T').first;
        final type = act['activity_type'] as String;
        
        // Weight activities
        double weight = 0.2; // default e.g. app_open
        if (type == 'practice_complete' || type == 'theory_complete') weight = 0.6;
        if (type == 'mock_test_complete') weight = 1.0;

        heatmap[dateStr] = (heatmap[dateStr] ?? 0.0) + weight;
      }

      // Normalize weights so max is 1.0 per day for the UI
      heatmap.updateAll((key, value) => value > 1.0 ? 1.0 : value);
      return heatmap;
    } catch (e) {
      debugPrint('ERROR in getActivityHeatmap: $e');
      return {};
    }
  }

  /// Best completed-mock score as a 0–1 fraction, or null if none are visible.
  /// RLS only exposes the caller's own tests, so this is null for other users.
  Future<double?> getBestMockScore(String targetUserId) async {
    try {
      final res = await _client
          .from('tests')
          .select('score, total_questions')
          .eq('user_id', targetUserId)
          .gt('time_taken_seconds', 0)
          .gt('total_questions', 0);
      double? best;
      for (final t in (res as List)) {
        final pct = (t['score'] as num) / (t['total_questions'] as num);
        if (best == null || pct > best) best = pct.toDouble();
      }
      return best;
    } catch (e) {
      debugPrint('ERROR in getBestMockScore: $e');
      return null;
    }
  }

  /// Fetch actual incorrect questions solved by the current user to build dynamic revision queue
  Future<List<Question>> getIncorrectQuestions() async {
    try {
      final userId = effectiveUserId;
      final response = await _client
          .from('user_attempts')
          .select('question_id')
          .eq('user_id', userId)
          .eq('is_correct', false)
          .limit(40);
      
      if ((response as List).isEmpty) return [];
      
      final questionIds = (response as List)
          .map((item) => item['question_id'] as String)
          .toSet()
          .toList();
      
      if (questionIds.isEmpty) return [];
      
      final questionsResponse = await _client
          .from('questions')
          .select()
          .inFilter('id', questionIds);
      
      return (questionsResponse as List)
          .map((json) => Question.fromJson(json))
          .toList();
    } catch (e) {
      debugPrint('ERROR in getIncorrectQuestions: $e');
      return [];
    }
  }

  /// Fetch comprehensive analytics data for the dashboard
  Future<Map<String, dynamic>> getDetailedAnalytics() async {
    final userId = effectiveUserId;
    try {
      // Completed mocks only (sessions are created with time_taken_seconds = 0
      // and updated on submit), newest first. Fetched up front so users who've
      // only taken mocks still see them.
      List<Map<String, dynamic>> recentMocks = [];
      try {
        final mocksResponse = await _client
            .from('tests')
            .select('title, score, total_questions, time_taken_seconds, updated_at')
            .eq('user_id', userId)
            .gt('time_taken_seconds', 0)
            .order('updated_at', ascending: false)
            .limit(8);
        recentMocks = List<Map<String, dynamic>>.from(mocksResponse as List);
      } catch (_) {}

      // 1. Get all performance records with speed data
      final response = await _client
          .from('user_topic_performance')
          .select('accuracy, avg_time_seconds, learning_progress, topic_id, topics(name, subject, parent_id)')
          .eq('user_id', userId);
      
      if ((response as List).isEmpty) {
        return {
          'readinessIndex': 0.0,
          'subjectMastery': {},
          'weakTopics': [],
          'recentProgress': [],
          'recentMocks': recentMocks,
          'efficiencyIndex': 0.0,
          'avgSecondsPerQuestion': null,
        };
      }

      final data = response as List;
      
      // 2. Calculate readiness and weighted metrics
      double totalProgress = 0;
      int rootCount = 0;
      double cumulativeEfficiency = 0;
      int efficiencyCount = 0;
      double totalAvgTime = 0;
      
      final Map<String, List<double>> subjectScores = {};
      final List<Map<String, dynamic>> weakTopics = [];

      for (var item in data) {
        final topic = item['topics'] as Map<String, dynamic>;
        final accuracy = (item['accuracy'] as num).toDouble();
        final progress = (item['learning_progress'] as num).toDouble();
        final avgTime = (item['avg_time_seconds'] as num?)?.toDouble() ?? 0.0;
        
        // Subject-wise grouping
        final sub = topic['subject'] as String? ?? 'General';
        subjectScores.putIfAbsent(sub, () => []).add(progress);

        // Efficiency Index (E) = (TargetTime / ActualTime) * Accuracy
        // Assuming TargetTime is 45s for standard questions
        if (avgTime > 0) {
          final efficiency = (45.0 / avgTime).clamp(0.0, 2.0) * accuracy;
          cumulativeEfficiency += efficiency;
          efficiencyCount++;
          totalAvgTime += avgTime;
        }

        // Weighted Weakness Score = (1 - Accuracy) * 50 + (Progress penalty) * 20
        final weaknessScore = (1.0 - accuracy) * 50 + (1.0 - progress) * 20;

        // Identify weak topics (Weakness Score > 40)
        if (weaknessScore > 40 && accuracy > 0) {
          weakTopics.add({
            'id': item['topic_id'],
            'name': topic['name'],
            'accuracy': accuracy,
            'subject': sub,
            'weaknessScore': weaknessScore,
          });
        }

        if (topic['parent_id'] == null) {
          totalProgress += progress;
          rootCount++;
        }
      }

      final readinessIndex = rootCount > 0 ? totalProgress / rootCount : 0.0;
      final avgEfficiency = efficiencyCount > 0 ? cumulativeEfficiency / efficiencyCount : 0.0;
      
      // Average subject mastery
      final Map<String, double> subjectMastery = {};
      subjectScores.forEach((key, scores) {
        subjectMastery[key] = scores.reduce((a, b) => a + b) / scores.length;
      });

      // Fetch last 7 days velocity curve
      final sevenDaysAgo = DateTime.now().subtract(const Duration(days: 7)).toIso8601String();
      final velocityRes = await _client
          .from('user_attempts')
          .select('is_correct, created_at')
          .eq('user_id', userId)
          .gte('created_at', sevenDaysAgo);
          
      final Map<int, List<bool>> dailyAttempts = {};
      for (int i = 0; i < 7; i++) dailyAttempts[i] = [];
      
      final now = DateTime.now();
      for (var att in (velocityRes as List)) {
        final date = DateTime.parse(att['created_at']);
        final diff = now.difference(date).inDays;
        if (diff >= 0 && diff < 7) {
          final chartIndex = 6 - diff;
          dailyAttempts[chartIndex]?.add(att['is_correct'] as bool);
        }
      }
      
      final List<Map<String, dynamic>> velocityCurve = [];
      for (int i = 0; i < 7; i++) {
        final attempts = dailyAttempts[i]!;
        if (attempts.isEmpty) {
          double val = i > 0 && velocityCurve.isNotEmpty ? (velocityCurve.last['accuracy'] as double) : 0.0;
          velocityCurve.add({'day': i, 'accuracy': val});
        } else {
          final corrects = attempts.where((e) => e).length;
          final accuracy = (corrects / attempts.length) * 100;
          velocityCurve.add({'day': i, 'accuracy': accuracy});
        }
      }

      return {
        'readinessIndex': readinessIndex,
        'subjectMastery': subjectMastery,
        'weakTopics': weakTopics..sort((a, b) => (b['weaknessScore'] as num).compareTo(a['weaknessScore'] as num)),
        'totalQuestions': rootCount * 50,
        'velocityCurve': velocityCurve,
        'recentMocks': recentMocks,
        'efficiencyIndex': avgEfficiency,
        'avgSecondsPerQuestion': efficiencyCount > 0 ? totalAvgTime / efficiencyCount : null,
      };
    } catch (e) {
      debugPrint('Error in getDetailedAnalytics: $e');
      return {
        'readinessIndex': 0.0,
        'subjectMastery': {},
        'weakTopics': [],
        'recentProgress': [],
        'recentMocks': [],
      };
    }
  }

  /// Fetch daily missions based on weak areas
  Future<List<Map<String, dynamic>>> getDailyMissions() async {
    final userId = effectiveUserId;
    final prefs = await SharedPreferences.getInstance();
    final cacheKey = 'daily_missions_$userId';
    
    try {
      // 1. Get topics with accuracy < 70% or unattempted
      final response = await _client
          .from('user_topic_performance')
          .select('accuracy, topics(id, name, subject)')
          .eq('user_id', userId)
          .order('accuracy', ascending: true)
          .limit(3);
      
      List<Map<String, dynamic>> missions;
      if ((response as List).isNotEmpty) {
        missions = (response as List).map((item) {
          final topic = item['topics'] as Map<String, dynamic>;
          final accuracy = (item['accuracy'] as num).toDouble();
          
          return {
            'title': 'Improve ${topic['name']}',
            'subtitle': 'Current accuracy: ${(accuracy * 100).toInt()}%',
            'topic': topic,
            'isCritical': accuracy < 0.5,
          };
        }).toList();
      } else {
        // Fallback: suggest 2 random subjects if no data yet
        missions = [
          {'title': 'Diagnostic Assessment', 'subtitle': 'Analyze your current baseline', 'isCritical': true},
          {'title': 'Topic-wise Practice', 'subtitle': 'Start mastering subjects', 'isCritical': false},
        ];
      }

      await prefs.setString(cacheKey, jsonEncode(missions));
      return missions;
    } catch (e) {
      debugPrint('Error fetching daily missions: $e');
      final cachedStr = prefs.getString(cacheKey);
      if (cachedStr != null) {
        try {
          return List<Map<String, dynamic>>.from(jsonDecode(cachedStr));
        } catch (_) {}
      }
      return [];
    }
  }

  // --- Planner Operations ---

  /// Fetch study plans for a date range
  Future<List<StudyPlan>> getStudyPlans({DateTime? start, DateTime? end}) async {
    final user = currentUser;
    if (user == null) return [];
    final prefs = await SharedPreferences.getInstance();
    final cacheKey = 'study_plans_${user.id}_${start?.toIso8601String()}_${end?.toIso8601String()}';

    try {
      var query = _client
          .from('study_plans')
          .select('*, topics(name)')
          .eq('user_id', user.id);

      if (start != null) query = query.gte('scheduled_date', start.toIso8601String());
      if (end != null) query = query.lte('scheduled_date', end.toIso8601String());

      final response = await query.order('scheduled_date', ascending: true);

      await prefs.setString(cacheKey, jsonEncode(response));
      return (response as List).map((json) => StudyPlan.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error fetching study plans: $e');
      final cachedStr = prefs.getString(cacheKey);
      if (cachedStr != null) {
        try {
          final cachedList = jsonDecode(cachedStr) as List;
          return cachedList.map((json) => StudyPlan.fromJson(json)).toList();
        } catch (_) {}
      }
      return [];
    }
  }

  /// Mark a task as completed/missed
  Future<void> updatePlanStatus(String planId, PlanStatus status) async {
    await _client.from('study_plans').update({
      'status': status.name,
      'completed_at': status == PlanStatus.completed ? DateTime.now().toIso8601String() : null,
    }).eq('id', planId);
  }

  /// Automatically find and complete today's pending study plan for a given topic and type
  Future<void> completeTodayStudyPlan(String topicId, {required int executionOrder}) async {
    try {
      final userId = effectiveUserId;
      final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
      
      final response = await _client
          .from('study_plans')
          .select('id')
          .eq('user_id', userId)
          .eq('topic_id', topicId)
          .eq('scheduled_date', todayStr)
          .eq('execution_order', executionOrder)
          .eq('status', 'pending');

      if ((response as List).isNotEmpty) {
        final planId = response.first['id'] as String;
        await updatePlanStatus(planId, PlanStatus.completed);
        debugPrint('DEBUG: Auto-completed today\'s study plan task ($planId) for topic $topicId (order: $executionOrder).');
      }
    } catch (e) {
      debugPrint('ERROR auto-completing today\'s study plan: $e');
    }
  }

  /// Check if the user is potentially burnt out (missed tasks in the last 3 days)
  Future<bool> checkPotentialBurnout() async {
    final userId = effectiveUserId;
    try {
      final threeDaysAgo = DateTime.now().subtract(const Duration(days: 3));
      final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
      
      final response = await _client
          .from('study_plans')
          .select('status')
          .eq('user_id', userId)
          .gte('scheduled_date', DateFormat('yyyy-MM-dd').format(threeDaysAgo))
          .lt('scheduled_date', todayStr);
      
      final tasks = response as List;
      if (tasks.isEmpty) return false;
      
      final pendingCount = tasks.where((t) => t['status'] == 'pending').length;
      return (pendingCount / tasks.length) > 0.6; // Burnout if > 60% missed
    } catch (e) {
      debugPrint('Error checking burnout: $e');
      return false;
    }
  }

  /// Fetch topics where accuracy is critically low (< 40%)
  Future<List<Map<String, dynamic>>> getCriticalWeaknesses() async {
    final userId = effectiveUserId;
    try {
      final response = await _client
          .from('user_topic_performance')
          .select('topic_id, accuracy, total_attempts, topics(name, subject)')
          .eq('user_id', userId)
          .lt('accuracy', 0.4)
          .gt('total_attempts', 10)
          .order('accuracy', ascending: true)
          .limit(2);
      
      return List<Map<String, dynamic>>.from(response as List);
    } catch (e) {
      debugPrint('Error fetching critical weaknesses: $e');
      return [];
    }
  }

  /// Generate personalized 7-day study plans based on weakest subjects/topics
  /// [isRecoveryMode] reduces study load and prioritizes revisions
  /// Generate personalized 7-day study plans based on weakest subjects/topics
  /// [isRecoveryMode] reduces study load and prioritizes revisions
  Future<void> generateDailyStudyPlans({bool isRecoveryMode = false}) async {
    final userId = effectiveUserId;
    final now = DateTime.now();
    final todayStr = DateFormat('yyyy-MM-dd').format(now);
    
    try {
      final profile = await getProfile();
      if (profile == null) return;

      final dailyLimitMins = profile.studyHoursDaily * 60;
      final examDate = profile.examDate ?? now.add(const Duration(days: 90));
      final daysUntilExam = examDate.difference(now).inDays.clamp(1, 730);
      
      final prefs = await SharedPreferences.getInstance();
      final strategyPriority = prefs.getString('strategy_priority') ?? 'Balanced Verbal Anchor';
      
      // 1. Fetch active leaf topics
      final topicsRes = await _client
          .from('topics')
          .select()
          .not('parent_id', 'is', null)
          .eq('is_active', true);
      
      final List<Map<String, dynamic>> leafTopics = List<Map<String, dynamic>>.from(topicsRes as List);
      if (leafTopics.isEmpty) return;

      // 2. Fetch current performance
      final perfRes = await _client
          .from('user_topic_performance')
          .select('topic_id, accuracy, learning_progress, last_studied_at')
          .eq('user_id', userId);
      
      final Map<String, Map<String, dynamic>> perfMap = {};
      double totalProgress = 0;
      for (var p in (perfRes as List)) {
        perfMap[p['topic_id'] as String] = p;
        totalProgress += (p['learning_progress'] as num?)?.toDouble() ?? 0.0;
      }

      // 3. Calculate Required Velocity (Topics needed per day to finish syllabus)
      // For simplicity, we assume every leaf topic is 1 "unit"
      double remainingUnits = leafTopics.length - totalProgress;
      double requiredVelocity = remainingUnits / daysUntilExam;
      debugPrint('DEBUG: Required Velocity: ${requiredVelocity.toStringAsFixed(2)} topics/day');

      // 4. Fetch due revisions from SRS system
      final revRes = await _client
          .from('topic_revision')
          .select('topic_id, next_revision_date, cycle_count')
          .eq('user_id', userId)
          .lte('next_revision_date', todayStr);
      
      final List<Map<String, dynamic>> dueRevisions = List<Map<String, dynamic>>.from(revRes as List);

      // 5. Multi-Factor Topic Scoring
      // S = (Weakness * 0.4) + (Stale * 0.3) + (Weightage * 0.2) + (NewContent * 0.1)
      List<Map<String, dynamic>> scoredTopics = leafTopics.map((topic) {
        final id = topic['id'] as String;
        final perf = perfMap[id];
        final accuracy = (perf?['accuracy'] as num?)?.toDouble() ?? 0.5;
        final progress = (perf?['learning_progress'] as num?)?.toDouble() ?? 0.0;
        final lastStudiedStr = perf?['last_studied_at'] as String?;
        final lastStudied = lastStudiedStr != null ? DateTime.parse(lastStudiedStr) : now.subtract(const Duration(days: 30));
        final daysStale = now.difference(lastStudied).inDays.clamp(0, 30);
        final weightage = (topic['weightage'] as num? ?? 1.0).toDouble();

        double score = ((1.0 - accuracy) * 0.4) + 
                       ((daysStale / 30.0) * 0.3) + 
                       ((weightage / 10.0) * 0.2) + 
                       ((1.0 - progress) * 0.1);
        
        return {
          ...topic,
          'plan_score': score,
          'accuracy': accuracy,
          'progress': progress,
        };
      }).toList();

      scoredTopics.sort((a, b) => (b['plan_score'] as num).compareTo(a['plan_score'] as num));

      final List<Map<String, dynamic>> plansToInsert = [];

      for (int i = 0; i < 7; i++) {
        final date = now.add(Duration(days: i));
        final dateStr = DateFormat('yyyy-MM-dd').format(date);
        int allocatedMins = 0;
        // execution_order means the task type everywhere else (1 = theory,
        // 2 = practice): finishing a deck or a practice session completes the
        // matching task. So each topic appears at most once per type per day.
        final plannedToday = <String>{};

        // A. MANDATORY REVISION TAX (Non-negotiable up to 40% of time)
        final revisionLimit = (dailyLimitMins * 0.4).toInt();
        for (var rev in dueRevisions) {
          if (allocatedMins >= revisionLimit) break;
          
          final topicId = rev['topic_id'] as String;
          final topic = leafTopics.firstWhere((t) => t['id'] == topicId, orElse: () => {});
          if (topic.isNotEmpty) {
            int taskTime = isRecoveryMode ? 10 : 15;
            plansToInsert.add({
              'user_id': userId,
              'topic_id': topicId,
              'scheduled_date': dateStr,
              'status': 'pending',
              'priority': 5,
              'execution_order': 2,
              'estimated_time_minutes': taskTime,
              'generated_by': 'robust_v2_srs',
              'ai_reason': 'Title: Mandatory Revision: ${topic['name']} | Description: Critical retention cycle to prevent memory decay.',
            });
            allocatedMins += taskTime;
            plannedToday.add(topicId);
          }
        }

        // B. WEAKNESS FIX & NEW CONTENT (Bucket filler)
        for (var topic in scoredTopics) {
          if (allocatedMins >= dailyLimitMins) break;

          final topicId = topic['id'] as String;
          if (plannedToday.contains(topicId)) continue;
          final topicName = topic['name'] as String;
          final accuracy = topic['accuracy'] as double;
          
          final subject = topic['subject'] as String? ?? 'General Studies';
          final velocityFactor = profile.subjectVelocity?[subject] ?? 1.0;
          
          // Prescriptive Difficulty
          String level = accuracy < 0.4 ? 'Foundation' : (accuracy > 0.8 ? 'Elite' : 'Performance');
          int theoryTime = (isRecoveryMode ? 10 : (accuracy < 0.4 ? 25 : 15) * velocityFactor).toInt();
          int practiceTime = (isRecoveryMode ? 15 : (accuracy < 0.4 ? 20 : 35) * velocityFactor).toInt();

          // Theory Block
          if (allocatedMins + theoryTime <= dailyLimitMins) {
            plansToInsert.add({
              'user_id': userId,
              'topic_id': topicId,
              'scheduled_date': dateStr,
              'status': 'pending',
              'priority': 3,
              'execution_order': 1,
              'estimated_time_minutes': theoryTime,
              'generated_by': 'robust_v2_velocity',
              'ai_reason': 'Title: $level Theory: $topicName | Description: Calibrated for $strategyPriority at current velocity.',
            });
            allocatedMins += theoryTime;
          }

          // Practice Block
          if (allocatedMins + practiceTime <= dailyLimitMins) {
            plansToInsert.add({
              'user_id': userId,
              'topic_id': topicId,
              'scheduled_date': dateStr,
              'status': 'pending',
              'priority': 3,
              'execution_order': 2,
              'estimated_time_minutes': practiceTime,
              'generated_by': 'robust_v2_velocity',
              'ai_reason': 'Title: $level Practice: $topicName | Description: Precision drill target: ${(requiredVelocity * 100).toInt()}% mastery increase.',
            });
            allocatedMins += practiceTime;
          }
        }
      }

      await _client.from('study_plans').upsert(
        plansToInsert,
        onConflict: 'user_id,topic_id,scheduled_date,execution_order',
      );
    } catch (e, st) {
      debugPrint('Error generating robust adaptive plans: $e\n$st');
      rethrow;
    }
  }

  /// Fetch all active leaf topics (topics with a parent)
  Future<List<Topic>> getLeafTopics() async {
    try {
      final response = await _client
          .from('topics')
          .select()
          .not('parent_id', 'is', null)
          .eq('is_active', true);
      return (response as List).map((json) => Topic.fromJson(json)).toList();
    } catch (e) {
      debugPrint('ERROR in getLeafTopics: $e');
      return [];
    }
  }

  /// Create a custom study plan task
  Future<void> createStudyPlan({
    required String topicId,
    required DateTime date,
    required String title,
    required String description,
    int estimatedTime = 30,
    int executionOrder = 1,
  }) async {
    final userId = effectiveUserId;
    final dateStr = DateFormat('yyyy-MM-dd').format(date);
    final structuredReason = 'Title: $title | Description: $description';

    await _client.from('study_plans').insert({
      'user_id': userId,
      'topic_id': topicId,
      'scheduled_date': dateStr,
      'status': 'pending',
      'priority': 3,
      'execution_order': executionOrder,
      'estimated_time_minutes': estimatedTime,
      'generated_by': 'user',
      'ai_reason': structuredReason,
    });
  }

  /// Delete a scheduled study plan task
  Future<void> deleteStudyPlan(String planId) async {
    try {
      await _client.from('study_plans').delete().eq('id', planId);
      debugPrint('DEBUG: Deleted study plan task: $planId');
    } catch (e) {
      debugPrint('ERROR deleting study plan task: $e');
    }
  }

  /// Save session performance for a topic
  Future<void> saveTopicSessionPerformance({
    required String topicId,
    required double accuracy,
    required double avgTime,
    required int correctCount,
    required int totalCount,
  }) async {
    final userId = effectiveUserId;
    debugPrint('DEBUG: Saving session for topic: $topicId, user: $userId');
    
    // Update local cache IMMEDIATELY for optimistic offline feedback
    _performanceCache[topicId] = accuracy;
    _performanceCache['$topicId-attempts'] = (_performanceCache['$topicId-attempts'] ?? 0.0) + totalCount;
    _saveCache();
    
    try {
      // Check if entry exists
      final existingRes = await _client.from('user_topic_performance')
          .select('total_attempts, correct_attempts')
          .eq('user_id', userId)
          .eq('topic_id', topicId)
          .maybeSingle();
      
      if (existingRes != null) {
        debugPrint('DEBUG: Updating existing performance record.');
        // Update existing row
        final oldTotal = (existingRes['total_attempts'] as num).toInt();
        final oldCorrect = (existingRes['correct_attempts'] as num).toInt();
        
        final newTotal = oldTotal + totalCount;
        final newCorrect = oldCorrect + correctCount;
        final newAccuracy = newTotal > 0 ? newCorrect / newTotal : 0.0;
        
        await _client.from('user_topic_performance').update({
          'total_attempts': newTotal,
          'correct_attempts': newCorrect,
          'accuracy': newAccuracy,
          'avg_time_seconds': avgTime,
          'last_updated': DateTime.now().toIso8601String(),
          'last_studied_at': DateTime.now().toIso8601String(),
        }).eq('user_id', userId).eq('topic_id', topicId);
      } else {
        // Create new record
        await _client.from('user_topic_performance').insert({
          'user_id': userId,
          'topic_id': topicId,
          'total_attempts': totalCount,
          'correct_attempts': correctCount,
          'accuracy': accuracy,
          'avg_time_seconds': avgTime,
          'last_updated': DateTime.now().toIso8601String(),
          'last_studied_at': DateTime.now().toIso8601String(),
        });
      }
      
      // NEW: Update Subject Velocity (Personal Speed calibration)
      try {
        final profile = await getProfile();
        if (profile != null) {
          // Assume 45s is the baseline target time per question
          const baselineTarget = 45.0;
          double factor = avgTime / baselineTarget;
          
          final topicsRes = await _client.from('topics').select('subject').eq('id', topicId).maybeSingle();
          if (topicsRes != null) {
            final subject = topicsRes['subject'] as String;
            final velocityMap = Map<String, double>.from(profile.subjectVelocity ?? {});
            
            // Rolling average (alpha = 0.3)
            double oldVelocity = velocityMap[subject] ?? 1.0;
            double newVelocity = (oldVelocity * 0.7) + (factor * 0.3);
            velocityMap[subject] = newVelocity;
            
            await _client.from('profiles').update({
              'subject_velocity': velocityMap,
            }).eq('id', userId);
          }
        }
      } catch (e) {
        debugPrint('Error calibrating subject velocity: $e');
      }

      debugPrint('DEBUG: Session save successful.');
    } catch (e) {
      debugPrint('ERROR: saveTopicSessionPerformance failed: $e (Falling back to gamification only)');
    }

    // TRIGGER practice streak & activity hooks OUTSIDE the try-catch for resilience!
    try {
      // Any practice session keeps the streak active
      await incrementStreakLoop();

      if (totalCount >= 5) {
        // Award XP for drill completion (20 base + accuracy bonus)
        final xpBonus = (accuracy * 20).toInt();
        await awardXP(20 + xpBonus);
      }
      await logActivity('practice_complete', metadata: {
        'topic_id': topicId,
        'accuracy': accuracy,
        'total_count': totalCount,
      });
    } catch (err) {
      debugPrint('Error in practice session gamification hooks: $err');
    }
  }

  /// Mark a topic as learned (e.g. after completing knowledge cards)
  Future<void> saveTopicLearningProgress(String topicId, double progress) async {
    final userId = effectiveUserId;
    
    // Resolve fallback IDs to their real parent ID for database persistence
    String resolvedId = topicId;
    if (topicId.startsWith('fallback_')) {
      final parts = topicId.split('_');
      if (parts.length > 1) {
        resolvedId = parts.last;
      }
    }

    debugPrint('DEBUG: Updating learning progress for topic: $topicId (Resolved: $resolvedId) to ${progress * 100}%');
    
    // Update local cache IMMEDIATELY (using original topicId for UI consistency)
    _performanceCache['$topicId-learned'] = progress;
    _saveCache();
    
    try {
      await _client.from('user_topic_performance').upsert({
        'user_id': userId,
        'topic_id': resolvedId,
        'learning_progress': progress,
        'is_learned': progress >= 1.0,
        'last_updated': DateTime.now().toIso8601String(),
        'last_studied_at': DateTime.now().toIso8601String(),
      });
      debugPrint('DEBUG: Learning progress saved to cloud for $resolvedId');
      
      // NEW: Update parent and root subject progress recursively
      await _updateNestedProgress(resolvedId);
    } catch (e) {
      debugPrint('ERROR: saveTopicLearningProgress failed: $e (Progress cached locally, falling back to gamification hooks)');
    }

    // Resilient Gamification Hooks (always execute even if DB update fails)
    try {
      await logActivity('theory_complete', metadata: {
        'topic_id': resolvedId,
        'progress': progress,
      });

      // Any learning progress updates keep the streak active
      await incrementStreakLoop();

      if (progress >= 1.0) {
        await awardXP(30);
      }
    } catch (err) {
      debugPrint('Error executing learning progress gamification hooks: $err');
    }
  }

  /// Recursively update progress for parent topics up to the root
  Future<void> _updateNestedProgress(String childId) async {
    try {
      final childRes = await _client.from('topics').select('parent_id').eq('id', childId).maybeSingle();
      if (childRes == null) return;
      
      final parentId = childRes['parent_id'] as String?;
      if (parentId != null) {
        await _aggregateProgressForParent(parentId);
        // Recurse to update the next level up
        await _updateNestedProgress(parentId);
      }
    } catch (e) {
      debugPrint('Error in _updateNestedProgress: $e');
    }
  }

  /// Calculate and save the average progress of all children for a parent topic
  Future<void> _aggregateProgressForParent(String parentId) async {
    final userId = effectiveUserId;
    try {
      // 1. Get all child topic IDs
      final childrenRes = await _client.from('topics').select('id').eq('parent_id', parentId);
      final childIds = (childrenRes as List).map((c) => c['id'] as String).toList();
      
      if (childIds.isEmpty) return;

      // 2. Get current progress for all children from DB
      final perfRes = await _client.from('user_topic_performance')
          .select('topic_id, learning_progress')
          .eq('user_id', userId)
          .filter('topic_id', 'in', childIds);
      
      final Map<String, double> progressMap = {};
      for (var p in (perfRes as List)) {
        progressMap[p['topic_id'] as String] = (p['learning_progress'] as num).toDouble();
      }

      // 3. Calculate average
      double total = 0;
      for (var cid in childIds) {
        total += progressMap[cid] ?? 0.0;
      }
      double average = total / childIds.length;

      // 4. Save to local cache and DB
      _performanceCache['$parentId-learned'] = average;
      _saveCache();

      await _client.from('user_topic_performance').upsert({
        'user_id': userId,
        'topic_id': parentId,
        'learning_progress': average,
        'is_learned': average >= 1.0,
        'last_updated': DateTime.now().toIso8601String(),
        'last_studied_at': DateTime.now().toIso8601String(),
      });
      
      debugPrint('DEBUG: Auto-updated parent $parentId progress to ${(average * 100).toStringAsFixed(1)}%');
    } catch (e) {
      debugPrint('Error aggregating parent progress: $e');
    }
  }

  /// Fetch interactive review capsules for a given topic ID from cloud backend
  Future<List<Map<String, dynamic>>> fetchDeckContent(String topicId, {String? topicName}) async {
    try {
      var response = <dynamic>[];
      
      final uuidRegex = RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$', caseSensitive: false);
      
      String? targetId = topicId;
      if (!uuidRegex.hasMatch(topicId) && topicName != null) {
        // Try to find by name if the ID is a fallback or non-UUID
        final topicMatch = await _client
            .from('topics')
            .select('id')
            .ilike('name', topicName)
            .limit(1)
            .maybeSingle();
        if (topicMatch != null) {
          targetId = topicMatch['id'];
        }
      }

      if (targetId != null && uuidRegex.hasMatch(targetId)) {
        try {
          final validTopicIds = [targetId];
          final childrenRes = await _client.from('topics').select('id').eq('parent_id', targetId);
          
          if (childrenRes.isNotEmpty) {
            final childIds = (childrenRes as List).map((c) => c['id'] as String).toList();
            validTopicIds.addAll(childIds);
            
            // Fetch grandchildren (Level 2)
            final grandChildrenRes = await _client.from('topics').select('id').inFilter('parent_id', childIds);
            if (grandChildrenRes.isNotEmpty) {
              validTopicIds.addAll((grandChildrenRes as List).map((c) => c['id'] as String));
            }
          }

          response = await _client
              .from('knowledge_capsules')
              .select()
              .inFilter('topic_id', validTopicIds)
              .order('sort_order', ascending: true);
        } catch (e) {
          debugPrint('Error fetching capsules by id: $e');
        }
      }
      
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      debugPrint('Error in fetchDeckContent: $e');
      return [];
    }
  }

  /// The topic the Learn tab offers today: the weakest topic from today's
  /// missions, otherwise any topic that has cards. Null when nothing loads.
  Future<Topic?> getLearnTopic() async {
    final missions = await getDailyMissions();
    for (final mission in missions) {
      final raw = mission['topic'];
      if (raw is Map) return Topic.fromJson(Map<String, dynamic>.from(raw));
    }
    try {
      final row = await _client
          .from('knowledge_capsules')
          .select('topics(id, name, parent_id, subject)')
          .order('sort_order', ascending: true)
          .limit(1)
          .maybeSingle();
      final topic = row?['topics'];
      return topic is Map ? Topic.fromJson(Map<String, dynamic>.from(topic)) : null;
    } catch (e) {
      debugPrint('Error picking a learn topic: $e');
      return null;
    }
  }

  /// How many cards and active practice questions a topic has.
  Future<({int cards, int questions})> getTopicContentCounts(String topicId) async {
    final results = await Future.wait([
      _client.from('knowledge_capsules').select('id').eq('topic_id', topicId).count(CountOption.exact),
      _client.from('questions').select('id').eq('topic_id', topicId).eq('is_active', true).count(CountOption.exact),
    ]);
    return (cards: results[0].count, questions: results[1].count);
  }

  /// Searches topic names and card titles/terms. Throws on network errors so
  /// the search screen can say it's offline instead of "no results".
  Future<({List<Topic> topics, List<Map<String, dynamic>> cards})> searchContent(String query) async {
    // Characters that would break the PostgREST filter syntax or act as wildcards.
    final q = query.replaceAll(RegExp(r'[,()%_*\\]'), ' ').trim();
    if (q.length < 2) return (topics: <Topic>[], cards: <Map<String, dynamic>>[]);

    final results = await Future.wait([
      _client.from('topics').select().ilike('name', '%$q%').eq('is_active', true).limit(12),
      _client
          .from('knowledge_capsules')
          .select('id, title, glossary_term, topic_id, topics(id, name, parent_id, subject)')
          .or('title.ilike.%$q%,glossary_term.ilike.%$q%')
          .limit(25),
    ]);

    final matchedTopics = (results[0] as List).map((json) => Topic.fromJson(json)).toList();
    // Only leaf topics open a deck or a practice session directly.
    var leafTopics = <Topic>[];
    if (matchedTopics.isNotEmpty) {
      final children = await _client
          .from('topics')
          .select('parent_id')
          .inFilter('parent_id', matchedTopics.map((t) => t.id).toList());
      final parents = (children as List).map((c) => c['parent_id'] as String).toSet();
      leafTopics = matchedTopics.where((t) => !parents.contains(t.id)).toList();
    }

    final cards = List<Map<String, dynamic>>.from(results[1] as List)
        .where((row) => row['topics'] != null)
        .toList();
    return (topics: leafTopics, cards: cards);
  }

  /// Fetch performance for a list of topic IDs
  Future<Map<String, double>> getPerformanceForTopics(List<String> topicIds) async {
    final userId = effectiveUserId;
    
    final currentId = _client.auth.currentUser?.id;
    if (currentId != null && _cachedUserId != currentId) {
      _performanceCache.clear();
      _cachedUserId = currentId;
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('cached_user_id', currentId);
        await prefs.remove('performance_cache');
      } catch (e) {
        debugPrint('ERROR updating user cache metadata: $e');
      }
    }

    try {
      final response = await _client
          .from('user_topic_performance')
          .select('topic_id, accuracy, total_attempts, is_learned, learning_progress')
          .eq('user_id', userId)
          .filter('topic_id', 'in', topicIds);
      
      final Map<String, double> result = {};
      if ((response as List).isNotEmpty) {
        for (var item in (response as List)) {
          final tId = item['topic_id'] as String;
          final acc = (item['accuracy'] as num).toDouble();
          final attempts = item['total_attempts'] != null ? (item['total_attempts'] as num).toDouble() : 0.0;
          
          result[tId] = acc;
          _performanceCache[tId] = acc;
          
          result['$tId-attempts'] = attempts;
          _performanceCache['$tId-attempts'] = attempts;

          if (item['learning_progress'] != null) {
            final prog = (item['learning_progress'] as num).toDouble();
            result['$tId-learned'] = prog;
            _performanceCache['$tId-learned'] = prog;
          } else if (item['is_learned'] == true) {
            result['$tId-learned'] = 1.0;
            _performanceCache['$tId-learned'] = 1.0;
          }
        }
        _saveCache();
      }
      
      // Merge with local cache (ensures local optimistic updates are not lost if cloud is slightly behind)
      result.addAll(_performanceCache.map((key, value) => MapEntry(key, value)));
      
      return result;
    } catch (e) {
      debugPrint('Error fetching performance map: $e');
      return _performanceCache; // Fallback to local persistent cache
    }
  }

  /// Atomically synchronize local user annotations back to remote database partitions
  Future<void> syncUserNotes(String capsuleId, String text) async {
    final user = currentUser;
    if (user == null) return;

    try {
      await _client.from('user_item_notes').upsert({
        'user_id': user.id,
        'capsule_id': capsuleId,
        'note_content': text,
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (_) {
      // Offline local memory sync remains untouched
    }
  }

  /// Increments streak loops dynamically updating active timeline properties
  Future<void> incrementStreakLoop() async {
    final user = currentUser;
    if (user == null) return;

    try {
      // 1. Try calling the database RPC for atomic streak calculation
      await _client.rpc('increment_streak', params: {'p_user_id': user.id});
      debugPrint('DEBUG: Streak updated via RPC.');
    } catch (e) {
      debugPrint('Warning: RPC increment_streak failed, falling back to Dart calculation: $e');
      
      // 2. Fallback: Perform calculation client-side in Dart
      try {
        final todayStr = DateTime.now().toIso8601String().split('T').first;
        final today = DateTime.parse(todayStr);

        // Fetch current streak info
        final streakRes = await _client
            .from('user_streaks')
            .select('current_streak, max_streak, last_active_date')
            .eq('user_id', user.id)
            .maybeSingle();

        int currentStreak = 1;
        int maxStreak = 1;

        if (streakRes != null) {
          final lastActiveStr = streakRes['last_active_date'] as String?;
          final int dbCurrent = (streakRes['current_streak'] as num?)?.toInt() ?? 0;
          final int dbMax = (streakRes['max_streak'] as num?)?.toInt() ?? 0;

          if (lastActiveStr != null) {
            final lastActive = DateTime.parse(lastActiveStr);
            final difference = today.difference(lastActive).inDays;

            if (difference == 0) {
              // Already active today, no further action needed
              return;
            } else if (difference == 1) {
              // Consecutive day
              currentStreak = dbCurrent + 1;
              maxStreak = currentStreak > dbMax ? currentStreak : dbMax;
            } else {
              // Streak broken (gap > 1 day)
              currentStreak = 1;
              maxStreak = dbMax;
            }
          }
        }

        // Upsert to user_streaks
        await _client.from('user_streaks').upsert({
          'user_id': user.id,
          'current_streak': currentStreak,
          'max_streak': maxStreak,
          'last_active_date': todayStr,
        });

        // Sync with profiles table
        await _client.from('profiles').update({
          'streak_count': currentStreak,
        }).eq('id', user.id);

        debugPrint('DEBUG: Streak updated via Dart fallback. Streak: $currentStreak');
      } catch (err) {
        debugPrint('Error in Dart fallback streak calculation: $err');
      }
    }
  }

  /// Log a generic user activity event
  Future<void> logActivity(String type, {Map<String, dynamic>? metadata}) async {
    try {
      // The app-open bonus is once a day: check before logging this open,
      // otherwise every launch would award it again.
      var firstOpenToday = false;
      if (type == 'app_open') {
        final now = DateTime.now();
        final startOfDay = DateTime(now.year, now.month, now.day).toUtc().toIso8601String();
        final earlier = await _client
            .from('user_activity')
            .select('id')
            .eq('user_id', effectiveUserId)
            .eq('activity_type', 'app_open')
            .gte('created_at', startOfDay)
            .limit(1);
        firstOpenToday = (earlier as List).isEmpty;
      }

      await _client.from('user_activity').insert({
        'user_id': effectiveUserId,
        'activity_type': type,
        'metadata': metadata ?? {},
      });

      if (firstOpenToday) {
        await awardXP(5);
      }
    } catch (e) {
      debugPrint('Error logging activity ($type): $e');
    }
  }

  /// Atomically award XP to the current user
  Future<void> awardXP(int amount) async {
    try {
      await _client.rpc('award_xp', params: {'p_amount': amount});
      debugPrint('DEBUG: Awarded $amount XP to user.');
    } catch (e) {
      debugPrint('ERROR in awardXP: $e');
    }
  }

  // --- Forum Operations ---

  /// Fetch a user's most recent forum posts, plus their total post count
  Future<({List<Map<String, dynamic>> posts, int total})> getUserForumPosts(String targetUserId, {int limit = 3}) async {
    try {
      final res = await _client
          .from('forum_posts')
          .select('id, title, content, tag, upvote_count, comment_count, created_at')
          .eq('user_id', targetUserId)
          .order('created_at', ascending: false)
          .limit(limit)
          .count(CountOption.exact);
      return (posts: List<Map<String, dynamic>>.from(res.data), total: res.count);
    } catch (e) {
      debugPrint('ERROR in getUserForumPosts: $e');
      return (posts: <Map<String, dynamic>>[], total: 0);
    }
  }

  /// Fetch forum posts, optionally filtered by tag
  Future<List<Map<String, dynamic>>> getForumPosts({String? tag}) async {
    try {
      var query = _client
          .from('forum_posts')
          .select('*, profiles!forum_posts_user_id_fkey(full_name, total_xp)');

      if (tag != null && tag != 'Feed') {
        query = query.eq('tag', tag);
      }

      final response = await query.order('created_at', ascending: false).limit(50);
      return List<Map<String, dynamic>>.from(response as List);
    } catch (e) {
      debugPrint('ERROR fetching forum posts: $e');
      return [];
    }
  }

  /// Create a new forum post
  Future<void> createForumPost(String title, String content, String tag, {String? questionId}) async {
    final userId = effectiveUserId;
    try {
      await _client.from('forum_posts').insert({
        'user_id': userId,
        'title': title,
        'content': content,
        'tag': tag,
        'embedded_question_id': questionId,
      });
      // Reward user for contributing to the community
      await logActivity('forum_post_created');
      await awardXP(10);
    } catch (e) {
      debugPrint('ERROR creating forum post: $e');
      rethrow;
    }
  }

  /// Toggle an upvote for a specific post
  Future<int?> toggleForumUpvote(String postId) async {
    try {
      final response = await _client.rpc('toggle_forum_upvote', params: {'p_post_id': postId});
      return response as int?;
    } catch (e) {
      debugPrint('ERROR toggling upvote: $e');
      return null;
    }
  }

  /// Fetch comments for a specific post
  Future<List<Map<String, dynamic>>> getForumComments(String postId) async {
    try {
      final response = await _client
          .from('forum_comments')
          .select('*, profiles(full_name, total_xp)')
          .eq('post_id', postId)
          .order('created_at', ascending: true);
      return List<Map<String, dynamic>>.from(response as List);
    } catch (e) {
      debugPrint('ERROR fetching forum comments: $e');
      return [];
    }
  }

  /// Add a comment to a specific post
  Future<void> addForumComment(String postId, String content) async {
    final userId = effectiveUserId;
    try {
      await _client.from('forum_comments').insert({
        'post_id': postId,
        'user_id': userId,
        'content': content,
      });
      // Reward user for participating
      await logActivity('forum_comment_created');
      await awardXP(5);
    } catch (e) {
      debugPrint('ERROR adding forum comment: $e');
      rethrow;
    }
  }

  // --- Onboarding & Diagnostic Operations ---

  static const String devUserId = '88888888-8888-8888-8888-888888888888';

  String get effectiveUserId => currentUser?.id ?? devUserId;

  /// Fetch random questions for diagnostic baseline
  Future<List<Question>> getDiagnosticQuestions() async {
    try {
      // Fallback: simple fetch if RPC is not available
      final fallbackRes = await _client
          .from('questions')
          .select('*, topics!inner(subject)')
          .eq('is_active', true)
          .limit(12);
      
      return (fallbackRes as List).map((json) => Question.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error fetching diagnostic questions: $e');
      return [];
    }
  }

  /// Update profile setup data
  Future<void> updateProfileSetup({
    required String exam,
    required int hours,
    String? fullName,
    DateTime? examDate,
  }) async {
    try {
      await _client.from('profiles').upsert({
        'id': effectiveUserId,
        'target_exam': exam,
        'study_hours_daily': hours,
        'onboarding_completed': false,
        'full_name': fullName,
        'exam_date': examDate?.toIso8601String(),
      });
    } catch (e) {
      debugPrint('Error updating profile setup: $e');
    }
  }

  /// Save diagnostic results and initialize topic performance
  Future<void> saveDiagnosticResults(Map<String, double> subjectScores) async {
    try {
      final userId = effectiveUserId;

      // 1. Mark onboarding as completed
      await _client.from('profiles').update({
        'onboarding_completed': true,
      }).eq('id', userId);

      // 2. Initialize performance for each subject based on diagnostic
      for (var entry in subjectScores.entries) {
        final subject = entry.key;
        final accuracy = entry.value;

        // Get all topics for this subject
        final topicsRes = await _client
            .from('topics')
            .select('id')
            .eq('subject', subject);
        
        if ((topicsRes as List).isNotEmpty) {
          for (var topic in (topicsRes as List)) {
            await _client.from('user_topic_performance').upsert({
              'user_id': userId,
              'topic_id': topic['id'],
              'accuracy': accuracy,
              'total_attempts': 0,
              'correct_attempts': 0,
              'last_updated': DateTime.now().toIso8601String(),
              'last_studied_at': DateTime.now().toIso8601String(),
            });
            
            // Update local cache
            _performanceCache[topic['id']] = accuracy;
            _performanceCache['${topic['id']}-attempts'] = 0.0;
          }
        }
      }
      _saveCache();
      
      // 3. Auto-populate personalized study plans for the next 7 days
      await generateDailyStudyPlans();
    } catch (e) {
      debugPrint('Error saving diagnostic results: $e');
    }
  }

  /// Reset all progress and onboarding status for the current user
  Future<void> resetAllProgress() async {
    final userId = effectiveUserId;
    try {
      // 1. Clear local memory cache
      _performanceCache.clear();
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('performance_cache');
      await prefs.remove('cached_user_id');
      
      // 2. Clear remote tables in Supabase
      await _client.from('user_topic_performance').delete().eq('user_id', userId);
      await _client.from('study_plans').delete().eq('user_id', userId);
      
      // 3. Mark onboarding as incomplete to allow fresh placement
      await _client.from('profiles').update({
        'onboarding_completed': false,
      }).eq('id', userId);
      
      debugPrint('DEBUG: Progress reset successful for user $userId');
    } catch (e) {
      debugPrint('ERROR: resetAllProgress failed: $e');
      rethrow;
    }
  }

  /// Completely deletes the user's profile and database rows, then signs them out
  Future<void> deleteAccount() async {
    final userId = effectiveUserId;
    try {
      // 1. Clear local memory cache
      _performanceCache.clear();
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('performance_cache');
      await prefs.remove('cached_user_id');
      
      // 2. Delete public database profile (cascades and purges all stats, study plans, streaks, etc.)
      await _client.from('profiles').delete().eq('id', userId);
      
      // 3. Perform a full auth signout
      await _client.auth.signOut();
      
      debugPrint('DEBUG: Account deleted and signed out successfully for $userId');
    } catch (e) {
      debugPrint('ERROR: deleteAccount failed: $e');
      rethrow;
    }
  }
  // ==========================================
  // MOCK TESTS & SIMULATION
  // ==========================================
  
  Future<List<Map<String, dynamic>>> generateMockTestQuestions(int count, {String? subject, String? tag}) async {
    try {
      if (subject == null || subject.isEmpty) {
        // FULL MOCK via RPC: Natively handles 4x25 distribution and shuffling
        final response = await _client.rpc('generate_full_mock', params: {
          'p_tag': tag,
        });
        
        final list = (response as List).map((e) => e as Map<String, dynamic>).toList();
        return list;
      } else {
        // SECTIONAL / CUSTOM MOCK via RPC
        final response = await _client.rpc('generate_sectional_mock', params: {
          'p_subject': subject,
          'p_limit': count,
          'p_tag': tag,
        });
        
        final list = (response as List).map((e) => e as Map<String, dynamic>).toList();
        return list;
      }
    } catch (e) {
      debugPrint('Error generating mock test questions via RPC: $e');
      return [];
    }
  }

  Future<String?> createMockTestSession(String title, int totalQuestions) async {
    final userId = effectiveUserId;
    try {
      final response = await _client.from('tests').insert({
        'user_id': userId,
        'title': title,
        'total_questions': totalQuestions,
        'score': 0.0,
        'time_taken_seconds': 0,
      }).select('id').single();
      
      return response['id'] as String;
    } catch (e) {
      debugPrint('Error creating mock test session: $e');
      return null;
    }
  }

  Future<void> submitMockTestResults(String testId, double score, int timeTaken, List<Map<String, dynamic>> attempts) async {
    try {
      // Update tests table
      await _client.from('tests').update({
        'score': score,
        'time_taken_seconds': timeTaken,
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('id', testId);
      
      // Insert attempts
      if (attempts.isNotEmpty) {
        await _client.from('test_attempts').insert(attempts);
      }

      // TRIGGER: Activity Hook
      await logActivity('mock_test_complete', metadata: {
        'test_id': testId,
        'score': score,
        'time_taken': timeTaken,
      });

      // Award XP for Mock Test based strictly on marks achieved
      await awardXP(score.toInt());

      // Increment daily streak for completing a mock test
      await incrementStreakLoop();
    } catch (e) {
      debugPrint('Error submitting mock test results: $e');
    }
  }
}
