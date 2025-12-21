import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../services/supabase_service.dart';
import '../../services/user_profile_service.dart';
import '../../services/language_service.dart';
import '../../config/app_colors.dart';

class MatchingScreen extends StatefulWidget {
  const MatchingScreen({super.key});

  @override
  State<MatchingScreen> createState() => _MatchingScreenState();
}

class _MatchingScreenState extends State<MatchingScreen> {
  List<Map<String, dynamic>> _potentialMatches = [];
  bool _isLoading = true;
  String? _errorMessage;
  bool _hasLoadedMatches = false;

  // 이전에 추천된 사용자 ID 목록 (갱신 시 제외용)
  final Set<String> _excludedUserIds = {};

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 첫 번째 빌드 후에만 매치 로드
    if (!_hasLoadedMatches) {
      _hasLoadedMatches = true;
      _loadMatches();
    }
  }

  Future<void> _loadMatches({bool excludePrevious = false}) async {
    // 현재 로케일 정보를 async 전에 가져오기
    final l10n = AppLocalizations.of(context);
    final languageService = Provider.of<LanguageService>(context, listen: false);
    final locale = languageService.currentLocale.languageCode;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // 로컬 프로필 가져오기
      final profileService = UserProfileService();
      final localProfile = profileService.currentProfile;

      // 내 프로필을 Supabase에 동기화 (없으면 등록)
      if (localProfile?.hasCompleteProfile == true) {
        await SupabaseService.syncLocalProfile();
      }

      // 갱신 시 현재 추천된 사용자들을 제외 목록에 추가
      if (excludePrevious) {
        for (final match in _potentialMatches) {
          final id = match['id'] as String?;
          if (id != null) {
            _excludedUserIds.add(id);
          }
        }
      }

      // 매칭 후보 조회 (제외 목록 전달)
      final matches = await SupabaseService.getPotentialMatches(
        localProfile: localProfile,
        l10n: l10n,
        locale: locale,
        excludeIds: excludePrevious ? _excludedUserIds.toList() : null,
      );

      if (mounted) {
        setState(() {
          _potentialMatches = matches;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  // 갱신 버튼용 - 이전 추천 사용자 제외
  Future<void> _refreshMatches() async {
    await _loadMatches(excludePrevious: true);
  }

  // 제외 목록 초기화하고 처음부터 다시 로드
  Future<void> _resetAndLoadMatches() async {
    _excludedUserIds.clear();
    await _loadMatches();
  }

  @override
  Widget build(BuildContext context) {
    final profileService = Provider.of<UserProfileService>(context);
    final hasProfile = profileService.currentProfile?.hasCompleteProfile ?? false;

    if (!hasProfile) {
      return _buildIncompleteProfileScreen(context);
    }

    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          l10n.destinyMatch,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: AppColors.surface,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshMatches,
            tooltip: '다른 추천 보기',
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildIncompleteProfileScreen(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          l10n.destinyMatch,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: AppColors.surface,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.person_outline,
                size: 80,
                color: AppColors.textSecondary,
              ),
              const SizedBox(height: 24),
              Text(
                l10n.completeProfileFirst,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                l10n.profileRequiredInfoMatching,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back),
                label: Text(l10n.goBack),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    final l10n = AppLocalizations.of(context)!;

    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(color: AppColors.primary),
            const SizedBox(height: 16),
            Text(
              l10n.searchingDestiny,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              l10n.errorOccurred,
              style: const TextStyle(color: AppColors.textPrimary, fontSize: 18),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _loadMatches,
              child: Text(l10n.retry),
            ),
          ],
        ),
      );
    }

    if (_potentialMatches.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 64, color: AppColors.textSecondary),
            const SizedBox(height: 16),
            Text(
              l10n.noMatchesFound,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.tryAgainLater,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _refreshMatches,
      child: ListView.builder(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: 16 + MediaQuery.of(context).padding.bottom + 20,
        ),
        itemCount: _potentialMatches.length,
        itemBuilder: (context, index) {
          final match = _potentialMatches[index];
          return _buildMatchCard(match, index);
        },
      ),
    );
  }

  Widget _buildMatchCard(Map<String, dynamic> match, int index) {
    final l10n = AppLocalizations.of(context)!;
    final compatibility = match['compatibility'] as Map<String, dynamic>?;
    final totalScore = compatibility?['totalScore'] ?? 0;
    final zodiacScore = compatibility?['zodiacScore'] ?? 0;
    final chineseZodiacScore = compatibility?['chineseZodiacScore'] ?? 0;
    final sajuScore = compatibility?['sajuScore'] ?? 0;
    final ageScore = compatibility?['ageScore'] ?? 0;
    final grade = _getLocalizedGrade(l10n, totalScore);

    // 성별
    final genderRaw = match['gender'] as String? ?? '';
    final genderIcon = (genderRaw == '남성' || genderRaw == '남자') ? '♂' : ((genderRaw == '여성' || genderRaw == '여자') ? '♀' : '');
    final gender = _getLocalizedGenderFromRaw(l10n, genderRaw);

    // 생년 추출
    String birthYear = '';
    if (match['birth_date'] != null) {
      final dateStr = match['birth_date'] as String;
      if (dateStr.length >= 4) {
        birthYear = l10n.bornInYear(dateStr.substring(0, 4));
      }
    }

    // 띠와 별자리 계산
    final profile = SupabaseService.mapToUserProfile(match);
    final languageService = Provider.of<LanguageService>(context, listen: false);
    final isKorean = languageService.currentLocale.languageCode == 'ko';
    final zodiacSign = isKorean ? (profile.zodiacSign ?? '') : (profile.zodiacSignEnglish ?? '');
    final chineseZodiacBase = isKorean ? (profile.chineseZodiac ?? '') : (profile.chineseZodiacEnglish ?? '');
    final chineseZodiac = chineseZodiacBase.isNotEmpty
        ? (isKorean ? '$chineseZodiacBase${l10n.chineseZodiacSuffix}' : chineseZodiacBase)
        : '';

    // 국가 정보
    final countryRaw = match['country'] as String? ?? '';
    final country = countryRaw.isNotEmpty ? _getLocalizedCountry(l10n, countryRaw) : '';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.surface,
            AppColors.surface.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _getScoreColor(totalScore).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // 상단: 순위 배지 + 이름 + 궁합 점수
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // 순위 배지
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: _getRankColor(index),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // 이름 및 기본 정보
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            match['name'] ?? 'Unknown',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          if (genderIcon.isNotEmpty) ...[
                            const SizedBox(width: 6),
                            Text(
                              genderIcon,
                              style: TextStyle(
                                fontSize: 16,
                                color: genderIcon == '♂' ? Colors.blue : Colors.pink,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        [gender, birthYear, chineseZodiac, zodiacSign, country]
                            .where((s) => s.isNotEmpty)
                            .join(' \u00b7 '),
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // 궁합 점수
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: _getScoreColor(totalScore),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        l10n.points(totalScore),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      grade,
                      style: TextStyle(
                        fontSize: 12,
                        color: _getScoreColor(totalScore),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // 구분선
          Divider(height: 1, color: Colors.white.withOpacity(0.1)),
          // 세부 점수
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildScoreRow(l10n.zodiacCompatibility, zodiacScore, 25, Icons.stars),
                const SizedBox(height: 8),
                _buildScoreRow(l10n.chineseZodiacCompatibility, chineseZodiacScore, 25, Icons.pets),
                const SizedBox(height: 8),
                _buildScoreRow(l10n.sajuCompatibility, sajuScore, 30, Icons.auto_awesome),
                const SizedBox(height: 8),
                _buildScoreRow(l10n.ageCompatibility, ageScore, 20, Icons.cake),
              ],
            ),
          ),
          // 버튼 영역
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Row(
              children: [
                // 자세히 보기 버튼
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showCompatibilityDetail(match, compatibility),
                    icon: const Icon(Icons.info_outline, size: 18),
                    label: Text(l10n.compatibilityAnalysis),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.textPrimary,
                      side: BorderSide(color: Colors.white.withOpacity(0.3)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // 매칭 요청 버튼
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _requestMatch(match),
                    icon: const Icon(Icons.favorite, size: 18),
                    label: Text(l10n.matchRequest),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreRow(String label, int score, int maxScore, IconData icon) {
    final percentage = score / maxScore;

    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: 8),
        SizedBox(
          width: 75,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percentage,
              backgroundColor: Colors.white.withOpacity(0.1),
              valueColor: AlwaysStoppedAnimation<Color>(
                _getProgressColor(percentage),
              ),
              minHeight: 8,
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 45,
          child: Text(
            '$score/$maxScore',
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Color _getScoreColor(int score) {
    if (score >= 85) return Colors.pink;
    if (score >= 70) return Colors.purple;
    if (score >= 50) return Colors.blue;
    if (score >= 30) return Colors.orange;
    return Colors.grey;
  }

  Color _getRankColor(int index) {
    switch (index) {
      case 0:
        return Colors.amber;
      case 1:
        return Colors.grey.shade400;
      case 2:
        return Colors.brown.shade400;
      default:
        return AppColors.primary;
    }
  }

  Color _getProgressColor(double percentage) {
    if (percentage >= 0.8) return Colors.pink;
    if (percentage >= 0.6) return Colors.purple;
    if (percentage >= 0.4) return Colors.blue;
    return Colors.grey;
  }

  /// 궁합 상세 정보 바텀시트 표시
  void _showCompatibilityDetail(Map<String, dynamic> match, Map<String, dynamic>? compatibility) {
    final l10n = AppLocalizations.of(context)!;
    final name = match['name'] ?? 'Unknown';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) => Container(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              // 핸들 바
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // 헤더
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    const Icon(Icons.auto_awesome, color: AppColors.primary, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.compatibilityAnalysisFor(name),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l10n.sajuBasedCompatibility,
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: AppColors.textSecondary),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: Colors.white.withOpacity(0.1)),
              // 내용
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: EdgeInsets.only(
                    left: 20,
                    right: 20,
                    top: 20,
                    bottom: 20 + MediaQuery.of(context).padding.bottom,
                  ),
                  children: [
                    // 총점 카드
                    _buildTotalScoreCard(compatibility),
                    const SizedBox(height: 20),
                    // 별자리 궁합
                    _buildDetailSection(
                      icon: Icons.stars,
                      title: l10n.zodiacCompatibilityTitle,
                      detail: compatibility?['zodiacDetail'],
                      score: compatibility?['zodiacScore'] ?? 0,
                      maxScore: 25,
                    ),
                    const SizedBox(height: 16),
                    // 띠 궁합
                    _buildDetailSection(
                      icon: Icons.pets,
                      title: l10n.chineseZodiacCompatibilityTitle,
                      detail: compatibility?['chineseZodiacDetail'],
                      score: compatibility?['chineseZodiacScore'] ?? 0,
                      maxScore: 25,
                    ),
                    const SizedBox(height: 16),
                    // 사주 궁합 (확장형)
                    _buildSajuDetailSection(compatibility?['sajuDetail'], compatibility?['sajuScore'] ?? 0),
                    const SizedBox(height: 16),
                    // 나이 궁합
                    _buildDetailSection(
                      icon: Icons.cake,
                      title: l10n.ageCompatibilityTitle,
                      detail: compatibility?['ageDetail'],
                      score: compatibility?['ageScore'] ?? 0,
                      maxScore: 20,
                    ),
                    const SizedBox(height: 24),
                    // 종합 조언
                    _buildAdviceCard(compatibility),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 총점 카드
  Widget _buildTotalScoreCard(Map<String, dynamic>? compatibility) {
    final l10n = AppLocalizations.of(context)!;
    final totalScore = compatibility?['totalScore'] ?? 0;
    final grade = _getLocalizedGrade(l10n, totalScore);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _getScoreColor(totalScore).withOpacity(0.3),
            _getScoreColor(totalScore).withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _getScoreColor(totalScore).withOpacity(0.5),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // 점수 원형
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: _getScoreColor(totalScore),
                width: 3,
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$totalScore',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: _getScoreColor(totalScore),
                      height: 1.0,
                    ),
                  ),
                  Text(
                    '/ 100',
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppColors.textSecondary,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          // 등급 및 설명
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getScoreColor(totalScore),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    grade,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _getGradeDescription(l10n, totalScore),
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 상세 섹션 위젯
  Widget _buildDetailSection({
    required IconData icon,
    required String title,
    required Map<String, dynamic>? detail,
    required int score,
    required int maxScore,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final isPositive = detail?['isPositive'] ?? true;
    final relationship = detail?['relationship'] ?? l10n.analyzing;
    final description = detail?['description'] ?? l10n.loadingDetailInfo;
    final myValue = detail?['myValue'] ?? '-';
    final partnerValue = detail?['partnerValue'] ?? '-';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isPositive ? Colors.green.withOpacity(0.3) : Colors.orange.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 헤더
          Row(
            children: [
              Icon(icon, color: isPositive ? Colors.green : Colors.orange, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: isPositive ? Colors.green.withOpacity(0.2) : Colors.orange.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  l10n.scoreOutOf(score, maxScore),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: isPositive ? Colors.green : Colors.orange,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // 비교 정보
          Row(
            children: [
              Expanded(
                child: _buildCompareItem(l10n.me, myValue),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Icon(
                  isPositive ? Icons.favorite : Icons.compare_arrows,
                  color: isPositive ? Colors.pink : AppColors.textSecondary,
                  size: 20,
                ),
              ),
              Expanded(
                child: _buildCompareItem(l10n.partner, partnerValue),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // 관계
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: isPositive ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isPositive ? Icons.check_circle : Icons.info_outline,
                  size: 14,
                  color: isPositive ? Colors.green : Colors.orange,
                ),
                const SizedBox(width: 6),
                Text(
                  relationship,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isPositive ? Colors.green : Colors.orange,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // 설명
          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  /// 비교 아이템 위젯
  Widget _buildCompareItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  /// 사주 상세 섹션
  Widget _buildSajuDetailSection(Map<String, dynamic>? sajuDetail, int totalScore) {
    final l10n = AppLocalizations.of(context)!;
    final overallDescription = sajuDetail?['overallDescription'] ?? l10n.analyzingSajuInfo;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 헤더
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                l10n.sajuFourPillars,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  l10n.scoreOutOf(totalScore, 30),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // 종합 설명
          Text(
            overallDescription,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          // 사주 기둥별 분석
          _buildPillarDetail(l10n.dayPillar, sajuDetail?['dayPillar'], l10n.spouseDestiny),
          const SizedBox(height: 8),
          _buildPillarDetail(l10n.yearPillar, sajuDetail?['yearPillar'], l10n.ancestorDestiny),
          const SizedBox(height: 8),
          _buildPillarDetail(l10n.monthPillar, sajuDetail?['monthPillar'], l10n.parentDestiny),
          const SizedBox(height: 8),
          _buildPillarDetail(l10n.hourPillar, sajuDetail?['hourPillar'], l10n.childDestiny),
        ],
      ),
    );
  }

  /// 사주 기둥 상세 위젯
  Widget _buildPillarDetail(String title, Map<String, dynamic>? pillar, String meaning) {
    final l10n = AppLocalizations.of(context)!;
    final languageService = Provider.of<LanguageService>(context, listen: false);
    final locale = languageService.currentLocale.languageCode;

    final myPillarRaw = pillar?['myPillar'] ?? '-';
    final partnerPillarRaw = pillar?['partnerPillar'] ?? '-';
    final myPillar = _getLocalizedPillar(myPillarRaw, locale);
    final partnerPillar = _getLocalizedPillar(partnerPillarRaw, locale);
    final stemRelation = pillar?['stemRelation'] ?? l10n.analyzing;
    final branchRelation = pillar?['branchRelation'] ?? l10n.analyzing;
    final isPositive = pillar?['isPositive'] ?? true;
    final score = pillar?['score'] ?? 0;
    final maxScore = pillar?['maxScore'] ?? 1;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isPositive ? Icons.check_circle_outline : Icons.warning_amber_rounded,
                size: 16,
                color: isPositive ? Colors.green : Colors.orange,
              ),
              const SizedBox(width: 6),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                ' ($meaning)',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
              const Spacer(),
              Text(
                '$score/$maxScore',
                style: TextStyle(
                  fontSize: 11,
                  color: isPositive ? Colors.green : Colors.orange,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Text(
                      '${l10n.me}: ',
                      style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                    ),
                    Text(
                      myPillar,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.compare_arrows, size: 14, color: AppColors.textSecondary),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '${l10n.partner}: ',
                      style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                    ),
                    Text(
                      partnerPillar,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            children: [
              _buildRelationChip('${l10n.heavenlyStem}: $stemRelation', isPositive),
              _buildRelationChip('${l10n.earthlyBranch}: $branchRelation', isPositive),
            ],
          ),
        ],
      ),
    );
  }

  /// 관계 칩 위젯
  Widget _buildRelationChip(String text, bool isPositive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }

  /// 종합 조언 카드
  Widget _buildAdviceCard(Map<String, dynamic>? compatibility) {
    final l10n = AppLocalizations.of(context)!;
    final totalScore = compatibility?['totalScore'] ?? 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.purple.withOpacity(0.2),
            Colors.pink.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb_outline, color: Colors.amber, size: 20),
              const SizedBox(width: 8),
              Text(
                l10n.totalAdvice,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _getAdviceText(l10n, totalScore),
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  /// 지역화된 등급 반환
  String _getLocalizedGrade(AppLocalizations l10n, int score) {
    if (score >= 85) return l10n.perfectMatch;
    if (score >= 70) return l10n.goodMatch;
    if (score >= 50) return l10n.averageMatch;
    if (score >= 30) return l10n.needsEffort;
    return l10n.notCompatible;
  }

  /// 성별 지역화 반환
  String _getLocalizedGenderFromRaw(AppLocalizations l10n, String genderRaw) {
    if (genderRaw == '남성' || genderRaw == '남자') return l10n.genderMale;
    if (genderRaw == '여성' || genderRaw == '여자') return l10n.genderFemale;
    return genderRaw;
  }

  /// 국가 지역화 반환
  String _getLocalizedCountry(AppLocalizations l10n, String countryRaw) {
    switch (countryRaw) {
      case '대한민국': return l10n.countrySouthKorea;
      case '미국': return l10n.countryUSA;
      case '중국': return l10n.countryChina;
      case '일본': return l10n.countryJapan;
      case '영국': return l10n.countryUK;
      case '프랑스': return l10n.countryFrance;
      case '독일': return l10n.countryGermany;
      case '캐나다': return l10n.countryCanada;
      case '호주': return l10n.countryAustralia;
      case '대만': return l10n.countryTaiwan;
      case '홍콩': return l10n.countryHongKong;
      case '싱가포르': return l10n.countrySingapore;
      case '태국': return l10n.countryThailand;
      case '베트남': return l10n.countryVietnam;
      case '기타': return l10n.countryOther;
      default: return countryRaw;
    }
  }

  /// 등급 설명 반환
  String _getGradeDescription(AppLocalizations l10n, int score) {
    if (score >= 85) return l10n.gradeDescriptionPerfect;
    if (score >= 70) return l10n.gradeDescriptionGood;
    if (score >= 50) return l10n.gradeDescriptionAverage;
    if (score >= 30) return l10n.gradeDescriptionChallenge;
    return l10n.gradeDescriptionDifficult;
  }

  /// 조언 텍스트 반환
  String _getAdviceText(AppLocalizations l10n, int score) {
    if (score >= 85) {
      return l10n.advicePerfect;
    } else if (score >= 70) {
      return l10n.adviceGood;
    } else if (score >= 50) {
      return l10n.adviceAverage;
    } else if (score >= 30) {
      return l10n.adviceChallenge;
    } else {
      return l10n.adviceDifficult;
    }
  }

  /// 사주 기둥 지역화 (한글 -> 현재 로케일)
  String _getLocalizedPillar(String koreanPillar, String locale) {
    if (koreanPillar.isEmpty || koreanPillar == '-' || koreanPillar == '정보 없음') {
      return koreanPillar;
    }

    // 천간 (10개)
    const heavenlyStemsKo = ['갑', '을', '병', '정', '무', '기', '경', '신', '임', '계'];
    const heavenlyStemsEn = ['Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui'];
    const heavenlyStemsZh = ['甲', '乙', '丙', '丁', '戊', '己', '庚', '辛', '壬', '癸'];

    // 지지 (12개)
    const earthlyBranchesKo = ['자', '축', '인', '묘', '진', '사', '오', '미', '신', '유', '술', '해'];
    const earthlyBranchesEn = ['Zi', 'Chou', 'Yin', 'Mao', 'Chen', 'Si', 'Wu', 'Wei', 'Shen', 'You', 'Xu', 'Hai'];
    const earthlyBranchesZh = ['子', '丑', '寅', '卯', '辰', '巳', '午', '未', '申', '酉', '戌', '亥'];

    // 이미 한국어가 아닌 경우 그대로 반환
    if (locale == 'ko') return koreanPillar;

    // 천간과 지지 분리
    if (koreanPillar.length < 2) return koreanPillar;

    final stem = koreanPillar[0];
    final branch = koreanPillar[1];

    final stemIndex = heavenlyStemsKo.indexOf(stem);
    final branchIndex = earthlyBranchesKo.indexOf(branch);

    if (stemIndex == -1 || branchIndex == -1) return koreanPillar;

    String localizedStem;
    String localizedBranch;
    String separator = '';

    if (locale == 'en') {
      localizedStem = heavenlyStemsEn[stemIndex];
      localizedBranch = earthlyBranchesEn[branchIndex];
      separator = '-';
    } else if (locale == 'zh') {
      localizedStem = heavenlyStemsZh[stemIndex];
      localizedBranch = earthlyBranchesZh[branchIndex];
    } else {
      return koreanPillar;
    }

    return '$localizedStem$separator$localizedBranch';
  }

  Future<void> _requestMatch(Map<String, dynamic> match) async {
    final l10n = AppLocalizations.of(context)!;
    final matchId = match['id'];
    if (matchId == null) return;

    try {
      await SupabaseService.requestMatch(matchId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 8),
                Text(l10n.matchRequestSent(match['name'] ?? '')),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.matchRequestFailed),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
