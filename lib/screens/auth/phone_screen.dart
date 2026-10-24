import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'package:exam_prep_os/screens/auth/auth_widgets.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';

/// Phone sign-in, number then code, both just above the keyboard. A new
/// number makes an account with the same code.
class PhoneScreen extends StatefulWidget {
  const PhoneScreen({super.key});

  @override
  State<PhoneScreen> createState() => _PhoneScreenState();
}

class _PhoneScreenState extends State<PhoneScreen> {
  final _number = TextEditingController();
  final _code = TextEditingController();
  final _codeFocus = FocusNode();
  bool _sent = false;
  bool _busy = false;
  int _resendIn = 0;
  Timer? _timer;

  String get _phone => '+91${_number.text}';
  bool get _numberReady => _number.text.length == 10;

  @override
  void dispose() {
    _timer?.cancel();
    _number.dispose();
    _code.dispose();
    _codeFocus.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!_numberReady || _busy) return;
    setState(() => _busy = true);
    try {
      await context.read<SupabaseService>().signInWithPhone(_phone);
      if (!mounted) return;
      setState(() {
        _sent = true;
        _code.clear();
      });
      _startTimer();
      _codeFocus.requestFocus();
    } catch (e) {
      if (mounted) showAuthError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _resendIn = 30);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted || _resendIn <= 1) t.cancel();
      if (mounted) setState(() => _resendIn = (_resendIn - 1).clamp(0, 30));
    });
  }

  Future<void> _verify() async {
    if (_code.text.length != 6 || _busy) return;
    setState(() => _busy = true);
    try {
      await context.read<SupabaseService>().verifyPhoneOTP(phone: _phone, token: _code.text);
      if (mounted) await goAfterSignIn(context);
    } catch (e) {
      if (!mounted) return;
      showAuthError(context, e);
      _code.clear();
      setState(() {});
      _codeFocus.requestFocus();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => _sent ? _codeStep(context) : _numberStep(context);

  Widget _numberStep(BuildContext context) {
    final c = context.prep;
    return ThumbLayout(children: [
      const AuthTitle("What's your number?",
          sub: "We'll text you a 6-digit code. New here? The same code makes your account."),
      const SizedBox(height: 18),
      AuthField(
        controller: _number,
        hint: '10-digit mobile number',
        autofocus: true,
        keyboardType: TextInputType.phone,
        autofillHints: const [AutofillHints.telephoneNumberNational],
        formatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(10)],
        action: TextInputAction.done,
        onChanged: (_) => setState(() {}),
        onSubmitted: (_) => _send(),
        prefix: Padding(
          padding: const EdgeInsets.only(left: 16, right: 10),
          child: Center(
            widthFactor: 1,
            child: Text('+91', style: TextStyle(color: c.ink2, fontSize: 16, fontWeight: FontWeight.w600, height: 1)),
          ),
        ),
      ),
      const SizedBox(height: 12),
      AuthButton(label: 'Send code', loading: _busy, onPressed: _numberReady ? _send : null),
    ]);
  }

  Widget _codeStep(BuildContext context) {
    final c = context.prep;
    final digits = _code.text;
    return ThumbLayout(children: [
      const AuthTitle('Enter the code'),
      const SizedBox(height: 8),
      Row(children: [
        Text('Sent to +91 ${_number.text}. ', style: TextStyle(color: c.ink2, fontSize: 14.5)),
        GestureDetector(
          onTap: () => setState(() {
            _sent = false;
            _timer?.cancel();
          }),
          child: Text('Change',
              style: TextStyle(color: c.ink, fontSize: 14.5, fontWeight: FontWeight.w600, decoration: TextDecoration.underline)),
        ),
      ]),
      const SizedBox(height: 18),
      // One hidden field takes the digits (and the keyboard's SMS suggestion);
      // the six boxes show them.
      Stack(children: [
        Opacity(
          opacity: 0,
          child: SizedBox(
            height: 56,
            child: TextField(
              controller: _code,
              focusNode: _codeFocus,
              autofocus: true,
              keyboardType: TextInputType.number,
              autofillHints: const [AutofillHints.oneTimeCode],
              inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(6)],
              onChanged: (v) {
                setState(() {});
                if (v.length == 6) _verify();
              },
            ),
          ),
        ),
        GestureDetector(
          onTap: () => _codeFocus.requestFocus(),
          child: Row(children: [
            for (var i = 0; i < 6; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: Container(
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: c.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: i == digits.length && _codeFocus.hasFocus ? c.ink : c.line,
                      width: i == digits.length ? 1.8 : 1.5,
                    ),
                  ),
                  child: Text(i < digits.length ? digits[i] : '',
                      style: TextStyle(color: c.ink, fontSize: 22, fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ]),
        ),
      ]),
      const SizedBox(height: 10),
      Row(children: [
        Expanded(
          child: Text('Tap the code above your keyboard when the SMS arrives.',
              style: TextStyle(color: c.ink3, fontSize: 12.5, height: 1.4)),
        ),
        TextButton(
          onPressed: _resendIn == 0 && !_busy ? _send : null,
          child: Text(_resendIn == 0 ? 'Resend' : 'Resend in 0:${_resendIn.toString().padLeft(2, '0')}'),
        ),
      ]),
      const SizedBox(height: 8),
      AuthButton(label: 'Verify', loading: _busy, onPressed: digits.length == 6 ? _verify : null),
    ]);
  }
}
