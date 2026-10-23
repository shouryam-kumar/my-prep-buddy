import 'dart:async';
import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Moments that get a short sound and a light vibration.
enum Cue { right, wrong, combo, streak, xp }

/// Short, soft feedback sounds (assets/audio/fb_*.wav, made by
/// tool/make_sounds.py) and light haptics. Each has a switch in Settings.
/// Sounds stay quiet when the phone is on silent or vibrate (Android ringer
/// mode; iOS follows the silent switch through the ambient audio category).
class FeedbackService extends ChangeNotifier {
  FeedbackService._();
  static final FeedbackService instance = FeedbackService._();

  static const _soundKey = 'feedback_sound_on';
  static const _hapticsKey = 'feedback_haptics_on';
  static const _channel = MethodChannel('exam_prep_os/focus_channel');

  bool _sound = true;
  bool _haptics = true;
  bool get sound => _sound;
  bool get haptics => _haptics;

  final Map<Cue, AudioPlayer> _players = {};
  bool _ready = false;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _sound = prefs.getBool(_soundKey) ?? true;
    _haptics = prefs.getBool(_hapticsKey) ?? true;
    notifyListeners();
    try {
      // Mixes with other audio and, on iOS, respects the silent switch.
      final session = await AudioSession.instance;
      await session.configure(const AudioSessionConfiguration(
        avAudioSessionCategory: AVAudioSessionCategory.ambient,
        // Media volume: many phones keep "system sounds" very low or muted.
        // Silent and vibrate modes are still respected (_ringerAllowsSound).
        androidAudioAttributes: AndroidAudioAttributes(
          contentType: AndroidAudioContentType.sonification,
          usage: AndroidAudioUsage.game,
        ),
        androidAudioFocusGainType: AndroidAudioFocusGainType.gainTransientMayDuck,
      ));
      for (final cue in Cue.values) {
        final p = AudioPlayer(handleAudioSessionActivation: false);
        await p.setAsset('assets/audio/fb_${cue.name}.wav');
        _players[cue] = p;
      }
      _ready = true;
    } catch (e) {
      debugPrint('Feedback: sounds unavailable ($e)');
    }
  }

  Future<void> setSound(bool on) async {
    _sound = on;
    notifyListeners();
    await (await SharedPreferences.getInstance()).setBool(_soundKey, on);
    if (on) play(Cue.right, haptic: false);
  }

  Future<void> setHaptics(bool on) async {
    _haptics = on;
    notifyListeners();
    await (await SharedPreferences.getInstance()).setBool(_hapticsKey, on);
    if (on) _buzz(strong: false);
  }

  /// The vibration motor directly on Android (Flutter's haptics follow the
  /// phone's touch-feedback setting, which is often off); Flutter's elsewhere.
  Future<void> _buzz({required bool strong}) async {
    if (Platform.isAndroid) {
      try {
        await _channel.invokeMethod('vibrate', {'strong': strong});
        return;
      } catch (_) {}
    }
    strong ? HapticFeedback.mediumImpact() : HapticFeedback.lightImpact();
  }

  /// Right answers in a row this session (feed quizzes and level checks).
  int _run = 0;

  /// An answer to a quiz question: the right or wrong cue, or the combo cue
  /// on every third right answer in a row.
  void answered(bool right) {
    _run = right ? _run + 1 : 0;
    play(!right ? Cue.wrong : (_run % 3 == 0 ? Cue.combo : Cue.right));
  }

  /// Plays [cue]: the sound (if on and the phone isn't silenced) and a light
  /// vibration (if on).
  Future<void> play(Cue cue, {bool haptic = true}) async {
    if (haptic && _haptics) unawaited(_buzz(strong: cue == Cue.wrong));
    if (!_sound || !_ready || !await _ringerAllowsSound()) return;
    final p = _players[cue];
    if (p == null) return;
    try {
      await p.seek(Duration.zero);
      await p.play();
    } catch (e) {
      debugPrint('Feedback: ${cue.name} not played ($e)');
    }
  }

  Future<bool> _ringerAllowsSound() async {
    if (!Platform.isAndroid) return true; // iOS: the ambient category handles it
    try {
      return (await _channel.invokeMethod<int>('ringerMode')) == 2;
    } catch (_) {
      return true;
    }
  }
}
