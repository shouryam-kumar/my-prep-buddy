import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:exam_prep_os/services/streak_service.dart';

/// Counts cards as read once they have been on screen for about 2 seconds
/// (a fast flick doesn't count), and sends them to the server in small
/// batches for XP and the streak. Cards not yet sent are kept on the device,
/// so reading offline still counts once the phone is back online.
class ReadTracker {
  ReadTracker._();
  static final ReadTracker instance = ReadTracker._();

  /// How long a card must stay on screen to count as read.
  static const dwell = Duration(seconds: 2);
  static const _batch = 5;
  static const _maxWait = Duration(seconds: 15);
  static const _key = 'feed_unsent_reads';

  final List<String> _unsent = [];
  bool _loaded = false;
  bool _sending = false;
  Timer? _dwell;
  Timer? _wait;

  /// Called when a page comes on screen with its [cardIds] in reading order;
  /// each card counts after [dwell] (so a deck or story of 3 cards needs 6
  /// seconds for all three). [onRead] runs for each card as it counts.
  /// A new page cancels the previous one's timer.
  void pageShown(List<String> cardIds, {void Function(String cardId)? onRead}) {
    _dwell?.cancel();
    final ids = cardIds.where(_isCardId).toList();
    if (ids.isEmpty) return;
    var next = 0;
    _dwell = Timer.periodic(dwell, (t) {
      final id = ids[next++];
      onRead?.call(id);
      _add(id);
      if (next >= ids.length) t.cancel();
    });
  }

  /// The feed is closing or the app is going to the background: stop timing
  /// and send what's waiting.
  Future<void> pause() async {
    _dwell?.cancel();
    await flush();
  }

  Future<void> _add(String id) async {
    await _load();
    if (!_unsent.contains(id)) _unsent.add(id);
    await _save();
    if (_unsent.length >= _batch) {
      unawaited(flush());
    } else {
      _wait ??= Timer(_maxWait, () => unawaited(flush()));
    }
  }

  /// Sends the cards waiting on the device. Kept for later if the server
  /// can't be reached.
  Future<void> flush() async {
    _wait?.cancel();
    _wait = null;
    await _load();
    final streak = StreakService.instance;
    if (_sending || _unsent.isEmpty || streak == null) return;
    _sending = true;
    final batch = _unsent.take(50).toList();
    try {
      await streak.recordCardReads(batch);
      _unsent.removeWhere(batch.contains);
      await _save();
    } catch (e) {
      debugPrint('Reads: ${batch.length} cards kept for later ($e)');
    } finally {
      _sending = false;
    }
  }

  Future<void> _load() async {
    if (_loaded) return;
    _loaded = true;
    final prefs = await SharedPreferences.getInstance();
    _unsent.addAll(prefs.getStringList(_key) ?? const []);
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, _unsent);
  }

  /// Only real cards (database ids); the card samples have made-up ids.
  static bool _isCardId(String id) =>
      RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$').hasMatch(id);
}
