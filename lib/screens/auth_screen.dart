import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  // Web Landing & Login Overlay State
  bool _showLoginModal = false;

  // Email Auth State
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isSignUp = false;

  // Phone Auth State (Mobile only)
  bool _usePhoneAuth = true; 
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
        const SnackBar(content: Text('Please fill in all email fields'), backgroundColor: Color(0xFFEF4444)),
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
          SnackBar(content: Text(e.toString()), backgroundColor: const Color(0xFFEF4444)),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _handleGuestLogin() async {
    setState(() => _isLoading = true);
    try {
      final authService = context.read<SupabaseService>();
      await authService.signInAnonymously();
      if (mounted) {
        context.go('/profile-setup');
      }
    } catch (e) {
      // Fallback: Try logging into demo account, if it doesn't exist, create it!
      try {
        final authService = context.read<SupabaseService>();
        await authService.signIn(email: 'demo@prepbuddy.com', password: 'password123');
        if (mounted) {
          context.go('/home');
        }
      } catch (e2) {
        try {
          final authService = context.read<SupabaseService>();
          await authService.signUp(email: 'demo@prepbuddy.com', password: 'password123');
          if (mounted) {
            context.go('/profile-setup');
          }
        } catch (e3) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Guest login failed. Please use Email Sign Up.'),
                backgroundColor: const Color(0xFFEF4444),
              ),
            );
          }
        }
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _sendOtp() async {
    final phone = _phoneController.text.trim();
    if (phone.isEmpty || phone.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid 10-digit mobile number'), backgroundColor: Color(0xFFEF4444)),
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
          SnackBar(content: Text('Failed to trigger OTP: $e'), backgroundColor: const Color(0xFFEF4444)),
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
        const SnackBar(content: Text('Please complete the 6-digit OTP code'), backgroundColor: Color(0xFFEF4444)),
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
          SnackBar(content: Text('Verification failed: $e'), backgroundColor: const Color(0xFFEF4444)),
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
    final c = context.prep;
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isDesktop = screenWidth > 850;

    if (isDesktop) {
      // --- DESKTOP WEB LANDING LAYOUT ---
      return Scaffold(
        backgroundColor: c.bg,
        body: Stack(
          children: [
            // Elegant tech grid overlay
            Positioned.fill(
              child: Opacity(
                opacity: 0.05,
                child: CustomPaint(painter: GridPainter()),
              ),
            ),
            
            // Landing content
            Column(
              children: [
                // Nav Bar
                _buildDesktopNavBar(c),
                // Hero Section
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 64, vertical: 20),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Left Column (Text & CTAs)
                        Expanded(
                          flex: 12,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Badge Pill
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                decoration: BoxDecoration(
                                  color: c.accentWeak,
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(color: c.accent.withValues(alpha: 0.2), width: 1.5),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.layers, color: c.accent, size: 15),
                                    const SizedBox(width: 6),
                                    Text(
                                      'For SSC · Banking · UPSC & more',
                                      style: TextStyle(color: c.accent, fontWeight: FontWeight.w800, fontSize: 12.5),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 24),
                              // Heading
                              Text(
                                'Crack your exam,\none card at a time.',
                                style: TextStyle(
                                  color: c.ink,
                                  fontSize: 48,
                                  fontWeight: FontWeight.w800,
                                  height: 1.15,
                                  letterSpacing: -1.0,
                                ),
                              ),
                              const SizedBox(height: 16),
                              // Subtitle
                              Text(
                                'Bite-sized flashcards, full-length mock tests that mirror the real exam, and analytics that tell you exactly what to study next.',
                                style: TextStyle(color: c.ink2, fontSize: 16, height: 1.5),
                              ),
                              const SizedBox(height: 36),
                              // CTAs
                              Row(
                                children: [
                                  FilledButton(
                                    onPressed: () => setState(() => _showLoginModal = true),
                                    style: FilledButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: const [
                                        Text('Start learning free'),
                                        SizedBox(width: 8),
                                        Icon(Icons.arrow_forward, size: 16),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  OutlinedButton(
                                    onPressed: _handleGuestLogin,
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
                                    ),
                                    child: const Text('Take a demo test'),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 48),
                              // Trust Stats
                              Row(
                                children: [
                                  _buildTrustStat('2.4M+', 'Aspirants', c),
                                  _buildTrustDivider(c),
                                  _buildTrustStat('40k+', 'Practice questions', c),
                                  _buildTrustDivider(c),
                                  _buildTrustStat('4.8★', 'Play Store', c),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const Spacer(flex: 2),
                        // Right Column (Visual Cards Overlay)
                        Expanded(
                          flex: 10,
                          child: _buildDesktopLandingVisuals(c),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            
            // Login Modal overlay
            if (_showLoginModal)
              _buildLoginOverlay(c),
          ],
        ),
      );
    } else {
      // --- MOBILE SMS/OTP LOGIN LAYOUT ---
      return Scaffold(
        backgroundColor: c.bg,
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
                            color: c.accent.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: c.accent.withValues(alpha: 0.3), width: 1.5),
                          ),
                          child: Icon(Icons.auto_awesome, color: c.accent, size: 28),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'PREP BUDDY',
                          style: TextStyle(
                            color: c.ink,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    
                    // Headline Text
                    Text(
                      'Unlock Your\nPotential',
                      style: TextStyle(
                        color: c.ink,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        height: 1.1,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Access your premium study planner and adaptive mock tests.',
                      style: TextStyle(color: c.ink2, fontSize: 16),
                    ),
                    const SizedBox(height: 36),

                    // Segment Mode Selector
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: c.surface.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: c.line),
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
                              icon: Icon(Icons.arrow_back, color: c.ink2),
                              onPressed: () {
                                setState(() {
                                  _otpSent = false;
                                  for (var c in _pinControllers) {
                                    c.clear();
                                  }
                                });
                              },
                            ),
                            Text(
                              'Edit mobile number',
                              style: TextStyle(color: c.ink2, fontSize: 14),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'We sent a 6-digit OTP code to +91 ${_phoneController.text.trim()}',
                          style: TextStyle(color: c.ink2, fontSize: 14),
                        ),
                        const SizedBox(height: 28),
                        
                        // 6 PIN DIGIT INPUTS
                        _buildPinGrid(),
                        
                        const SizedBox(height: 24),
                        Center(
                          child: _countdownSeconds > 0
                              ? Text(
                                  'Resend OTP in ${_countdownSeconds}s',
                                  style: TextStyle(color: c.ink2, fontWeight: FontWeight.bold),
                                )
                              : TextButton(
                                  onPressed: _sendOtp,
                                  child: Text(
                                    'Resend OTP Code',
                                    style: TextStyle(color: c.accent, fontWeight: FontWeight.bold),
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
                          color: c.surface.withValues(alpha: 0.3),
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
  }

  // --- DESKTOP LAYOUT WIDGET BUILDERS ---

  Widget _buildDesktopNavBar(PrepColors c) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 64, vertical: 22),
      decoration: BoxDecoration(
        color: c.bg,
        border: Border(bottom: BorderSide(color: c.line, width: 1)),
      ),
      child: Row(
        children: [
          // Brand Logo
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: c.accent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: c.accent.withValues(alpha: 0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: const Icon(Icons.school_rounded, color: Colors.white, size: 21),
              ),
              const SizedBox(width: 11),
              Text(
                'Prep',
                style: TextStyle(
                  color: c.ink,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          const Spacer(),
          // Links
          Row(
            children: [
              _buildDesktopNavLink('Features', c),
              _buildDesktopNavLink('Exams', c),
              _buildDesktopNavLink('Pricing', c),
              _buildDesktopNavLink('Community', c),
            ],
          ),
          const Spacer(),
          // Theme Switcher & Auth Buttons
          Consumer<ThemeController>(
            builder: (context, controller, child) {
              final isDark = Theme.of(context).brightness == Brightness.dark;
              return IconButton(
                icon: Icon(
                  isDark ? Icons.wb_sunny_outlined : Icons.nightlight_round_outlined,
                  color: c.ink,
                  size: 20,
                ),
                onPressed: () {
                  controller.setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);
                },
              );
            },
          ),
          const SizedBox(width: 16),
          OutlinedButton(
            onPressed: () {
              setState(() {
                _isSignUp = false;
                _showLoginModal = true;
              });
            },
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(100, 44),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Log in'),
          ),
          const SizedBox(width: 12),
          FilledButton(
            onPressed: () {
              setState(() {
                _isSignUp = true;
                _showLoginModal = true;
              });
            },
            style: FilledButton.styleFrom(
              minimumSize: const Size(130, 44),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Get started'),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopNavLink(String label, PrepColors c) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        label,
        style: TextStyle(color: c.ink2, fontWeight: FontWeight.w700, fontSize: 14.5),
      ),
    );
  }

  Widget _buildTrustStat(String val, String sub, PrepColors c) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          val,
          style: TextStyle(color: c.ink, fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: -0.5),
        ),
        const SizedBox(height: 2),
        Text(
          sub,
          style: TextStyle(color: c.ink3, fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildTrustDivider(PrepColors c) {
    return Container(
      width: 1.5,
      height: 32,
      color: c.line,
      margin: const EdgeInsets.symmetric(horizontal: 24),
    );
  }

  Widget _buildDesktopLandingVisuals(PrepColors c) {
    return SizedBox(
      height: 460,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Card 1: Flashcard (Backmost)
          Positioned(
            left: 20,
            top: 20,
            child: Transform.rotate(
              angle: -0.06,
              child: Container(
                width: 300,
                padding: const EdgeInsets.all(24),
                decoration: prepCard(context, radius: R.card),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(color: c.accentWeak, borderRadius: BorderRadius.circular(8)),
                      child: Text(
                        'Quantitative Aptitude',
                        style: TextStyle(color: c.accent, fontSize: 11.5, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'A sum doubles in 8 years at simple interest. When does it triple?',
                      style: TextStyle(color: c.ink, fontSize: 14.5, fontWeight: FontWeight.bold, height: 1.45),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Tap to reveal →',
                      style: TextStyle(color: c.ink3, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Card 2: Exam Readiness Gauge (Center)
          Positioned(
            right: 10,
            top: 100,
            child: Transform.rotate(
              angle: 0.04,
              child: Container(
                width: 280,
                padding: const EdgeInsets.all(20),
                decoration: prepCard(context, radius: R.card),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'EXAM READINESS',
                      style: TextStyle(color: c.ink3, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Text(
                          '72%',
                          style: TextStyle(color: c.accent, fontSize: 34, fontWeight: FontWeight.w800, letterSpacing: -1.0),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: LinearProgressIndicator(
                                  value: 0.72,
                                  backgroundColor: c.bg2,
                                  color: c.accent,
                                  minHeight: 6,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'On track for SSC CGL',
                                style: TextStyle(color: c.ink3, fontSize: 11, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Card 3: Streak Mini Card (Frontmost)
          Positioned(
            left: 80,
            bottom: 30,
            child: Transform.rotate(
              angle: -0.02,
              child: Container(
                width: 240,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: prepCard(context, radius: R.card),
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(color: c.goodWeak, borderRadius: BorderRadius.circular(12)),
                      child: Icon(Icons.check_circle_rounded, color: c.good, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '12-day streak',
                          style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 14.5),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Keep it going!',
                          style: TextStyle(color: c.ink3, fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginOverlay(PrepColors c) {
    return Positioned.fill(
      child: Stack(
        children: [
          // Blurred backdrop
          Positioned.fill(
            child: GestureDetector(
              onTap: () => setState(() => _showLoginModal = false),
              child: Container(
                color: Colors.black.withValues(alpha: 0.4),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: const SizedBox.shrink(),
                ),
              ),
            ),
          ),
          // Centered Login Card
          Center(
            child: Container(
              width: 420,
              padding: const EdgeInsets.all(32),
              decoration: prepCard(context, radius: R.card).copyWith(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 36,
                    offset: const Offset(0, 16),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _isSignUp ? 'Create your account' : 'Welcome back',
                    style: TextStyle(color: c.ink, fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: -0.5),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _isSignUp
                        ? 'Sign up to build your custom dynamic prep path.'
                        : 'Log in to continue your prep where you left off.',
                    style: TextStyle(color: c.ink2, fontSize: 13.5),
                    textAlign: TextAlign.center,
                  ),
                  // Segment Mode Selector
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: c.surface.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: c.line),
                    ),
                    child: Row(
                      children: [
                        _buildModeSelector('Mobile SMS OTP', _usePhoneAuth, () {
                          setState(() {
                            _usePhoneAuth = true;
                          });
                        }),
                        _buildModeSelector('Email & Pass', !_usePhoneAuth, () {
                          setState(() {
                            _usePhoneAuth = false;
                          });
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  if (_usePhoneAuth) ...[
                    if (!_otpSent) ...[
                      _buildDesktopTextField('Mobile Number', _phoneController, Icons.phone_android_outlined, c, hint: 'Enter 10-digit number', prefixText: '+91 '),
                      const SizedBox(height: 28),
                      FilledButton(
                        onPressed: _isLoading ? null : _sendOtp,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('Send Verification OTP'),
                      ),
                    ] else ...[
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(Icons.arrow_back, color: c.ink2, size: 18),
                            onPressed: () {
                              setState(() {
                                _otpSent = false;
                                for (var c in _pinControllers) c.clear();
                              });
                            },
                          ),
                          Text('Edit mobile number', style: TextStyle(color: c.ink2, fontSize: 13)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text('We sent a 6-digit OTP code to +91 ${_phoneController.text.trim()}', style: TextStyle(color: c.ink2, fontSize: 13)),
                      const SizedBox(height: 20),
                      _buildPinGrid(),
                      const SizedBox(height: 16),
                      Center(
                        child: _countdownSeconds > 0
                            ? Text('Resend OTP in ${_countdownSeconds}s', style: TextStyle(color: c.ink2, fontSize: 12))
                            : TextButton(
                                onPressed: _sendOtp,
                                child: Text('Resend OTP Code', style: TextStyle(color: c.accent, fontSize: 12)),
                              ),
                      ),
                      const SizedBox(height: 20),
                      FilledButton(
                        onPressed: _isLoading ? null : _handlePhoneAuthVerification,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('Verify & Enter Dashboard'),
                      ),
                    ]
                  ] else ...[
                    // Text Fields
                    _buildDesktopTextField('Email Address', _emailController, Icons.email_outlined, c, hint: 'you@email.com'),
                    const SizedBox(height: 16),
                    _buildDesktopTextField('Password', _passwordController, Icons.lock_outline, c, isPassword: true, hint: '••••••••'),
                    
                    const SizedBox(height: 28),
                    
                    // Login CTA
                    FilledButton(
                      onPressed: _isLoading ? null : _handleEmailAuth,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(_isSignUp ? 'Sign Up' : 'Log in'),
                    ),
                  ],
                  
                  const SizedBox(height: 12),
                  
                  // Guest CTA
                  OutlinedButton(
                    onPressed: _isLoading ? null : _handleGuestLogin,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Bypass / Enter as Guest'),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Toggle Login/SignUp / Cancel links
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _isSignUp = !_isSignUp;
                          });
                        },
                        child: Text(
                          _isSignUp ? 'Already have an account? Log in' : 'Create new account',
                          style: TextStyle(color: c.accent, fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                      TextButton(
                        onPressed: () => setState(() => _showLoginModal = false),
                        child: Text(
                          'Cancel',
                          style: TextStyle(color: c.ink3, fontWeight: FontWeight.w600, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopTextField(String label, TextEditingController controller, IconData icon, PrepColors c, {bool isPassword = false, required String hint, String? prefixText}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(color: c.ink2, fontWeight: FontWeight.bold, fontSize: 12.5),
        ),
        const SizedBox(height: 6),
        Container(
          height: 46,
          decoration: BoxDecoration(
            color: c.bg2,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: c.line),
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Icon(icon, color: c.ink3, size: 18),
              ),
              Expanded(
                child: TextField(
                  controller: controller,
                  obscureText: isPassword,
                  style: TextStyle(color: c.ink, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: TextStyle(color: c.ink3, fontSize: 14),
                    prefixText: prefixText,
                    prefixStyle: TextStyle(color: c.ink, fontSize: 14, fontWeight: FontWeight.bold),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- MOBILE LAYOUT WIDGET BUILDERS ---

  Widget _buildModeSelector(String label, bool isActive, VoidCallback onTap) {
    final c = context.prep;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isActive ? c.accent : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: c.accent.withValues(alpha: 0.3),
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
              color: isActive ? Colors.white : c.ink2,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmailToggle(String label, bool isActive) {
    final c = context.prep;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _isSignUp = label == 'Sign Up'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? c.bg : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isActive ? Colors.white : c.ink2,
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
    final c = context.prep;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            color: c.ink2,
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
          style: TextStyle(color: c.ink, fontSize: 16),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: c.ink2, size: 22),
            prefixText: prefixText,
            prefixStyle: TextStyle(color: c.ink, fontSize: 16, fontWeight: FontWeight.bold),
            hintText: hintText,
            hintStyle: TextStyle(color: c.ink3, fontSize: 15),
            filled: true,
            fillColor: c.surface.withValues(alpha: 0.3),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: c.line),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: c.line),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: c.accent),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPinGrid() {
    final c = context.prep;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(6, (index) {
        return Container(
          width: 44,
          height: 52,
          decoration: BoxDecoration(
            color: c.surface.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _pinFocusNodes[index].hasFocus ? c.accent : c.line,
              width: 1.5,
            ),
          ),
          child: TextField(
            controller: _pinControllers[index],
            focusNode: _pinFocusNodes[index],
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            maxLength: 1,
            style: TextStyle(color: c.ink, fontSize: 20, fontWeight: FontWeight.bold),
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
    final c = context.prep;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: onPressed != null
            ? [
                BoxShadow(
                  color: c.accent.withValues(alpha: 0.25),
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
            backgroundColor: c.accent,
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
      ..color = Colors.grey.withValues(alpha: 0.05)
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
