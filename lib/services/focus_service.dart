import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

import '../models/focus_session.dart';
import '../models/focus_event.dart';
import '../models/focus_preferences.dart';
import 'package:just_audio/just_audio.dart';
import '../utils/web_messaging.dart';

/// Manages focus session lifecycle, preferences, analytics, and Supabase sync.
///
/// Extends [ChangeNotifier] so screens can reactively listen to session state
/// changes (timer updates, urge events, etc.).
class FocusService extends ChangeNotifier {
  final SupabaseClient _client = Supabase.instance.client;
  final AudioPlayer _audioPlayer = AudioPlayer();
  static const platform = MethodChannel('exam_prep_os/focus_channel');

  VoidCallback? onAppBlockedCallback;

  FocusService() {
    platform.setMethodCallHandler((call) async {
      if (call.method == 'onAppBlocked') {
        if (hasActiveSession && !isPaused) {
          pauseSession();
          onAppBlockedCallback?.call();
        }
      }
    });
  }

  // ── Active session state ──────────────────────────────────────────────
  FocusSession? _activeSession;
  Timer? _timer;
  int _elapsedSeconds = 0;
  int _distractionAttempts = 0;
  int _distractionsResisted = 0;
  bool _isPaused = false;
  bool _isUrgeActive = false;

  // ── Cached data ───────────────────────────────────────────────────────
  FocusPreferences _preferences = const FocusPreferences();
  int _totalFocusXp = 0;

  // ── Getters ───────────────────────────────────────────────────────────
  FocusSession? get activeSession => _activeSession;
  bool get hasActiveSession => _activeSession != null;
  int get elapsedSeconds => _elapsedSeconds;
  int get remainingSeconds => hasActiveSession
      ? max(0, (_activeSession!.plannedDurationMinutes * 60) - _elapsedSeconds)
      : 0;
  double get progress => hasActiveSession
      ? (_elapsedSeconds / (_activeSession!.plannedDurationMinutes * 60)).clamp(0.0, 1.0)
      : 0.0;
  bool get isPaused => _isPaused;
  bool get isUrgeActive => _isUrgeActive;
  int get distractionAttempts => _distractionAttempts;
  int get distractionsResisted => _distractionsResisted;
  FocusPreferences get preferences => _preferences;
  int get totalFocusXp => _totalFocusXp;

  // ── Initialization ────────────────────────────────────────────────────

  /// Loads cached preferences, then syncs with the server in the background
  /// so a slow or missing connection never holds up app start.
  Future<void> init() async {
    await _loadCachedPreferences();
    unawaited(_loadPreferences().then((_) => _loadFocusXp()).then((_) => notifyListeners()));
  }

  Future<void> _loadCachedPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString('focus_preferences');
      if (cached != null) {
        _preferences = FocusPreferences.fromJson(json.decode(cached));
      }
    } catch (e) {
      debugPrint('FocusService: Error loading cached preferences: $e');
    }
  }

  Future<void> _loadPreferences() async {
    try {
      // Try local cache first
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString('focus_preferences');
      if (cached != null) {
        _preferences = FocusPreferences.fromJson(json.decode(cached));
      }

      // Then sync from server
      final userId = _client.auth.currentUser?.id;
      if (userId == null) return;

      final response = await _client
          .from('focus_preferences')
          .select()
          .eq('user_id', userId)
          .maybeSingle();

      if (response != null) {
        _preferences = FocusPreferences.fromJson(response);
        await prefs.setString('focus_preferences', json.encode(_preferences.toJson()));
      }
    } catch (e) {
      debugPrint('FocusService: Error loading preferences: $e');
    }
  }

  Future<void> _loadFocusXp() async {
    try {
      final userId = _client.auth.currentUser?.id;
      if (userId == null) return;

      final response = await _client
          .from('focus_sessions')
          .select('xp_earned')
          .eq('user_id', userId);

      _totalFocusXp = 0;
      for (final row in response as List) {
        _totalFocusXp += (row['xp_earned'] as int?) ?? 0;
      }
    } catch (e) {
      debugPrint('FocusService: Error loading focus XP: $e');
    }
  }

  // ── Session Lifecycle ─────────────────────────────────────────────────

  /// Starts a new focus session with the given [durationMinutes] and [sound].
  /// Returns the session ID on success.
  Future<String?> startSession({
    required int durationMinutes,
    String sound = 'none',
  }) async {
    try {
      final userId = _client.auth.currentUser?.id;
      if (userId == null) return null;

      // Create session in DB
      final response = await _client
          .from('focus_sessions')
          .insert({
            'user_id': userId,
            'planned_duration_minutes': durationMinutes,
            'background_sound': sound,
            // start_time is set by the server so sessions can't be backdated.
          })
          .select()
          .single();

      _activeSession = FocusSession.fromJson(response);
      _elapsedSeconds = 0;
      _distractionAttempts = 0;
      _distractionsResisted = 0;
      _isPaused = false;
      _isUrgeActive = false;

      // Log start event
      await _logEvent(FocusEventType.sessionStarted);

      // Start the timer
      _startTimer();
      _playBackgroundAudio(sound);

      if (_preferences.strictMode && _preferences.blockedApps.isNotEmpty) {
        try {
          await platform.invokeMethod('startStrictFocus', {
            'blockedApps': _preferences.blockedApps,
          });
        } catch (e) {
          debugPrint('FocusService: Error starting strict focus $e');
        }
      }

      // Broadcast start event to Chrome extension if on web
      if (kIsWeb) {
        try {
          broadcastFocusEvent('MEDHA_FOCUS_START', duration: durationMinutes);
        } catch (e) {
          debugPrint('FocusService: Error posting message to extension: $e');
        }
      }

      notifyListeners();
      return _activeSession!.id;
    } catch (e) {
      debugPrint('FocusService: Error starting session: $e');
      return null;
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!_isPaused && !_isUrgeActive) {
        _elapsedSeconds++;
        notifyListeners();

        // Check if session is complete
        if (_activeSession != null &&
            _elapsedSeconds >= _activeSession!.plannedDurationMinutes * 60) {
          _timer?.cancel();
          // Session completed naturally — will be finalized by the screen
        }
      }
    });
  }

  /// Pauses the active session timer.
  Future<void> pauseSession() async {
    if (!hasActiveSession || _isPaused) return;
    _isPaused = true;
    _audioPlayer.pause();
    await _logEvent(FocusEventType.sessionPaused);
    notifyListeners();
  }

  /// Resumes the active session timer.
  Future<void> resumeSession() async {
    if (!hasActiveSession || !_isPaused) return;
    _isPaused = false;
    _resumeBackgroundAudio();
    await _logEvent(FocusEventType.sessionResumed);
    notifyListeners();
  }

  /// Completes the session (called when timer reaches zero or user marks complete).
  Future<Map<String, dynamic>?> completeSession() async {
    if (!hasActiveSession) return null;

    try {
      _timer?.cancel();

      final result = await _client.rpc('complete_focus_session', params: {
        'p_session_id': _activeSession!.id,
        'p_actual_duration_seconds': _elapsedSeconds,
        'p_completed': true,
        'p_interrupted': false,
        'p_distraction_attempts': _distractionAttempts,
        'p_distractions_resisted': _distractionsResisted,
      });

      final resultData = result as Map<String, dynamic>? ?? {};
      _totalFocusXp += (resultData['xp_earned'] as int?) ?? 0;

      final sessionResult = {
        'session': _activeSession!.copyWith(
          completed: true,
          actualDurationSeconds: _elapsedSeconds,
          distractionAttempts: _distractionAttempts,
          distractionsResisted: _distractionsResisted,
          xpEarned: (resultData['xp_earned'] as int?) ?? 0,
          focusScore: (resultData['focus_score'] as int?) ?? 0,
        ),
        'xp_earned': resultData['xp_earned'] ?? 0,
        'focus_score': resultData['focus_score'] ?? 0,
        'base_xp': resultData['base_xp'] ?? 0,
        'distraction_xp': resultData['distraction_xp'] ?? 0,
        'completion_bonus': resultData['completion_bonus'] ?? 0,
      };

      _clearActiveSession();
      notifyListeners();
      return sessionResult;
    } catch (e) {
      debugPrint('FocusService: Error completing session: $e');
      _clearActiveSession();
      notifyListeners();
      return null;
    }
  }

  /// Ends the session early with a given [reason].
  Future<Map<String, dynamic>?> endSessionEarly({String? reason}) async {
    if (!hasActiveSession) return null;

    try {
      _timer?.cancel();

      final result = await _client.rpc('complete_focus_session', params: {
        'p_session_id': _activeSession!.id,
        'p_actual_duration_seconds': _elapsedSeconds,
        'p_completed': false,
        'p_interrupted': true,
        'p_distraction_attempts': _distractionAttempts,
        'p_distractions_resisted': _distractionsResisted,
        'p_exit_reason': reason,
      });

      final resultData = result as Map<String, dynamic>? ?? {};
      _totalFocusXp += (resultData['xp_earned'] as int?) ?? 0;

      final sessionResult = {
        'session': _activeSession!.copyWith(
          completed: false,
          interrupted: true,
          actualDurationSeconds: _elapsedSeconds,
          distractionAttempts: _distractionAttempts,
          distractionsResisted: _distractionsResisted,
          xpEarned: (resultData['xp_earned'] as int?) ?? 0,
          focusScore: (resultData['focus_score'] as int?) ?? 0,
          exitReason: reason,
        ),
        'xp_earned': resultData['xp_earned'] ?? 0,
        'focus_score': resultData['focus_score'] ?? 0,
        'base_xp': resultData['base_xp'] ?? 0,
        'distraction_xp': resultData['distraction_xp'] ?? 0,
        'completion_bonus': resultData['completion_bonus'] ?? 0,
      };

      _clearActiveSession();
      notifyListeners();
      return sessionResult;
    } catch (e) {
      debugPrint('FocusService: Error ending session early: $e');
      _clearActiveSession();
      notifyListeners();
      return null;
    }
  }

  void _clearActiveSession() {
    _activeSession = null;
    _timer?.cancel();
    _timer = null;
    _elapsedSeconds = 0;
    _distractionAttempts = 0;
    _distractionsResisted = 0;
    _isPaused = false;
    _isUrgeActive = false;
    _audioPlayer.stop();

    try {
      platform.invokeMethod('stopStrictFocus');
    } catch (e) {
      debugPrint('FocusService: Error stopping strict focus $e');
    }

    // Broadcast end event to Chrome extension if on web
    if (kIsWeb) {
      try {
        broadcastFocusEvent('MEDHA_FOCUS_END');
      } catch (e) {
        debugPrint('FocusService: Error posting message to extension: $e');
      }
    }
  }

  // ── Urge / Distraction Handling ───────────────────────────────────────

  /// Triggers urge mode — pauses the timer and logs the event.
  /// Returns which intervention type to show.
  Future<UrgeIntervention> triggerUrge() async {
    _isUrgeActive = true;
    _distractionAttempts++;
    _audioPlayer.pause();
    await _logEvent(FocusEventType.urgeTriggered, metadata: {
      'elapsed_seconds': _elapsedSeconds,
      'attempt_number': _distractionAttempts,
    });
    notifyListeners();

    // Select intervention based on context
    return _selectIntervention();
  }

  /// Called when user resists the urge and continues focusing.
  Future<void> resistUrge() async {
    _isUrgeActive = false;
    _distractionsResisted++;
    _resumeBackgroundAudio();
    await _logEvent(FocusEventType.urgeResisted);
    notifyListeners();
  }

  /// Called when user gives in to the urge and ends the session.
  Future<void> succumbToUrge() async {
    _isUrgeActive = false;
    await _logEvent(FocusEventType.urgeSuccumbed);
    notifyListeners();
  }

  /// Starts the two-minute challenge mini-timer.
  Future<void> startTwoMinuteChallenge() async {
    await _logEvent(FocusEventType.twoMinuteChallengeStarted);
  }

  /// Completes the two-minute challenge.
  Future<void> completeTwoMinuteChallenge() async {
    _isUrgeActive = false;
    _distractionsResisted++;
    _resumeBackgroundAudio();
    await _logEvent(FocusEventType.twoMinuteChallengeCompleted);
    notifyListeners();
  }

  UrgeIntervention _selectIntervention() {
    final totalDuration = _activeSession?.plannedDurationMinutes ?? 25;
    final remaining = (totalDuration * 60) - _elapsedSeconds;
    final progressPct = progress;

    // If close to finishing (< 5 min), show progress reminder
    if (remaining <= 300 && remaining > 0) {
      return UrgeIntervention.progressReminder;
    }

    // If past 60%, lean toward motivational nudges
    if (progressPct > 0.6) {
      return Random().nextBool()
          ? UrgeIntervention.motivationalNudge
          : UrgeIntervention.streakProtector;
    }

    // For early/mid session, alternate between breathing and 2-min challenge
    final options = [
      UrgeIntervention.guidedBreathing,
      UrgeIntervention.twoMinuteChallenge,
      UrgeIntervention.motivationalNudge,
    ];
    return options[Random().nextInt(options.length)];
  }

  // ── Preferences ───────────────────────────────────────────────────────

  /// Updates user focus preferences both locally and on the server.
  Future<void> updatePreferences(FocusPreferences newPrefs) async {
    _preferences = newPrefs;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('focus_preferences', json.encode(newPrefs.toJson()));

      final userId = _client.auth.currentUser?.id;
      if (userId == null) return;

      await _client.from('focus_preferences').upsert({
        'user_id': userId,
        ...newPrefs.toJson(),
      });
    } catch (e) {
      debugPrint('FocusService: Error updating preferences: $e');
    }
  }

  // ── Analytics ─────────────────────────────────────────────────────────

  /// Returns today's focus statistics.
  Future<Map<String, dynamic>> getTodayStats() async {
    try {
      final userId = _client.auth.currentUser?.id;
      if (userId == null) return _emptyStats();

      final today = DateTime.now().toIso8601String().substring(0, 10);
      final response = await _client
          .from('focus_daily_stats')
          .select()
          .eq('user_id', userId)
          .eq('stat_date', today)
          .maybeSingle();

      if (response == null) return _emptyStats();

      return {
        'total_focus_seconds': response['total_focus_seconds'] ?? 0,
        'sessions_completed': response['sessions_completed'] ?? 0,
        'sessions_attempted': response['sessions_attempted'] ?? 0,
        'attention_score': response['attention_score'] ?? 0,
        'focus_streak': response['focus_streak'] ?? 0,
        'longest_session_seconds': response['longest_session_seconds'] ?? 0,
        'total_distractions': response['total_distractions'] ?? 0,
        'total_resisted': response['total_resisted'] ?? 0,
      };
    } catch (e) {
      debugPrint('FocusService: Error getting today stats: $e');
      return _emptyStats();
    }
  }

  Map<String, dynamic> _emptyStats() => {
    'total_focus_seconds': 0,
    'sessions_completed': 0,
    'sessions_attempted': 0,
    'attention_score': 0,
    'focus_streak': 0,
    'longest_session_seconds': 0,
    'total_distractions': 0,
    'total_resisted': 0,
  };

  /// Returns focus analytics for a date range.
  Future<Map<String, dynamic>> getAnalytics({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final userId = _client.auth.currentUser?.id;
      if (userId == null) return {};

      final result = await _client.rpc('get_focus_analytics', params: {
        'p_user_id': userId,
        'p_start_date': startDate.toIso8601String().substring(0, 10),
        'p_end_date': endDate.toIso8601String().substring(0, 10),
      });

      return result as Map<String, dynamic>? ?? {};
    } catch (e) {
      debugPrint('FocusService: Error getting analytics: $e');
      return {};
    }
  }

  /// Returns the current attention score (0-100).
  Future<int> getAttentionScore() async {
    try {
      final userId = _client.auth.currentUser?.id;
      if (userId == null) return 0;

      final result = await _client.rpc('calculate_attention_score', params: {
        'p_user_id': userId,
        'p_date': DateTime.now().toIso8601String().substring(0, 10),
      });

      return (result as int?) ?? 0;
    } catch (e) {
      debugPrint('FocusService: Error getting attention score: $e');
      return 0;
    }
  }

  /// Returns recent session history.
  Future<List<FocusSession>> getSessionHistory({int limit = 20}) async {
    try {
      final userId = _client.auth.currentUser?.id;
      if (userId == null) return [];

      final response = await _client
          .from('focus_sessions')
          .select()
          .eq('user_id', userId)
          .not('end_time', 'is', null)
          .order('created_at', ascending: false)
          .limit(limit);

      return (response as List).map((r) => FocusSession.fromJson(r)).toList();
    } catch (e) {
      debugPrint('FocusService: Error getting session history: $e');
      return [];
    }
  }

  /// Returns hourly focus data for heatmap visualization.
  /// Returns a Map with keys like "monday_14" => total_seconds.
  Future<Map<String, int>> getFocusHeatmap({int weeks = 4}) async {
    try {
      final userId = _client.auth.currentUser?.id;
      if (userId == null) return {};

      final startDate = DateTime.now().subtract(Duration(days: weeks * 7));
      final response = await _client
          .from('focus_sessions')
          .select('start_time, actual_duration_seconds')
          .eq('user_id', userId)
          .gte('start_time', startDate.toIso8601String())
          .not('end_time', 'is', null);

      final heatmap = <String, int>{};
      final dayNames = ['monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday', 'sunday'];

      for (final row in response as List) {
        final startTime = DateTime.parse(row['start_time']).toLocal();
        final duration = row['actual_duration_seconds'] as int? ?? 0;
        final dayIndex = startTime.weekday - 1; // 0 = Monday
        final hour = startTime.hour;
        final key = '${dayNames[dayIndex]}_$hour';
        heatmap[key] = (heatmap[key] ?? 0) + duration;
      }

      return heatmap;
    } catch (e) {
      debugPrint('FocusService: Error getting heatmap: $e');
      return {};
    }
  }

  /// Returns AI-recommended session duration based on recent patterns.
  Future<Map<String, dynamic>> getAdaptiveSuggestion() async {
    try {
      final userId = _client.auth.currentUser?.id;
      if (userId == null) {
        return {'duration': 25, 'reason': 'Start with a 25-minute sprint.'};
      }

      // Get recent sessions (last 7 days)
      final weekAgo = DateTime.now().subtract(const Duration(days: 7));
      final sessions = await _client
          .from('focus_sessions')
          .select('planned_duration_minutes, actual_duration_seconds, completed')
          .eq('user_id', userId)
          .gte('start_time', weekAgo.toIso8601String())
          .not('end_time', 'is', null)
          .order('created_at', ascending: false)
          .limit(10);

      final sessionList = sessions as List;
      if (sessionList.isEmpty) {
        return {'duration': 25, 'reason': 'Start with a 25-minute sprint.'};
      }

      // Calculate average actual duration
      double avgDuration = 0;
      int completedCount = 0;
      for (final s in sessionList) {
        avgDuration += (s['actual_duration_seconds'] as int?) ?? 0;
        if (s['completed'] == true) completedCount++;
      }
      avgDuration = avgDuration / sessionList.length / 60; // convert to minutes

      final completionRate = completedCount / sessionList.length;

      // Adaptive logic
      int suggestedDuration;
      String reason;

      if (completionRate < 0.5) {
        // Struggling to complete — suggest shorter
        suggestedDuration = max(15, (avgDuration * 0.8).round());
        suggestedDuration = _roundToPreset(suggestedDuration);
        reason = 'Your average focus drops after ${avgDuration.round()} min. Try a shorter session today.';
      } else if (completionRate > 0.8 && avgDuration > 20) {
        // Doing great — can push slightly
        suggestedDuration = min(60, (avgDuration * 1.15).round());
        suggestedDuration = _roundToPreset(suggestedDuration);
        reason = 'You\'ve been consistent! Let\'s push for ${suggestedDuration} minutes.';
      } else {
        suggestedDuration = _roundToPreset(avgDuration.round());
        reason = 'Based on your recent sessions, ${suggestedDuration} minutes feels right.';
      }

      // Time-of-day context
      final hour = DateTime.now().hour;
      String sessionType;
      if (hour < 12) {
        sessionType = 'Morning Sprint';
      } else if (hour < 17) {
        sessionType = 'Afternoon Focus';
      } else {
        sessionType = 'Evening Deep Work';
      }

      return {
        'duration': suggestedDuration,
        'reason': reason,
        'session_type': sessionType,
        'completion_rate': completionRate,
        'avg_duration_minutes': avgDuration.round(),
      };
    } catch (e) {
      debugPrint('FocusService: Error getting adaptive suggestion: $e');
      return {'duration': 25, 'reason': 'Start with a 25-minute sprint.'};
    }
  }

  int _roundToPreset(int minutes) {
    const presets = [15, 25, 45, 60];
    int closest = presets[0];
    int minDiff = (minutes - presets[0]).abs();
    for (final p in presets) {
      final diff = (minutes - p).abs();
      if (diff < minDiff) {
        minDiff = diff;
        closest = p;
      }
    }
    return closest;
  }

  // ── Audio Helpers ───────────────────────────────────────────────────────
  
  Future<void> _playBackgroundAudio(String sound) async {
    if (sound == 'none') return;
    try {
      await _audioPlayer.setAsset('assets/audio/$sound.mp3');
      await _audioPlayer.setLoopMode(LoopMode.one);
      _audioPlayer.play();
    } catch (e) {
      debugPrint('FocusService: Error playing audio asset $sound: $e');
    }
  }

  void _resumeBackgroundAudio() {
    if (_activeSession != null && _activeSession!.backgroundSound != 'none') {
      _audioPlayer.play();
    }
  }

  /// Returns the current focus level based on total focus XP.
  FocusLevel getFocusLevel() {
    return FocusLevel.forXp(_totalFocusXp);
  }

  // ── Behavioral Nudge Messages ─────────────────────────────────────────

  /// Returns a contextual motivational message based on current session state.
  String getMotivationalNudge() {
    if (!hasActiveSession) return 'Ready to focus?';

    final remaining = remainingSeconds;
    final pct = progress;
    final planned = _activeSession!.plannedDurationMinutes;

    if (remaining <= 120) {
      return 'Only ${(remaining / 60).ceil()} minutes left. You\'re almost there!';
    }
    if (pct > 0.6) {
      return 'You\'ve already completed ${(pct * 100).round()}% of today\'s session.';
    }
    if (_distractionsResisted > 0) {
      return 'You\'ve resisted $_distractionsResisted distractions. That\'s real strength.';
    }

    final nudges = [
      'You\'re doing better than yesterday.',
      'One more session completes your daily goal.',
      'Stay with it. Deep focus is a superpower.',
      'Every minute of focus makes you sharper.',
      '$planned minutes of focus today = stronger tomorrow.',
    ];
    return nudges[Random().nextInt(nudges.length)];
  }

  /// Returns a progress-based nudge for the urge overlay.
  String getProgressNudge() {
    if (!hasActiveSession) return '';
    final pct = (progress * 100).round();
    final remaining = (remainingSeconds / 60).ceil();
    return 'You\'ve completed $pct% of this session. Only $remaining min left!';
  }

  /// Returns a streak-protection nudge.
  String getStreakNudge(int currentStreak) {
    if (currentStreak <= 0) return 'Start your focus streak today!';
    return 'Returning now keeps your $currentStreak-day streak alive!';
  }

  // ── Event Logging (private) ───────────────────────────────────────────

  Future<void> _logEvent(FocusEventType type, {Map<String, dynamic>? metadata}) async {
    if (!hasActiveSession) return;
    try {
      await _client.from('focus_events').insert({
        'session_id': _activeSession!.id,
        'event_type': type.value,
        'metadata': metadata ?? {},
      });
    } catch (e) {
      debugPrint('FocusService: Error logging event ${type.value}: $e');
    }
  }

  // ── Cleanup ───────────────────────────────────────────────────────────

  @override
  void dispose() {
    _timer?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }
}
