import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'credit_service.dart';

/// 추천인 시스템 서비스
/// 고유 추천 코드 생성, 공유, 입력, 보상 지급
class ReferralService extends ChangeNotifier {
  static const String _codeKey = 'referral_code';
  static const String _appliedKey = 'referral_applied';
  static const int rewardCredits = 2;

  String? _myCode;
  bool _hasAppliedCode = false;
  int _referralCount = 0;
  bool _isLoaded = false;

  String? get myCode => _myCode;
  bool get hasAppliedCode => _hasAppliedCode;
  int get referralCount => _referralCount;
  bool get isLoaded => _isLoaded;

  final SupabaseClient _client = Supabase.instance.client;

  Future<void> load() async {
    if (_isLoaded) return;
    final prefs = await SharedPreferences.getInstance();
    _myCode = prefs.getString(_codeKey);
    _hasAppliedCode = prefs.getBool(_appliedKey) ?? false;
    _isLoaded = true;

    // 서버에서 코드 가져오기/생성
    _syncCode();
    _fetchReferralCount();
    notifyListeners();
  }

  /// 추천 코드 생성 (6자리 영숫자)
  String _generateCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final random = Random.secure();
    return List.generate(6, (_) => chars[random.nextInt(chars.length)]).join();
  }

  /// 서버와 추천 코드 동기화
  Future<void> _syncCode() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return;

    try {
      // 기존 코드 조회
      final response = await _client
          .from('referral_codes')
          .select('code')
          .eq('user_id', userId)
          .maybeSingle();

      if (response != null) {
        _myCode = response['code'] as String;
      } else {
        // 새 코드 생성
        final newCode = _generateCode();
        await _client.from('referral_codes').insert({
          'user_id': userId,
          'code': newCode,
        });
        _myCode = newCode;
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_codeKey, _myCode!);
      notifyListeners();
    } catch (e) {
      debugPrint('ReferralService: sync code failed: $e');
      // 오프라인이면 로컬 코드 사용
      if (_myCode == null) {
        _myCode = _generateCode();
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_codeKey, _myCode!);
        notifyListeners();
      }
    }
  }

  /// 추천한 사람 수 조회
  Future<void> _fetchReferralCount() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return;

    try {
      final response = await _client
          .from('referrals')
          .select('id')
          .eq('referrer_id', userId);
      _referralCount = (response as List).length;
      notifyListeners();
    } catch (e) {
      debugPrint('ReferralService: fetch count failed: $e');
    }
  }

  /// 추천 코드 적용
  Future<ReferralResult> applyCode(String code, CreditService creditService) async {
    if (_hasAppliedCode) return ReferralResult.alreadyUsed;
    if (code.trim().isEmpty) return ReferralResult.invalidCode;

    final upperCode = code.trim().toUpperCase();
    if (upperCode == _myCode) return ReferralResult.ownCode;

    try {
      final token = _client.auth.currentSession?.accessToken;
      if (token == null) return ReferralResult.error;

      final response = await _client.functions.invoke(
        'process-referral',
        body: {'referral_code': upperCode},
      );

      final data = response.data;
      if (data is Map && data['success'] == true) {
        _hasAppliedCode = true;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(_appliedKey, true);

        // 로컬 크레딧도 추가
        await creditService.addCredits(rewardCredits);
        notifyListeners();
        return ReferralResult.success;
      }

      final error = data is Map ? data['error'] : null;
      if (error == 'Cannot use own referral code') return ReferralResult.ownCode;
      if (error == 'Already used a referral code') {
        _hasAppliedCode = true;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(_appliedKey, true);
        notifyListeners();
        return ReferralResult.alreadyUsed;
      }
      if (error == 'Referral code not found') return ReferralResult.invalidCode;
      return ReferralResult.error;
    } catch (e) {
      debugPrint('ReferralService: apply code failed: $e');
      return ReferralResult.error;
    }
  }
}

enum ReferralResult {
  success,
  invalidCode,
  ownCode,
  alreadyUsed,
  error,
}
