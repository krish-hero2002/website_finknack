import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Brand colours (from the approved mockup: navy, violet, gold, teal).
class C {
  static const Color navy950 = Color(0xFF070B2C);
  static const Color navy900 = Color(0xFF0C1243);
  static const Color navy800 = Color(0xFF141B5A);
  static const Color indigo700 = Color(0xFF2A1F8C);
  static const Color violet600 = Color(0xFF6B38E3);
  static const Color violet500 = Color(0xFF8B5CF6);
  static const Color violet300 = Color(0xFFC4B5FD);
  static const Color blue600 = Color(0xFF2563EB);
  static const Color teal600 = Color(0xFF0E968C);
  static const Color teal500 = Color(0xFF14B8A6);
  static const Color gold600 = Color(0xFFD3940F);
  static const Color gold500 = Color(0xFFF4B73A);
  static const Color gold300 = Color(0xFFFFD978);
  static const Color pink500 = Color(0xFFE8479A);
  static const Color ink = Color(0xFF111850);
  static const Color text = Color(0xFF2C3363);
  static const Color muted = Color(0xFF5F668E);
  static const Color bg = Color(0xFFF4F2FC);
  static const Color bg2 = Color(0xFFECE8FA);
  static const Color line = Color(0x1F34268C);
  static const Color fieldFill = Color(0xFFFBFAFF);
  static const Color fieldBorder = Color(0xFFDCD8F0);
  static const Color onDark = Color(0xFFE3E4FA);
}

/// Pastel background plus the two gradient colours used by 3D icons.
class Tone {
  const Tone(this.pastel, this.i1, this.i2);
  final Color pastel;
  final Color i1;
  final Color i2;
}

const Map<String, Tone> kTones = {
  'blue': Tone(Color(0xFFE2ECFF), Color(0xFF6BA0FF), Color(0xFF1D45D1)),
  'lav': Tone(Color(0xFFEDE5FF), Color(0xFFB28CFF), Color(0xFF5B25C9)),
  'mint': Tone(Color(0xFFD9F4EC), Color(0xFF3EE0C8), Color(0xFF0B8378)),
  'cream': Tone(Color(0xFFFFEFCF), Color(0xFFFFD25E), Color(0xFFC7820A)),
  'pink': Tone(Color(0xFFFCE4F1), Color(0xFFFF86C3), Color(0xFFC02172)),
  'gold': Tone(Color(0xFFFFEFCF), Color(0xFFFFE08A), Color(0xFFB7790A)),
};

Tone toneOf(String key) => kTones[key] ?? kTones['blue']!;

const Map<String, IconData> kIcons = {
  'building': Icons.apartment_rounded,
  'convert': Icons.swap_horiz_rounded,
  'badge': Icons.badge_outlined,
  'shield': Icons.verified_user_outlined,
  'percent': Icons.percent_rounded,
  'globe': Icons.public_rounded,
  'bulb': Icons.lightbulb_outline_rounded,
  'award': Icons.workspace_premium_outlined,
  'growth': Icons.trending_up_rounded,
  'ledger': Icons.receipt_long_outlined,
  'people': Icons.groups_outlined,
  'chip': Icons.computer_rounded,
  'megaphone': Icons.campaign_outlined,
  'scales': Icons.balance_rounded,
  'compass': Icons.explore_outlined,
  'candles': Icons.candlestick_chart_outlined,
  'leaf': Icons.eco_outlined,
  'key': Icons.vpn_key_outlined,
};

IconData iconOf(String key) => kIcons[key] ?? Icons.explore_outlined;

const LinearGradient kGoldGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xFFFFE08A), Color(0xFFF4B73A), Color(0xFFD3940F)],
  stops: [0.0, 0.52, 1.0],
);

const LinearGradient kHeroGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF0A1042), Color(0xFF111A5E), Color(0xFF2A1A7C)],
  stops: [0.0, 0.44, 1.0],
);

const LinearGradient kBannerGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF1A1466), Color(0xFF3A1D9C), Color(0xFF2B1478)],
  stops: [0.0, 0.55, 1.0],
);

TextStyle serif(double size, {Color color = C.ink, double height = 1.18, FontWeight weight = FontWeight.w700}) =>
    GoogleFonts.libreBaskerville(fontSize: size, fontWeight: weight, color: color, height: height, letterSpacing: -0.2);

TextStyle sans(double size,
        {Color color = C.text, FontWeight weight = FontWeight.w600, double height = 1.5, double? spacing, FontStyle? style}) =>
    GoogleFonts.nunitoSans(
        fontSize: size, fontWeight: weight, color: color, height: height, letterSpacing: spacing, fontStyle: style);

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: C.violet600, brightness: Brightness.light),
    scaffoldBackgroundColor: C.bg,
  );
  return base.copyWith(
    textTheme: GoogleFonts.nunitoSansTextTheme(base.textTheme).apply(bodyColor: C.text, displayColor: C.ink),
    textSelectionTheme: const TextSelectionThemeData(selectionColor: Color(0x66F4B73A), cursorColor: C.violet600),
  );
}

/// Layout helpers.
double screenWidth(BuildContext context) => MediaQuery.sizeOf(context).width;
bool isDesktop(BuildContext context) => screenWidth(context) >= 1240;
double gutterFor(double w) => w < 600 ? 16 : (w < 1000 ? 28 : 48);
const double kMaxContent = 1440;
double headerHeight(BuildContext context) => isDesktop(context) ? 78 : 68;
