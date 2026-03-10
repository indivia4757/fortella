import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';
import 'user_profile_service.dart';

class SupabaseService {
  static final SupabaseClient client = Supabase.instance.client;

  // 초기화 (main.dart에서 호출)
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: SupabaseConfig.url,
      anonKey: SupabaseConfig.anonKey,
    );
  }

  // 익명 로그인
  static Future<void> signInAnonymously() async {
    final session = client.auth.currentSession;
    if (session == null) {
      try {
        await client.auth.signInAnonymously();
      } catch (e) {
        debugPrint('Error signing in anonymously: $e');
      }
    }
  }

  // 현재 사용자 ID 가져오기
  static String? get currentUserId => client.auth.currentUser?.id;

  // 프로필 업로드/업데이트
  static Future<void> updateProfile(UserProfile profile) async {
    final userId = currentUserId;
    if (userId == null) return;

    final profileData = {
      'id': userId,
      'name': profile.name,
      'gender': profile.gender,
      'birth_date': profile.birthDate?.toIso8601String(),
      'birth_time': profile.birthTime?.format(),
      'country': profile.country,
      'saju_data': profile.fourPillars,
      'updated_at': DateTime.now().toIso8601String(),
    };

    try {
      await client
          .from(SupabaseConfig.profilesTable)
          .upsert(profileData);
    } catch (e) {
      debugPrint('Error updating profile to Supabase: $e');
    }
  }

  // 로컬 프로필을 Supabase에 동기화
  static Future<bool> syncLocalProfile() async {
    try {
      final localProfile = UserProfileService().currentProfile;
      if (localProfile == null || !localProfile.hasCompleteProfile) {
        return false;
      }

      final userId = currentUserId;
      final finalUserId = userId ?? _generateUuid();

      // 기존 프로필 확인
      final existing = await client
          .from(SupabaseConfig.profilesTable)
          .select('id')
          .eq('name', localProfile.name ?? '')
          .eq('birth_date', localProfile.birthDate?.toIso8601String().split('T')[0] ?? '')
          .maybeSingle();

      if (existing != null) {
        return true;
      }

      // 새 프로필 삽입
      final profileData = {
        'id': finalUserId,
        'name': localProfile.name,
        'gender': localProfile.gender,
        'birth_date': localProfile.birthDate?.toIso8601String().split('T')[0],
        'birth_time': localProfile.birthTime?.format(),
        'country': localProfile.country ?? '대한민국',
        'saju_data': localProfile.fourPillars,
        'updated_at': DateTime.now().toIso8601String(),
      };

      await client
          .from(SupabaseConfig.profilesTable)
          .insert(profileData);

      return true;
    } catch (e) {
      debugPrint('Error syncing local profile: $e');
      return false;
    }
  }

  // UUID 생성 헬퍼
  static String _generateUuid() {
    final random = DateTime.now().millisecondsSinceEpoch;
    return 'local-$random-${random.hashCode.abs()}';
  }

  // 사용자 프로필 가져오기 (ID로)
  static Future<Map<String, dynamic>?> getUserProfileById(String userId) async {
    try {
      final response = await client
          .from(SupabaseConfig.profilesTable)
          .select()
          .eq('id', userId)
          .maybeSingle();

      return response;
    } catch (e) {
      debugPrint('Error fetching user profile: $e');
      return null;
    }
  }
}
