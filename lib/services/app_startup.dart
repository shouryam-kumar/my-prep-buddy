/// Work that runs while the splash plays, so the first frame isn't held up:
/// notifications (time zones are slow to load), sounds, focus and streak
/// caches. The splash waits for [ready] before leaving.
class AppStartup {
  AppStartup._();

  static Future<void> ready = Future.value();

  /// Runs from the start of onboarding (just after sign-in) until the feed
  /// shows its first card, which logs the time: the "first card within
  /// 60 seconds" target.
  static Stopwatch? toFirstCard;
}
