import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// 앱 전체에서 사용하는 Spacing 상수
class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 48;
}

/// 앱 전체에서 사용하는 Border Radius 상수
class AppRadius {
  static const double xs = 6;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 26;
  static const double pill = 999;

  static BorderRadius get xsAll => BorderRadius.circular(xs);
  static BorderRadius get smAll => BorderRadius.circular(sm);
  static BorderRadius get mdAll => BorderRadius.circular(md);
  static BorderRadius get lgAll => BorderRadius.circular(lg);
  static BorderRadius get xlAll => BorderRadius.circular(xl);
  static BorderRadius get xxlAll => BorderRadius.circular(xxl);
  static BorderRadius get pillAll => BorderRadius.circular(pill);
}

/// 앱 전체에서 사용하는 애니메이션 Duration 상수
class AppDurations {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration scoreAnimation = Duration(milliseconds: 1400);
  static const Duration splash = Duration(milliseconds: 1500);
  static const Duration splashWait = Duration(milliseconds: 2500);
}

/// Fortella Observatory typography
/// - serif  (display/emotional): Instrument Serif
/// - sans   (ui/body):           Instrument Sans
/// - mono   (labels/numbers):    JetBrains Mono
class AppTypography {
  // --- SERIF · Instrument Serif · display + emotional ---
  static TextStyle serifDisplay({double size = 40, Color? color, bool italic = false, double? height, double? letterSpacing}) =>
      GoogleFonts.instrumentSerif(
        fontSize: size,
        fontWeight: FontWeight.w400,
        fontStyle: italic ? FontStyle.italic : FontStyle.normal,
        color: color ?? AppColors.textPrimary,
        height: height ?? 1.05,
        letterSpacing: letterSpacing ?? -0.02 * size,
      );

  static TextStyle serifHeadline({double size = 28, Color? color, bool italic = false, double? height}) =>
      GoogleFonts.instrumentSerif(
        fontSize: size,
        fontWeight: FontWeight.w400,
        fontStyle: italic ? FontStyle.italic : FontStyle.normal,
        color: color ?? AppColors.textPrimary,
        height: height ?? 1.1,
        letterSpacing: -0.01 * size,
      );

  static TextStyle serifTitle({double size = 20, Color? color, bool italic = false}) =>
      GoogleFonts.instrumentSerif(
        fontSize: size,
        fontWeight: FontWeight.w400,
        fontStyle: italic ? FontStyle.italic : FontStyle.normal,
        color: color ?? AppColors.textPrimary,
        height: 1.25,
        letterSpacing: -0.005 * size,
      );

  static TextStyle serifBody({double size = 15, Color? color, bool italic = true}) =>
      GoogleFonts.instrumentSerif(
        fontSize: size,
        fontWeight: FontWeight.w400,
        fontStyle: italic ? FontStyle.italic : FontStyle.normal,
        color: color ?? AppColors.textSecondary,
        height: 1.45,
      );

  // --- SANS · Instrument Sans · UI + body ---
  static TextStyle sans({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double? height,
    double? letterSpacing,
  }) =>
      GoogleFonts.instrumentSans(
        fontSize: size,
        fontWeight: weight,
        color: color ?? AppColors.textPrimary,
        height: height ?? 1.5,
        letterSpacing: letterSpacing,
      );

  // --- MONO · JetBrains Mono · technical labels / scores ---
  static TextStyle mono({
    double size = 10,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double letterSpacing = 2.4,
  }) =>
      GoogleFonts.jetBrainsMono(
        fontSize: size,
        fontWeight: weight,
        color: color ?? AppColors.textTertiary,
        letterSpacing: letterSpacing,
        height: 1.2,
      );

  /// Uppercase mono label — editorial section marker
  /// e.g. "· TODAY · THE WANING MOON ·"
  static TextStyle monoLabel({
    double size = 10,
    Color? color,
    double letterSpacing = 3.0,
  }) =>
      GoogleFonts.jetBrainsMono(
        fontSize: size,
        fontWeight: FontWeight.w400,
        color: color ?? AppColors.gold,
        letterSpacing: letterSpacing,
        height: 1.2,
      );

  // ============================================================
  // LEGACY ALIASES — many existing screens reference these.
  // They now map to Observatory styles but keep the same names so
  // the massive existing codebase continues to compile while we
  // migrate screens one by one.
  // ============================================================

  static const String fontFamily = 'InstrumentSans'; // fallback name

  static TextStyle get headingLarge => serifHeadline(size: 24);
  static TextStyle get headingMedium => serifTitle(size: 20);
  static TextStyle get headingSmall => serifTitle(size: 17);

  static TextStyle get bodyLarge => sans(size: 15, height: 1.5);
  static TextStyle get bodyMedium => sans(size: 14, height: 1.5);
  static TextStyle get bodySmall => sans(size: 13, height: 1.45);

  static TextStyle get labelLarge => sans(size: 15, weight: FontWeight.w500);
  static TextStyle get labelMedium => sans(size: 13, weight: FontWeight.w500);
  static TextStyle get labelSmall => mono(size: 10, color: AppColors.textTertiary);

  static TextStyle get caption => mono(size: 10, color: AppColors.textTertiary);
}

/// 최소 터치 영역 크기 (접근성)
class AppSizes {
  static const double minTapTarget = 48;
  static const double iconXs = 12;
  static const double iconSmall = 16;
  static const double iconMedium = 20;
  static const double iconLarge = 28;
  static const double iconButton = 44;

  // phone-internal header
  static const double navIconBtn = 34;

  // card heights
  static const double actionRow = 72;
  static const double listRow = 64;
}

/// Observatory glow & blur presets
class AppGlow {
  static List<BoxShadow> soft(Color color, {double spread = 0, double blur = 40, double opacity = 0.15, double dy = 20}) => [
        BoxShadow(
          color: color.withValues(alpha: opacity),
          blurRadius: blur,
          spreadRadius: spread,
          offset: Offset(0, dy),
        ),
      ];

  static List<BoxShadow> card() => [
        BoxShadow(
          color: AppColors.voidBlack.withValues(alpha: 0.35),
          blurRadius: 30,
          offset: const Offset(0, 12),
        ),
      ];

  static List<BoxShadow> goldPress() => [
        BoxShadow(
          color: AppColors.goldGlow,
          blurRadius: 28,
          offset: const Offset(0, 10),
        ),
      ];
}

/// 반응형 패딩 헬퍼
class AppResponsive {
  /// 화면 너비에 따른 수평 패딩 (좁은 화면: 18, 보통: 22, 넓은 화면: 28)
  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 360) return 18;
    if (width > 600) return 28;
    return 22;
  }

  /// 화면 너비에 따른 콘텐츠 최대 폭 (태블릿 대응)
  static double maxContentWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 600) return 560;
    return double.infinity;
  }
}
