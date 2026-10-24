import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:exam_prep_os/screens/auth/auth_widgets.dart';
import 'package:exam_prep_os/screens/auth/onboarding_screen.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// Opens the sheet for changing your name and username (the pencil on Me).
/// Returns true when something was saved.
Future<bool> showEditProfileSheet(BuildContext context, {required String name, String? username}) async {
  final saved = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.prep.bg,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
    builder: (_) => _EditProfileSheet(name: name, username: username),
  );
  return saved == true;
}

class _EditProfileSheet extends StatefulWidget {
  final String name;
  final String? username;
  const _EditProfileSheet({required this.name, this.username});

  @override
  State<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  static final _shape = RegExp(r'^[a-z0-9._]{3,20}$');
  final _db = Supabase.instance.client;
  late final _name = TextEditingController(text: widget.name);
  late final _username = TextEditingController(text: widget.username ?? '');
  Timer? _debounce;
  bool _checking = false;
  bool? _free;
  bool _busy = false;

  bool get _usernameSame => _username.text == (widget.username ?? '');

  @override
  void dispose() {
    _debounce?.cancel();
    _name.dispose();
    _username.dispose();
    super.dispose();
  }

  void _usernameChanged(String v) {
    _debounce?.cancel();
    setState(() {
      _free = null;
      _checking = _shape.hasMatch(v) && !_usernameSame;
    });
    if (!_checking) return;
    _debounce = Timer(const Duration(milliseconds: 400), () async {
      try {
        final ok = await _db.rpc('username_available', params: {'p_username': v});
        if (mounted && _username.text == v) setState(() => _free = ok == true);
      } catch (e) {
        debugPrint('Edit profile: username check failed ($e)');
      } finally {
        if (mounted && _username.text == v) setState(() => _checking = false);
      }
    });
  }

  Future<void> _save() async {
    setState(() => _busy = true);
    try {
      final name = _name.text.trim();
      if (name != widget.name) await context.read<SupabaseService>().updateFullName(name);
      if (!_usernameSame) {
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
      }
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) showAuthError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final v = _username.text;
    final shapeOk = _shape.hasMatch(v);
    final (String msg, Color color) = !shapeOk
        ? ('3–20 letters, numbers, dots or underscores.', c.ink3)
        : _usernameSame
            ? ('Your username now.', c.ink3)
            : _checking || _free == null
                ? ('Checking…', c.ink3)
                : _free!
                    ? ('@$v is free', c.good)
                    : ('@$v is taken', c.bad);
    final changed = _name.text.trim() != widget.name || !_usernameSame;
    final ready = changed && _name.text.trim().isNotEmpty && shapeOk && (_usernameSame || (_free == true && !_checking));
    return Padding(
      // Keeps the sheet above the keyboard.
      padding: EdgeInsets.fromLTRB(Gap.pad, 0, Gap.pad, MediaQuery.viewInsetsOf(context).bottom + 20),
      child: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
          const AuthTitle('Edit profile'),
          const SizedBox(height: 18),
          Text('Name', style: TextStyle(color: c.ink2, fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          AuthField(
            controller: _name,
            hint: 'Your name',
            capitalization: TextCapitalization.words,
            autofillHints: const [AutofillHints.name],
            action: TextInputAction.next,
            onChanged: (_) => setState(() {}),
            prefix: Icon(Icons.person_outline_rounded, color: c.ink2, size: 20),
          ),
          const SizedBox(height: 16),
          Text('Username', style: TextStyle(color: c.ink2, fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          AuthField(
            controller: _username,
            hint: 'username',
            prefixText: '@',
            autofillHints: const [AutofillHints.newUsername],
            formatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9._]')),
              LengthLimitingTextInputFormatter(20),
              TextInputFormatter.withFunction((_, n) => n.copyWith(text: n.text.toLowerCase())),
            ],
            onChanged: _usernameChanged,
            action: TextInputAction.done,
          ),
          const SizedBox(height: 8),
          Row(children: [
            if (shapeOk && !_usernameSame && (_checking || _free == null)) ...[
              const MedhaLoader.inline(size: 18),
              const SizedBox(width: 8),
            ],
            Expanded(child: Text(msg, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w500))),
          ]),
          const SizedBox(height: 20),
          AuthButton(label: 'Save', loading: _busy, onPressed: ready ? _save : null),
        ]),
      ),
    );
  }
}
