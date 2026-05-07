import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../widgets/observatory.dart';
import '../utils/page_transitions.dart';
import 'hand_insight_screen.dart';
import 'face_reading_screen.dart';
import 'couple_compatibility_screen.dart';
import 'tarot_screen.dart';
import 'today_fortune_screen.dart';
import 'saju_fortune_screen.dart';
import 'monthly_fortune_screen.dart';
import 'biorhythm_screen.dart';

/// Observatory Readings Hub — all 8 features, grouped by intent.
class ReadingsScreen extends StatelessWidget {
  const ReadingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: StarfieldBackground(
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(
                child: ObservatoryAppBar(
                  title: '· ALL READINGS ·',
                  showBack: false,
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppResponsive.horizontalPadding(context),
                ),
                sliver: SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4, bottom: 22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SerifHeadline(
                          text: '무엇을 ',
                          italicAccent: '알고 싶으세요',
                          size: 30,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '여덟 가지 방법으로 당신을 읽습니다.',
                          style: AppTypography.serifBody(size: 13, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppResponsive.horizontalPadding(context),
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // ── YOU · ANALYSIS ─────────────────────────────
                    const _GroupLabel('· you · analysis ·'),
                    FeatureRow(
                      icon: Icons.back_hand_outlined,
                      name: '손금 — palm',
                      description: 'the lines you were given',
                      accent: AppColors.gold,
                      credits: 1,
                      onTap: () => _nav(context, const HandInsightScreen()),
                    ),
                    FeatureRow(
                      icon: Icons.visibility_outlined,
                      name: '관상 — face',
                      description: 'what your features suggest',
                      accent: AppColors.rose,
                      credits: 1,
                      onTap: () => _nav(context, const FaceReadingScreen()),
                    ),
                    FeatureRow(
                      icon: Icons.explore_outlined,
                      name: '사주 — saju',
                      description: 'the four pillars of your birth',
                      accent: AppColors.sage,
                      credits: 2,
                      onTap: () => _nav(context, const SajuFortuneScreen()),
                    ),

                    // ── TIME · RHYTHM ──────────────────────────────
                    const SizedBox(height: 14),
                    const _GroupLabel('· time · rhythm ·'),
                    FeatureRow(
                      icon: Icons.wb_twilight,
                      name: '${l10n.todayFortune} — today',
                      description: 'read every morning',
                      accent: AppColors.azure,
                      credits: null,
                      onTap: () => _nav(context, const TodayFortuneScreen()),
                    ),
                    FeatureRow(
                      icon: Icons.calendar_month_outlined,
                      name: '${l10n.monthlyFortune} — monthly',
                      description: 'a map of 30 days',
                      accent: AppColors.lavender,
                      credits: 1,
                      onTap: () => _nav(context, const MonthlyFortuneScreen()),
                    ),
                    FeatureRow(
                      icon: Icons.graphic_eq_rounded,
                      name: '바이오리듬 — biorhythm',
                      description: 'body · heart · mind',
                      accent: AppColors.gold,
                      credits: null,
                      onTap: () => _nav(context, const BiorhythmScreen()),
                    ),

                    // ── TOGETHER ───────────────────────────────────
                    const SizedBox(height: 14),
                    const _GroupLabel('· together ·'),
                    FeatureRow(
                      icon: Icons.auto_awesome,
                      name: '${l10n.tarotReading} — tarot',
                      description: 'draw one question',
                      accent: AppColors.lavender,
                      credits: 1,
                      onTap: () => _nav(context, const TarotScreen()),
                    ),
                    FeatureRow(
                      icon: Icons.favorite_outline,
                      name: '${l10n.coupleCompatibility} — compatibility',
                      description: 'two palms, one story',
                      accent: AppColors.coral,
                      credits: 2,
                      onTap: () => _nav(context, const CoupleCompatibilityScreen()),
                    ),

                    const SizedBox(height: 60),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _nav(BuildContext context, Widget page) {
    HapticFeedback.lightImpact();
    Navigator.push(context, SlideUpRoute(page: page));
  }
}

class _GroupLabel extends StatelessWidget {
  final String text;
  const _GroupLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: MonoLabel(text, color: AppColors.textMuted),
    );
  }
}
