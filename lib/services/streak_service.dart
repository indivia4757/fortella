import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'credit_service.dart';

/// 일일 출석 스트릭 서비스
/// 매일 앱을 열면 스트릭 증가, 마일스톤 달성 시 크레딧 보상
class StreakService extends ChangeNotifier {
  static const String _lastActiveDateKey = 'streak_last_active_date';
  static const String _currentStreakKey = 'streak_current';
  static const String _checkedTodayKey = 'streak_checked_today';

  /// 마일스톤별 보상 크레딧: {달성 일수: 크레딧}
  static const Map<int, int> milestoneRewards = {
    3: 1,
    7: 3,
    30: 10,
  };

  int _currentStreak = 0;
  bool _checkedToday = false;
  DateTime? _lastActiveDate;

  int get currentStreak => _currentStreak;
  bool get checkedToday => _checkedToday;

  /// 다음 마일스톤까지 남은 일수
  int get daysUntilNextMilestone {
    final nextMilestone = _nextMilestone;
    if (nextMilestone == null) return 0;
    return nextMilestone - _currentStreak;
  }

  /// 현재 구간의 마일스톤 진행도 (0~milestone)
  int get milestoneProgress {
    final prev = _prevMilestone ?? 0;
    return _currentStreak - prev;
  }

  /// 현재 구간의 마일스톤 목표
  int get milestoneTarget {
    final prev = _prevMilestone ?? 0;
    final next = _nextMilestone;
    if (next == null) return milestoneRewards.keys.last - prev;
    return next - prev;
  }

  int? get _nextMilestone {
    final milestones = milestoneRewards.keys.toList()..sort();
    for (final m in milestones) {
      if (_currentStreak < m) return m;
    }
    return null; // 모든 마일스톤 달성 후 30 반복
  }

  int? get _prevMilestone {
    final milestones = milestoneRewards.keys.toList()..sort();
    int? prev;
    for (final m in milestones) {
      if (_currentStreak >= m) {
        prev = m;
      }
    }
    return prev;
  }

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
  /// 마일스톤 달성 시 지급할 크레딧 수 반환 (0이면 보상 없음).
  Future<int> checkDailyLogin() async {
    if (_checkedToday) return 0;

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

    // 마일스톤 달성 여부 확인
    return milestoneRewards[_currentStreak] ?? 0;
  }

  /// 스트릭 보상 크레딧 지급
  Future<void> claimReward(CreditService creditService, int credits) async {
    if (credits > 0) {
      await creditService.addCredits(credits);
      debugPrint('StreakService: Awarded $credits credits for $_currentStreak-day streak');
    }
  }

  String _todayKey() {
    final now = DateTime.now().toUtc();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  /// UTC 기준 날짜 차이 계산 (타임존 버그 방지)
  int _daysBetween(DateTime a, DateTime b) {
    final dateA = DateTime.utc(a.year, a.month, a.day);
    final dateB = DateTime.utc(b.year, b.month, b.day);
    return dateB.difference(dateA).inDays;
  }
}
