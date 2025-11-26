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
        print('Signed in anonymously');
      } catch (e) {
        print('Error signing in anonymously: $e');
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
      // 손금 데이터는 이미지라 용량이 클 수 있으므로 제외하거나 필요한 분석 데이터만 저장
      // 여기서는 일단 제외하고 사주 기반 매칭에 집중
      'updated_at': DateTime.now().toIso8601String(),
    };

    try {
      await client
          .from(SupabaseConfig.profilesTable)
          .upsert(profileData);
      print('Profile updated to Supabase');
    } catch (e) {
      print('Error updating profile to Supabase: $e');
    }
  }

  // 매칭 후보 찾기 (나와 다른 성별, 또는 전체)
  static Future<List<Map<String, dynamic>>> getPotentialMatches() async {
    final userId = currentUserId;
    if (userId == null) return [];

    try {
      // 내 프로필 가져오기 (성별 확인용)
      final myProfile = await client
          .from(SupabaseConfig.profilesTable)
          .select()
          .eq('id', userId)
          .single();
      
      final myGender = myProfile['gender'];
      final targetGender = myGender == '남성' ? '여성' : '남성'; // 이성 매칭 기본

      // 이미 매칭되었거나 요청 중인 사용자 제외 필요 (복잡하므로 일단 전체 목록 가져와서 필터링)
      // 실제 서비스에서는 RPC나 더 복잡한 쿼리 사용 권장
      final response = await client
          .from(SupabaseConfig.profilesTable)
          .select()
          .neq('id', userId)
          .eq('gender', targetGender)
          .limit(20);

      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching potential matches: $e');
      return [];
    }
  }

  // 매칭 요청 보내기
  static Future<void> requestMatch(String targetUserId) async {
    final userId = currentUserId;
    if (userId == null) return;

    try {
      await client.from(SupabaseConfig.matchesTable).insert({
        'user_id_1': userId,
        'user_id_2': targetUserId,
        'status': 'pending',
      });
    } catch (e) {
      print('Error requesting match: $e');
    }
  }

  // 내 매칭 목록 가져오기
  static Future<List<Map<String, dynamic>>> getMyMatches() async {
    final userId = currentUserId;
    if (userId == null) return [];

    try {
      final response = await client
          .from(SupabaseConfig.matchesTable)
          .select('''
            *,
            user_id_1:profiles!user_id_1(*),
            user_id_2:profiles!user_id_2(*)
          ''')
          .or('user_id_1.eq.$userId,user_id_2.eq.$userId');
      
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching matches: $e');
      return [];
    }
  }

  // 메시지 전송
  static Future<void> sendMessage(String matchId, String content) async {
    final userId = currentUserId;
    if (userId == null) return;

    try {
      await client.from(SupabaseConfig.messagesTable).insert({
        'match_id': matchId,
        'sender_id': userId,
        'content': content,
      });
    } catch (e) {
      print('Error sending message: $e');
    }
  }

  // 메시지 스트림 (실시간 채팅)
  static Stream<List<Map<String, dynamic>>> getMessagesStream(String matchId) {
    return client
        .from(SupabaseConfig.messagesTable)
        .stream(primaryKey: ['id'])
        .eq('match_id', matchId)
        .order('created_at')
        .map((event) => List<Map<String, dynamic>>.from(event));
  }
}
