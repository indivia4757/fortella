import 'package:flutter/material.dart';

/// Fortella 앱의 신비롭고 생동감 있는 다크 테마
/// 크리스탈 볼과 별자리의 우주적 신비로움을 표현
class AppColors {
  // Primary Colors - 생동감 있는 코스믹 블루
  static const Color primary = Color(0xFF5E72E4);        // 비비드 코스믹 블루
  static const Color primaryLight = Color(0xFF7C90F5);   // 밝은 코스믹 블루
  static const Color primaryDark = Color(0xFF3F51B5);    // 깊은 인디고

  // Accent Colors - 신비로운 네온 핑크
  static const Color accent = Color(0xFFFF3D9A);         // 네온 핑크
  static const Color accentLight = Color(0xFFFF5FAD);    // 밝은 네온 핑크
  static const Color accentDark = Color(0xFFD81B7F);     // 진한 마젠타

  // Background Colors - 깊은 우주 배경
  static const Color background = Color(0xFF1A1F3A);     // 깊은 네이비
  static const Color surface = Color(0xFF252A42);        // 미드 네이비
  static const Color surfaceLight = Color(0xFF2F344D);   // 밝은 네이비

  // Card Colors - 신비로운 카드
  static const Color cardBackground = Color(0xFF252A42);  // 미드 네이비 카드
  static const Color cardBorder = Color(0xFF5E72E4);      // 코스믹 블루 보더

  // Text Colors - 명확한 가독성
  static const Color textPrimary = Color(0xFFFFFFFF);    // 순수 화이트
  static const Color textSecondary = Color(0xFFB0B8D4);  // 밝은 라벤더 그레이
  static const Color textTertiary = Color(0xFF7A82A0);   // 뮤티드 라벤더
  static const Color textOnPrimary = Color(0xFFFFFFFF);  // 순수 화이트

  // Gradient Colors - 신비로운 우주 그라데이션
  static const List<Color> backgroundGradient = [
    Color(0xFF1A1F3A),  // 깊은 네이비
    Color(0xFF2A1F3D),  // 다크 퍼플
    Color(0xFF1F2A3D),  // 다크 블루
  ];

  static const List<Color> buttonGradient = [
    Color(0xFF5E72E4),  // 코스믹 블루
    Color(0xFF9B51E0),  // 비비드 퍼플
  ];

  static const List<Color> cardGradient = [
    Color(0xFF252A42),  // 미드 네이비
    Color(0xFF2F344D),  // 밝은 네이비
  ];

  // Constellation/Star Colors - 반짝이는 별자리
  static const Color starGold = Color(0xFFFFD700);       // 밝은 골드 별
  static const Color starWhite = Color(0xFFFFFFFF);      // 화이트 별
  static const Color constellation = Color(0xFF7C90F5);  // 코스믹 블루 연결선

  // AI Element Color - 신비로운 AI
  static const Color aiElement = Color(0xFF9B51E0);      // 비비드 퍼플

  // Status Colors - 선명한 상태 색상
  static const Color success = Color(0xFF2DCE89);        // 네온 그린
  static const Color warning = Color(0xFFFB6340);        // 코랄 오렌지
  static const Color error = Color(0xFFF5365C);          // 네온 레드
  static const Color info = Color(0xFF11CDEF);           // 시안 블루

  // Shadow Colors - 신비로운 글로우 효과
  static Color shadow = const Color(0xFF000000).withValues(alpha: 0.4);
  static Color shadowLight = const Color(0xFF5E72E4).withValues(alpha: 0.15);

  // Divider Colors - 은은한 구분선
  static const Color divider = Color(0xFF3F4A6B);
  static const Color dividerLight = Color(0xFF2F344D);
}
