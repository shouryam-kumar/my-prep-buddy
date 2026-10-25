import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:exam_prep_os/screens/auth/auth_widgets.dart';
import 'package:exam_prep_os/services/google_auth.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// Sign in: the logo draws itself, then Google, phone, and email or
/// username, all as one centred block.
/// Google and phone sign in and sign up in one step.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool _google = false;

  Future<void> _continueWithGoogle() async {
    if (!GoogleAuth.configured) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Google sign-in is being set up. Use your phone for now.')),
      );
      return;
    }
    setState(() => _google = true);
    try {
      if (await GoogleAuth.signIn() && mounted) await goAfterSignIn(context);
    } catch (e) {
      if (mounted) showAuthError(context, e);
    } finally {
      if (mounted) setState(() => _google = false);
    }
  }

  void _moreWays() {
    final c = context.prep;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: c.surface,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
      builder: (sheet) {
        Widget option(IconData icon, String title, String sub, String to) => ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
              leading: Icon(icon, color: c.ink),
              title: Text(title, style: TextStyle(color: c.ink, fontWeight: FontWeight.w600)),
              subtitle: Text(sub, style: TextStyle(color: c.ink2, fontSize: 13)),
              onTap: () {
                Navigator.pop(sheet);
                context.push(to);
              },
            );
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              option(Icons.mail_outline_rounded, 'Email and password', 'Sign in or create an account', '/auth/password'),
              Divider(height: 1, color: c.line, indent: 24, endIndent: 24),
              option(Icons.person_outline_rounded, 'Username and password', 'For accounts with a password',
                  '/auth/password?by=username'),
            ]),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    // Logo, words and buttons as one block in the middle of the screen; the
    // page scrolls instead when it doesn't fit (small phone, large text).
    return Scaffold(
      backgroundColor: c.bg,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 20),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: box.maxHeight - 40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(
                    child: KolamMark(size: 100, motion: KolamMotion.drawOn, showName: true, glint: true),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    'Learn a little,\nevery day.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: c.ink, fontSize: 32, fontWeight: FontWeight.w700, letterSpacing: -0.8, height: 1.1),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Picture cards you can read in a minute: on the bus, in a queue, between things.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: c.ink2, fontSize: 15, height: 1.45),
                  ),
                  const SizedBox(height: 32),
                  AuthButton(
                    label: 'Continue with Google',
                    icon: const _GoogleG(),
                    loading: _google,
                    onPressed: _continueWithGoogle,
                  ),
                  const SizedBox(height: 10),
                  AuthButton(
                    label: 'Continue with phone',
                    kind: AuthButtonKind.outline,
                    icon: const Icon(Icons.smartphone_rounded, size: 20),
                    onPressed: () => context.push('/auth/phone'),
                  ),
                  const SizedBox(height: 6),
                  AuthButton(label: 'Use email or username', kind: AuthButtonKind.quiet, onPressed: _moreWays),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Google's four-colour "G", drawn (no image asset needed).
class _GoogleG extends StatelessWidget {
  const _GoogleG();

  @override
  Widget build(BuildContext context) => const SizedBox.square(dimension: 18, child: CustomPaint(painter: _GPainter()));
}

class _GPainter extends CustomPainter {
  const _GPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width * 0.2;
    final rect = Rect.fromLTWH(w / 2, w / 2, size.width - w, size.height - w);
    Paint arc(Color c) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = w;
    double rad(double deg) => deg * math.pi / 180;
    // Clockwise from the bar on the right: blue, green, yellow, red.
    canvas.drawArc(rect, rad(-10), rad(55), false, arc(const Color(0xFF4285F4)));
    canvas.drawArc(rect, rad(45), rad(90), false, arc(const Color(0xFF34A853)));
    canvas.drawArc(rect, rad(135), rad(90), false, arc(const Color(0xFFFBBC05)));
    canvas.drawArc(rect, rad(225), rad(95), false, arc(const Color(0xFFEA4335)));
    canvas.drawRect(Rect.fromLTWH(size.width / 2, size.height / 2 - w / 2, size.width / 2, w),
        Paint()..color = const Color(0xFF4285F4));
  }

  @override
  bool shouldRepaint(_GPainter old) => false;
}
