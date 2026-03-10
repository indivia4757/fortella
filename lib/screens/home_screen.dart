import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/report_history.dart';
import '../services/feature_usage_service.dart';
import '../services/language_service.dart';
import '../services/report_history_service.dart';
import '../services/user_profile_service.dart';
import 'hand_insight_screen.dart';
import 'couple_compatibility_screen.dart';
import 'fortune_screen.dart';
import 'profile_screen.dart';
import 'today_fortune_screen.dart';
import 'biorhythm_screen.dart';
import '../utils/page_transitions.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _hasProfile = false;

  @override
  void initState() {
    super.initState();
    _checkProfile();
  }

  void _checkProfile() {
    final profile = UserProfileService().currentProfile;
    setState(() {
      _hasProfile = profile != null && profile.hasCompleteProfile;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: AppColors.backgroundGradient,
          ),
        ),
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: () async => _checkProfile(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  AppResponsive.horizontalPadding(context), 10,
                  AppResponsive.horizontalPadding(context), 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(l10n),
                    const SizedBox(height: 18),
                    _buildHeroCard(l10n),
                    if (!_hasProfile) ...[
                      const SizedBox(height: 16),
                      _buildProfileBanner(l10n),
                    ],
                    if (_hasProfile) ...[
                      const SizedBox(height: 20),
                      _buildSectionTitle(l10n.dailyInsightsTitle),
                      const SizedBox(height: 12),
                      _buildDailyInsightCards(context, l10n),
                    ],
                    const SizedBox(height: 20),
                    _buildRecentReports(context, l10n),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.homeGreetingTitle,
                style: AppTypography.headingLarge.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.homeGreetingSubtitle,
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        _buildLanguageSelector(),
      ],
    );
  }

  _HeroCardData _getHeroCard(AppLocalizations l10n) {
    final profile = UserProfileService().currentProfile;
    final featureUsage = context.read<FeatureUsageService>();
    final now = DateTime.now();

    // 1. 프로필 없음 → 프로필 설정 유도
    if (profile == null || !profile.hasCompleteProfile) {
      return _HeroCardData(
        icon: Icons.person_add,
        title: l10n.profileRequired,
        description: l10n.onboardingDesc2,
        buttonText: l10n.onboardingSetupProfile,
        onTap: () async {
          await Navigator.push(context, SlideUpRoute(page: const ProfileScreen()));
          _checkProfile();
        },
      );
    }

    // 2. 손금 이미지 없음 → 손금 분석 유도
    if (!profile.hasPalmImages) {
      return _HeroCardData(
        icon: Icons.pan_tool,
        title: l10n.palmReading,
        description: l10n.palmInstruction,
        buttonText: l10n.startInsight,
        onTap: () => Navigator.push(context, SlideUpRoute(page: const FortuneScreen(type: FortuneType.palm))),
      );
    }

    // 3. 오늘 운세 미사용 → 오늘 운세 유도
    if (!featureUsage.hasUsed(ReportType.todayFortune)) {
      return _HeroCardData(
        icon: Icons.wb_sunny_outlined,
        title: l10n.todayFortune,
        description: l10n.todayFortuneDescription,
        buttonText: l10n.exploreStartAnalysis,
        onTap: () => Navigator.push(context, SlideUpRoute(page: const TodayFortuneScreen())),
      );
    }

    // 4. 월초 (1~3일) → 월간 운세
    if (now.day <= 3 && !featureUsage.hasUsed(ReportType.monthlyFortune)) {
      return _HeroCardData(
        icon: Icons.calendar_month,
        title: l10n.monthlyFortune,
        description: l10n.monthlyFortuneDescription,
        buttonText: l10n.exploreStartAnalysis,
        onTap: () => Navigator.push(context, SlideUpRoute(page: const HandInsightScreen())),
      );
    }

    // 5. 궁합 미사용 → 궁합 유도
    if (!featureUsage.hasUsed(ReportType.coupleCompatibility)) {
      return _HeroCardData(
        icon: Icons.favorite,
        title: l10n.coupleCompatibility,
        description: l10n.coupleCompatibilityDescription,
        buttonText: l10n.exploreStartAnalysis,
        onTap: () => Navigator.push(context, SlideUpRoute(page: const CoupleCompatibilityScreen())),
      );
    }

    // 6. 기본 → 손금 분석
    return _HeroCardData(
      icon: Icons.auto_awesome,
      title: l10n.insightHeroTitle,
      description: l10n.insightHeroDescription,
      buttonText: l10n.startInsight,
      onTap: () => Navigator.push(context, SlideUpRoute(page: const HandInsightScreen())),
    );
  }

  Widget _buildHeroCard(AppLocalizations l10n) {
    final hero = _getHeroCard(l10n);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: AppColors.buttonGradient,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hero.title,
                  style: AppTypography.headingMedium.copyWith(
                    color: AppColors.textOnPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  hero.description,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textOnPrimary,
                  ),
                ),
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: hero.onTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: Colors.white.withValues(alpha: 0.4)),
                    ),
                  ),
                  child: Text(hero.buttonText),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
            ),
            child: Icon(hero.icon, color: Colors.white, semanticLabel: hero.title),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileBanner(AppLocalizations l10n) {
    return InkWell(
      onTap: () async {
        HapticFeedback.lightImpact();
        await Navigator.push(
          context,
          SlideUpRoute(page: const ProfileScreen()),
        );
        _checkProfile();
      },
      borderRadius: AppRadius.lgAll,
      child: Ink(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.accent.withValues(alpha: 0.1),
          borderRadius: AppRadius.lgAll,
          border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Icon(Icons.person_add, color: AppColors.accent, size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.profileRequired,
                    style: AppTypography.labelLarge.copyWith(
                      color: AppColors.accent,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.homeGreetingSubtitle,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: AppColors.accent.withValues(alpha: 0.7)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTypography.headingSmall.copyWith(
        color: AppColors.textPrimary,
        fontSize: 17,
      ),
    );
  }

  Widget _buildDailyInsightCards(BuildContext context, AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: _buildMiniCard(
            title: l10n.todayFortune,
            icon: Icons.wb_sunny_outlined,
            onTap: () => Navigator.push(
              context,
              SlideUpRoute(page: const TodayFortuneScreen()),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildMiniCard(
            title: l10n.biorhythm,
            icon: Icons.show_chart,
            onTap: () => Navigator.push(
              context,
              SlideUpRoute(page: const BiorhythmScreen()),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMiniCard({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Semantics(
      button: true,
      label: title,
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        borderRadius: AppRadius.lgAll,
        child: Ink(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: AppRadius.lgAll,
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppColors.accent, size: AppSizes.iconMedium),
              const SizedBox(height: 10),
              Text(
                title,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.exploreStartAnalysis,
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  Widget _buildRecentReports(BuildContext context, AppLocalizations l10n) {
    return Consumer<ReportHistoryService>(
      builder: (context, reportHistory, child) {
        final recent = reportHistory.getRecent(3);
        if (recent.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(l10n.myReportsRecent),
            const SizedBox(height: 12),
            ...recent.map((report) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _buildReportPreview(report),
                )),
          ],
        );
      },
    );
  }

  Widget _buildReportPreview(ReportHistory report) {
    final score = report.result.overallScore;
    return InkWell(
      onTap: () {
        // TODO: Phase D - navigate to report detail
      },
      borderRadius: AppRadius.mdAll,
      child: Ink(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: AppRadius.mdAll,
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Text(report.type.displayIcon, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                report.result.title.isNotEmpty
                    ? report.result.title
                    : report.type.key,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textPrimary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (score > 0)
              Text(
                '$score',
                style: AppTypography.labelMedium.copyWith(
                  color: score >= 80
                      ? Colors.green
                      : score >= 60
                          ? Colors.amber
                          : Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageSelector() {
    return Consumer<LanguageService>(
      builder: (context, languageService, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            popupMenuTheme: PopupMenuThemeData(
              color: AppColors.surface,
              textStyle: const TextStyle(color: AppColors.textPrimary),
            ),
          ),
          child: PopupMenuButton<String>(
            icon: const Icon(
              Icons.language,
              color: AppColors.textPrimary,
            ),
            onSelected: (String languageCode) {
              languageService.changeLanguage(languageCode);
            },
            itemBuilder: (BuildContext context) {
              return LanguageService.supportedLanguages.map((language) {
                return PopupMenuItem<String>(
                  value: language['code'],
                  child: Row(
                    children: [
                      Text(
                        language['flag']!,
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        language['name']!,
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: languageService.currentLocale.languageCode == language['code']
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList();
            },
          ),
        );
      },
    );
  }
}

class _HeroCardData {
  final IconData icon;
  final String title;
  final String description;
  final String buttonText;
  final VoidCallback onTap;

  const _HeroCardData({
    required this.icon,
    required this.title,
    required this.description,
    required this.buttonText,
    required this.onTap,
  });
}
