import 'package:flutter/material.dart';

/// Fortella Observatory — deep twilight + champagne gold.
/// Editorial, premium, calm. Reads the sky before the noise.
class AppColors {
  // --- base · twilight ---
  static const Color voidBlack   = Color(0xFF070A18);
  static const Color midnight    = Color(0xFF0C1024); // primary background
  static const Color ink         = Color(0xFF141A33);
  static const Color velvet      = Color(0xFF1A2142);
  static const Color surface     = Color(0xFF1E2647);
  static const Color surface2    = Color(0xFF242D52);

  // --- gold · primary accent ---
  static const Color gold        = Color(0xFFE5C07B); // primary
  static const Color goldHi      = Color(0xFFF2D59A);
  static const Color goldDeep    = Color(0xFFC89B4E);
  static Color goldSoft          = const Color(0xFFE5C07B).withValues(alpha: 0.10);
  static Color goldLine          = const Color(0xFFE5C07B).withValues(alpha: 0.22);
  static Color goldGlow          = const Color(0xFFE5C07B).withValues(alpha: 0.35);

  // --- semantic accents ---
  static const Color lavender    = Color(0xFFB8A5E3); // tarot · mind
  static const Color lavenderDp  = Color(0xFF8E77C0);
  static const Color coral       = Color(0xFFE89B8A); // relationships · love
  static const Color coralDp     = Color(0xFFC87562);
  static const Color sage        = Color(0xFF9DC3A8); // growth · body
  static const Color sageDp      = Color(0xFF6E9B7A);
  static const Color rose        = Color(0xFFE8B8A5); // face · beauty
  static const Color roseDp      = Color(0xFFC29280);
  static const Color azure       = Color(0xFF8FB8D4); // sky · today
  static const Color azureDp     = Color(0xFF5F8BAE);

  // --- text ---
  static const Color textPrimary     = Color(0xFFF5F1E8); // cream
  static const Color textPrimarySoft = Color(0xFFE8E3D5);
  static const Color textSecondary   = Color(0xFFC8CBDA); // pearl
  static const Color textTertiary    = Color(0xFF7A829C); // shadow
  static const Color textMuted       = Color(0xFF505870); // deep shadow
  static const Color textOnPrimary   = Color(0xFF2A1F0A); // dark text on gold

  // --- lines ---
  static Color hair        = const Color(0xFFFFFFFF).withValues(alpha: 0.06);
  static Color hairFaint   = const Color(0xFFFFFFFF).withValues(alpha: 0.03);
  static Color hairGold    = const Color(0xFFE5C07B).withValues(alpha: 0.14);

  // --- gradients ---
  static const List<Color> backgroundGradient = [
    Color(0xFF070A18),
    Color(0xFF0C1024),
    Color(0xFF0A0D20),
  ];

  static const List<Color> goldGradient = [
    Color(0xFFF2D59A),
    Color(0xFFE5C07B),
    Color(0xFFC89B4E),
  ];

  static const List<Color> cardGradient = [
    Color(0xFF1A2142),
    Color(0xFF141A33),
  ];

  static const List<Color> glowGradient = [
    Color(0x1AE5C07B),
    Color(0x00E5C07B),
  ];

  // --- status ---
  static const Color success = Color(0xFF9DC3A8); // sage
  static const Color warning = Color(0xFFE89B8A); // coral
  static const Color error   = Color(0xFFE87A6A);
  static const Color info    = Color(0xFF8FB8D4); // azure

  // --- shadows ---
  static Color shadow      = const Color(0xFF000000).withValues(alpha: 0.55);
  static Color shadowSoft  = const Color(0xFF000000).withValues(alpha: 0.25);
  static Color shadowGold  = const Color(0xFFE5C07B).withValues(alpha: 0.18);

  // --- dividers (legacy aliases kept for backward-compat) ---
  static Color get divider      => hair;
  static Color get dividerLight => hairFaint;

  // --- legacy aliases (will be phased out) ---
  // Keep these so the massive existing codebase compiles while we migrate screens.
  static const Color primary        = gold;
  static const Color primaryLight   = goldHi;
  static const Color primaryDark    = goldDeep;
  static const Color accent         = gold;
  static const Color accentLight    = goldHi;
  static const Color accentDark     = goldDeep;
  static const Color background     = midnight;
  static const Color surfaceLight   = surface2;
  static const Color cardBackground = ink;
  static const Color cardBorder     = surface;
  static const Color starGold       = gold;
  static const Color starWhite      = textPrimary;
  static const Color constellation  = lavender;
  static const Color aiElement      = gold;

  // --- legacy gradient aliases ---
  static const List<Color> buttonGradient = goldGradient;
}
