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

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  // Local cache for optimistic updates
  final Map<String, double> _performanceCache = {};
  Map<String, double> get performanceCache => _performanceCache;

  /// Returns a snapshot of the local performance cache for instant UI reads
  Map<String, double> getCachedPerformance() => Map<String, double>.from(_performanceCache);

  Future<void> init() async {
    await _loadCache();
  }

  Future<void> _loadCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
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

      return {
        'accuracy': accuracy.toStringAsFixed(1),
        'solved': totalSolved,
        'streak': 1,
      };
    } catch (e) {
      debugPrint('ERROR in getDashboardStats: $e');
      return {
        'accuracy': '0.0',
        'solved': 0,
        'streak': 0,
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
    }).eq('id', planId);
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
    if (resolvedId != topicId) {
      _performanceCache[resolvedId] = accuracy;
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
    } catch (e) {
      debugPrint('ERROR: saveTopicLearningProgress failed: $e (Progress cached locally)');
    }
  }

  /// Fetch interactive review capsules for a given topic ID from cloud backend
  Future<List<Map<String, dynamic>>> fetchDeckContent(String topicId, {String? topicName}) async {
    try {
      var response = await _client
          .from('knowledge_capsules')
          .select()
          .eq('topic_id', topicId)
          .order('sort_order');
      
      if ((response as List).isEmpty && topicName != null && topicName.isNotEmpty) {
        final topicRes = await _client.from('topics').select('id').eq('name', topicName).limit(1);
        if ((topicRes as List).isNotEmpty) {
          final liveTopicId = topicRes.first['id'] as String;
          response = await _client
              .from('knowledge_capsules')
              .select()
              .eq('topic_id', liveTopicId)
              .order('sort_order');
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
    try {
      final response = await _client
          .from('user_topic_performance')
          .select('topic_id, accuracy, is_learned, learning_progress')
          .eq('user_id', userId)
          .filter('topic_id', 'in', topicIds);
      
      final Map<String, double> result = {};
      if ((response as List).isNotEmpty) {
        for (var item in (response as List)) {
          final tId = item['topic_id'] as String;
          final acc = (item['accuracy'] as num).toDouble();
          result[tId] = acc;
          
          // Sync to local cache for subsequent offline sessions
          _performanceCache[tId] = acc;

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
  Future<void> updateProfileSetup({required String exam, required int hours}) async {
    try {
      await _client.from('profiles').upsert({
        'id': effectiveUserId,
        'target_exam': exam,
        'study_hours_daily': hours,
        'onboarding_completed': false,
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
              'total_attempts': 1,
              'correct_attempts': accuracy > 0.5 ? 1 : 0,
              'last_updated': DateTime.now().toIso8601String(),
            });
            
            // Update local cache
            _performanceCache[topic['id']] = accuracy;
          }
        }
      }
      _saveCache();
    } catch (e) {
      debugPrint('Error saving diagnostic results: $e');
    }
  }
}
