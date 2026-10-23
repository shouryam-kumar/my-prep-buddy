import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// "Continue with Google": the Google account picker on the phone, then a
/// Supabase session from Google's ID token. Needs GOOGLE_WEB_CLIENT_ID in
/// .env.public (the Web client ID from Google Cloud, also set in Supabase's
/// Google provider) and an Android OAuth client for the app's signing key.
class GoogleAuth {
  GoogleAuth._();

  static String get _webClientId => dotenv.maybeGet('GOOGLE_WEB_CLIENT_ID') ?? '';
  static bool get configured => _webClientId.isNotEmpty;
  static bool _initialized = false;

  /// Signs in; returns false when the person closed the account picker.
  static Future<bool> signIn() async {
    final google = GoogleSignIn.instance;
    if (!_initialized) {
      await google.initialize(serverClientId: _webClientId);
      _initialized = true;
    }
    final GoogleSignInAccount account;
    try {
      account = await google.authenticate();
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return false;
      rethrow;
    }
    final idToken = account.authentication.idToken;
    if (idToken == null) throw const AuthException('Google gave no ID token');
    await Supabase.instance.client.auth.signInWithIdToken(provider: OAuthProvider.google, idToken: idToken);
    return true;
  }

  /// The name on the Google account, for the onboarding name step.
  static String? get displayName {
    final meta = Supabase.instance.client.auth.currentUser?.userMetadata;
    final name = meta?['full_name'] ?? meta?['name'];
    return name is String && name.trim().isNotEmpty ? name.trim() : null;
  }
}
