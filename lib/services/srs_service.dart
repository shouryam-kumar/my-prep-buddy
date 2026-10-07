import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'package:exam_prep_os/services/supabase_service.dart';

class SrsState {
  final int repetitions;
  final int interval;
  final double easinessFactor;
  final DateTime nextReviewDate;

  SrsState({
    required this.repetitions,
    required this.interval,
    required this.easinessFactor,
    required this.nextReviewDate,
  });

  factory SrsState.defaultState() {
    return SrsState(
      repetitions: 0,
      interval: 0,
      easinessFactor: 2.5,
      nextReviewDate: DateTime.now(),
    );
  }

  factory SrsState.fromJson(Map<String, dynamic> json) {
    return SrsState(
      repetitions: json['repetitions'] ?? 0,
      interval: json['interval'] ?? 0,
      easinessFactor: (json['easinessFactor'] ?? 2.5).toDouble(),
      nextReviewDate: DateTime.parse(json['nextReviewDate'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() => {
    'repetitions': repetitions,
    'interval': interval,
    'easinessFactor': easinessFactor,
    'nextReviewDate': nextReviewDate.toIso8601String(),
  };
}

class SrsService {
  static SrsState getCardState(SharedPreferences prefs, String topicId, String cardTitle) {
    final key = 'srs_${topicId}_$cardTitle';
    final dataStr = prefs.getString(key);
    if (dataStr == null) {
      return SrsState.defaultState();
    }
    try {
      return SrsState.fromJson(jsonDecode(dataStr));
    } catch (_) {
      return SrsState.defaultState();
    }
  }

  static SrsState calculateNextState(SrsState currentState, int quality) {
    int repetitions = currentState.repetitions;
    int interval = currentState.interval;
    double easinessFactor = currentState.easinessFactor;

    if (quality >= 3) {
      if (repetitions == 0) {
        interval = 1;
      } else if (repetitions == 1) {
        interval = 6;
      } else {
        interval = (interval * easinessFactor).round();
      }
      repetitions++;
    } else {
      repetitions = 0;
      interval = 1;
    }

    easinessFactor = easinessFactor + (0.1 - (5 - quality) * (0.08 + (5 - quality) * 0.02));
    if (easinessFactor < 1.3) {
      easinessFactor = 1.3;
    }

    final nextReviewDate = DateTime.now().add(Duration(days: interval));

    return SrsState(
      repetitions: repetitions,
      interval: interval,
      easinessFactor: easinessFactor,
      nextReviewDate: nextReviewDate,
    );
  }

  static Future<SrsState> rateCard({
    required SharedPreferences prefs,
    required String topicId,
    required String cardTitle,
    required int quality,
    required SupabaseService supabaseService,
  }) async {
    final currentState = getCardState(prefs, topicId, cardTitle);
    final nextState = calculateNextState(currentState, quality);
    
    final key = 'srs_${topicId}_$cardTitle';
    await prefs.setString(key, jsonEncode(nextState.toJson()));
    
    // Sync topic level revision schedule
    await syncTopicRevision(
      prefs: prefs,
      topicId: topicId,
      supabaseService: supabaseService,
    );
    
    return nextState;
  }

  static Future<void> syncTopicRevision({
    required SharedPreferences prefs,
    required String topicId,
    required SupabaseService supabaseService,
  }) async {
    // Resolve fallback IDs to their real parent ID for database persistence
    String resolvedId = topicId;
    if (topicId.startsWith('fallback_')) {
      // In some cases, the ID might be formatted as fallback_REAL-UUID
      final parts = topicId.split('_');
      if (parts.length > 1) {
        resolvedId = parts.last;
      }
    }

    final keys = prefs.getKeys();
    final topicKeys = keys.where((k) => k.startsWith('srs_${topicId}_'));
    
    DateTime minDate = DateTime.now().add(const Duration(days: 365));
    
    if (topicKeys.isEmpty) {
      minDate = DateTime.now().add(const Duration(days: 1));
    } else {
      for (var key in topicKeys) {
        final dataStr = prefs.getString(key);
        if (dataStr != null) {
          try {
             final state = SrsState.fromJson(jsonDecode(dataStr));
             if (state.nextReviewDate.isBefore(minDate)) {
               minDate = state.nextReviewDate;
             }
          } catch (_) {}
        }
      }
    }
    
    // Determine cycle count based on the scheduled date diff
    int cycleCount = 1;
    final diffDays = minDate.difference(DateTime.now()).inDays;
    if (diffDays <= 1) {
      cycleCount = 1;
    } else if (diffDays <= 3) {
      cycleCount = 3;
    } else if (diffDays <= 7) {
      cycleCount = 7;
    } else {
      cycleCount = 15;
    }
    
    final formattedDate = DateFormat('yyyy-MM-dd').format(minDate);
    await supabaseService.upsertTopicRevision(resolvedId, formattedDate, cycleCount);
  }
}
