import 'package:intl/intl.dart';

/// 날짜 포맷 유틸리티 클래스
/// 현재 로케일에 맞는 날짜 형식을 제공합니다.
class DateFormatter {
  /// 년월일 형식 (예: 2024년 1월 15일 / January 15, 2024 / 2024年1月15日)
  static String formatYearMonthDay(DateTime date, String locale) {
    switch (locale) {
      case 'ko':
        return '${date.year}년 ${date.month}월 ${date.day}일';
      case 'zh':
        return '${date.year}年${date.month}月${date.day}日';
      case 'en':
      default:
        return DateFormat.yMMMd('en').format(date);
    }
  }

  /// 년월 형식 (예: 2024년 1월 / January 2024 / 2024年1月)
  static String formatYearMonth(DateTime date, String locale) {
    switch (locale) {
      case 'ko':
        return '${date.year}년 ${date.month}월';
      case 'zh':
        return '${date.year}年${date.month}月';
      case 'en':
      default:
        return DateFormat.yMMMM('en').format(date);
    }
  }

  /// 요일 (예: 월 / Mon / 周一)
  static String formatWeekday(DateTime date, String locale) {
    switch (locale) {
      case 'ko':
        return ['월', '화', '수', '목', '금', '토', '일'][date.weekday - 1];
      case 'zh':
        return ['周一', '周二', '周三', '周四', '周五', '周六', '周日'][date.weekday - 1];
      case 'en':
      default:
        return DateFormat.E('en').format(date);
    }
  }

  /// 년월일 + 요일 형식 (예: 2024년 1월 15일 (월) / January 15, 2024 (Mon) / 2024年1月15日 (周一))
  static String formatYearMonthDayWithWeekday(DateTime date, String locale) {
    final ymd = formatYearMonthDay(date, locale);
    final weekday = formatWeekday(date, locale);

    switch (locale) {
      case 'ko':
      case 'zh':
        return '$ymd ($weekday)';
      case 'en':
      default:
        return '$ymd ($weekday)';
    }
  }

  /// 시간 형식 (예: 14시 30분 / 2:30 PM / 14时30分)
  static String formatTime(DateTime time, String locale) {
    switch (locale) {
      case 'ko':
        return '${time.hour}시 ${time.minute}분';
      case 'zh':
        return '${time.hour}时${time.minute}分';
      case 'en':
      default:
        return DateFormat.jm('en').format(time);
    }
  }

  /// 시간 형식 (시간과 분만) (예: 14시 30분 / 2:30 PM / 14时30分)
  static String formatHourMinute(int hour, int minute, String locale) {
    switch (locale) {
      case 'ko':
        return '$hour시 $minute분';
      case 'zh':
        return '$hour时$minute分';
      case 'en':
      default:
        // Convert to 12-hour format
        final period = hour >= 12 ? 'PM' : 'AM';
        final hour12 = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
        final hourStr = hour12.toString();
        final minStr = minute.toString().padLeft(2, '0');
        return '$hourStr:$minStr $period';
    }
  }
}
