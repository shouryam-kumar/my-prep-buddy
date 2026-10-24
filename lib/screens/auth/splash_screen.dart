import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:exam_prep_os/router/app_router.dart';
import 'package:exam_prep_os/screens/auth/onboarding_screen.dart';
import 'package:exam_prep_os/services/app_startup.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// The first screen: the kolam draws itself, the dots pop in and "medha."
/// rises, while startup work finishes. Then sign-in, onboarding or the feed.
/// Everyone sees the whole intro (2.3 s) and a short hold on the name: it's
/// the brand's moment, so it isn't cut short.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  bool _started = false;

  /// "medha." rises in under the mark once the kolam is drawn (1.7 s).
  late final AnimationController _name =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 600));

  /// Same size and place as the system splash's logo (157 dp, screen centre),
  /// so the hand-over doesn't jump.
  static const _tile = 156.0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    final reduced = Motion.reduced(context);
    if (reduced) {
      _name.value = 1;
    } else {
      Future<void>.delayed(const Duration(milliseconds: 1700), () {
        if (mounted) _name.forward();
      });
    }
    _leave(reduced: reduced);
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _leave({required bool reduced}) async {
    final session = Supabase.instance.client.auth.currentSession;
    final intro = Duration(milliseconds: reduced ? 900 : 2900);
    await Future.wait([AppStartup.ready, Future<void>.delayed(intro)]);
    if (!mounted) return;
    if (session == null) {
      context.go('/auth');
      return;
    }
    final done = await onboardingCompleted(session.user.id);
    if (!mounted) return;
    if (done == false) {
      context.go('/onboarding');
    } else {
      // Accounts made before usernames pick one, once.
      final pick = await needsUsername();
      if (mounted) context.go(pick ? '/username' : '/feed');
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    // Black in either theme, matching the phone's splash before it.
    return Scaffold(
      backgroundColor: Colors.black,
      body: SizedBox.expand(
        child: Stack(alignment: Alignment.center, children: [
        const KolamMark(size: _tile, motion: KolamMotion.drawOn),
        Transform.translate(
          offset: const Offset(0, _tile / 2 + 44),
          child: AnimatedBuilder(
            animation: _name,
            builder: (context, child) {
              final t = Curves.easeOutCubic.transform(_name.value);
              return Opacity(opacity: t, child: Transform.translate(offset: Offset(0, (1 - t) * 14), child: child));
            },
            child: Text.rich(
              TextSpan(text: 'medha', children: [TextSpan(text: '.', style: TextStyle(color: c.flame))]),
              style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w800, letterSpacing: -1, height: 1),
            ),
          ),
        ),
        ]),
      ),
    );
  }
}
