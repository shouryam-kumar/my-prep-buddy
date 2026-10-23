import 'package:supabase_flutter/supabase_flutter.dart';

/// Sign-in and password reset by username, through the `username-auth`
/// server function: it finds the account and acts on the server, so the
/// account's email or phone never reaches the app (M8.2). Every failure gives
/// the same answer, so it can't be used to test which usernames exist.
class UsernameAuth {
  UsernameAuth._();

  static SupabaseClient get _client => Supabase.instance.client;

  static Future<void> signIn(String username, String password) async {
    final FunctionResponse res;
    try {
      res = await _client.functions.invoke('username-auth',
          body: {'action': 'sign_in', 'username': username.trim().toLowerCase(), 'password': password});
    } on FunctionException catch (e) {
      throw AuthException(e.status == 429 ? 'Too many tries' : 'Invalid login credentials');
    }
    final data = res.data;
    final refresh = data is Map ? data['refresh_token'] : null;
    if (res.status != 200 || refresh is! String) throw const AuthException('Invalid login credentials');
    await _client.auth.setSession(refresh);
  }

  /// Emails a reset link to the account behind [username], if there is one.
  static Future<void> sendReset(String username) async {
    await _client.functions.invoke('username-auth', body: {'action': 'reset', 'username': username.trim().toLowerCase()});
  }
}
