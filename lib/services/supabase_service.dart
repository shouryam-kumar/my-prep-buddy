import 'package:flutter/foundation.dart';
import 'streak_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/profile.dart';
import '../models/topic.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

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

  // Auth Operations
  Future<AuthResponse> signIn({required String email, required String password}) async {
    return await _client.auth.signInWithPassword(email: email, password: password);
  }

  Future<AuthResponse> signUp({required String email, required String password}) async {
    return await _client.auth.signUp(email: email, password: password);
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
    // Clears what older versions kept on the device.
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

  // --- Content Operations ---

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
    // Only leaf topics open a feed directly.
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

  /// Asks the server for XP for an activity (it checks the evidence and the
  /// limits; see claim_activity_xp), then refreshes the shared XP/streak.
  Future<int> claimActivityXp(String kind, String ref) async {
    if (currentUser == null) return 0;
    try {
      final xp = await _client.rpc('claim_activity_xp', params: {'p_kind': kind, 'p_ref': ref});
      await StreakService.instance?.sync();
      return (xp as num?)?.toInt() ?? 0;
    } catch (e) {
      debugPrint('XP claim ($kind) failed: $e');
      return 0;
    }
  }

  /// Log a generic user activity event
  Future<void> logActivity(String type, {Map<String, dynamic>? metadata}) async {
    try {
      await _client.from('user_activity').insert({
        'user_id': effectiveUserId,
        'activity_type': type,
        'metadata': metadata ?? {},
      });
    } catch (e) {
      debugPrint('Error logging activity ($type): $e');
    }
  }

  // --- Forum Operations ---

  /// Fetch forum posts, optionally filtered by tag or by the card they're
  /// about (a post's card comes with its title and topic). Null when they
  /// couldn't be loaded (offline), so the screen doesn't say "no posts".
  Future<List<Map<String, dynamic>>?> getForumPosts({String? tag, String? cardId}) async {
    try {
      var query = _client
          .from('forum_posts')
          .select('*, profiles!forum_posts_user_id_fkey(full_name, total_xp), '
              'card:knowledge_capsules!forum_posts_card_id_fkey(id, title, topic_id, topics(name))');

      if (tag != null && tag != 'Feed') {
        query = query.eq('tag', tag);
      }
      if (cardId != null) {
        query = query.eq('card_id', cardId);
      }

      final response = await query.order('created_at', ascending: false).limit(50).timeout(const Duration(seconds: 10));
      return List<Map<String, dynamic>>.from(response as List);
    } catch (e) {
      debugPrint('ERROR fetching forum posts: $e');
      return null;
    }
  }

  /// Create a new forum post
  Future<void> createForumPost(String title, String content, String tag, {String? questionId, String? cardId}) async {
    final userId = effectiveUserId;
    try {
      final post = await _client.from('forum_posts').insert({
        'user_id': userId,
        'title': title,
        'content': content,
        'tag': tag,
        'embedded_question_id': questionId,
        'card_id': ?cardId,
      }).select('id').single();
      // Reward user for contributing to the community
      await logActivity('forum_post_created');
      await claimActivityXp('post', post['id'] as String);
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
      final comment = await _client.from('forum_comments').insert({
        'post_id': postId,
        'user_id': userId,
        'content': content,
      }).select('id').single();
      // Reward user for participating
      await logActivity('forum_comment_created');
      await claimActivityXp('comment', comment['id'] as String);
    } catch (e) {
      debugPrint('ERROR adding forum comment: $e');
      rethrow;
    }
  }

  // --- Onboarding & Diagnostic Operations ---

  static const String devUserId = '88888888-8888-8888-8888-888888888888';

  String get effectiveUserId => currentUser?.id ?? devUserId;

  /// Saves the onboarding answer (the learner's name), creating the profile
  /// row for a new user. Onboarding status is left alone (a new row starts
  /// unfinished); see [completeOnboarding].
  Future<void> updateProfileSetup({required String fullName}) async {
    await _client.from('profiles').upsert({
      'id': effectiveUserId,
      'full_name': fullName,
    });
  }

  /// Marks onboarding finished.
  Future<void> completeOnboarding() async {
    await _client.from('profiles').update({'onboarding_completed': true}).eq('id', effectiveUserId);
  }

  /// Renames the user without touching anything else on their profile.
  Future<void> updateFullName(String fullName) async {
    await _client.from('profiles').update({'full_name': fullName}).eq('id', effectiveUserId);
  }

  /// Reset all progress and onboarding status for the current user
  Future<void> resetAllProgress() async {
    final userId = effectiveUserId;
    try {
      // 1. Clear what older versions kept on the device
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
      // 1. Clear what older versions kept on the device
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
}
