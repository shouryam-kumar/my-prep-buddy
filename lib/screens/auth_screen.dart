import 'dart:async';
import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  // Email Auth State
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isSignUp = false;

  // Phone Auth State
  bool _usePhoneAuth = true; // Default to the premium Phone OTP mode
  bool _otpSent = false;
  final _phoneController = TextEditingController();
  
  // Custom 6-digit PIN Grid Controllers
  final List<TextEditingController> _pinControllers = List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _pinFocusNodes = List.generate(6, (_) => FocusNode());

  bool _isLoading = false;
  int _countdownSeconds = 0;
  Timer? _timer;

  void _startCountdown() {
    setState(() => _countdownSeconds = 30);
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_countdownSeconds > 0) {
            _countdownSeconds--;
          } else {
            _timer?.cancel();
          }
        });
      } else {
        timer.cancel();
      }
    });
  }

  Future<void> _handleEmailAuth() async {
    if (_emailController.text.trim().isEmpty || _passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all email fields'), backgroundColor: DesignSystem.error),
      );
      return;
    }

    setState(() => _isLoading = true);
    final authService = context.read<SupabaseService>();

    try {
      if (_isSignUp) {
        await authService.signUp(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Check your email for confirmation!')),
          );
        }
      } else {
        await authService.signIn(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );
        final profile = await authService.getProfile();
        if (mounted) {
          if (profile == null || profile.onboardingCompleted != true) {
            context.go('/profile-setup');
          } else {
            context.go('/home');
          }
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString()), backgroundColor: DesignSystem.error),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _sendOtp() async {
    final phone = _phoneController.text.trim();
    if (phone.isEmpty || phone.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid 10-digit mobile number'), backgroundColor: DesignSystem.error),
      );
      return;
    }

    setState(() => _isLoading = true);
    final formattedPhone = phone.startsWith('+') ? phone : '+91$phone';

    try {
      final authService = context.read<SupabaseService>();
      await authService.signInWithPhone(formattedPhone);
      setState(() {
        _otpSent = true;
      });
      _startCountdown();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('OTP sent to your mobile number!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to trigger OTP: $e'), backgroundColor: DesignSystem.error),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _handlePhoneAuthVerification() async {
    final phone = _phoneController.text.trim();
    final formattedPhone = phone.startsWith('+') ? phone : '+91$phone';
    final token = _pinControllers.map((c) => c.text).join();

    if (token.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete the 6-digit OTP code'), backgroundColor: DesignSystem.error),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final authService = context.read<SupabaseService>();
      await authService.verifyPhoneOTP(phone: formattedPhone, token: token);
      final profile = await authService.getProfile();
      if (mounted) {
        if (profile == null || profile.onboardingCompleted != true) {
          context.go('/profile-setup');
        } else {
          context.go('/home');
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Verification failed: $e'), backgroundColor: DesignSystem.error),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _timer?.cancel();
    for (var c in _pinControllers) {
      c.dispose();
    }
    for (var f in _pinFocusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      body: Stack(
        children: [
          // Elegant tech grid overlay
          Positioned.fill(
            child: Opacity(
              opacity: 0.05,
              child: CustomPaint(painter: GridPainter()),
            ),
          ),
          
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  // App Branding
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: DesignSystem.primary.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: DesignSystem.primary.withValues(alpha: 0.3), width: 1.5),
                        ),
                        child: const Icon(Icons.auto_awesome, color: DesignSystem.primary, size: 28),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'PREP BUDDY',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  
                  // Headline Text
                  const Text(
                    'Unlock Your\nPotential',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      height: 1.1,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Access your premium study planner and adaptive mock tests.',
                    style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 16),
                  ),
                  const SizedBox(height: 36),

                  // Segment Mode Selector
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: DesignSystem.surface.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Row(
                      children: [
                        _buildModeSelector('Mobile SMS OTP', _usePhoneAuth, () {
                          setState(() {
                            _usePhoneAuth = true;
                          });
                        }),
                        _buildModeSelector('Email & Password', !_usePhoneAuth, () {
                          setState(() {
                            _usePhoneAuth = false;
                          });
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // DYNAMIC AUTH VIEW
                  if (_usePhoneAuth) ...[
                    if (!_otpSent) ...[
                      // STEP 1: Phone number collection
                      _buildTextField(
                        'Mobile Number',
                        _phoneController,
                        Icons.phone_android_outlined,
                        keyboardType: TextInputType.phone,
                        prefixText: '+91 ',
                        hintText: 'Enter 10-digit number',
                      ),
                      const SizedBox(height: 48),
                      _buildActionButton(
                        onPressed: _isLoading ? null : _sendOtp,
                        label: 'Send Verification OTP',
                      ),
                    ] else ...[
                      // STEP 2: Passcode verification grid
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back, color: DesignSystem.onSurfaceVariant),
                            onPressed: () {
                              setState(() {
                                _otpSent = false;
                                for (var c in _pinControllers) {
                                  c.clear();
                                }
                              });
                            },
                          ),
                          const Text(
                            'Edit mobile number',
                            style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 14),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'We sent a 6-digit OTP code to +91 ${_phoneController.text.trim()}',
                        style: const TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 28),
                      
                      // 6 PIN DIGIT INPUTS
                      _buildPinGrid(),
                      
                      const SizedBox(height: 24),
                      Center(
                        child: _countdownSeconds > 0
                            ? Text(
                                'Resend OTP in ${_countdownSeconds}s',
                                style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontWeight: FontWeight.bold),
                              )
                            : TextButton(
                                onPressed: _sendOtp,
                                child: const Text(
                                  'Resend OTP Code',
                                  style: TextStyle(color: DesignSystem.primary, fontWeight: FontWeight.bold),
                                ),
                              ),
                      ),
                      const SizedBox(height: 48),
                      _buildActionButton(
                        onPressed: _isLoading ? null : _handlePhoneAuthVerification,
                        label: 'Verify & Enter Dashboard',
                      ),
                    ]
                  ] else ...[
                    // EMAIL SIGN IN VIEW
                    Container(
                      padding: const EdgeInsets.all(4),
                      margin: const EdgeInsets.only(bottom: 24),
                      decoration: BoxDecoration(
                        color: DesignSystem.surface.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          _buildEmailToggle('Sign In', !_isSignUp),
                          _buildEmailToggle('Sign Up', _isSignUp),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildTextField(
                      'Email Address',
                      _emailController,
                      Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      hintText: 'name@example.com',
                    ),
                    const SizedBox(height: 20),
                    _buildTextField(
                      'Password',
                      _passwordController,
                      Icons.lock_outline,
                      isPassword: true,
                      hintText: '••••••••',
                    ),
                    const SizedBox(height: 48),
                    _buildActionButton(
                      onPressed: _isLoading ? null : _handleEmailAuth,
                      label: _isSignUp ? 'Create Mission Account' : 'Start Preparation',
                    ),
                  ],
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModeSelector(String label, bool isActive, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isActive ? DesignSystem.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: DesignSystem.primary.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    )
                  ]
                : [],
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isActive ? Colors.white : DesignSystem.onSurfaceVariant,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmailToggle(String label, bool isActive) {
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _isSignUp = label == 'Sign Up'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? DesignSystem.background : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isActive ? Colors.white : DesignSystem.onSurfaceVariant,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon, {
    bool isPassword = false,
    TextInputType? keyboardType,
    String? prefixText,
    String? hintText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            color: DesignSystem.onSurfaceVariant,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: isPassword,
          keyboardType: keyboardType,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: DesignSystem.onSurfaceVariant, size: 22),
            prefixText: prefixText,
            prefixStyle: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
            hintText: hintText,
            hintStyle: const TextStyle(color: Colors.white24, fontSize: 15),
            filled: true,
            fillColor: DesignSystem.surface.withValues(alpha: 0.3),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Colors.white12),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Colors.white12),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: DesignSystem.primary),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPinGrid() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(6, (index) {
        return Container(
          width: 44,
          height: 52,
          decoration: BoxDecoration(
            color: DesignSystem.surface.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _pinFocusNodes[index].hasFocus ? DesignSystem.primary : Colors.white12,
              width: 1.5,
            ),
          ),
          child: TextField(
            controller: _pinControllers[index],
            focusNode: _pinFocusNodes[index],
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            maxLength: 1,
            style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            decoration: const InputDecoration(
              counterText: "",
              border: InputBorder.none,
            ),
            onChanged: (value) {
              if (value.isNotEmpty) {
                if (index < 5) {
                  FocusScope.of(context).requestFocus(_pinFocusNodes[index + 1]);
                } else {
                  _pinFocusNodes[index].unfocus();
                  _handlePhoneAuthVerification();
                }
              } else {
                if (index > 0) {
                  FocusScope.of(context).requestFocus(_pinFocusNodes[index - 1]);
                }
              }
            },
          ),
        );
      }),
    );
  }

  Widget _buildActionButton({required VoidCallback? onPressed, required String label}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: onPressed != null
            ? [
                BoxShadow(
                  color: DesignSystem.primary.withValues(alpha: 0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                )
              ]
            : [],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: DesignSystem.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 0,
          ),
          child: _isLoading
              ? const CircularProgressIndicator(color: Colors.white)
              : Text(
                  label,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
        ),
      ),
    );
  }
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..strokeWidth = 1;

    for (double i = 0; i < size.width; i += 30) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += 30) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
