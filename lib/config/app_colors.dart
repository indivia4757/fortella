import 'package:flutter/material.dart';

/// Fortella 앱의 신비롭고 깊이감 있는 테마 색상 팔레트
/// 운명 분석과 손금/사주의 신비로운 분위기를 표현
class AppColors {
  // Primary Colors - 깊은 인디고/퍼플 계열 (신비로움, 운명, 밤하늘)
  static const Color primary = Color(0xFF6B4CE6);        // 신비로운 바이올렛
  static const Color primaryLight = Color(0xFF8B6FFF);   // 밝은 바이올렛
  static const Color primaryDark = Color(0xFF4A2C9E);    // 깊은 인디고

  // Accent Colors - 신비로운 골드/앰버 계열 (운명, 예지, 별빛)
  static const Color accent = Color(0xFFD4A04C);         // 신비로운 골드 (채도 낮춤)
  static const Color accentLight = Color(0xFFE8C789);    // 밝은 골드 (채도 낮춤)
  static const Color accentDark = Color(0xFFC18935);     // 진한 앰버 (채도 낮춤)

  // Background Colors - 깊이감 있는 배경 (흰색 지양)
  static const Color background = Color(0xFF1A1625);     // 깊은 네이비 퍼플 (주 배경)
  static const Color surface = Color(0xFF2D2645);        // 중간 퍼플 (카드, AppBar)
  static const Color surfaceLight = Color(0xFF3D3558);   // 밝은 퍼플 (강조)

  // Card Colors - 깊이감 있는 카드
  static const Color cardBackground = Color(0xFF2D2645);  // 카드 배경
  static const Color cardBorder = Color(0xFF4A3D6B);      // 카드 테두리

  // Text Colors - 명확한 가독성 (어두운 배경에 밝은 텍스트)
  static const Color textPrimary = Color(0xFFE8E3F0);    // 밝은 라벤더 화이트 (주 텍스트)
  static const Color textSecondary = Color(0xFFB0A8C5);  // 중간 라벤더 그레이 (보조 텍스트)
  static const Color textTertiary = Color(0xFF8A7FA3);   // 어두운 라벤더 그레이 (비활성)
  static const Color textOnPrimary = Color(0xFFFFFBF5);  // 따뜻한 화이트 (버튼 위)

  // Gradient Colors - 신비로운 그라데이션
  static const List<Color> backgroundGradient = [
    Color(0xFF1A1625),  // 깊은 네이비 퍼플
    Color(0xFF2D2645),  // 중간 퍼플
    Color(0xFF3D3558),  // 밝은 퍼플
  ];

  static const List<Color> buttonGradient = [
    Color(0xFFFFB84D),  // 신비로운 골드
    Color(0xFFFF9E4D),  // 따뜻한 오렌지 골드
  ];

  static const List<Color> cardGradient = [
    Color(0xFF2D2645),  // 중간 퍼플
    Color(0xFF3D3558),  // 밝은 퍼플
  ];

  // Status Colors - 부드럽고 깊이감 있는 상태 색상
  static const Color success = Color(0xFF4ECDC4);        // 신비로운 터키석
  static const Color warning = Color(0xFFFFB84D);        // 신비로운 골드
  static const Color error = Color(0xFFFF6B9D);          // 부드러운 로즈
  static const Color info = Color(0xFF6B4CE6);           // 깊은 바이올렛

  // Shadow Colors - 깊이감을 위한 그림자
  static Color shadow = const Color(0xFF000000).withValues(alpha: 0.4);
  static Color shadowLight = const Color(0xFF000000).withValues(alpha: 0.2);

  // Divider Colors - 은은한 구분선
  static const Color divider = Color(0xFF4A3D6B);
  static const Color dividerLight = Color(0xFF3D3558);
}
