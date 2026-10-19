import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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

  String get _cacheKey => 'streak_state_${_client.auth.currentUser?.id ?? 'anon'}';

  Future<void> loadCached() async {
    try {
      final saved = (await SharedPreferences.getInstance()).getString(_cacheKey);
      if (saved != null) _set(StreakState.fromJson(jsonDecode(saved) as Map<String, dynamic>));
    } catch (_) {}
  }

  /// On app open: the once-a-day bonus, then the settled streak.
  Future<void> onAppOpen() async {
    if (_client.auth.currentUser == null) return;
    try {
      await _client.rpc('claim_daily_bonus');
    } catch (e) {
      debugPrint('Streak: daily bonus failed: $e');
    }
    await sync();
  }

  Future<void> sync() => _call('sync_streak');

  /// Something that counts as studying happened today.
  Future<void> countDay() => _call('count_study_day');

  /// Throws with the server's message (not enough XP, already have 2).
  Future<void> buyFreeze() => _call('buy_streak_freeze', rethrowErrors: true);

  /// A screen learned new numbers (e.g. complete_lesson's result).
  void refreshSoon() => sync();

  Future<void> _call(String rpc, {bool rethrowErrors = false}) async {
    if (_client.auth.currentUser == null) return;
    try {
      final rows = await _client.rpc(rpc).timeout(const Duration(seconds: 10));
      final row = (rows as List).first as Map<String, dynamic>;
      _set(StreakState.fromJson(row));
      (await SharedPreferences.getInstance()).setString(_cacheKey, jsonEncode(_state.toJson()));
    } catch (e) {
      debugPrint('Streak: $rpc failed: $e');
      if (rethrowErrors) rethrow;
    }
  }

  void _set(StreakState next) {
    _state = next;
    notifyListeners();
  }
}
