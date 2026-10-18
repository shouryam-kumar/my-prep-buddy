// ============================================================
//  Medha — app_theme.dart
//  Design tokens from Direction E5 (docs/design/medha-direction-e5.html).
//  One colour system: indigo means "act", warm colours mean "reward",
//  green/rose mean feedback, ice blue means the streak freeze.
// ============================================================
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';

/// Brand (actions). Fixed: the colour roles only work if every screen agrees.
const Color kAccent = Color(0xFF5B4EE6);

/// Fixed semantic colors (do NOT derive from accent).
const Color kGood = Color(0xFF1FA36A); // correct
const Color kWarn = Color(0xFFD9930D); // exam-trap / caution
const Color kBad = Color(0xFFE5546B);  // wrong

/// Deck gradients (cosmetic, per-subject).
const List<Color> kDeckQuant     = [Color(0xFF5B4EE6), Color(0xFF7C72FF)];
const List<Color> kDeckReasoning = [Color(0xFF149E88), Color(0xFF3CC3AE)];
const List<Color> kDeckEnglish   = [Color(0xFFCF5590), Color(0xFFE884B4)];
const List<Color> kDeckViolet    = [Color(0xFF2F8AD8), Color(0xFF6AAEF0)];

/// ---------------------------------------------------------------
/// PrepColors — the full colour set per brightness.
/// Exposed as a ThemeExtension so widgets read `context.prep.surface2`
/// etc. instead of hard-coding hexes.
///
/// Roles: accent = actions · flame = streak & combo · xp/xpInk = XP, stars,
/// trophy · good/bad = answer feedback · ice = streak freeze ·
/// geo/pol/his/eco/ca = subject tags only (avatars, rings), never buttons.
/// ---------------------------------------------------------------
@immutable
class PrepColors extends ThemeExtension<PrepColors> {
  final Color bg, bg2, surface, surface2, line, lineStrong, ink, ink2, ink3;
  final Color accent, accentWeak, onAccent, good, goodWeak, warn, warnWeak, bad, badWeak;
  final Color flame, flameWeak, xp, xpInk, ice, iceWeak;
  final Color geo, pol, his, eco, ca;

  const PrepColors({
    required this.bg, required this.bg2, required this.surface,
    required this.surface2, required this.line, required this.lineStrong,
    required this.ink, required this.ink2, required this.ink3,
    required this.accent, required this.accentWeak, required this.onAccent,
    required this.good, required this.goodWeak, required this.warn, required this.warnWeak,
    required this.bad, required this.badWeak,
    required this.flame, required this.flameWeak, required this.xp, required this.xpInk,
    required this.ice, required this.iceWeak,
    required this.geo, required this.pol, required this.his, required this.eco, required this.ca,
  });

  static const PrepColors light = PrepColors(
    bg: Color(0xFFF3F2F9),        // lilac-grey canvas
    bg2: Color(0xFFEAE8F4),
    surface: Color(0xFFFFFFFF),   // cards
    surface2: Color(0xFFF8F7FC),
    line: Color(0xFFE7E5F0),
    lineStrong: Color(0xFFD9D6E8),
    ink: Color(0xFF1C1A2E),
    ink2: Color(0xFF5F5B78),
    ink3: Color(0xFF8B87A3),
    accent: kAccent,
    accentWeak: Color(0xFFEDEBFD),
    onAccent: Color(0xFFFFFFFF),
    good: kGood, goodWeak: Color(0xFFE3F5EC),
    warn: kWarn, warnWeak: Color(0xFFFCF1DC),
    bad: kBad, badWeak: Color(0xFFFDECEF),
    flame: Color(0xFFFF7A2E), flameWeak: Color(0xFFFFF0E6),
    xp: Color(0xFFE8A50E), xpInk: Color(0xFFB07A00),
    ice: Color(0xFF3B9EE0), iceWeak: Color(0xFFE6F3FC),
    geo: Color(0xFF2F8AD8), pol: Color(0xFFCF5590), his: Color(0xFF149E88),
    eco: Color(0xFFC98A14), ca: Color(0xFFE0603F),
  );

  static const PrepColors dark = PrepColors(
    bg: Color(0xFF121120),        // deep indigo-black canvas
    bg2: Color(0xFF0D0C18),
    surface: Color(0xFF1A1828),
    surface2: Color(0xFF221F33),
    line: Color(0xFF2A2740),
    lineStrong: Color(0xFF383452),
    ink: Color(0xFFEEEDF7),
    ink2: Color(0xFFA9A6C2),
    ink3: Color(0xFF807C99),
    accent: Color(0xFF7B70F5),
    accentWeak: Color(0xFF28244D),
    onAccent: Color(0xFFFFFFFF),
    good: Color(0xFF4FCE8F), goodWeak: Color(0xFF13301F),
    warn: Color(0xFFF0B44A), warnWeak: Color(0xFF33270F),
    bad: Color(0xFFFF7D90), badWeak: Color(0xFF3A1A22),
    flame: Color(0xFFFF8F4A), flameWeak: Color(0xFF3A2216),
    xp: Color(0xFFF5C04A), xpInk: Color(0xFFF5C04A),
    ice: Color(0xFF6DBCF0), iceWeak: Color(0xFF15283A),
    geo: Color(0xFF6AAEF0), pol: Color(0xFFEC86B5), his: Color(0xFF45C9B0),
    eco: Color(0xFFE7B14A), ca: Color(0xFFF38A6E),
  );

  @override
  PrepColors copyWith({Color? accent}) => this; // tokens are fixed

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
      onAccent: l(onAccent, other.onAccent),
      good: l(good, other.good), goodWeak: l(goodWeak, other.goodWeak),
      warn: l(warn, other.warn), warnWeak: l(warnWeak, other.warnWeak),
      bad: l(bad, other.bad), badWeak: l(badWeak, other.badWeak),
      flame: l(flame, other.flame), flameWeak: l(flameWeak, other.flameWeak),
      xp: l(xp, other.xp), xpInk: l(xpInk, other.xpInk),
      ice: l(ice, other.ice), iceWeak: l(iceWeak, other.iceWeak),
      geo: l(geo, other.geo), pol: l(pol, other.pol), his: l(his, other.his),
      eco: l(eco, other.eco), ca: l(ca, other.ca),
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
  BoxShadow(color: Color(0x0A1C1A2E), blurRadius: 2, offset: Offset(0, 1)),
  BoxShadow(color: Color(0x101C1A2E), blurRadius: 24, offset: Offset(0, 8)),
];
const List<BoxShadow> kCardShadowDark = [
  BoxShadow(color: Color(0x4D000000), blurRadius: 2, offset: Offset(0, 1)),
  BoxShadow(color: Color(0x66000000), blurRadius: 28, offset: Offset(0, 10)),
];

/// ---------------------------------------------------------------
/// Build a ThemeData for a given brightness + accent.
/// Font: Plus Jakarta Sans (weights 400/500/600/700/800).
/// ---------------------------------------------------------------
ThemeData buildPrepTheme({required Brightness brightness}) {
  final isDark = brightness == Brightness.dark;
  final c = isDark ? PrepColors.dark : PrepColors.light;
  final accent = c.accent;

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
        backgroundColor: accent, foregroundColor: c.onAccent,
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

/// Manages the light/dark preference. Brand colour and card radius are fixed
/// by the design system; `accent` and `cardRadius` remain for older callers.
class ThemeController extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;
  Color get accent => kAccent;
  double get cardRadius => R.card;

  ThemeController() {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final modeStr = prefs.getString('settings_theme_mode');
      if (modeStr != null) {
        _themeMode = modeStr == 'dark'
            ? ThemeMode.dark
            : modeStr == 'light'
                ? ThemeMode.light
                : ThemeMode.system;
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
        await prefs.setString('settings_theme_mode', mode.name);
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
  static const Color error = kBad;
  static const Color warning = kWarn;
  static const Color background = Color(0xFF121120);
  static const Color surface = Color(0xFF1A1828);
  static const Color onSurface = Color(0xFFEEEDF7);
  static const Color onSurfaceVariant = Color(0xFFA9A6C2);
}

