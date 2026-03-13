import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'credit_service.dart';

/// 일일 출석 스트릭 서비스
/// 매일 앱을 열면 스트릭 증가, 3일 연속 출석 시 크레딧 1개 보상
class StreakService extends ChangeNotifier {
  static const String _lastActiveDateKey = 'streak_last_active_date';
  static const String _currentStreakKey = 'streak_current';
  static const String _checkedTodayKey = 'streak_checked_today';
  static const int rewardMilestone = 3;

  int _currentStreak = 0;
  bool _checkedToday = false;
  DateTime? _lastActiveDate;

  int get currentStreak => _currentStreak;
  bool get checkedToday => _checkedToday;

  /// 3일 마일스톤까지 남은 일수 (0이면 오늘 보상 수령)
  int get daysUntilReward => rewardMilestone - (_currentStreak % rewardMilestone);

  /// 현재 마일스톤 진행도 (0~rewardMilestone)
  int get milestoneProgress => _currentStreak % rewardMilestone;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _currentStreak = prefs.getInt(_currentStreakKey) ?? 0;

    final lastDateStr = prefs.getString(_lastActiveDateKey);
    if (lastDateStr != null) {
      _lastActiveDate = DateTime.tryParse(lastDateStr);
    }

    // 오늘 이미 체크인했는지 확인
    final today = _todayKey();
    _checkedToday = prefs.getString(_checkedTodayKey) == today;

    // 어제보다 더 이전이면 스트릭 리셋
    if (_lastActiveDate != null) {
      final diff = _daysBetween(_lastActiveDate!, DateTime.now());
      if (diff > 1) {
        _currentStreak = 0;
        await prefs.setInt(_currentStreakKey, 0);
      }
    }

    notifyListeners();
  }

  /// 앱 시작 시 호출. 오늘 첫 접속이면 스트릭 증가.
  /// 3의 배수 달성 시 true 반환 (보상 지급 필요).
  Future<bool> checkDailyLogin() async {
    if (_checkedToday) return false;

    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final today = _todayKey();

    // 스트릭 계산
    if (_lastActiveDate != null) {
      final diff = _daysBetween(_lastActiveDate!, now);
      if (diff == 1) {
        _currentStreak++;
      } else if (diff > 1) {
        _currentStreak = 1;
      }
      // diff == 0 은 이미 체크인 (방어)
    } else {
      _currentStreak = 1;
    }

    _lastActiveDate = now;
    _checkedToday = true;

    await prefs.setInt(_currentStreakKey, _currentStreak);
    await prefs.setString(_lastActiveDateKey, now.toIso8601String());
    await prefs.setString(_checkedTodayKey, today);

    notifyListeners();

    // 3일 마일스톤 달성 여부
    return _currentStreak > 0 && _currentStreak % rewardMilestone == 0;
  }

  /// 스트릭 보상 크레딧 지급
  Future<void> claimReward(CreditService creditService) async {
    await creditService.addCredits(1);
  }

  String _todayKey() {
    final now = DateTime.now();
    return '${now.year}-${now.month}-${now.day}';
  }

  int _daysBetween(DateTime a, DateTime b) {
    final dateA = DateTime(a.year, a.month, a.day);
    final dateB = DateTime(b.year, b.month, b.day);
    return dateB.difference(dateA).inDays;
  }
}
