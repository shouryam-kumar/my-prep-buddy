import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

/// A message for a failed `ai-tutor` call that says what actually went wrong,
/// instead of always blaming the user's connection.
String aiErrorMessage(Object error) {
  if (error is FunctionException) {
    if (error.status == 401) return 'Please sign in again to use the AI coach.';
    if (error.status >= 500) {
      return 'The AI coach is unavailable right now. Please try again in a little while.';
    }
    return "Something went wrong with that request. Please try again.";
  }
  // Network failures surface as SocketException / ClientException, which we
  // match by name so this file stays usable on web (no dart:io).
  final text = error.toString();
  if (error is TimeoutException || text.contains('SocketException') || text.contains('ClientException')) {
    return "Couldn't reach the AI coach. Check your internet connection and try again.";
  }
  return 'Something went wrong. Please try again.';
}
