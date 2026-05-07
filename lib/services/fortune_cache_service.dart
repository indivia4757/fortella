import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/fortune_result.dart';

/// AI 결과 캐싱 서비스 - API 비용 ~78% 절감
class FortuneCacheService {
  static const String _prefix = 'fc_';

  static String get _userId =>
      Supabase.instance.client.auth.currentUser?.id ?? 'anon';

  // ─── Cache Keys ────────────────────────────────────────────

  /// 오늘의 운세: 날짜별 캐시 (24시간)
  static String todayKey(DateTime date) {
    final d =
        '${date.year}${date.month.toString().padLeft(2, '0')}${date.day.toString().padLeft(2, '0')}';
    return '${_prefix}today_${_userId}_$d';
  }

  /// 월간 운세: 월별 캐시 (해당 월 종료까지)
  static String monthlyKey(DateTime month) {
    final m =
        '${month.year}${month.month.toString().padLeft(2, '0')}';
    return '${_prefix}monthly_${_userId}_$m';
  }

  /// 사주: 프로필 해시 기반 캐시 (30일)
  static String sajuKey(String profileHash) =>
      '${_prefix}saju_${_userId}_$profileHash';

  /// 손금: 손 타입 + 프로필 해시 기반 캐시 (30일)
  static String palmKey(String handType, String profileHash) =>
      '${_prefix}palm_${_userId}_${handType}_$profileHash';

  /// 궁합: 모드 해시 기반 캐시 (30일)
  static String coupleKey(String modeHash) =>
      '${_prefix}couple_${_userId}_$modeHash';

  // ─── TTL Constants ─────────────────────────────────────────

  static const Duration todayTtl = Duration(hours: 24);
  static const Duration sajuTtl = Duration(days: 30);
  static const Duration palmTtl = Duration(days: 30);
  static const Duration coupleTtl = Duration(days: 30);

  /// 월간 운세 TTL: 해당 월 종료까지 남은 시간
  static Duration monthlyTtl(DateTime month) {
    final endOfMonth =
        DateTime(month.year, month.month + 1, 0, 23, 59, 59);
    final remaining = endOfMonth.difference(DateTime.now());
    return remaining.isNegative ? const Duration(hours: 1) : remaining;
  }

  // ─── Cache Operations ──────────────────────────────────────

  /// 캐시에서 결과 가져오기 (만료 시 null)
  static Future<FortuneResult?> get(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null) return null;

    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      final expiresAt = DateTime.parse(data['expires_at'] as String);
      if (DateTime.now().isAfter(expiresAt)) {
        await prefs.remove(key);
        debugPrint('FortuneCacheService: Cache expired for key=$key');
        return null;
      }
      debugPrint('FortuneCacheService: Cache HIT for key=$key');
      return FortuneResult.fromJson(data['result'] as Map<String, dynamic>);
    } catch (e) {
      debugPrint('FortuneCacheService: Cache parse error: $e');
      await prefs.remove(key);
      return null;
    }
  }

  /// 결과를 캐시에 저장
  static Future<void> set(
      String key, FortuneResult result, Duration ttl) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      key,
      jsonEncode({
        'result': result.toJson(),
        'expires_at': DateTime.now().add(ttl).toIso8601String(),
      }),
    );
    debugPrint('FortuneCacheService: Cached result for key=$key ttl=${ttl.inHours}h');
  }

  /// 특정 캐시 삭제
  static Future<void> remove(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }

  /// 모든 운세 캐시 삭제
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    final keys =
        prefs.getKeys().where((k) => k.startsWith(_prefix)).toList();
    for (final key in keys) {
      await prefs.remove(key);
    }
    debugPrint('FortuneCacheService: Cleared ${keys.length} cached entries');
  }

  // ─── Hash Helpers ──────────────────────────────────────────

  /// 프로필 데이터로부터 캐시 키용 해시 생성
  static String hashProfile({
    String? name,
    DateTime? birthDate,
    String? birthTime,
    String? gender,
  }) {
    final parts = [
      name ?? '',
      birthDate?.toIso8601String() ?? '',
      birthTime ?? '',
      gender ?? '',
    ];
    return parts.join('_').hashCode.toRadixString(36);
  }
}
