import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';
import '../l10n/app_localizations.dart';
import 'user_profile_service.dart';
import 'compatibility_service.dart';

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

  // 로컬 프로필을 Supabase에 동기화 (없으면 삽입, 있으면 업데이트)
  static Future<bool> syncLocalProfile() async {
    try {
      final localProfile = UserProfileService().currentProfile;
      if (localProfile == null || !localProfile.hasCompleteProfile) {
        print('No complete local profile to sync');
        return false;
      }

      final userId = currentUserId;
      // userId가 없어도 새 UUID로 등록
      final finalUserId = userId ?? _generateUuid();

      // 기존 프로필 확인 (이름과 생년월일로 중복 체크)
      final existing = await client
          .from(SupabaseConfig.profilesTable)
          .select('id')
          .eq('name', localProfile.name ?? '')
          .eq('birth_date', localProfile.birthDate?.toIso8601String().split('T')[0] ?? '')
          .maybeSingle();

      if (existing != null) {
        print('Profile already exists in Supabase');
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

      print('Local profile synced to Supabase');
      return true;
    } catch (e) {
      print('Error syncing local profile: $e');
      return false;
    }
  }

  // UUID 생성 헬퍼
  static String _generateUuid() {
    final random = DateTime.now().millisecondsSinceEpoch;
    return 'local-$random-${random.hashCode.abs()}';
  }

  // 성별 정규화 헬퍼 (남자/남성 -> 남성, 여자/여성 -> 여성)
  static String _normalizeGender(String gender) {
    final lowerGender = gender.toLowerCase();
    if (gender == '남자' || gender == '남성' || lowerGender == 'male' || lowerGender == 'm') {
      return '남성';
    } else if (gender == '여자' || gender == '여성' || lowerGender == 'female' || lowerGender == 'f') {
      return '여성';
    }
    return gender;
  }

  // 매칭 후보 찾기 (궁합 점수 기반 정렬)
  // localProfile: 로컬에 저장된 사용자 프로필 (Supabase에 없어도 매칭 가능)
  // l10n: 다국어 지원을 위한 AppLocalizations
  // locale: 현재 로케일 (기본값: 'ko')
  static Future<List<Map<String, dynamic>>> getPotentialMatches({
    UserProfile? localProfile,
    AppLocalizations? l10n,
    String locale = 'ko',
    List<String>? excludeIds,
  }) async {
    try {
      // 로컬 프로필 사용 (Supabase에 등록 안 되어도 매칭 가능)
      final myProfile = localProfile ?? UserProfileService().currentProfile;
      if (myProfile == null) {
        print('No local profile found');
        return [];
      }

      final myGender = myProfile.gender;
      if (myGender == null) {
        print('No gender in profile');
        return [];
      }

      // 성별 정규화 (남자/남성 -> 남성, 여자/여성 -> 여성)
      final normalizedMyGender = _normalizeGender(myGender);
      // 데이터베이스에 '남자'/'남성', '여자'/'여성' 두 형식이 모두 있을 수 있음
      final targetGenders = normalizedMyGender == '남성'
          ? ['여성', '여자']
          : ['남성', '남자'];

      print('My gender: $myGender (normalized: $normalizedMyGender), Target genders: $targetGenders');
      if (excludeIds != null && excludeIds.isNotEmpty) {
        print('Excluding ${excludeIds.length} previously shown users');
      }

      // 이성 후보 조회 (두 가지 성별 형식 모두 검색)
      var query = client
          .from(SupabaseConfig.profilesTable)
          .select()
          .inFilter('gender', targetGenders);

      // 제외할 사용자 ID 필터링
      if (excludeIds != null && excludeIds.isNotEmpty) {
        // Supabase에서 not in 조건 사용
        for (final id in excludeIds) {
          query = query.neq('id', id);
        }
      }

      final response = await query.limit(50);

      final candidates = List<Map<String, dynamic>>.from(response);

      if (candidates.isEmpty) {
        print('No candidates found for genders: $targetGenders');
        return [];
      }

      // 각 후보와 궁합 점수 계산
      final scoredCandidates = candidates.map((candidateData) {
        final candidateProfile = mapToUserProfile(candidateData);
        final compatibility = CompatibilityService.calculateOverallScore(
          myProfile,
          candidateProfile,
          l10n: l10n,
          locale: locale,
        );

        return {
          ...candidateData,
          'compatibility': compatibility.toJson(),
          'compatibility_score': compatibility.totalScore,
        };
      }).toList();

      // 궁합 점수 높은 순으로 정렬
      scoredCandidates.sort((a, b) =>
          (b['compatibility_score'] as int).compareTo(a['compatibility_score'] as int));

      // 상위 3명 반환
      return scoredCandidates.take(3).toList();
    } catch (e) {
      print('Error fetching potential matches: $e');
      return [];
    }
  }

  // Supabase 데이터를 UserProfile로 변환
  static UserProfile mapToUserProfile(Map<String, dynamic> data) {
    DateTime? birthDate;
    if (data['birth_date'] != null) {
      birthDate = DateTime.tryParse(data['birth_date']);
    }

    TimeOfDay? birthTime;
    if (data['birth_time'] != null) {
      // "12시 30분" 또는 "12:30 PM" 형식 파싱
      final timeStr = data['birth_time'] as String;
      final hourMatch = RegExp(r'(\d+)').firstMatch(timeStr);
      if (hourMatch != null) {
        final hour = int.tryParse(hourMatch.group(1) ?? '12') ?? 12;
        final minMatch = RegExp(r'(\d+)분|:(\d+)').firstMatch(timeStr);
        final minute = minMatch != null
            ? int.tryParse(minMatch.group(1) ?? minMatch.group(2) ?? '0') ?? 0
            : 0;
        birthTime = TimeOfDay(hour: hour, minute: minute);
      }
    }

    return UserProfile(
      name: data['name'],
      birthDate: birthDate,
      birthTime: birthTime,
      gender: data['gender'],
      country: data['country'],
    );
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

  // 나에게 온 매칭 요청 가져오기 (pending 상태)
  static Future<List<Map<String, dynamic>>> getIncomingMatchRequests() async {
    final userId = currentUserId;
    if (userId == null) return [];

    try {
      final response = await client
          .from(SupabaseConfig.matchesTable)
          .select('''
            *,
            requester:profiles!user_id_1(*)
          ''')
          .eq('user_id_2', userId)
          .eq('status', 'pending')
          .order('created_at', ascending: false);

      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching incoming match requests: $e');
      return [];
    }
  }

  // 매칭 요청 수락
  static Future<bool> acceptMatchRequest(String matchId) async {
    try {
      await client
          .from(SupabaseConfig.matchesTable)
          .update({'status': 'accepted'})
          .eq('id', matchId);
      return true;
    } catch (e) {
      print('Error accepting match request: $e');
      return false;
    }
  }

  // 매칭 요청 거절
  static Future<bool> rejectMatchRequest(String matchId) async {
    try {
      await client
          .from(SupabaseConfig.matchesTable)
          .update({'status': 'rejected'})
          .eq('id', matchId);
      return true;
    } catch (e) {
      print('Error rejecting match request: $e');
      return false;
    }
  }

  // 내가 보낸 요청 중 수락된 매칭 알림 가져오기
  static Future<List<Map<String, dynamic>>> getAcceptedMatchNotifications() async {
    final userId = currentUserId;
    if (userId == null) return [];

    try {
      final response = await client
          .from(SupabaseConfig.matchesTable)
          .select('''
            *,
            accepter:profiles!user_id_2(*)
          ''')
          .eq('user_id_1', userId)
          .eq('status', 'accepted')
          .order('created_at', ascending: false);

      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching accepted match notifications: $e');
      return [];
    }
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
      print('Error fetching user profile: $e');
      return null;
    }
  }

  // [테스트용] 테스트 매칭 요청 생성
  static Future<bool> createTestMatchRequest() async {
    final userId = currentUserId;
    if (userId == null) {
      print('createTestMatchRequest: No current user');
      return false;
    }

    try {
      // 다른 사용자 중 하나를 랜덤으로 선택 (현재 사용자 제외)
      final otherUsers = await client
          .from(SupabaseConfig.profilesTable)
          .select()
          .neq('id', userId)
          .limit(5);

      if (otherUsers.isEmpty) {
        print('createTestMatchRequest: No other users found');
        // 다른 사용자가 없으면 테스트 프로필 생성
        final testUserId = 'test-user-${DateTime.now().millisecondsSinceEpoch}';
        await client.from(SupabaseConfig.profilesTable).insert({
          'id': testUserId,
          'name': '테스트 사용자',
          'gender': '남성',
          'birth_date': '1995-05-15',
          'country': '대한민국',
        });

        // 테스트 매칭 요청 생성
        await client.from(SupabaseConfig.matchesTable).insert({
          'user_id_1': testUserId,
          'user_id_2': userId,
          'status': 'pending',
        });
      } else {
        // 기존 사용자로 테스트 매칭 요청 생성
        final randomUser = otherUsers[0] as Map<String, dynamic>;
        final requesterId = randomUser['id'] as String;

        // 이미 있는 요청인지 확인
        final existing = await client
            .from(SupabaseConfig.matchesTable)
            .select()
            .eq('user_id_1', requesterId)
            .eq('user_id_2', userId)
            .eq('status', 'pending')
            .maybeSingle();

        if (existing != null) {
          print('createTestMatchRequest: Request already exists');
          return true;
        }

        await client.from(SupabaseConfig.matchesTable).insert({
          'user_id_1': requesterId,
          'user_id_2': userId,
          'status': 'pending',
        });
      }

      print('createTestMatchRequest: Test match request created');
      return true;
    } catch (e) {
      print('Error creating test match request: $e');
      return false;
    }
  }
}
