import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../services/supabase_service.dart';
import '../../services/user_profile_service.dart';
import '../../services/language_service.dart';
import '../../services/compatibility_service.dart';
import '../../config/app_colors.dart';

class UserProfileDetailScreen extends StatefulWidget {
  final Map<String, dynamic> profileData;
  final String? matchId;

  const UserProfileDetailScreen({
    super.key,
    required this.profileData,
    this.matchId,
  });

  @override
  State<UserProfileDetailScreen> createState() => _UserProfileDetailScreenState();
}

class _UserProfileDetailScreenState extends State<UserProfileDetailScreen> {
  CompatibilityResult? _compatibility;
  bool _isCalculating = true;

  @override
  void initState() {
    super.initState();
    // context를 사용하는 작업은 첫 프레임 이후에 실행
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _calculateCompatibility();
    });
  }

  Future<void> _calculateCompatibility() async {
    if (!mounted) return;

    final profileService = UserProfileService();
    final myProfile = profileService.currentProfile;
    final partnerProfile = SupabaseService.mapToUserProfile(widget.profileData);

    if (myProfile != null) {
      final languageService = Provider.of<LanguageService>(context, listen: false);
      final locale = languageService.currentLocale.languageCode;
      final l10n = AppLocalizations.of(context);

      final result = CompatibilityService.calculateOverallScore(
        myProfile,
        partnerProfile,
        l10n: l10n,
        locale: locale,
      );

      if (mounted) {
        setState(() {
          _compatibility = result;
          _isCalculating = false;
        });
      }
    } else {
      if (mounted) {
        setState(() => _isCalculating = false);
      }
    }
  }

  Future<void> _handleAccept() async {
    if (widget.matchId == null) return;

    final l10n = AppLocalizations.of(context)!;
    final success = await SupabaseService.acceptMatchRequest(widget.matchId!);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? l10n.matchAccepted : l10n.matchActionFailed),
          backgroundColor: success ? Colors.green : Colors.red,
        ),
      );
      if (success) {
        Navigator.pop(context, true);
      }
    }
  }

  Future<void> _handleReject() async {
    if (widget.matchId == null) return;

    final l10n = AppLocalizations.of(context)!;
    final success = await SupabaseService.rejectMatchRequest(widget.matchId!);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? l10n.matchRejected : l10n.matchActionFailed),
          backgroundColor: success ? Colors.orange : Colors.red,
        ),
      );
      if (success) {
        Navigator.pop(context, true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final languageService = Provider.of<LanguageService>(context, listen: false);
    final locale = languageService.currentLocale.languageCode;

    final name = widget.profileData['name'] ?? 'Unknown';
    final gender = widget.profileData['gender'] ?? '';
    final birthDate = widget.profileData['birth_date'] as String?;
    final country = widget.profileData['country'] as String?;

    // 프로필 변환
    final profile = SupabaseService.mapToUserProfile(widget.profileData);

    // 지역화된 정보
    String genderDisplay = gender;
    if (gender == '남성' || gender == '남자') {
      genderDisplay = l10n.genderMale;
    } else if (gender == '여성' || gender == '여자') {
      genderDisplay = l10n.genderFemale;
    }

    String birthYear = '';
    int? age;
    if (birthDate != null && birthDate.length >= 4) {
      birthYear = birthDate.substring(0, 4);
      final birthDateTime = DateTime.tryParse(birthDate);
      if (birthDateTime != null) {
        age = DateTime.now().year - birthDateTime.year;
      }
    }

    final zodiacSign = locale == 'ko' ? (profile.zodiacSign ?? '') : (profile.zodiacSignEnglish ?? '');
    final chineseZodiacBase = locale == 'ko' ? (profile.chineseZodiac ?? '') : (profile.chineseZodiacEnglish ?? '');
    final chineseZodiac = chineseZodiacBase.isNotEmpty
        ? (locale == 'ko' ? '$chineseZodiacBase${l10n.chineseZodiacSuffix}' : chineseZodiacBase)
        : '';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l10n.userProfile),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 프로필 헤더
            _buildProfileHeader(name, genderDisplay, gender, age, birthYear),
            const SizedBox(height: 24),

            // 기본 정보
            _buildSection(
              l10n.basicInfo,
              Icons.person_outline,
              [
                if (genderDisplay.isNotEmpty) _buildInfoRow(l10n.gender, genderDisplay),
                if (age != null) _buildInfoRow(l10n.age, l10n.ageYears(age)),
                if (birthYear.isNotEmpty) _buildInfoRow(l10n.birthDate, birthYear),
                if (country != null && country.isNotEmpty)
                  _buildInfoRow(l10n.countryLabel, _getLocalizedCountry(l10n, country)),
              ],
            ),
            const SizedBox(height: 16),

            // 운세 정보
            _buildSection(
              l10n.fortuneInfo,
              Icons.auto_awesome,
              [
                if (zodiacSign.isNotEmpty) _buildInfoRow(l10n.zodiacSign, zodiacSign),
                if (chineseZodiac.isNotEmpty) _buildInfoRow(l10n.chineseZodiac, chineseZodiac),
              ],
            ),
            const SizedBox(height: 16),

            // 궁합 정보
            if (_compatibility != null) ...[
              _buildCompatibilitySection(l10n, locale),
              const SizedBox(height: 24),
            ] else if (_isCalculating) ...[
              const Center(child: CircularProgressIndicator()),
              const SizedBox(height: 24),
            ],

            // 액션 버튼
            if (widget.matchId != null) ...[
              _buildActionButtons(l10n),
            ],

            // 하단 여백
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(String name, String genderDisplay, String gender, int? age, String birthYear) {
    return Center(
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: AppColors.primary.withValues(alpha: 0.2),
            child: Text(
              name.isNotEmpty ? name[0].toUpperCase() : '?',
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              if (gender.isNotEmpty) ...[
                const SizedBox(width: 8),
                Text(
                  (gender == '남성' || gender == '남자') ? '♂' : '♀',
                  style: TextStyle(
                    fontSize: 22,
                    color: (gender == '남성' || gender == '남자') ? Colors.blue : Colors.pink,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Text(
            [genderDisplay, if (age != null) '${age}세', if (birthYear.isNotEmpty) '${birthYear}년생']
                .where((s) => s.isNotEmpty)
                .join(' · '),
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, IconData icon, List<Widget> children) {
    if (children.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompatibilitySection(AppLocalizations l10n, String locale) {
    final totalScore = _compatibility!.totalScore;
    final grade = _compatibility!.getGradeByLocale(locale);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withValues(alpha: 0.1),
            AppColors.accent.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.favorite, size: 20, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                l10n.compatibilityAnalysis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: _getScoreColor(totalScore),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${l10n.points(totalScore)}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Text(
                grade,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _getScoreColor(totalScore),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // 세부 점수
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildScoreItem(l10n.zodiacCompatibility, _compatibility!.zodiacScore, 25),
              _buildScoreItem(l10n.chineseZodiacCompatibility, _compatibility!.chineseZodiacScore, 25),
              _buildScoreItem(l10n.sajuCompatibility, _compatibility!.sajuScore, 30),
              _buildScoreItem(l10n.ageCompatibility, _compatibility!.ageScore, 20),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScoreItem(String label, int score, int maxScore) {
    return Column(
      children: [
        Text(
          '$score/$maxScore',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: _handleReject,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.orange,
              side: const BorderSide(color: Colors.orange),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              l10n.rejectMatch,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: _handleAccept,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              l10n.acceptMatch,
              style: const TextStyle(fontSize: 16),
            ),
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
}
