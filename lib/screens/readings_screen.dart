import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import 'hand_insight_screen.dart';
import 'face_reading_screen.dart';
import 'couple_compatibility_screen.dart';
import 'tarot_screen.dart';
import 'today_fortune_screen.dart';
import 'saju_fortune_screen.dart';
import 'monthly_fortune_screen.dart';
import '../utils/page_transitions.dart';

class ReadingsScreen extends StatelessWidget {
  const ReadingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          l10n.readingsHubTitle,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: AppColors.backgroundGradient,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildSectionTitle(l10n.readingsSectionTitle),
            const SizedBox(height: 12),
            _buildCard(
              context,
              title: l10n.palmReading,
              subtitle: l10n.palmInstruction,
              icon: Icons.pan_tool,
              onTap: () => Navigator.push(
                context,
                SlideUpRoute(page: const HandInsightScreen()),
              ),
            ),
            const SizedBox(height: 12),
            _buildCard(
              context,
              title: l10n.faceReadingTitle,
              subtitle: l10n.faceReadingDesc,
              icon: Icons.face,
              onTap: () => Navigator.push(
                context,
                SlideUpRoute(page: const FaceReadingScreen()),
              ),
            ),
            const SizedBox(height: 12),
            _buildCard(
              context,
              title: l10n.tarotReading,
              subtitle: l10n.tarotDescription,
              icon: Icons.auto_awesome,
              onTap: () => Navigator.push(
                context,
                SlideUpRoute(page: const TarotScreen()),
              ),
            ),
            const SizedBox(height: 20),
            _buildSectionTitle(l10n.dailyInsightsTitle),
            const SizedBox(height: 12),
            _buildCard(
              context,
              title: l10n.todayFortune,
              subtitle: l10n.todayFortuneDescription,
              icon: Icons.wb_sunny_outlined,
              onTap: () => Navigator.push(
                context,
                SlideUpRoute(page: const TodayFortuneScreen()),
              ),
            ),
            const SizedBox(height: 20),
            _buildSectionTitle(l10n.relationshipInsightsTitle),
            const SizedBox(height: 12),
            _buildCard(
              context,
              title: l10n.coupleCompatibility,
              subtitle: l10n.coupleCompatibilityDescription,
              icon: Icons.favorite,
              onTap: () => Navigator.push(
                context,
                SlideUpRoute(page: const CoupleCompatibilityScreen()),
              ),
            ),
            const SizedBox(height: 12),
            _buildCard(
              context,
              title: l10n.sajuFortune,
              subtitle: l10n.sajuFortuneDescription,
              icon: Icons.auto_graph,
              onTap: () => Navigator.push(
                context,
                SlideUpRoute(page: const SajuFortuneScreen()),
              ),
            ),
            const SizedBox(height: 12),
            _buildCard(
              context,
              title: l10n.monthlyFortune,
              subtitle: l10n.monthlyFortuneDescription,
              icon: Icons.calendar_month,
              onTap: () => Navigator.push(
                context,
                SlideUpRoute(page: const MonthlyFortuneScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Semantics(
      label: '$title: $subtitle',
      button: true,
      child: InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      borderRadius: AppRadius.lgAll,
      child: Ink(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: AppRadius.lgAll,
          border: Border.all(color: AppColors.cardBorder),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: AppColors.buttonGradient,
                  ),
                  borderRadius: AppRadius.mdAll,
                ),
                child: Icon(icon, color: AppColors.textOnPrimary, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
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
    ),
    );
  }
}
