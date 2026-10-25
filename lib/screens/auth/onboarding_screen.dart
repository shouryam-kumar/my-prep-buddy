import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'package:exam_prep_os/feed/bundle_repository.dart';
import 'package:exam_prep_os/feed/feed_controller.dart';
import 'package:exam_prep_os/feed/interests.dart';
import 'package:exam_prep_os/learn/learn_repository.dart';
import 'package:exam_prep_os/screens/auth/auth_widgets.dart';
import 'package:exam_prep_os/services/app_startup.dart';
import 'package:exam_prep_os/services/google_auth.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// Before the first card: name, username, interests, how the feed works.
/// With [usernameOnly], just the username step: for accounts made before
/// usernames, once, after the splash ([needsUsername]).
class OnboardingScreen extends StatefulWidget {
  final bool usernameOnly;
  const OnboardingScreen({super.key, this.usernameOnly = false});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _steps = 4;
  late int _step = widget.usernameOnly ? 1 : 0;
  bool _busy = false;

  final _name = TextEditingController(text: GoogleAuth.displayName ?? '');
  final _username = TextEditingController();
  Timer? _debounce;
  bool? _free;
  bool _checking = false;
  List<String> _suggestions = const [];
  List<Interest> _interests = const [];
  final Set<String> _picked = {};

  SupabaseClient get _db => Supabase.instance.client;

  @override
  void initState() {
    super.initState();
    if (widget.usernameOnly) {
      _suggestFromProfile();
      return;
    }
    AppStartup.toFirstCard = Stopwatch()..start();
    // The topic list loads while the person answers, so the feed starts
    // from the saved copy.
    unawaited(BundleRepository().subjects().then<void>((_) {}).catchError((Object e) {
      debugPrint('Onboarding: topics not loaded ahead ($e)');
    }));
  }

  /// Existing accounts: suggestions from the name already on the profile.
  Future<void> _suggestFromProfile() async {
    try {
      final id = _db.auth.currentUser?.id;
      final row = id == null ? null : await _db.from('profiles').select('full_name').eq('id', id).maybeSingle();
      final name = (row?['full_name'] as String?) ?? GoogleAuth.displayName ?? '';
      final s = await _db.rpc('suggest_usernames', params: {'p_name': name});
      if (!mounted) return;
      setState(() {
        _suggestions = [for (final x in (s as List? ?? const [])) x.toString()];
        if (_username.text.isEmpty && _suggestions.isNotEmpty) {
          _username.text = _suggestions.first;
          _free = true;
        }
      });
    } catch (e) {
      debugPrint('Onboarding: no username suggestions ($e)');
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _name.dispose();
    _username.dispose();
    super.dispose();
  }

  void _back() {
    if (_step > 0) setState(() => _step--);
  }

  Future<void> _run(Future<void> Function() work) async {
    setState(() => _busy = true);
    try {
      await work();
    } catch (e) {
      debugPrint('Onboarding: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Couldn't save that. Check your connection and try again.")),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  // ------------------------------------------------------------ 1 · name

  Future<void> _saveName() => _run(() async {
        await context.read<SupabaseService>().updateProfileSetup(fullName: _name.text.trim());
        final s = await _db.rpc('suggest_usernames', params: {'p_name': _name.text.trim()});
        _suggestions = [for (final x in (s as List? ?? const [])) x.toString()];
        if (_username.text.isEmpty && _suggestions.isNotEmpty) {
          _username.text = _suggestions.first;
          _free = true;
        }
        if (mounted) setState(() => _step = 1);
      });

  // ------------------------------------------------------------ 2 · username

  static final _shape = RegExp(r'^[a-z0-9._]{3,20}$');

  void _usernameChanged(String v) {
    _debounce?.cancel();
    setState(() {
      _free = null;
      _checking = _shape.hasMatch(v);
    });
    if (!_shape.hasMatch(v)) return;
    _debounce = Timer(const Duration(milliseconds: 400), () async {
      try {
        final ok = await _db.rpc('username_available', params: {'p_username': v});
        if (mounted && _username.text == v) setState(() => _free = ok == true);
      } catch (e) {
        debugPrint('Onboarding: username check failed ($e)');
      } finally {
        if (mounted && _username.text == v) setState(() => _checking = false);
      }
    });
  }

  Future<void> _saveUsername() => _run(() async {
        try {
          await _db.rpc('set_username', params: {'p_username': _username.text});
        } on PostgrestException catch (e) {
          if (e.message.contains('taken') || e.message.contains('invalid')) {
            if (mounted) setState(() => _free = false);
            return;
          }
          rethrow;
        }
        await rememberUsernameSet();
        if (widget.usernameOnly) {
          if (mounted) context.go('/feed');
          return;
        }
        await _loadInterests();
        if (mounted) setState(() => _step = 2);
      });

  // ------------------------------------------------------------ 3 · interests

  Future<void> _loadInterests() async {
    try {
      final all = await InterestsRepository().all();
      _interests = [for (final i in all) if (i.parentId == null) i]..sort((a, b) => a.order.compareTo(b.order));
    } catch (e) {
      debugPrint('Onboarding: interests not loaded ($e)');
    }
  }

  Future<void> _saveInterests({required bool skip}) => _run(() async {
        if (!skip && _picked.isNotEmpty) await InterestsRepository().save(_picked);
        // The feed's own interests card doesn't ask again.
        await (await SharedPreferences.getInstance()).setBool('feed_interests_asked', true);
        _prepareFeed();
        if (mounted) setState(() => _step = 3);
      });

  /// Starts the feed while "how it works" is read, with the first cards'
  /// pictures, so the first card is there when the feed opens.
  void _prepareFeed() {
    final feed = FeedController.prepare();
    unawaited(feed.started!.then((_) {
      if (!mounted) return;
      for (final path in feed.firstImages()) {
        unawaited(precacheImage(CachedNetworkImageProvider(capsuleImageUrl(path)), context));
      }
    }));
  }

  // ------------------------------------------------------------ 4 · done

  Future<void> _finish() => _run(() async {
        await context.read<SupabaseService>().completeOnboarding();
        final id = _db.auth.currentUser?.id;
        if (id != null) await (await SharedPreferences.getInstance()).setBool('onboarding_completed_$id', true);
        if (mounted) context.go('/feed');
      });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _step == 0 && !widget.usernameOnly,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: switch (_step) {
        0 => _nameStep(context),
        1 => _usernameStep(context),
        2 => _interestsStep(context),
        _ => _howStep(context),
      },
    );
  }

  Widget _top(BuildContext context, {VoidCallback? skip}) {
    final c = context.prep;
    return Row(children: [
      if (_step > 0 && !widget.usernameOnly)
        IconButton(
          tooltip: 'Back',
          onPressed: _back,
          icon: Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: c.ink2),
        )
      else
        const SizedBox(height: 48),
      const Spacer(),
      for (var i = 0; i < (widget.usernameOnly ? 0 : _steps); i++)
        Container(
          width: 22,
          height: 4,
          margin: const EdgeInsets.only(left: 6),
          decoration: BoxDecoration(color: i <= _step ? c.ink : c.surface2, borderRadius: BorderRadius.circular(4)),
        ),
      const Spacer(),
      SizedBox(
        width: 56,
        child: skip == null
            ? null
            : TextButton(onPressed: _busy ? null : skip, child: Text('Skip', style: TextStyle(color: c.ink2))),
      ),
    ]);
  }

  Widget _page(BuildContext context, {required List<Widget> children, required Widget button, VoidCallback? skip}) {
    final c = context.prep;
    return Scaffold(
      backgroundColor: c.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(Gap.pad, 4, Gap.pad, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            _top(context, skip: skip),
            // The step and its button together in the middle of the free
            // space (just above the keyboard when it's up); scrolls when long.
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) => SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: box.maxHeight),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 18),
                        ...children,
                        const SizedBox(height: 24),
                        button,
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _nameStep(BuildContext context) {
    final c = context.prep;
    return _page(
      context,
      children: [
        const AuthTitle('What should we call you?', sub: 'It shows on your profile and your Community posts.'),
        const SizedBox(height: 18),
        AuthField(
          controller: _name,
          hint: 'Your name',
          capitalization: TextCapitalization.words,
          autofocus: _name.text.isEmpty,
          autofillHints: const [AutofillHints.name],
          action: TextInputAction.done,
          onChanged: (_) => setState(() {}),
          onSubmitted: (_) => _name.text.trim().isEmpty ? null : _saveName(),
          prefix: Icon(Icons.person_outline_rounded, color: c.ink2, size: 20),
        ),
        if (GoogleAuth.displayName != null) ...[
          const SizedBox(height: 8),
          Text('From your Google account. Change it if you like.', style: TextStyle(color: c.ink3, fontSize: 12.5)),
        ],
      ],
      button: AuthButton(label: 'Next', loading: _busy, onPressed: _name.text.trim().isEmpty ? null : _saveName),
    );
  }

  Widget _usernameStep(BuildContext context) {
    final c = context.prep;
    final v = _username.text;
    final shapeOk = _shape.hasMatch(v);
    final (String msg, Color color) = !shapeOk
        ? ('3–20 letters, numbers, dots or underscores.', c.ink3)
        : _checking || _free == null
            ? ('Checking…', c.ink3)
            : _free!
                ? ('@$v is free', c.good)
                : ('@$v is taken. Try one of these:', c.bad);
    final others = [for (final s in _suggestions) if (s != v) s];
    return _page(
      context,
      children: [
        AuthTitle('Pick a username',
            sub: widget.usernameOnly
                ? 'Medha now gives everyone a username: your name in Community, and a way to sign in with a password.'
                : 'Your name in Community, and a way to sign in with a password.'),
        const SizedBox(height: 18),
        AuthField(
          controller: _username,
          hint: 'username',
          autofillHints: const [AutofillHints.newUsername],
          formatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9._]')),
            LengthLimitingTextInputFormatter(20),
            TextInputFormatter.withFunction((_, n) => n.copyWith(text: n.text.toLowerCase())),
          ],
          onChanged: _usernameChanged,
          action: TextInputAction.done,
          prefixText: '@',
        ),
        const SizedBox(height: 8),
        Row(children: [
          if (shapeOk && (_checking || _free == null)) ...[
            const MedhaLoader.inline(size: 18),
            const SizedBox(width: 8),
          ],
          Expanded(child: Text(msg, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w500))),
        ]),
        if (others.isNotEmpty) ...[
          const SizedBox(height: 10),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final s in others)
              ActionChip(
                label: Text('@$s'),
                onPressed: () {
                  _username.text = s;
                  _usernameChanged(s);
                },
              ),
          ]),
        ],
        const SizedBox(height: 14),
        Text('You can change it later from Me.', style: TextStyle(color: c.ink3, fontSize: 12.5)),
      ],
      button: AuthButton(
        label: 'Next',
        loading: _busy,
        onPressed: shapeOk && _free == true && !_checking ? _saveUsername : null,
      ),
    );
  }

  Widget _interestsStep(BuildContext context) {
    final c = context.prep;
    return _page(
      context,
      skip: () => _saveInterests(skip: true),
      children: [
        const AuthTitle('What do you like reading about?',
            sub: 'Pick a few. Your feed leans towards them, with other topics mixed in.'),
        const SizedBox(height: 18),
        if (_interests.isEmpty)
          Text("Couldn't load these. Skip for now; you can pick them later from Me.",
              style: TextStyle(color: c.ink2, fontSize: 14))
        else
          Wrap(spacing: 8, runSpacing: 10, children: [
            for (final i in _interests)
              FilterChip(
                label: Text(i.name),
                selected: _picked.contains(i.id),
                showCheckmark: true,
                checkmarkColor: c.onAccent,
                selectedColor: c.accent,
                labelStyle: TextStyle(
                  color: _picked.contains(i.id) ? c.onAccent : c.ink,
                  fontWeight: FontWeight.w600,
                ),
                side: BorderSide(color: _picked.contains(i.id) ? c.accent : c.line, width: 1.5),
                shape: const StadiumBorder(),
                onSelected: (on) => setState(() => on ? _picked.add(i.id) : _picked.remove(i.id)),
              ),
          ]),
        const SizedBox(height: 16),
        Text('Change these any time from Me.', style: TextStyle(color: c.ink3, fontSize: 12.5)),
      ],
      button: AuthButton(
        label: 'Next',
        loading: _busy,
        onPressed: _picked.isEmpty ? null : () => _saveInterests(skip: false),
      ),
    );
  }

  Widget _howStep(BuildContext context) {
    final c = context.prep;
    Widget row(IconData icon, String title, String sub) => Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(top: 8),
          decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(16)),
          child: Row(children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(color: c.bg, borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: c.ink, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: TextStyle(color: c.ink, fontSize: 15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(sub, style: TextStyle(color: c.ink2, fontSize: 13, height: 1.35)),
              ]),
            ),
          ]),
        );
    return _page(
      context,
      children: [
        const AuthTitle('How Medha works'),
        const SizedBox(height: 14),
        // A sample card, with the save button picked out.
        Container(
          padding: const EdgeInsets.fromLTRB(14, 14, 10, 12),
          decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(18)),
          child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('● GEOGRAPHY · RIVERS   1 OF 4',
                    style: TextStyle(color: c.ink2, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1)),
                const SizedBox(height: 6),
                Text('Why does the Ganga flood every year?',
                    style: TextStyle(color: c.ink, fontSize: 17, fontWeight: FontWeight.w700, height: 1.2)),
                const SizedBox(height: 6),
                Text('Monsoon rain on the Himalayas, and silt that raises the riverbed.',
                    style: TextStyle(color: c.ink2, fontSize: 12.5, height: 1.4)),
                const SizedBox(height: 10),
                Row(children: [
                  Icon(Icons.arrow_upward_rounded, size: 14, color: c.ink2),
                  const SizedBox(width: 4),
                  Text('Swipe up', style: TextStyle(color: c.ink2, fontSize: 12)),
                ]),
              ]),
            ),
            const SizedBox(width: 8),
            Column(children: [
              Icon(Icons.chat_bubble_outline_rounded, size: 20, color: c.ink),
              const SizedBox(height: 12),
              Icon(Icons.send_outlined, size: 20, color: c.ink),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  border: Border.all(color: c.flame, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.bookmark_border_rounded, size: 20, color: c.ink),
              ),
            ]),
          ]),
        ),
        row(Icons.arrow_upward_rounded, 'Swipe up for the next card', 'A few cards make a set on one idea.'),
        row(Icons.touch_app_outlined, 'Tap to answer', 'Quick questions after a set. Two cards a day keeps your streak.'),
        row(Icons.bookmark_border_rounded, 'Save, share or discuss', 'Saved cards stay on your phone, even offline.'),
      ],
      button: AuthButton(label: 'Start reading', loading: _busy, onPressed: _finish),
    );
  }
}

String _usernameKey(String id) => 'username_set_$id';

/// Whether the signed-in account still has to pick a username (made before
/// usernames). Remembered once known; offline it says no, so it never blocks.
Future<bool> needsUsername() async {
  final db = Supabase.instance.client;
  final id = db.auth.currentUser?.id;
  if (id == null) return false;
  final prefs = await SharedPreferences.getInstance();
  if (prefs.getBool(_usernameKey(id)) == true) return false;
  try {
    final row = await db.from('profiles').select('username').eq('id', id).maybeSingle().timeout(const Duration(seconds: 4));
    final has = row?['username'] != null;
    if (has) await prefs.setBool(_usernameKey(id), true);
    return !has;
  } catch (e) {
    debugPrint('Onboarding: username check skipped ($e)');
    return false;
  }
}

Future<void> rememberUsernameSet() async {
  final id = Supabase.instance.client.auth.currentUser?.id;
  if (id != null) await (await SharedPreferences.getInstance()).setBool(_usernameKey(id), true);
}
