import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// What the app remembers about one card for spaced repetition.
class CardMemory {
  final String cardId;
  final DateTime due;
  final int intervalDays;
  final int reps;
  final bool saved;
  /// Times it was missed (a lesson mistake, "Again", a wrong quiz answer).
  final int lapses;

  const CardMemory({
    required this.cardId,
    required this.due,
    this.intervalDays = 0,
    this.reps = 0,
    this.saved = false,
    this.lapses = 0,
  });

  /// Known well enough to stop showing often: three weeks or more apart.
  bool get mastered => intervalDays >= 21;

  /// Missed at some point and not yet mastered.
  bool get isMistake => lapses > 0 && !mastered;

  bool isDue(DateTime today) => !due.isAfter(_day(today));

  CardMemory copyWith({DateTime? due, int? intervalDays, int? reps, bool? saved, int? lapses}) => CardMemory(
        cardId: cardId,
        due: due ?? this.due,
        intervalDays: intervalDays ?? this.intervalDays,
        reps: reps ?? this.reps,
        saved: saved ?? this.saved,
        lapses: lapses ?? this.lapses,
      );

  /// "Knew it": the gap grows 1 → 3 → 7 → 16 → 37 days.
  CardMemory knew(DateTime today) {
    final next = intervalDays == 0 ? 1 : (intervalDays == 1 ? 3 : (intervalDays * 2.3).round());
    return copyWith(intervalDays: next, reps: reps + 1, due: _day(today).add(Duration(days: next)));
  }

  /// "Again" or a mistake: back tomorrow, and the gap starts over.
  CardMemory again(DateTime today) =>
      copyWith(intervalDays: 1, reps: reps + 1, lapses: lapses + 1, due: _day(today).add(const Duration(days: 1)));

  Map<String, dynamic> toJson() => {
        'due': due.toIso8601String().split('T').first,
        'interval': intervalDays,
        'reps': reps,
        'saved': saved,
        if (lapses > 0) 'lapses': lapses,
      };

  factory CardMemory.fromJson(String id, Map<String, dynamic> json) => CardMemory(
        cardId: id,
        due: DateTime.parse(json['due'] as String),
        intervalDays: (json['interval'] as num?)?.toInt() ?? 0,
        reps: (json['reps'] as num?)?.toInt() ?? 0,
        saved: json['saved'] == true,
        lapses: (json['lapses'] as num?)?.toInt() ?? 0,
      );

  static DateTime _day(DateTime t) => DateTime(t.year, t.month, t.day);
}

/// Card memories on this device (feed "Got it", stories, saved cards and
/// lesson mistakes). One map per signed-in user.
class RevisionStore {
  RevisionStore._();
  static final RevisionStore instance = RevisionStore._();

  Map<String, CardMemory>? _cards;
  String? _loadedFor;

  /// Bumps after every change, so screens that stay alive (tabs) can reload.
  final ValueNotifier<int> changes = ValueNotifier(0);

  String get _user => Supabase.instance.client.auth.currentUser?.id ?? 'anon';
  String get _key => 'revision_$_user';

  Future<Map<String, CardMemory>> _load() async {
    if (_cards != null && _loadedFor == _user) return _cards!;
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonDecode(prefs.getString(_key) ?? '{}') as Map<String, dynamic>;
    final cards = {for (final e in raw.entries) e.key: CardMemory.fromJson(e.key, e.value as Map<String, dynamic>)};

    // Lesson mistakes saved before this store existed (M2): due on their date.
    final oldKey = 'learn_mistakes_$_user';
    final old = prefs.getString(oldKey);
    if (old != null) {
      for (final e in (jsonDecode(old) as Map<String, dynamic>).entries) {
        cards.putIfAbsent(e.key, () => CardMemory(cardId: e.key, due: DateTime.parse(e.value as String), intervalDays: 1, lapses: 1));
      }
      await prefs.remove(oldKey);
    }
    _cards = cards;
    _loadedFor = _user;
    await _save();
    return cards;
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode({for (final c in _cards!.values) c.cardId: c.toJson()}));
  }

  Future<Map<String, CardMemory>> all() async => Map.unmodifiable(await _load());

  Future<List<String>> dueIds([DateTime? today]) async {
    final now = today ?? DateTime.now();
    final cards = await _load();
    final due = cards.values.where((c) => c.isDue(now)).toList()..sort((a, b) => a.due.compareTo(b.due));
    return due.map((c) => c.cardId).toList();
  }

  Future<void> knew(String cardId) => _update(cardId, (c) => c.knew(DateTime.now()));

  Future<void> again(String cardId) => _update(cardId, (c) => c.again(DateTime.now()));

  Future<void> mistakes(Iterable<String> cardIds) async {
    for (final id in cardIds) {
      await again(id);
    }
  }

  Future<void> toggleSaved(String cardId) => _update(cardId, (c) => c.copyWith(saved: !c.saved));

  Future<void> _update(String cardId, CardMemory Function(CardMemory) change) async {
    final cards = await _load();
    final current = cards[cardId] ?? CardMemory(cardId: cardId, due: DateTime.now());
    cards[cardId] = change(current);
    await _save();
    changes.value++;
  }
}
