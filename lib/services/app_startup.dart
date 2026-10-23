/// Work that runs while the splash plays, so the first frame isn't held up:
/// notifications (time zones are slow to load), sounds, focus and streak
/// caches. The splash waits for [ready] before leaving.
class AppStartup {
  AppStartup._();

  static Future<void> ready = Future.value();
}
