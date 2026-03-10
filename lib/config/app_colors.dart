import 'package:flutter/material.dart';

/// Fortella 앱의 자기이해/관계 리포트 기반 다크 테마
/// 차분한 인사이트 리포트 느낌의 컬러 팔레트
class AppColors {
  // Primary Colors - 인사이트 블루/퍼플
  static const Color primary = Color(0xFF6D5CFF);        // 인사이트 퍼플
  static const Color primaryLight = Color(0xFF8A7BFF);   // 밝은 퍼플
  static const Color primaryDark = Color(0xFF4E41D9);    // 딥 퍼플

  // Accent Colors - 쿨 블루
  static const Color accent = Color(0xFF5B8DFF);         // 쿨 블루
  static const Color accentLight = Color(0xFF7BA4FF);    // 라이트 블루
  static const Color accentDark = Color(0xFF3F6FE0);     // 딥 블루

  // Background Colors - 차분한 다크 배경
  static const Color background = Color(0xFF0F111A);     // 깊은 다크
  static const Color surface = Color(0xFF171A26);        // 다크 서피스
  static const Color surfaceLight = Color(0xFF1E2234);   // 라이트 서피스

  // Card Colors - 신비로운 카드
  static const Color cardBackground = Color(0xFF171A26);  // 다크 카드
  static const Color cardBorder = Color(0xFF2A3150);      // 차분한 보더

  // Text Colors - 명확한 가독성
  static const Color textPrimary = Color(0xFFFFFFFF);    // 순수 화이트
  static const Color textSecondary = Color(0xFFA8B0C8);  // 밝은 그레이
  static const Color textTertiary = Color(0xFF6E768E);   // 뮤티드 그레이
  static const Color textOnPrimary = Color(0xFFFFFFFF);  // 순수 화이트

  // Gradient Colors - 인사이트 그라데이션
  static const List<Color> backgroundGradient = [
    Color(0xFF0F111A),  // 깊은 다크
    Color(0xFF151827),  // 다크 블루
    Color(0xFF121626),  // 딥 네이비
  ];

  static const List<Color> buttonGradient = [
    Color(0xFF6D5CFF),  // 인사이트 퍼플
    Color(0xFF5B8DFF),  // 쿨 블루
  ];

  static const List<Color> cardGradient = [
    Color(0xFF171A26),  // 다크 서피스
    Color(0xFF1E2234),  // 라이트 서피스
  ];

  // Constellation/Star Colors - 포인트
  static const Color starGold = Color(0xFFFFD166);       // 소프트 골드
  static const Color starWhite = Color(0xFFFFFFFF);      // 화이트 별
  static const Color constellation = Color(0xFF7BA4FF);  // 블루 연결선

  // AI Element Color - 신비로운 AI
  static const Color aiElement = Color(0xFF6D5CFF);      // 인사이트 퍼플

  // Status Colors - 선명한 상태 색상
  static const Color success = Color(0xFF2DCE89);        // 네온 그린
  static const Color warning = Color(0xFFFB8C4A);        // 코랄 오렌지
  static const Color error = Color(0xFFF5365C);          // 네온 레드
  static const Color info = Color(0xFF4CC9F0);           // 시안 블루

  // Shadow Colors - 신비로운 글로우 효과
  static Color shadow = const Color(0xFF000000).withValues(alpha: 0.45);
  static Color shadowLight = const Color(0xFF6D5CFF).withValues(alpha: 0.18);

  // Divider Colors - 은은한 구분선
  static const Color divider = Color(0xFF28304A);
  static const Color dividerLight = Color(0xFF1E2234);
}
