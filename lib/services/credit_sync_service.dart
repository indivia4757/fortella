import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';
import 'auth_service.dart';

/// 크레딧 클라우드 동기화 서비스
/// 인증된 사용자만 동기화, 익명은 로컬만
class CreditSyncService {
  final AuthService _authService;
  final SupabaseClient _client = Supabase.instance.client;

  CreditSyncService(this._authService);

  bool get _canSync => _authService.isAuthenticated;

  /// 클라우드에 크레딧 저장 (upsert)
  Future<void> syncToCloud(int balance) async {
    if (!_canSync) return;
    final userId = _authService.userId;
    if (userId == null) return;

    try {
      await _client.from(SupabaseConfig.userCreditsTable).upsert({
        'user_id': userId,
        'balance': balance,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
      debugPrint('CreditSyncService: Synced $balance credits to cloud');
    } catch (e) {
      debugPrint('CreditSyncService: Sync to cloud failed: $e');
    }
  }

  /// 클라우드에서 크레딧 가져오기
  Future<int?> fetchFromCloud() async {
    if (!_canSync) return null;
    final userId = _authService.userId;
    if (userId == null) return null;

    try {
      final response = await _client
          .from(SupabaseConfig.userCreditsTable)
          .select('balance')
          .eq('user_id', userId)
          .maybeSingle();

      if (response != null) {
        final balance = response['balance'] as int;
        debugPrint('CreditSyncService: Fetched $balance credits from cloud');
        return balance;
      }
      return null;
    } catch (e) {
      debugPrint('CreditSyncService: Fetch from cloud failed: $e');
      return null;
    }
  }

  /// 로컬과 클라우드 크레딧 병합 (max 전략)
  Future<int> mergeCredits(int localCredits) async {
    if (!_canSync) return localCredits;

    final cloudCredits = await fetchFromCloud();
    if (cloudCredits == null) {
      // 클라우드에 데이터 없음 → 로컬 값을 push
      await syncToCloud(localCredits);
      return localCredits;
    }

    // max 전략: 더 큰 값을 사용
    final merged = localCredits > cloudCredits ? localCredits : cloudCredits;
    if (merged != cloudCredits) {
      await syncToCloud(merged);
    }
    debugPrint('CreditSyncService: Merged credits - local:$localCredits, cloud:$cloudCredits, result:$merged');
    return merged;
  }
}
