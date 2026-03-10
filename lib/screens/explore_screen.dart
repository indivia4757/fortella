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
import 'hand_insight_screen.dart';
import 'face_reading_screen.dart';
import 'couple_compatibility_screen.dart';
import 'today_fortune_screen.dart';
import 'saju_fortune_screen.dart';
import 'monthly_fortune_screen.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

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
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppResponsive.horizontalPadding(context), 16,
                    AppResponsive.horizontalPadding(context), 0,
                  ),
                  child: Text(
                    l10n.exploreTitle,
                    style: AppTypography.headingLarge.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppResponsive.horizontalPadding(context), 20,
                    AppResponsive.horizontalPadding(context), 8,
                  ),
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
