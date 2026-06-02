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

  /// Fetch all root subjects
  Future<List<Topic>> getSubjects() async {
    try {
      final response = await _client
          .from('topics')
          .select()
          .filter('parent_id', 'is', null)
          .eq('is_active', true);
      
      return (response as List).map((json) => Topic.fromJson(json)).toList();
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
          
      if ((response as List).isEmpty && parentName != null && parentName.isNotEmpty) {
        final parentRes = await _client.from('topics').select('id').eq('name', parentName).limit(1);
        if ((parentRes as List).isNotEmpty) {
          final liveParentId = parentRes.first['id'] as String;
          response = await _client
              .from('topics')
              .select()
              .eq('parent_id', liveParentId)
              .eq('is_active', true);
        }
      }
      
      return (response as List).map((json) => Topic.fromJson(json)).toList();
    } catch (_) {
      return [];
    }
  }

  /// Fetch questions for a topic
  Future<List<Question>> getQuestions(String topicId) async {
    try {
      final response = await _client
          .from('questions')
          .select()
          .eq('topic_id', topicId)
          .eq('is_active', true);
      
      return (response as List).map((json) => Question.fromJson(json)).toList();
    } catch (_) {
      return [];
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
    try {
      final userId = effectiveUserId;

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
            .eq('user_id', userId);
        mockTestsCount = (testsRes as List).length;
      } catch (_) {}

      return {
        'accuracy': accuracy.toStringAsFixed(1),
        'solved': totalSolved,
        'streak': streak,
        'mockTestsCount': mockTestsCount,
      };
    } catch (e) {
      debugPrint('ERROR in getDashboardStats: $e');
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
      // 1. Get all performance records
      final response = await _client
          .from('user_topic_performance')
          .select('accuracy, learning_progress, topic_id, topics(name, subject, parent_id)')
          .eq('user_id', userId);
      
      if ((response as List).isEmpty) {
        return {
          'readinessIndex': 0.0,
          'subjectMastery': {},
          'weakTopics': [],
          'recentProgress': [],
        };
      }

      final data = response as List;
      
      // 2. Calculate readiness (average of learning_progress for root topics)
      double totalProgress = 0;
      int rootCount = 0;
      final Map<String, List<double>> subjectScores = {};
      final List<Map<String, dynamic>> weakTopics = [];

      for (var item in data) {
        final topic = item['topics'] as Map<String, dynamic>;
        final accuracy = (item['accuracy'] as num).toDouble();
        final progress = (item['learning_progress'] as num).toDouble();
        
        // Subject-wise grouping
        final sub = topic['subject'] as String? ?? 'General';
        subjectScores.putIfAbsent(sub, () => []).add(progress);

        // Identify weak topics (accuracy < 60% and has attempts)
        if (accuracy < 60 && accuracy > 0) {
          weakTopics.add({
            'id': item['topic_id'],
            'name': topic['name'],
            'accuracy': accuracy,
            'subject': sub,
          });
        }

        if (topic['parent_id'] == null) {
          totalProgress += progress;
          rootCount++;
        }
      }

      final readinessIndex = rootCount > 0 ? totalProgress / rootCount : 0.0;
      
      // Average subject mastery
      final Map<String, double> subjectMastery = {};
      subjectScores.forEach((key, scores) {
        subjectMastery[key] = scores.reduce((a, b) => a + b) / scores.length;
      });

      // Fetch last 7 days velocity curve (simulated for now since user_attempts doesn't have enough history, 
      // but query is structured to fetch real data)
      final sevenDaysAgo = DateTime.now().subtract(const Duration(days: 7)).toIso8601String();
      final velocityRes = await _client
          .from('user_attempts')
          .select('is_correct, created_at')
          .eq('user_id', userId)
          .gte('created_at', sevenDaysAgo);
          
      // Group by day to get daily accuracy
      final Map<int, List<bool>> dailyAttempts = {};
      for (int i = 0; i < 7; i++) {
        dailyAttempts[i] = [];
      }
      
      final now = DateTime.now();
      for (var att in (velocityRes as List)) {
        final date = DateTime.parse(att['created_at']);
        final diff = now.difference(date).inDays;
        if (diff >= 0 && diff < 7) {
          // 0 is today, 6 is 7 days ago. Let's map it so 0 is 7 days ago and 6 is today for the chart.
          final chartIndex = 6 - diff;
          dailyAttempts[chartIndex]?.add(att['is_correct'] as bool);
        }
      }
      
      final List<Map<String, dynamic>> velocityCurve = [];
      for (int i = 0; i < 7; i++) {
        final attempts = dailyAttempts[i]!;
        if (attempts.isEmpty) {
          // Fallback to a previous day's accuracy or 0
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
        'weakTopics': weakTopics..sort((a, b) => (a['accuracy'] as num).compareTo(b['accuracy'] as num)),
        'totalQuestions': rootCount * 50, // Simulated scale
        'velocityCurve': velocityCurve,
      };
    } catch (e) {
      debugPrint('Error in getDetailedAnalytics: $e');
      return {
        'readinessIndex': 0.0,
        'subjectMastery': {},
        'weakTopics': [],
        'recentProgress': [],
      };
    }
  }

  /// Fetch daily missions based on weak areas
  Future<List<Map<String, dynamic>>> getDailyMissions() async {
    final userId = effectiveUserId;
    
    try {
      // 1. Get topics with accuracy < 70% or unattempted
      final response = await _client
          .from('user_topic_performance')
          .select('accuracy, topics(id, name, subject)')
          .eq('user_id', userId)
          .order('accuracy', ascending: true)
          .limit(3);
      
      if ((response as List).isNotEmpty) {
        return (response as List).map((item) {
          final topic = item['topics'] as Map<String, dynamic>;
          final accuracy = (item['accuracy'] as num).toDouble();
          
          return {
            'title': 'Improve ${topic['name']}',
            'subtitle': 'Current accuracy: ${(accuracy * 100).toInt()}%',
            'topic': topic,
            'isCritical': accuracy < 0.5,
          };
        }).toList();
      }
      
      // Fallback: suggest 2 random subjects if no data yet
      return [
        {'title': 'Diagnostic Assessment', 'subtitle': 'Analyze your current baseline', 'isCritical': true},
        {'title': 'Topic-wise Practice', 'subtitle': 'Start mastering subjects', 'isCritical': false},
      ];
    } catch (e) {
      debugPrint('Error fetching daily missions: $e');
      return [];
    }
  }

  // --- Planner Operations ---

  /// Fetch study plans for a date range
  Future<List<StudyPlan>> getStudyPlans({DateTime? start, DateTime? end}) async {
    final user = currentUser;
    if (user == null) return [];

    var query = _client
        .from('study_plans')
        .select('*, topics(name)')
        .eq('user_id', user.id);

    if (start != null) query = query.gte('scheduled_date', start.toIso8601String());
    if (end != null) query = query.lte('scheduled_date', end.toIso8601String());

    final response = await query.order('scheduled_date');
    
    return (response as List).map((json) => StudyPlan.fromJson(json)).toList();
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

  /// Generate personalized 7-day study plans based on weakest subjects/topics
  Future<void> generateDailyStudyPlans() async {
    final userId = effectiveUserId;
    try {
      // 1. Fetch active leaf topics (topics with parent_id)
      final topicsRes = await _client
          .from('topics')
          .select()
          .not('parent_id', 'is', null)
          .eq('is_active', true);
      
      final List<Map<String, dynamic>> leafTopics = List<Map<String, dynamic>>.from(topicsRes as List);
      
      if (leafTopics.isEmpty) {
        debugPrint('DEBUG: No leaf topics found in DB. Skipping automated study plan generation.');
        return;
      }

      // 2. Fetch current performance for prioritization
      final perfRes = await _client
          .from('user_topic_performance')
          .select('topic_id, accuracy')
          .eq('user_id', userId);
      
      final Map<String, double> accuracyMap = {};
      for (var p in (perfRes as List)) {
        accuracyMap[p['topic_id'] as String] = (p['accuracy'] as num).toDouble();
      }

      // 3. Prioritize: Lowest accuracy first, followed by unattempted ones
      leafTopics.sort((a, b) {
        final aId = a['id'] as String;
        final bId = b['id'] as String;
        final aAcc = accuracyMap[aId] ?? -1.0;
        final bAcc = accuracyMap[bId] ?? -1.0;

        if (aAcc != bAcc) {
          return aAcc.compareTo(bAcc); // -1.0 (unattempted) will be first
        }
        return 0;
      });

      // 4. Generate morning (Theory) & evening (Practice) tasks for the next 7 days
      final List<Map<String, dynamic>> plansToInsert = [];
      final now = DateTime.now();

      for (int i = 0; i < 7; i++) {
        final date = now.add(Duration(days: i));
        final dateStr = DateFormat('yyyy-MM-dd').format(date);
        
        final topic = leafTopics[i % leafTopics.length];
        final topicId = topic['id'] as String;
        final topicName = topic['name'] as String;

        // Morning Theory Milestone (Concept Cards)
        plansToInsert.add({
          'user_id': userId,
          'topic_id': topicId,
          'scheduled_date': dateStr,
          'status': 'pending',
          'priority': 3,
          'execution_order': 1,
          'estimated_time_minutes': 20,
          'generated_by': 'ai_v1',
          'ai_reason': 'Title: Theory: $topicName | Description: Flip through interactive cards to build foundational memory structures on $topicName.',
        });

        // Evening Practice Milestone (Drills)
        plansToInsert.add({
          'user_id': userId,
          'topic_id': topicId,
          'scheduled_date': dateStr,
          'status': 'pending',
          'priority': 3,
          'execution_order': 2,
          'estimated_time_minutes': 30,
          'generated_by': 'ai_v1',
          'ai_reason': 'Title: Practice: $topicName | Description: Test your operational limits and solve dynamic practice questions on $topicName.',
        });
      }

      // 5. Upsert plans into database
      await _client.from('study_plans').upsert(
        plansToInsert,
        onConflict: 'user_id,topic_id,scheduled_date',
      );
      debugPrint('DEBUG: Automated Study Scheduler created/updated 14 daily plans.');
    } catch (e, stackTrace) {
      debugPrint('ERROR generating automated study plans: $e\n$stackTrace');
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
    final resolvedId = await _resolveTopicId(topicId);
    final dateStr = DateFormat('yyyy-MM-dd').format(date);
    final structuredReason = 'Title: $title | Description: $description';

    await _client.from('study_plans').insert({
      'user_id': userId,
      'topic_id': resolvedId,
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
    final resolvedId = await _resolveTopicId(topicId);
    debugPrint('DEBUG: Saving session for topic: $topicId (resolved: $resolvedId), user: $userId');
    
    // Update local cache IMMEDIATELY for optimistic offline feedback
    _performanceCache[topicId] = accuracy;
    _performanceCache['$topicId-attempts'] = (_performanceCache['$topicId-attempts'] ?? 0.0) + totalCount;
    if (resolvedId != topicId) {
      _performanceCache[resolvedId] = accuracy;
      _performanceCache['$resolvedId-attempts'] = (_performanceCache['$resolvedId-attempts'] ?? 0.0) + totalCount;
    }
    _saveCache();
    
    try {
      // 1. Get existing performance
      final existingRes = await _client
          .from('user_topic_performance')
          .select()
          .eq('user_id', userId)
          .eq('topic_id', resolvedId)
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
        }).eq('user_id', userId).eq('topic_id', resolvedId);
      } else {
        // Create new record
        await _client.from('user_topic_performance').insert({
          'user_id': userId,
          'topic_id': resolvedId,
          'total_attempts': totalCount,
          'correct_attempts': correctCount,
          'accuracy': accuracy,
          'avg_time_seconds': avgTime,
          'last_updated': DateTime.now().toIso8601String(),
        });
      }
      debugPrint('DEBUG: Session save successful.');
    } catch (e) {
      debugPrint('ERROR: saveTopicSessionPerformance failed: $e');
    }
  }

  /// Internal helper to resolve fallback IDs to real DB UUIDs via name matching
  Future<String> _resolveTopicId(String topicId) async {
    // If it's already a UUID, return as is
    final uuidRegex = RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$', caseSensitive: false);
    if (uuidRegex.hasMatch(topicId)) return topicId;

    // Map of common fallback IDs to names for reverse lookup
    final fallbackMap = {
      'gs-sub-universe': 'Universe, Cosmos & Solar System Dynamics',
      'gs-sub-celestial': 'Celestial Bodies, Moons & Star Systems',
      'gs-sub-geodesy': 'Earth Geodesy, Grids & Orbital Cycles',
      'gs-sub-geophysics': 'Internal Geophysics & Global Plate Tectonics',
      'quant-sub-geometry': 'Geometry Formulas',
      'quant-sub-numbers': 'Number Systems',
      'reasoning-sub-syllogism': 'Syllogism Premises',
      'root-subject-gs': 'GA & GS',
      'root-subject-quant': 'Quantitative Aptitude',
      'root-subject-reasoning': 'Logical Reasoning',
      'root-subject-english': 'English Language',
    };

    final name = fallbackMap[topicId];
    if (name != null) {
      try {
        final res = await _client.from('topics').select('id').eq('name', name).maybeSingle();
        if (res != null) return res['id'] as String;
      } catch (_) {}
    }
    
    return topicId;
  }

  /// Mark a topic as learned (e.g. after completing knowledge cards)
  Future<void> saveTopicLearningProgress(String topicId, double progress) async {
    final userId = effectiveUserId;
    final resolvedId = await _resolveTopicId(topicId);
    
    debugPrint('DEBUG: Updating learning progress for topic: $topicId (resolved: $resolvedId) to ${progress * 100}%');
    
    // Update local cache IMMEDIATELY
    _performanceCache['$topicId-learned'] = progress;
    if (resolvedId != topicId) {
      _performanceCache['$resolvedId-learned'] = progress;
    }
    _saveCache();
    
    try {
      await _client.from('user_topic_performance').upsert({
        'user_id': userId,
        'topic_id': resolvedId,
        'learning_progress': progress,
        'is_learned': progress >= 1.0,
        'last_updated': DateTime.now().toIso8601String(),
      });
      debugPrint('DEBUG: Learning progress saved to cloud for $resolvedId');
      
      // NEW: Update parent and root subject progress recursively
      await _updateNestedProgress(resolvedId);
    } catch (e) {
      debugPrint('ERROR: saveTopicLearningProgress failed: $e (Progress cached locally)');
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
      });
      
      debugPrint('DEBUG: Auto-updated parent $parentId progress to ${(average * 100).toStringAsFixed(1)}%');
    } catch (e) {
      debugPrint('Error aggregating parent progress: $e');
    }
  }

  /// Fetch interactive review capsules for a given topic ID from cloud backend
  Future<List<Map<String, dynamic>>> fetchDeckContent(String topicId, {String? topicName}) async {
    try {
      var response = await _client
          .from('knowledge_capsules')
          .select()
          .eq('topic_id', topicId)
          .order('sort_order', ascending: true);
      
      if ((response as List).isEmpty && topicName != null && topicName.isNotEmpty) {
        final topicRes = await _client.from('topics').select('id').eq('name', topicName).limit(1);
        if ((topicRes as List).isNotEmpty) {
          final liveTopicId = topicRes.first['id'] as String;
          response = await _client
              .from('knowledge_capsules')
              .select()
              .eq('topic_id', liveTopicId)
              .order('sort_order', ascending: true);
        }
      }
      
      return List<Map<String, dynamic>>.from(response as List);
    } catch (_) {
      return [];
    }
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
      // Asynchronously invoke remote RPC call or update local streak row safely
      await _client.from('user_streaks').upsert({
        'user_id': user.id,
        'last_active_date': DateTime.now().toIso8601String().split('T').first,
      });
    } catch (_) {}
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
          .limit(12);
      
      return (fallbackRes as List).map((json) => Question.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error fetching diagnostic questions: $e');
      return [];
    }
  }

  /// Update profile setup data
  Future<void> updateProfileSetup({required String exam, required int hours, String? fullName}) async {
    try {
      await _client.from('profiles').upsert({
        'id': effectiveUserId,
        'target_exam': exam,
        'study_hours_daily': hours,
        'onboarding_completed': false,
        'full_name': fullName,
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
    } catch (e) {
      debugPrint('Error submitting mock test results: $e');
    }
  }
}
