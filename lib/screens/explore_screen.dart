import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/report_history.dart';
import '../services/feature_usage_service.dart';
import '../services/user_profile_service.dart';
import '../utils/page_transitions.dart';
import '../widgets/star_particle_background.dart';
import 'hand_insight_screen.dart';
import 'face_reading_screen.dart';
import 'couple_compatibility_screen.dart';
import 'tarot_screen.dart';
import 'today_fortune_screen.dart';
import 'saju_fortune_screen.dart';
import 'monthly_fortune_screen.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final padding = AppResponsive.horizontalPadding(context);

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
          starCount: 25,
          child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(padding, 16, padding, 0),
                  child: Text(
                    l10n.exploreTitle,
                    style: AppTypography.headingLarge.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
              // 히어로 추천 카드
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(padding, 16, padding, 0),
                  child: _buildHeroCard(context, l10n),
                ),
              ),
              // "아직 안 해본" 섹션
              SliverToBoxAdapter(
                child: _buildNewToYouSection(context, l10n, padding),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(padding, 20, padding, 8),
                  child: _buildSectionLabel(l10n.exploreAiAnalysis),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppResponsive.horizontalPadding(context),
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _FeatureCard(
                      type: ReportType.palm,
                      title: l10n.palmReading,
                      subtitle: l10n.palmInstruction,
                      icon: Icons.pan_tool,
                      page: const HandInsightScreen(),
                    ),
                    const SizedBox(height: 10),
                    _FeatureCard(
                      type: ReportType.faceReading,
                      title: l10n.faceReadingTitle,
                      subtitle: l10n.faceReadingDesc,
                      icon: Icons.face,
                      page: const FaceReadingScreen(),
                    ),
                    const SizedBox(height: 10),
                    _FeatureCard(
                      type: ReportType.todayFortune,
                      title: l10n.todayFortune,
                      subtitle: l10n.todayFortuneDescription,
                      icon: Icons.wb_sunny_outlined,
                      page: const TodayFortuneScreen(),
                      requiresProfile: true,
                    ),
                  ]),
                ),
              ),
              // ── Tier 2: 보조 수익 ──
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppResponsive.horizontalPadding(context), 24,
                    AppResponsive.horizontalPadding(context), 8,
                  ),
                  child: _buildSectionLabel(l10n.relationshipInsightsTitle),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppResponsive.horizontalPadding(context),
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _FeatureCard(
                      type: ReportType.coupleCompatibility,
                      title: l10n.coupleCompatibility,
                      subtitle: l10n.coupleCompatibilityDescription,
                      icon: Icons.favorite,
                      page: const CoupleCompatibilityScreen(),
                    ),
                    const SizedBox(height: 10),
                    _FeatureCard(
                      type: ReportType.saju,
                      title: l10n.sajuFortune,
                      subtitle: l10n.sajuFortuneDescription,
                      icon: Icons.auto_graph,
                      page: const SajuFortuneScreen(),
                      requiresProfile: true,
                    ),
                  ]),
                ),
              ),
              // ── Tier 3: 리텐션 ──
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppResponsive.horizontalPadding(context), 24,
                    AppResponsive.horizontalPadding(context), 8,
                  ),
                  child: _buildSectionLabel(l10n.dailyInsightsTitle),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppResponsive.horizontalPadding(context),
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _FeatureCard(
                      type: ReportType.monthlyFortune,
                      title: l10n.monthlyFortune,
                      subtitle: l10n.monthlyFortuneDescription,
                      icon: Icons.calendar_month,
                      page: const MonthlyFortuneScreen(),
                      requiresProfile: true,
                    ),
                    const SizedBox(height: 24),
                  ]),
                ),
              ),
            ],
          ),
        ),
        ),
      ),
    );
  }

  /// 히어로 추천 카드 (시기별 주제)
  Widget _buildHeroCard(BuildContext context, AppLocalizations l10n) {
    final month = DateTime.now().month;
    // 시기별 추천 운세
    final Widget targetPage;
    final String heroTitle;
    final String heroDesc;
    final IconData heroIcon;
    final List<Color> heroGradient;

    if (month == 1 || month == 2) {
      // 새해 시즌
      heroTitle = l10n.sajuFortune;
      heroDesc = l10n.sajuFortuneDescription;
      heroIcon = Icons.auto_graph;
      targetPage = const SajuFortuneScreen();
      heroGradient = const [Color(0xFF6D5CFF), Color(0xFFE84393)];
    } else if (month == 5 || month == 6) {
      // 여름 시즌
      heroTitle = l10n.coupleCompatibility;
      heroDesc = l10n.coupleCompatibilityDescription;
      heroIcon = Icons.favorite;
      targetPage = const CoupleCompatibilityScreen();
      heroGradient = const [Color(0xFFFB8C4A), Color(0xFFF5365C)];
    } else {
      heroTitle = l10n.todayFortune;
      heroDesc = l10n.todayFortuneDescription;
      heroIcon = Icons.wb_sunny;
      targetPage = const TodayFortuneScreen();
      heroGradient = AppColors.buttonGradient;
    }

    return InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
        Navigator.push(context, SlideUpRoute(page: targetPage));
      },
      borderRadius: AppRadius.xlAll,
      child: Ink(
        height: 160,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: AppRadius.xlAll,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: heroGradient,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Icon(heroIcon, color: Colors.white, size: 32),
            const SizedBox(height: 12),
            Text(
              heroTitle,
              style: AppTypography.headingMedium.copyWith(
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              heroDesc,
              style: AppTypography.bodySmall.copyWith(
                color: Colors.white.withValues(alpha: 0.8),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  /// "아직 안 해본" 섹션 — 가로 스크롤 카드
  Widget _buildNewToYouSection(
      BuildContext context, AppLocalizations l10n, double padding) {
    final featureUsage = context.watch<FeatureUsageService>();
    final allFeatures = <_NewFeature>[
      _NewFeature(ReportType.palm, l10n.palmReading, Icons.pan_tool,
          const HandInsightScreen()),
      _NewFeature(ReportType.faceReading, l10n.faceReadingTitle, Icons.face,
          const FaceReadingScreen()),
      _NewFeature(ReportType.tarot, l10n.tarotReading, Icons.style,
          const TarotScreen()),
      _NewFeature(ReportType.todayFortune, l10n.todayFortune,
          Icons.wb_sunny_outlined, const TodayFortuneScreen()),
      _NewFeature(ReportType.saju, l10n.sajuFortune, Icons.auto_graph,
          const SajuFortuneScreen()),
      _NewFeature(ReportType.coupleCompatibility, l10n.coupleCompatibility,
          Icons.favorite, const CoupleCompatibilityScreen()),
      _NewFeature(ReportType.monthlyFortune, l10n.monthlyFortune,
          Icons.calendar_month, const MonthlyFortuneScreen()),
    ];

    final newFeatures =
        allFeatures.where((f) => !featureUsage.hasUsed(f.type)).toList();
    if (newFeatures.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: padding),
            child: _buildSectionLabel('NEW FOR YOU'),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: padding),
              itemCount: newFeatures.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final f = newFeatures[index];
                return InkWell(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    Navigator.push(context, SlideUpRoute(page: f.page));
                  },
                  borderRadius: AppRadius.lgAll,
                  child: Container(
                    width: 120,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: AppRadius.lgAll,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.primary.withValues(alpha: 0.15),
                          AppColors.accent.withValues(alpha: 0.08),
                        ],
                      ),
                      border: Border.all(
                        color: AppColors.primary.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(f.icon, color: AppColors.primaryLight, size: 24),
                        const Spacer(),
                        Text(
                          f.title,
                          style: AppTypography.labelMedium.copyWith(
                            color: AppColors.textPrimary,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: AppTypography.headingSmall.copyWith(
        color: AppColors.textSecondary,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.0,
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final ReportType type;
  final String title;
  final String subtitle;
  final IconData icon;
  final Widget page;
  final bool requiresProfile;

  const _FeatureCard({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.page,
    this.requiresProfile = false,
  });

  @override
  Widget build(BuildContext context) {
    final featureUsage = context.watch<FeatureUsageService>();
    final hasUsed = featureUsage.hasUsed(type);
    final profileService = UserProfileService();
    final hasProfile = profileService.currentProfile?.hasCompleteProfile ?? false;
    final needsProfile = requiresProfile && !hasProfile;

    return Semantics(
      button: true,
      label: '$title: $subtitle',
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          Navigator.push(context, SlideUpRoute(page: page));
        },
        borderRadius: AppRadius.lgAll,
        child: Ink(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: AppRadius.lgAll,
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Row(
            children: [
              Container(
                width: AppSizes.iconButton,
                height: AppSizes.iconButton,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: AppColors.buttonGradient),
                  borderRadius: AppRadius.mdAll,
                ),
                child: Icon(icon, color: AppColors.textOnPrimary, size: AppSizes.iconMedium),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            style: AppTypography.labelLarge.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        if (!hasUsed) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.accent.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              'NEW',
                              style: AppTypography.labelSmall.copyWith(
                                color: AppColors.accent,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                        if (needsProfile) ...[
                          const SizedBox(width: 8),
                          Icon(Icons.person_outline, size: 14, color: AppColors.textTertiary),
                        ],
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      subtitle,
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
      ),
    );
  }
}

class _NewFeature {
  final ReportType type;
  final String title;
  final IconData icon;
  final Widget page;

  const _NewFeature(this.type, this.title, this.icon, this.page);
}
