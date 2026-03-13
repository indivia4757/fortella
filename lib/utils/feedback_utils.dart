import 'package:flutter/services.dart';

/// 체계화된 햅틱 피드백 유틸리티
class AppFeedback {
  /// 성공 피드백 (결과 로드 완료)
  static void success() {
    HapticFeedback.mediumImpact();
  }

  /// 에러 피드백
  static void error() {
    HapticFeedback.heavyImpact();
  }

  /// 선택/탭 피드백
  static void selection() {
    HapticFeedback.selectionClick();
  }

  /// 축하 피드백 (구매 성공, 마일스톤 달성)
  static Future<void> celebrate() async {
    HapticFeedback.lightImpact();
    await Future.delayed(const Duration(milliseconds: 100));
    HapticFeedback.lightImpact();
    await Future.delayed(const Duration(milliseconds: 100));
    HapticFeedback.lightImpact();
  }
}
