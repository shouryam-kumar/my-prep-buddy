// ============================================================
//  Prep — app_theme.dart
//  Paste this into lib/theme/app_theme.dart
//  Tokens transcribed 1:1 from the HTML prototype's styles.css.
//  Requires: google_fonts  (flutter pub add google_fonts)
// ============================================================
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';

/// Brand accent. The prototype lets the user pick from 4 — orange is default.
/// Swap this one value to re-theme the whole app (everything derives from it).
const Color kAccent        = Color(0xFFF97316); // orange (default)
const Color kAccentIndigo  = Color(0xFF4F46E5);
const Color kAccentTeal    = Color(0xFF14B8A6);
const Color kAccentViolet  = Color(0xFF7C3AED);

/// Fixed semantic colors (do NOT derive from accent).
const Color kGood = Color(0xFF1F9D57); // mastery / correct — used sparingly
const Color kWarn = Color(0xFFE0900F); // exam-trap / caution

/// Deck & group gradients (cosmetic, per-subject).
const List<Color> kDeckQuant     = [Color(0xFF5B53E8), Color(0xFF7A6BF0)];
const List<Color> kDeckReasoning = [Color(0xFF159E63), Color(0xFF22B978)];
const List<Color> kDeckEnglish   = [Color(0xFFDC7016), Color(0xFFF0993E)];
const List<Color> kDeckViolet    = [Color(0xFF7C3AED), Color(0xFF9D6BF5)];

/// ---------------------------------------------------------------
/// PrepColors — the full neutral ramp per brightness.
/// Exposed as a ThemeExtension so widgets read `context.prep.surface2`
/// etc. instead of hard-coding hexes (mirrors the CSS custom props).
/// ---------------------------------------------------------------
@immutable
class PrepColors extends ThemeExtension<PrepColors> {
  final Color bg, bg2, surface, surface2, line, lineStrong, ink, ink2, ink3;
  final Color accent, accentWeak, good, goodWeak, warn, warnWeak;

  const PrepColors({
    required this.bg, required this.bg2, required this.surface,
    required this.surface2, required this.line, required this.lineStrong,
    required this.ink, required this.ink2, required this.ink3,
    required this.accent, required this.accentWeak,
    required this.good, required this.goodWeak, required this.warn, required this.warnWeak,
  });

  static PrepColors light(Color accent) => PrepColors(
        bg: const Color(0xFFFBFAF8),
        bg2: const Color(0xFFF4F1EC),
        surface: const Color(0xFFFFFFFF),
        surface2: const Color(0xFFFAF8F5),
        line: const Color(0xFFECE7E0),
        lineStrong: const Color(0xFFE0D9CF),
        ink: const Color(0xFF2A2724),
        ink2: const Color(0xFF6B6359),
        ink3: const Color(0xFF9A9087),
        accent: accent,
        accentWeak: accent.withOpacity(0.13),
        good: kGood, goodWeak: kGood.withOpacity(0.12),
        warn: kWarn, warnWeak: kWarn.withOpacity(0.14),
      );

  static PrepColors dark(Color accent) => PrepColors(
        bg: const Color(0xFF1E1B18),
        bg2: const Color(0xFF181512),
        surface: const Color(0xFF272320),
        surface2: const Color(0xFF2E2926),
        line: const Color(0xFF38322D),
        lineStrong: const Color(0xFF473F39),
        ink: const Color(0xFFF6F3EF),
        ink2: const Color(0xFFB6ADA3),
        ink3: const Color(0xFF8A8077),
        accent: accent,
        accentWeak: accent.withOpacity(0.22),
        good: const Color(0xFF4BBE7C), goodWeak: kGood.withOpacity(0.20),
        warn: const Color(0xFFE7B23E), warnWeak: kWarn.withOpacity(0.22),
      );

  @override
  PrepColors copyWith({Color? accent}) => this; // extend as needed

  @override
  PrepColors lerp(ThemeExtension<PrepColors>? other, double t) {
    if (other is! PrepColors) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return PrepColors(
      bg: l(bg, other.bg), bg2: l(bg2, other.bg2), surface: l(surface, other.surface),
      surface2: l(surface2, other.surface2), line: l(line, other.line),
      lineStrong: l(lineStrong, other.lineStrong), ink: l(ink, other.ink),
      ink2: l(ink2, other.ink2), ink3: l(ink3, other.ink3),
      accent: l(accent, other.accent), accentWeak: l(accentWeak, other.accentWeak),
      good: l(good, other.good), goodWeak: l(goodWeak, other.goodWeak),
      warn: l(warn, other.warn), warnWeak: l(warnWeak, other.warnWeak),
    );
  }
}

/// Sugar: `context.prep.surface`
extension PrepThemeX on BuildContext {
  PrepColors get prep => Theme.of(this).extension<PrepColors>()!;
}

/// ---------------------------------------------------------------
/// Radii & spacing tokens (px == logical px).
///   CSS --r-card:22  --r-btn:16  --r-sm:12  --r-chip:999
/// ---------------------------------------------------------------
class R {
  static const card = 22.0;
  static const btn  = 16.0;
  static const sm   = 12.0;
  static const pill = 999.0;
}
class Gap {
  static const pad = 20.0; // screen horizontal padding
  static const gap = 16.0; // between cards
}

/// Soft card shadow (light). Use elevation 0 + this boxShadow on Containers.
const List<BoxShadow> kCardShadowLight = [
  BoxShadow(color: Color(0x0A281E0F), blurRadius: 2, offset: Offset(0, 1)),
  BoxShadow(color: Color(0x0F281E0F), blurRadius: 24, offset: Offset(0, 8)),
];
const List<BoxShadow> kCardShadowDark = [
  BoxShadow(color: Color(0x4D000000), blurRadius: 2, offset: Offset(0, 1)),
  BoxShadow(color: Color(0x66000000), blurRadius: 28, offset: Offset(0, 10)),
];

/// ---------------------------------------------------------------
/// Build a ThemeData for a given brightness + accent.
/// Font: Plus Jakarta Sans (weights 400/500/600/700/800).
/// ---------------------------------------------------------------
ThemeData buildPrepTheme({required Brightness brightness, Color accent = kAccent}) {
  final isDark = brightness == Brightness.dark;
  final c = isDark ? PrepColors.dark(accent) : PrepColors.light(accent);

  final base = ThemeData(brightness: brightness, useMaterial3: true);
  final textTheme = GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
    bodyColor: c.ink, displayColor: c.ink,
  );

  return base.copyWith(
    scaffoldBackgroundColor: c.bg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: accent, brightness: brightness,
    ).copyWith(
      primary: accent, surface: c.surface, onSurface: c.ink,
      background: c.bg, secondary: accent,
    ),
    extensions: [c],
    textTheme: textTheme.copyWith(
      // Type scale (letter-spacing tightens as size grows, like the prototype)
      displaySmall: textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.8, height: 1.1),  // 30 — greetings/hero
      headlineSmall: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.5),             // 24 — screen titles
      titleLarge: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.3),                   // 19 — card titles
      titleMedium: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),                                      // 16
      bodyLarge: textTheme.bodyLarge?.copyWith(fontSize: 15, height: 1.4, color: c.ink),
      bodyMedium: textTheme.bodyMedium?.copyWith(fontSize: 13.5, height: 1.4, color: c.ink2),
      labelLarge: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),                                        // button label
    ),
    // Primary filled button = the orange CTA.
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: accent, foregroundColor: Colors.white,
        minimumSize: const Size(0, 52), padding: const EdgeInsets.symmetric(horizontal: 22),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
        textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
      ),
    ),
    // Ghost button = outlined on surface.
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: c.ink, backgroundColor: c.surface,
        minimumSize: const Size(0, 52), padding: const EdgeInsets.symmetric(horizontal: 22),
        side: BorderSide(color: c.lineStrong, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.btn)),
        textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
      ),
    ),
    dividerColor: c.line,
    // Material 3 nav bar = the Android docked nav (active-indicator pill).
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: c.surface,
      indicatorColor: c.accentWeak,
      labelTextStyle: WidgetStateProperty.all(
        TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: c.ink2)),
      iconTheme: WidgetStateProperty.resolveWith((s) => IconThemeData(
        color: s.contains(WidgetState.selected) ? accent : c.ink3)),
    ),
  );
}

// Helper card decoration used everywhere (rounded surface + hairline + soft shadow).
BoxDecoration prepCard(BuildContext ctx, {double? radius}) {
  final c = ctx.prep;
  final dark = Theme.of(ctx).brightness == Brightness.dark;
  // Read radius from ThemeController dynamically
  final double finalRadius = radius ?? Provider.of<ThemeController>(ctx, listen: false).cardRadius;
  return BoxDecoration(
    color: c.surface,
    borderRadius: BorderRadius.circular(finalRadius),
    border: Border.all(color: c.line, width: 1),
    boxShadow: dark ? kCardShadowDark : kCardShadowLight,
  );
}

/// Manages the theme mode and accent color state for the entire app.
class ThemeController extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark; // Default to dark as per redesign guidelines
  Color _accent = kAccent;
  double _cardRadius = 22.0; // Default corner radius

  ThemeMode get themeMode => _themeMode;
  Color get accent => _accent;
  double get cardRadius => _cardRadius;

  ThemeController() {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final modeStr = prefs.getString('settings_theme_mode');
      if (modeStr != null) {
        _themeMode = modeStr == 'dark' ? ThemeMode.dark : ThemeMode.light;
      }
      final accentVal = prefs.getInt('settings_theme_accent');
      if (accentVal != null) {
        _accent = Color(accentVal);
      }
      final radiusVal = prefs.getDouble('settings_card_radius');
      if (radiusVal != null) {
        _cardRadius = radiusVal;
      }
      notifyListeners();
    } catch (_) {}
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode != mode) {
      _themeMode = mode;
      notifyListeners();
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('settings_theme_mode', mode == ThemeMode.dark ? 'dark' : 'light');
      } catch (_) {}
    }
  }

  Future<void> setAccent(Color accentColor) async {
    if (_accent.value != accentColor.value) {
      _accent = accentColor;
      notifyListeners();
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setInt('settings_theme_accent', accentColor.value);
      } catch (_) {}
    }
  }

  Future<void> setCardRadius(double radius) async {
    if (_cardRadius != radius) {
      _cardRadius = radius;
      notifyListeners();
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setDouble('settings_card_radius', radius);
      } catch (_) {}
    }
  }
}

/// Compatibility bridge for screens that reference legacy AppTheme properties.
class AppTheme {
  static const double padding = Gap.pad;
  static const double gap = Gap.gap;
  static const double radius = R.card;

  static const Color primary = kAccent;
  static const Color success = kGood;
  static const Color error = Color(0xFFEF4444);
  static const Color warning = kWarn;
  static const Color background = Color(0xFF1E1B18);
  static const Color surface = Color(0xFF272320);
  static const Color onSurface = Color(0xFFF6F3EF);
  static const Color onSurfaceVariant = Color(0xFFB6ADA3);
}

