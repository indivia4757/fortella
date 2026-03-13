import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/report_history.dart';
import '../services/credit_service.dart';
import '../services/language_service.dart';
import '../services/report_history_service.dart';
import '../services/user_profile_service.dart';
import '../services/streak_service.dart';
import '../widgets/streak_badge.dart';
import '../widgets/empty_state.dart';
import '../widgets/star_particle_background.dart';
import 'hand_insight_screen.dart';
import 'face_reading_screen.dart';
import 'couple_compatibility_screen.dart';
import 'tarot_screen.dart';
import 'today_fortune_screen.dart';
import 'monthly_fortune_screen.dart';
import 'saju_fortune_screen.dart';
import 'profile_screen.dart';
import '../utils/page_transitions.dart';
import 'report_detail_screen.dart';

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
    _handleDailyLogin();
  }

  void _checkProfile() {
    final profile = UserProfileService().currentProfile;
    setState(() {
      _hasProfile = profile != null && profile.hasCompleteProfile;
    });
  }

  Future<void> _handleDailyLogin() async {
    if (!mounted) return;
    final streakService = context.read<StreakService>();
    final earnedReward = await streakService.checkDailyLogin();
    if (earnedReward && mounted) {
      final creditService = context.read<CreditService>();
      await streakService.claimReward(creditService);
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.streakRewardReceived)),
        );
      }
    }
  }

  /// 시간대별 인사말
  String _getTimeBasedGreeting(AppLocalizations l10n) {
    final hour = DateTime.now().hour;
    if (hour < 12) return l10n.greetingMorning;
    if (hour < 18) return l10n.greetingAfternoon;
    return l10n.greetingEvening;
  }

  /// 날짜 기반 일일 동기부여 메시지 (7개 로테이션)
  String _getDailyMotivation(AppLocalizations l10n) {
    final dayOfYear = DateTime.now().difference(DateTime(DateTime.now().year)).inDays;
    final index = dayOfYear % 7;
    final messages = [
      l10n.dailyMotivation1,
      l10n.dailyMotivation2,
      l10n.dailyMotivation3,
      l10n.dailyMotivation4,
      l10n.dailyMotivation5,
      l10n.dailyMotivation6,
      l10n.dailyMotivation7,
    ];
    return messages[index];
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
        child: StarParticleBackground(
          starCount: 30,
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
                    const SizedBox(height: 12),
                    _buildStreakCard(l10n),
                    const SizedBox(height: 12),
                    if (!_hasProfile)
                      _buildProfileBanner(l10n)
                    else
                      _buildTodayFortuneCard(l10n),
                    if (_hasProfile) ...[
                      const SizedBox(height: 16),
                      _buildBiorhythmWidget(l10n),
                    ],
                    const SizedBox(height: 20),
                    _buildSectionTitle(l10n.quickAccess),
                    const SizedBox(height: 12),
                    _buildQuickAccessGrid(l10n),
                    const SizedBox(height: 20),
                    _buildMonthlyFortuneCard(l10n),
                    const SizedBox(height: 20),
                    _buildRecentReports(context, l10n),
                  ],
                ),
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
                _getTimeBasedGreeting(l10n),
                style: AppTypography.headingLarge.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                _getDailyMotivation(l10n),
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        Consumer<StreakService>(
          builder: (context, streakService, _) =>
              StreakBadge(streakService: streakService),
        ),
        const SizedBox(width: 4),
        _buildCreditBadge(),
        const SizedBox(width: 4),
        _buildLanguageSelector(),
      ],
    );
  }

  Widget _buildStreakCard(AppLocalizations l10n) {
    return Consumer<StreakService>(
      builder: (context, streakService, _) {
        if (streakService.currentStreak == 0) return const SizedBox.shrink();
        return StreakProgressCard(
          streakService: streakService,
          title: l10n.streakTitle,
          rewardText: l10n.streakReward,
          congratsText: l10n.streakCongrats,
        );
      },
    );
  }

  Widget _buildCreditBadge() {
    return Consumer<CreditService>(
      builder: (context, creditService, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.accent.withValues(alpha: 0.15),
            borderRadius: AppRadius.xlAll,
            border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.toll, color: AppColors.accent, size: 16),
              const SizedBox(width: 4),
              Text(
                '${creditService.credits}',
                style: const TextStyle(
                  color: AppColors.accent,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Today's fortune hero card — shows cached score or CTA
  Widget _buildTodayFortuneCard(AppLocalizations l10n) {
    return Consumer<ReportHistoryService>(
      builder: (context, reportHistory, child) {
        final todayReports = reportHistory.getByType(ReportType.todayFortune);
        final now = DateTime.now();
        final todayReport = todayReports.isNotEmpty &&
                todayReports.first.createdAt.day == now.day &&
                todayReports.first.createdAt.month == now.month &&
                todayReports.first.createdAt.year == now.year
            ? todayReports.first
            : null;

        if (todayReport != null) {
          return _buildFortuneScoreCard(l10n, todayReport);
        }
        return _buildFortuneCTACard(l10n);
      },
    );
  }

  /// Shows today's fortune score with section breakdown
  Widget _buildFortuneScoreCard(AppLocalizations l10n, ReportHistory report) {
    final score = report.result.overallScore;
    final sections = report.result.sections;

    return InkWell(
      onTap: () => Navigator.push(
        context,
        SlideUpRoute(page: const TodayFortuneScreen()),
      ),
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        padding: const EdgeInsets.all(20),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.wb_sunny, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.todayFortune,
                        style: AppTypography.labelLarge.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        report.result.title,
                        style: AppTypography.caption.copyWith(
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Text(
                  '$score',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '/100',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            if (sections.isNotEmpty) ...[
              const SizedBox(height: 16),
              Row(
                children: sections.take(3).map((section) {
                  return Expanded(
                    child: _buildMiniScore(
                      section.title,
                      section.score ?? 0,
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMiniScore(String label, int score) {
    return Column(
      children: [
        Text(
          '$score',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 11,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  /// CTA to generate today's fortune
  Widget _buildFortuneCTACard(AppLocalizations l10n) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        SlideUpRoute(page: const TodayFortuneScreen()),
      ),
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        padding: const EdgeInsets.all(20),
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
                    l10n.todayFortune,
                    style: AppTypography.headingMedium.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    l10n.todayFortuneDescription,
                    style: AppTypography.bodySmall.copyWith(
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
                    ),
                    child: Text(
                      l10n.exploreStartAnalysis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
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
              child: const Icon(Icons.wb_sunny, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileBanner(AppLocalizations l10n) {
    return InkWell(
      onTap: () async {
        HapticFeedback.lightImpact();
        await Navigator.push(context, SlideUpRoute(page: const ProfileScreen()));
        _checkProfile();
      },
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        padding: const EdgeInsets.all(20),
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
                    l10n.profileRequired,
                    style: AppTypography.headingMedium.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    l10n.onboardingDesc2,
                    style: AppTypography.bodySmall.copyWith(
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
                    ),
                    child: Text(
                      l10n.onboardingSetupProfile,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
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
              child: const Icon(Icons.person_add, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  /// Biorhythm mini widget — "Today Energy"
  Widget _buildBiorhythmWidget(AppLocalizations l10n) {
    final profile = UserProfileService().currentProfile;
    if (profile?.birthDate == null) return const SizedBox.shrink();

    final bio = profile!.getBiorhythm(DateTime.now());
    if (bio.isEmpty) return const SizedBox.shrink();

    final physical = bio['physical'] ?? 0;
    final emotional = bio['emotional'] ?? 0;
    final intellectual = bio['intellectual'] ?? 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.bolt, color: AppColors.accent, size: 18),
              const SizedBox(width: 6),
              Text(
                'Today Energy',
                style: AppTypography.labelLarge.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: _buildBioBar(l10n.physical, physical, const Color(0xFF2DCE89))),
              const SizedBox(width: 10),
              Expanded(child: _buildBioBar(l10n.emotional, emotional, const Color(0xFF5B8DFF))),
              const SizedBox(width: 10),
              Expanded(child: _buildBioBar(l10n.intellectual, intellectual, const Color(0xFFFB8C4A))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBioBar(String label, double value, Color color) {
    final percent = ((value + 100) / 2).round(); // -100~100 → 0~100
    return Column(
      children: [
        Text(
          '$percent',
          style: TextStyle(
            color: color,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: percent / 100,
            backgroundColor: color.withValues(alpha: 0.15),
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 6,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: AppTypography.caption.copyWith(
            color: AppColors.textSecondary,
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  /// Monthly fortune CTA card
  Widget _buildMonthlyFortuneCard(AppLocalizations l10n) {
    if (!_hasProfile) return const SizedBox.shrink();

    return InkWell(
      onTap: () => Navigator.push(
        context,
        SlideUpRoute(page: const MonthlyFortuneScreen()),
      ),
      borderRadius: AppRadius.lgAll,
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: AppRadius.lgAll,
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFF6D5CFF).withValues(alpha: 0.15),
                borderRadius: AppRadius.mdAll,
              ),
              child: const Icon(Icons.calendar_month, color: Color(0xFF6D5CFF), size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.monthlyFortune,
                    style: AppTypography.labelLarge.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.monthlyFortuneDescription,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textTertiary),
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

  /// Quick access grid: Palm, Face, Tarot, Compatibility, Saju
  Widget _buildQuickAccessGrid(AppLocalizations l10n) {
    final items = [
      _buildQuickCard(
        icon: Icons.pan_tool,
        title: l10n.palmReading,
        color: const Color(0xFF6D5CFF),
        onTap: () => Navigator.push(context, SlideUpRoute(page: const HandInsightScreen())),
      ),
      _buildQuickCard(
        icon: Icons.face,
        title: l10n.faceReadingTitle,
        color: const Color(0xFF5B8DFF),
        onTap: () => Navigator.push(context, SlideUpRoute(page: const FaceReadingScreen())),
      ),
      _buildQuickCard(
        icon: Icons.style,
        title: l10n.tarotReading,
        color: const Color(0xFF2DCE89),
        onTap: () => Navigator.push(context, SlideUpRoute(page: const TarotScreen())),
      ),
      _buildQuickCard(
        icon: Icons.favorite,
        title: l10n.coupleCompatibility,
        color: const Color(0xFFFB8C4A),
        onTap: () => Navigator.push(context, SlideUpRoute(page: const CoupleCompatibilityScreen())),
      ),
      _buildQuickCard(
        icon: Icons.auto_graph,
        title: l10n.sajuFortune,
        color: const Color(0xFFE84393),
        onTap: () => Navigator.push(context, SlideUpRoute(page: const SajuFortuneScreen())),
      ),
    ];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.4,
      children: items,
    );
  }

  Widget _buildQuickCard({
    required IconData icon,
    required String title,
    required Color color,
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
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: AppRadius.mdAll,
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentReports(BuildContext context, AppLocalizations l10n) {
    return Consumer<ReportHistoryService>(
      builder: (context, reportHistory, child) {
        final recent = reportHistory.getRecent(3);

        if (recent.isEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle(l10n.myReportsRecent),
              const SizedBox(height: 12),
              AppEmptyState(
                icon: Icons.auto_awesome,
                title: l10n.myReportsEmpty,
                subtitle: l10n.myReportsEmptyHint,
                actionLabel: l10n.emptyStateFirstFortune,
                onAction: () => Navigator.push(
                  context,
                  SlideUpRoute(page: const TodayFortuneScreen()),
                ),
              ),
            ],
          );
        }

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
      onTap: () => Navigator.push(
        context,
        SlideUpRoute(page: ReportDetailScreen(report: report)),
      ),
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
            icon: const Icon(Icons.language, color: AppColors.textPrimary),
            onSelected: (String code) => languageService.changeLanguage(code),
            itemBuilder: (BuildContext context) {
              return LanguageService.supportedLanguages.map((language) {
                return PopupMenuItem<String>(
                  value: language['code'],
                  child: Row(
                    children: [
                      Text(language['flag']!, style: const TextStyle(fontSize: 18)),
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
