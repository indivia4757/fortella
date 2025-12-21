import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../services/supabase_service.dart';
import '../../config/app_colors.dart';
import 'user_profile_detail_screen.dart';

class MatchRequestsScreen extends StatefulWidget {
  const MatchRequestsScreen({super.key});

  @override
  State<MatchRequestsScreen> createState() => _MatchRequestsScreenState();
}

class _MatchRequestsScreenState extends State<MatchRequestsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Map<String, dynamic>> _incomingRequests = [];
  List<Map<String, dynamic>> _acceptedNotifications = [];
  bool _isLoadingIncoming = true;
  bool _isLoadingAccepted = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    await Future.wait([
      _loadIncomingRequests(),
      _loadAcceptedNotifications(),
    ]);
  }

  Future<void> _loadIncomingRequests() async {
    setState(() => _isLoadingIncoming = true);

    final requests = await SupabaseService.getIncomingMatchRequests();

    if (mounted) {
      setState(() {
        _incomingRequests = requests;
        _isLoadingIncoming = false;
      });
    }
  }

  Future<void> _loadAcceptedNotifications() async {
    setState(() => _isLoadingAccepted = true);

    final notifications = await SupabaseService.getAcceptedMatchNotifications();

    if (mounted) {
      setState(() {
        _acceptedNotifications = notifications;
        _isLoadingAccepted = false;
      });
    }
  }

  Future<void> _handleAccept(String matchId, String name) async {
    final l10n = AppLocalizations.of(context)!;
    final success = await SupabaseService.acceptMatchRequest(matchId);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? l10n.matchAccepted : l10n.matchActionFailed),
          backgroundColor: success ? Colors.green : Colors.red,
        ),
      );
      if (success) {
        _loadData();
      }
    }
  }

  Future<void> _handleReject(String matchId) async {
    final l10n = AppLocalizations.of(context)!;
    final success = await SupabaseService.rejectMatchRequest(matchId);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? l10n.matchRejected : l10n.matchActionFailed),
          backgroundColor: success ? Colors.orange : Colors.red,
        ),
      );
      if (success) {
        _loadIncomingRequests();
      }
    }
  }

  // 테스트용 매칭 요청 생성
  Future<void> _createTestRequest() async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('테스트 매칭 요청 생성 중...'),
        duration: Duration(seconds: 1),
      ),
    );

    final success = await SupabaseService.createTestMatchRequest();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? '테스트 요청이 생성되었습니다' : '테스트 요청 생성 실패'),
          backgroundColor: success ? Colors.green : Colors.red,
        ),
      );
      if (success) {
        _loadData();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l10n.matchRequests),
        backgroundColor: Colors.transparent,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.primary,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          tabs: [
            Tab(
              icon: const Icon(Icons.inbox),
              text: l10n.incomingRequests,
            ),
            Tab(
              icon: const Icon(Icons.check_circle),
              text: l10n.acceptedNotifications,
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // 받은 요청 탭
          _buildIncomingRequestsTab(l10n),
          // 수락 알림 탭
          _buildAcceptedNotificationsTab(l10n),
        ],
      ),
      // 테스트용 FAB - 디버그 모드에서만 표시
      floatingActionButton: kDebugMode
          ? FloatingActionButton(
              onPressed: _createTestRequest,
              backgroundColor: Colors.deepOrange,
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
    );
  }

  Widget _buildIncomingRequestsTab(AppLocalizations l10n) {
    if (_isLoadingIncoming) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_incomingRequests.isEmpty) {
      return _buildEmptyState(l10n.noMatchRequests, Icons.inbox_outlined);
    }

    return RefreshIndicator(
      onRefresh: _loadIncomingRequests,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _incomingRequests.length,
        itemBuilder: (context, index) {
          return _buildIncomingRequestCard(_incomingRequests[index], l10n);
        },
      ),
    );
  }

  Widget _buildAcceptedNotificationsTab(AppLocalizations l10n) {
    if (_isLoadingAccepted) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_acceptedNotifications.isEmpty) {
      return _buildEmptyState(l10n.noAcceptedMatches, Icons.check_circle_outline);
    }

    return RefreshIndicator(
      onRefresh: _loadAcceptedNotifications,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _acceptedNotifications.length,
        itemBuilder: (context, index) {
          return _buildAcceptedNotificationCard(_acceptedNotifications[index], l10n);
        },
      ),
    );
  }

  Widget _buildEmptyState(String message, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 80,
            color: AppColors.textSecondary.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIncomingRequestCard(Map<String, dynamic> request, AppLocalizations l10n) {
    final requester = request['requester'] as Map<String, dynamic>?;
    final name = requester?['name'] ?? 'Unknown';
    final gender = requester?['gender'] ?? '';
    final birthDate = requester?['birth_date'] as String?;
    final matchId = request['id'] as String?;
    final createdAt = request['created_at'] as String?;

    String birthYear = '';
    if (birthDate != null && birthDate.length >= 4) {
      birthYear = '${birthDate.substring(0, 4)}${l10n.bornYear}';
    }

    // 성별 지역화
    String genderDisplay = gender;
    if (gender == '남성' || gender == '남자') {
      genderDisplay = l10n.genderMale;
    } else if (gender == '여성' || gender == '여자') {
      genderDisplay = l10n.genderFemale;
    }

    // 요청 시간 포맷
    String requestTime = _formatDateTime(createdAt);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => UserProfileDetailScreen(
                profileData: requester ?? {},
                matchId: matchId,
              ),
            ),
          ).then((_) => _loadData());
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildAvatar(name, gender),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildNameRow(name, gender),
                        const SizedBox(height: 4),
                        Text(
                          [genderDisplay, birthYear].where((s) => s.isNotEmpty).join(' · '),
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        if (requestTime.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            '${l10n.requestedAt}: $requestTime',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.textSecondary.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // 버튼들
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: matchId != null ? () => _handleReject(matchId) : null,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.orange,
                        side: const BorderSide(color: Colors.orange),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(l10n.rejectMatch),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: matchId != null ? () => _handleAccept(matchId, name) : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(l10n.acceptMatch),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAcceptedNotificationCard(Map<String, dynamic> notification, AppLocalizations l10n) {
    final accepter = notification['accepter'] as Map<String, dynamic>?;
    final name = accepter?['name'] ?? 'Unknown';
    final gender = accepter?['gender'] ?? '';
    final birthDate = accepter?['birth_date'] as String?;
    final createdAt = notification['created_at'] as String?;

    String birthYear = '';
    if (birthDate != null && birthDate.length >= 4) {
      birthYear = '${birthDate.substring(0, 4)}${l10n.bornYear}';
    }

    // 성별 지역화
    String genderDisplay = gender;
    if (gender == '남성' || gender == '남자') {
      genderDisplay = l10n.genderMale;
    } else if (gender == '여성' || gender == '여자') {
      genderDisplay = l10n.genderFemale;
    }

    // 수락 시간 포맷
    String acceptedTime = _formatDateTime(createdAt);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: Colors.green.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => UserProfileDetailScreen(
                profileData: accepter ?? {},
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              _buildAvatar(name, gender),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 수락 알림 배지
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      margin: const EdgeInsets.only(bottom: 6),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        l10n.matchAccepted,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    _buildNameRow(name, gender),
                    const SizedBox(height: 4),
                    Text(
                      [genderDisplay, birthYear].where((s) => s.isNotEmpty).join(' · '),
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    if (acceptedTime.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        '${l10n.acceptedAt}: $acceptedTime',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.textSecondary.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar(String name, String gender) {
    return CircleAvatar(
      radius: 28,
      backgroundColor: AppColors.primary.withValues(alpha: 0.2),
      child: Text(
        name.isNotEmpty ? name[0].toUpperCase() : '?',
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildNameRow(String name, String gender) {
    return Row(
      children: [
        Text(
          name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        if (gender.isNotEmpty) ...[
          const SizedBox(width: 6),
          Text(
            (gender == '남성' || gender == '남자') ? '♂' : '♀',
            style: TextStyle(
              fontSize: 16,
              color: (gender == '남성' || gender == '남자') ? Colors.blue : Colors.pink,
            ),
          ),
        ],
      ],
    );
  }

  String _formatDateTime(String? dateTimeStr) {
    if (dateTimeStr == null) return '';
    final dateTime = DateTime.tryParse(dateTimeStr);
    if (dateTime == null) return '';
    final localTime = dateTime.toLocal();
    return '${localTime.year}/${localTime.month}/${localTime.day} ${localTime.hour}:${localTime.minute.toString().padLeft(2, '0')}';
  }
}
