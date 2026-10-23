import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'feedback_service.dart';
import 'notification_service.dart';

/// The learner's streak and XP as the server reports them.
@immutable
class StreakState {
  final int streak;
  final int maxStreak;
  final int freezes;
  final bool activeToday;
  final bool freezeUsedYesterday;
  final int totalXp;

  const StreakState({
    this.streak = 0,
    this.maxStreak = 0,
    this.freezes = 0,
    this.activeToday = false,
    this.freezeUsedYesterday = false,
    this.totalXp = 0,
  });

  factory StreakState.fromJson(Map<String, dynamic> json) => StreakState(
        streak: (json['streak'] as num?)?.toInt() ?? 0,
        maxStreak: (json['max_streak'] as num?)?.toInt() ?? 0,
        freezes: (json['freezes'] as num?)?.toInt() ?? 0,
        activeToday: json['active_today'] == true,
        freezeUsedYesterday: json['freeze_used_yesterday'] == true,
        totalXp: (json['total_xp'] as num?)?.toInt() ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'streak': streak,
        'max_streak': maxStreak,
        'freezes': freezes,
        'active_today': activeToday,
        'freeze_used_yesterday': freezeUsedYesterday,
        'total_xp': totalXp,
      };

  /// The streak runs out at midnight unless today counts.
  bool get atRisk => streak > 0 && !activeToday;
}

/// One shared source for streak and XP. The server decides both (see
/// migration xp_and_streak_on_server); this only asks it and remembers the
/// last answer so screens show something offline.
class StreakService extends ChangeNotifier {
  /// For code without a BuildContext (e.g. SupabaseService counting a day).
  static StreakService? instance;

  static const freezePrice = 200;
  static const maxFreezes = 2;

  final SupabaseClient _client;
  StreakState _state = const StreakState();

  StreakService([SupabaseClient? client]) : _client = client ?? Supabase.instance.client {
    instance = this;
  }

  StreakState get state => _state;

  // Evening reminder (owner default: 8:30 PM), only if today isn't done yet.
  bool _reminderOn = true;
  int _reminderMinutes = 20 * 60 + 30;
  bool get reminderOn => _reminderOn;
  int get reminderMinutes => _reminderMinutes;

  String get _cacheKey => 'streak_state_${_client.auth.currentUser?.id ?? 'anon'}';

  Future<void> loadCached() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _reminderOn = prefs.getBool('streak_reminder_on') ?? true;
      _reminderMinutes = prefs.getInt('streak_reminder_minutes') ?? _reminderMinutes;
      final saved = prefs.getString(_cacheKey);
      if (saved != null) _set(StreakState.fromJson(jsonDecode(saved) as Map<String, dynamic>));
    } catch (_) {}
  }

  Future<void> setReminder({bool? on, int? minutes}) async {
    _reminderOn = on ?? _reminderOn;
    _reminderMinutes = minutes ?? _reminderMinutes;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('streak_reminder_on', _reminderOn);
    await prefs.setInt('streak_reminder_minutes', _reminderMinutes);
    notifyListeners();
    await _updateReminder();
  }

  /// Tonight's nudge if today isn't done yet; otherwise tomorrow's.
  Future<void> _updateReminder() async {
    final notifications = NotificationService();
    try {
      if (!_reminderOn || _client.auth.currentUser == null) {
        await notifications.cancelStreakReminder();
        return;
      }
      final now = DateTime.now();
      var at = DateTime(now.year, now.month, now.day, _reminderMinutes ~/ 60, _reminderMinutes % 60);
      final tonight = !_state.activeToday && at.isAfter(now);
      if (!tonight) at = at.add(const Duration(days: 1));
      final streak = _state.streak;
      final (title, body) = !tonight
          ? (streak > 0 ? 'Keep your $streak-day streak going' : 'Five minutes starts a streak',
             'One short lesson is all it takes.')
          : (streak > 0 ? 'Your $streak-day streak ends at midnight' : 'Five minutes starts a streak',
             streak > 0 ? 'One 5-minute lesson keeps it alive.' : 'Pick up where you left off in Learn.');
      await notifications.scheduleStreakReminder(at: at, title: title, body: body);
    } catch (e) {
      debugPrint('Streak reminder: $e');
    }
  }

  /// On app open: the settled streak. (There is no daily open bonus any
  /// more: XP comes from cards read and right answers, decided 22 Oct.)
  Future<void> onAppOpen() async {
    if (_client.auth.currentUser == null) return;
    await sync();
  }

  Future<void> sync() => _call('sync_streak');

  /// Something that counts as studying happened today.
  Future<void> countDay() => _call('count_study_day');

  /// Throws with the server's message (not enough XP, already have 2).
  Future<void> buyFreeze() => _call('buy_streak_freeze', rethrowErrors: true);

  /// Cards read in the feed (on screen about 2 seconds). The server pays
  /// +2 XP for each first read and counts the day once 2 cards are read
  /// (migration m6_card_reads). Returns the XP paid; throws when it can't
  /// reach the server, so the caller keeps the cards to send later.
  Future<int> recordCardReads(List<String> cardIds) async {
    if (_client.auth.currentUser == null || cardIds.isEmpty) return 0;
    final wasActive = _state.activeToday;
    final row = await _call('record_card_reads', params: {'p_card_ids': cardIds}, rethrowErrors: true);
    // Today just started counting for the streak.
    if (!wasActive && _state.activeToday) FeedbackService.instance.play(Cue.streak);
    return (row?['xp'] as num?)?.toInt() ?? 0;
  }

  Future<Map<String, dynamic>?> _call(String rpc, {Map<String, dynamic>? params, bool rethrowErrors = false}) async {
    if (_client.auth.currentUser == null) return null;
    try {
      final rows = await _client.rpc(rpc, params: params).timeout(const Duration(seconds: 10));
      final row = (rows as List).first as Map<String, dynamic>;
      _set(StreakState.fromJson(row));
      (await SharedPreferences.getInstance()).setString(_cacheKey, jsonEncode(_state.toJson()));
      await _updateReminder();
      return row;
    } catch (e) {
      debugPrint('Streak: $rpc failed: $e');
      if (rethrowErrors) rethrow;
      return null;
    }
  }

  /// XP changed on the server outside these calls (a quiz answer).
  void setTotalXp(int total) => _set(StreakState(
        streak: _state.streak,
        maxStreak: _state.maxStreak,
        freezes: _state.freezes,
        activeToday: _state.activeToday,
        freezeUsedYesterday: _state.freezeUsedYesterday,
        totalXp: total,
      ));

  void _set(StreakState next) {
    _state = next;
    notifyListeners();
  }
}
