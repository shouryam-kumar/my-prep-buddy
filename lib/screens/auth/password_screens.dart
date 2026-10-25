import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:exam_prep_os/screens/auth/auth_widgets.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/services/username_auth.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

bool _looksLikeEmail(String v) => RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());

/// Sign in with a password, by email or by username.
class PasswordSignInScreen extends StatefulWidget {
  final bool byUsername;
  const PasswordSignInScreen({super.key, this.byUsername = false});

  @override
  State<PasswordSignInScreen> createState() => _PasswordSignInScreenState();
}

class _PasswordSignInScreenState extends State<PasswordSignInScreen> {
  late bool _byUsername = widget.byUsername;
  final _id = TextEditingController();
  final _password = TextEditingController();
  bool _hide = true;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _id.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    final id = _id.text.trim();
    if (id.isEmpty || _password.text.isEmpty) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (_byUsername) {
        await UsernameAuth.signIn(id.replaceFirst('@', ''), _password.text);
      } else {
        await context.read<SupabaseService>().signIn(email: id, password: _password.text);
      }
      if (mounted) await goAfterSignIn(context);
    } catch (e) {
      if (mounted) setState(() => _error = authMessage(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return ThumbLayout(children: [
      const AuthTitle('Welcome back'),
      const SizedBox(height: 18),
      SegmentedButton<bool>(
        showSelectedIcon: false,
        segments: const [
          ButtonSegment(value: false, label: Text('Email')),
          ButtonSegment(value: true, label: Text('Username')),
        ],
        selected: {_byUsername},
        onSelectionChanged: (v) => setState(() {
          _byUsername = v.first;
          _error = null;
          _id.clear();
        }),
      ),
      const SizedBox(height: 16),
      AutofillGroup(
        child: Column(children: [
          AuthField(
            controller: _id,
            hint: _byUsername ? 'Username' : 'Email',
            keyboardType: _byUsername ? TextInputType.text : TextInputType.emailAddress,
            autofillHints: [_byUsername ? AutofillHints.username : AutofillHints.email],
            action: TextInputAction.next,
            prefix: Icon(_byUsername ? Icons.alternate_email_rounded : Icons.mail_outline_rounded, color: c.ink2, size: 20),
          ),
          const SizedBox(height: 10),
          AuthField(
            controller: _password,
            hint: 'Password',
            obscure: _hide,
            autofillHints: const [AutofillHints.password],
            action: TextInputAction.done,
            onSubmitted: (_) => _signIn(),
            error: _error,
            prefix: Icon(Icons.lock_outline_rounded, color: c.ink2, size: 20),
            suffix: IconButton(
              tooltip: _hide ? 'Show password' : 'Hide password',
              icon: Icon(_hide ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: c.ink3, size: 20),
              onPressed: () => setState(() => _hide = !_hide),
            ),
          ),
        ]),
      ),
      Align(
        alignment: Alignment.centerRight,
        child: TextButton(onPressed: () => context.push('/auth/forgot'), child: const Text('Forgot password?')),
      ),
      AuthButton(label: 'Sign in', loading: _busy, onPressed: _signIn),
      const SizedBox(height: 4),
      AuthButton(
        label: 'New here? Create an account',
        kind: AuthButtonKind.quiet,
        onPressed: () => context.push('/auth/signup'),
      ),
    ]);
  }
}

/// Create an account with email and a password. The username comes in
/// onboarding, as for Google and phone sign-ups.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hide = true;
  bool _busy = false;
  bool _checkEmail = false;
  String? _emailError, _passwordError;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    final email = _email.text.trim();
    setState(() {
      _emailError = _looksLikeEmail(email) ? null : 'Enter an email like name@example.com.';
      _passwordError = _password.text.length >= 8 ? null : 'Use at least 8 characters.';
    });
    if (_emailError != null || _passwordError != null) return;
    setState(() => _busy = true);
    try {
      final res = await context.read<SupabaseService>().signUp(email: email, password: _password.text);
      if (!mounted) return;
      // With email confirmation on, there's no session until the link is opened.
      if (res.session == null) {
        setState(() => _checkEmail = true);
      } else {
        await goAfterSignIn(context);
      }
    } catch (e) {
      if (mounted) showAuthError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    if (_checkEmail) {
      return _SentScreen(
        title: 'Check your email',
        body: 'We sent a link to ${_email.text.trim()}. Open it to finish making your account, then sign in.',
      );
    }
    return ThumbLayout(children: [
      const AuthTitle('Create your account', sub: "You'll pick a username next."),
      const SizedBox(height: 18),
      AutofillGroup(
        child: Column(children: [
          AuthField(
            controller: _email,
            hint: 'Email',
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            action: TextInputAction.next,
            error: _emailError,
            prefix: Icon(Icons.mail_outline_rounded, color: c.ink2, size: 20),
          ),
          const SizedBox(height: 10),
          AuthField(
            controller: _password,
            hint: 'Password',
            obscure: _hide,
            autofillHints: const [AutofillHints.newPassword],
            action: TextInputAction.done,
            onSubmitted: (_) => _create(),
            error: _passwordError,
            prefix: Icon(Icons.lock_outline_rounded, color: c.ink2, size: 20),
            suffix: IconButton(
              tooltip: _hide ? 'Show password' : 'Hide password',
              icon: Icon(_hide ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: c.ink3, size: 20),
              onPressed: () => setState(() => _hide = !_hide),
            ),
          ),
        ]),
      ),
      const SizedBox(height: 8),
      Text('At least 8 characters.', style: TextStyle(color: c.ink3, fontSize: 12.5)),
      const SizedBox(height: 14),
      AuthButton(label: 'Create account', loading: _busy, onPressed: _create),
      const SizedBox(height: 4),
      AuthButton(
        label: 'Have an account? Sign in',
        kind: AuthButtonKind.quiet,
        onPressed: () => context.canPop() ? context.pop() : context.go('/auth/password'),
      ),
    ]);
  }
}

/// Reset a password by email or username: a link goes to the account's email.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _id = TextEditingController();
  bool _busy = false;
  bool _sent = false;

  @override
  void dispose() {
    _id.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final id = _id.text.trim();
    if (id.isEmpty) return;
    setState(() => _busy = true);
    try {
      if (_looksLikeEmail(id)) {
        await Supabase.instance.client.auth.resetPasswordForEmail(id);
      } else {
        await UsernameAuth.sendReset(id.replaceFirst('@', ''));
      }
      // The same answer whether or not there's an account.
      if (mounted) setState(() => _sent = true);
    } catch (e) {
      if (mounted) showAuthError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    if (_sent) {
      return const _SentScreen(
        title: 'Check your email',
        body: "If there's an account for that, we've sent a link to its email to set a new password.",
      );
    }
    return ThumbLayout(children: [
      const AuthTitle('Reset your password', sub: "Type your email or username. We'll email a link to set a new one."),
      const SizedBox(height: 18),
      AuthField(
        controller: _id,
        hint: 'Email or username',
        autofocus: true,
        keyboardType: TextInputType.emailAddress,
        action: TextInputAction.done,
        onSubmitted: (_) => _send(),
        prefix: Icon(Icons.person_outline_rounded, color: c.ink2, size: 20),
      ),
      const SizedBox(height: 12),
      AuthButton(label: 'Send reset link', loading: _busy, onPressed: _send),
    ]);
  }
}

class _SentScreen extends StatelessWidget {
  final String title, body;
  const _SentScreen({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return ThumbLayout(children: [
      Center(
        child: Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(color: c.surface, shape: BoxShape.circle),
          child: Icon(Icons.mark_email_read_outlined, color: c.ink, size: 28),
        ),
      ),
      const SizedBox(height: 18),
      Text(title,
          textAlign: TextAlign.center,
          style: TextStyle(color: c.ink, fontSize: 24, fontWeight: FontWeight.w700, letterSpacing: -0.4)),
      const SizedBox(height: 8),
      Text(body, textAlign: TextAlign.center, style: TextStyle(color: c.ink2, fontSize: 14.5, height: 1.45)),
      const SizedBox(height: 28),
      AuthButton(label: 'Back to sign in', kind: AuthButtonKind.outline, onPressed: () => context.go('/auth')),
    ]);
  }
}
