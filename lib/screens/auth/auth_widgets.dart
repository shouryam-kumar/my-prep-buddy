import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:exam_prep_os/router/app_router.dart';
import 'package:exam_prep_os/screens/auth/onboarding_screen.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

// Shared pieces of the sign-in screens (design/onboarding_mockups).

enum AuthButtonKind { primary, outline, quiet }

/// A full-width sign-in button; shows the kolam loader while [loading].
class AuthButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AuthButtonKind kind;
  final Widget? icon;
  final bool loading;

  const AuthButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.kind = AuthButtonKind.primary,
    this.icon,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final primary = kind == AuthButtonKind.primary;
    final text = Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 16, fontWeight: FontWeight.w700);
    final child = MedhaBusy(
      busy: loading,
      delay: Duration.zero,
      loader: MedhaLoader.inline(color: primary ? c.onAccent : c.ink),
      builder: (context) => Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[icon!, const SizedBox(width: 10)],
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
      ]),
    );
    final style = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size.fromHeight(kind == AuthButtonKind.quiet ? 44 : 52)),
      shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn))),
      textStyle: WidgetStatePropertyAll(text),
      elevation: const WidgetStatePropertyAll(0),
      backgroundColor: WidgetStateProperty.resolveWith((s) {
        if (!primary) return Colors.transparent;
        return s.contains(WidgetState.disabled) ? c.surface2 : c.accent;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((s) {
        if (s.contains(WidgetState.disabled)) return c.ink3;
        if (primary) return c.onAccent;
        return kind == AuthButtonKind.quiet ? c.ink2 : c.ink;
      }),
      side: WidgetStatePropertyAll(
          kind == AuthButtonKind.outline ? BorderSide(color: c.lineStrong, width: 1.5) : BorderSide.none),
    );
    // While loading the button keeps its colours (a disabled look would hide
    // the loader) but ignores taps.
    return TextButton(onPressed: loading ? () {} : onPressed, style: style, child: child);
  }
}

/// A sign-in text field: filled, rounded, with an optional icon or text
/// before what's typed.
class AuthField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final Widget? prefix;

  /// Text before what's typed ("+91", "@"), on the same line as it and always
  /// shown.
  final String? prefixText;
  final Widget? suffix;
  final bool obscure;
  final bool autofocus;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final TextInputAction? action;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onChanged;
  final List<TextInputFormatter>? formatters;
  final String? error;
  final TextCapitalization capitalization;

  const AuthField({
    super.key,
    required this.controller,
    required this.hint,
    this.prefix,
    this.prefixText,
    this.suffix,
    this.obscure = false,
    this.autofocus = false,
    this.keyboardType,
    this.autofillHints,
    this.action,
    this.onSubmitted,
    this.onChanged,
    this.formatters,
    this.error,
    this.capitalization = TextCapitalization.none,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    OutlineInputBorder border(Color color, [double w = 1.5]) =>
        OutlineInputBorder(borderRadius: BorderRadius.circular(R.btn), borderSide: BorderSide(color: color, width: w));
    return TextField(
      controller: controller,
      obscureText: obscure,
      autofocus: autofocus,
      keyboardType: keyboardType,
      autofillHints: autofillHints,
      textInputAction: action,
      onSubmitted: onSubmitted,
      onChanged: onChanged,
      inputFormatters: formatters,
      textCapitalization: capitalization,
      autocorrect: false,
      enableSuggestions: !obscure,
      style: TextStyle(color: c.ink, fontSize: 16, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        filled: true,
        fillColor: c.surface,
        hintText: hint,
        hintStyle: TextStyle(color: c.ink3, fontWeight: FontWeight.w400),
        prefixIcon: prefix,
        prefixText: prefixText,
        prefixStyle: TextStyle(color: c.ink2, fontSize: 16, fontWeight: FontWeight.w600),
        // With no label, this only keeps the prefix text shown when empty.
        floatingLabelBehavior: FloatingLabelBehavior.always,
        prefixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 44),
        suffixIcon: suffix,
        errorText: error,
        errorMaxLines: 2,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: border(c.line),
        enabledBorder: border(c.line),
        focusedBorder: border(c.ink, 1.8),
        errorBorder: border(c.bad),
        focusedErrorBorder: border(c.bad, 1.8),
      ),
    );
  }
}

/// The kolam tile with "medha." under it, centred (welcome screen).
class MedhaLockup extends StatelessWidget {
  final double size;
  const MedhaLockup({super.key, this.size = 76});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Column(mainAxisSize: MainAxisSize.min, children: [
      KolamMark(size: size),
      SizedBox(height: size * 0.18),
      Text.rich(
        TextSpan(text: 'medha', children: [TextSpan(text: '.', style: TextStyle(color: c.flame))]),
        style: TextStyle(color: c.ink, fontSize: size * 0.42, fontWeight: FontWeight.w800, letterSpacing: -1, height: 1),
      ),
    ]);
  }
}

/// A sign-in step: back at the top, the content at the bottom so it sits
/// just above the keyboard, in reach of the thumb. The space above shows the
/// logo and "medha."; it gives way when the keyboard needs the room, and on
/// very short screens the whole page scrolls instead.
class ThumbLayout extends StatelessWidget {
  final List<Widget> children;
  final bool showBack;
  const ThumbLayout({super.key, required this.children, this.showBack = true});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final back = showBack
        ? Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              tooltip: 'Back',
              onPressed: () => context.canPop() ? context.pop() : context.go('/auth'),
              icon: Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: c.ink2),
            ),
          )
        : const SizedBox(height: 48);
    final content = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children);
    return Scaffold(
      backgroundColor: c.bg,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: LayoutBuilder(builder: (context, box) {
          const pad = EdgeInsets.fromLTRB(Gap.pad, 4, Gap.pad, 20);
          // Too short for a fixed layout (small phone with the keyboard up).
          if (box.maxHeight < 420) {
            return SingleChildScrollView(
              padding: pad,
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [back, content]),
            );
          }
          return Padding(
            padding: pad,
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              back,
              Expanded(
                child: LayoutBuilder(
                  builder: (context, room) => AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    child: room.maxHeight >= 150
                        ? Center(child: MedhaLockup(size: room.maxHeight >= 260 ? 76 : 52))
                        : const SizedBox.shrink(),
                  ),
                ),
              ),
              content,
            ]),
          );
        }),
      ),
    );
  }
}

class AuthTitle extends StatelessWidget {
  final String title;
  final String? sub;
  const AuthTitle(this.title, {super.key, this.sub});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: TextStyle(color: c.ink, fontSize: 26, fontWeight: FontWeight.w700, letterSpacing: -0.5, height: 1.15)),
      if (sub != null) ...[
        const SizedBox(height: 8),
        Text(sub!, style: TextStyle(color: c.ink2, fontSize: 14.5, height: 1.45)),
      ],
    ]);
  }
}

/// After any sign-in: onboarding for a new account; the username step for an
/// account made before usernames; else the feed.
Future<void> goAfterSignIn(BuildContext context) async {
  final user = Supabase.instance.client.auth.currentUser;
  if (user == null) return;
  final done = await onboardingCompleted(user.id);
  if (!context.mounted) return;
  if (done != true) {
    context.go('/onboarding');
    return;
  }
  final pick = await needsUsername();
  if (context.mounted) context.go(pick ? '/username' : '/feed');
}

/// A sign-in error in plain words.
String authMessage(Object e) {
  final text = e is AuthException ? e.message.toLowerCase() : e.toString().toLowerCase();
  if (text.contains('socket') || text.contains('network') || text.contains('timeout') || text.contains('host lookup')) {
    return "Can't reach Medha. Check your connection and try again.";
  }
  if (text.contains('invalid login') || text.contains('invalid credentials')) {
    return "That doesn't match an account. Check it and try again.";
  }
  if (text.contains('token has expired') || text.contains('invalid otp') || text.contains('otp')) {
    return "That code didn't work. Check it, or send a new one.";
  }
  if (text.contains('rate limit') || text.contains('too many')) {
    return 'Too many tries. Wait a minute and try again.';
  }
  if (text.contains('already registered') || text.contains('already exists')) {
    return 'There is already an account with that email. Sign in instead.';
  }
  if (text.contains('password should be') || text.contains('weak password')) {
    return 'Use at least 8 characters for the password.';
  }
  return 'Something went wrong. Try again.';
}

void showAuthError(BuildContext context, Object e) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(authMessage(e))));
}
