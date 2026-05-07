import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../widgets/star_particle_background.dart';

class PalmEducationScreen extends StatelessWidget {
  const PalmEducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          l10n.palmEduTitle,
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
        child: StarParticleBackground(
          starCount: 15,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 인트로
                _buildIntroCard(l10n),
                const SizedBox(height: 20),
                // 주요 4선
                _buildSectionHeader(l10n.palmEduMajorLines),
                const SizedBox(height: 12),
                _PalmLineCard(
                  icon: Icons.favorite_border,
                  color: const Color(0xFFFF6B8A),
                  title: l10n.palmEduLifeLine,
                  description: l10n.palmEduLifeLineDesc,
                  tips: l10n.palmEduLifeLineTips,
                ),
                const SizedBox(height: 10),
                _PalmLineCard(
                  icon: Icons.psychology_outlined,
                  color: const Color(0xFF6D5CFF),
                  title: l10n.palmEduHeadLine,
                  description: l10n.palmEduHeadLineDesc,
                  tips: l10n.palmEduHeadLineTips,
                ),
                const SizedBox(height: 10),
                _PalmLineCard(
                  icon: Icons.volunteer_activism,
                  color: const Color(0xFFFF4D6D),
                  title: l10n.palmEduHeartLine,
                  description: l10n.palmEduHeartLineDesc,
                  tips: l10n.palmEduHeartLineTips,
                ),
                const SizedBox(height: 10),
                _PalmLineCard(
                  icon: Icons.trending_up,
                  color: const Color(0xFF5B8DFF),
                  title: l10n.palmEduFateLine,
                  description: l10n.palmEduFateLineDesc,
                  tips: l10n.palmEduFateLineTips,
                ),
                const SizedBox(height: 24),
                // 보조선
                _buildSectionHeader(l10n.palmEduMinorLines),
                const SizedBox(height: 12),
                _PalmLineCard(
                  icon: Icons.wb_sunny_outlined,
                  color: const Color(0xFFFFD166),
                  title: l10n.palmEduSunLine,
                  description: l10n.palmEduSunLineDesc,
                  tips: l10n.palmEduSunLineTips,
                ),
                const SizedBox(height: 10),
                _PalmLineCard(
                  icon: Icons.health_and_safety_outlined,
                  color: const Color(0xFF2DCE89),
                  title: l10n.palmEduHealthLine,
                  description: l10n.palmEduHealthLineDesc,
                  tips: l10n.palmEduHealthLineTips,
                ),
                const SizedBox(height: 10),
                _PalmLineCard(
                  icon: Icons.ring_volume_outlined,
                  color: const Color(0xFFFB8C4A),
                  title: l10n.palmEduMarriageLine,
                  description: l10n.palmEduMarriageLineDesc,
                  tips: l10n.palmEduMarriageLineTips,
                ),
                const SizedBox(height: 24),
                // 손 형태
                _buildSectionHeader(l10n.palmEduHandShape),
                const SizedBox(height: 12),
                _PalmLineCard(
                  icon: Icons.pan_tool_outlined,
                  color: const Color(0xFF4CC9F0),
                  title: l10n.palmEduHandShapeTitle,
                  description: l10n.palmEduHandShapeDesc,
                  tips: l10n.palmEduHandShapeTips,
                ),
                const SizedBox(height: 24),
                // 팁
                _buildTipCard(l10n),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIntroCard(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: AppColors.buttonGradient,
        ),
        borderRadius: AppRadius.xlAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.auto_stories, color: Colors.white, size: 32),
          const SizedBox(height: 12),
          Text(
            l10n.palmEduIntroTitle,
            style: AppTypography.headingMedium.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.palmEduIntroDesc,
            style: AppTypography.bodyMedium.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: AppTypography.headingSmall.copyWith(
        color: AppColors.textSecondary,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.0,
      ),
    );
  }

  Widget _buildTipCard(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.starGold.withValues(alpha: 0.1),
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.starGold.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.lightbulb_outline, color: AppColors.starGold, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.palmEduTipTitle,
                  style: AppTypography.labelLarge.copyWith(
                    color: AppColors.starGold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.palmEduTipDesc,
                  style: AppTypography.bodySmall.copyWith(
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
}

class _PalmLineCard extends StatefulWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String description;
  final String tips;

  const _PalmLineCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.description,
    required this.tips,
  });

  @override
  State<_PalmLineCard> createState() => _PalmLineCardState();
}

class _PalmLineCardState extends State<_PalmLineCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        setState(() => _expanded = !_expanded);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: AppRadius.lgAll,
          border: Border.all(
            color: _expanded
                ? widget.color.withValues(alpha: 0.4)
                : AppColors.cardBorder,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: widget.color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(widget.icon, color: widget.color, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.title,
                    style: AppTypography.labelLarge.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                AnimatedRotation(
                  turns: _expanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 300),
                  child: const Icon(
                    Icons.keyboard_arrow_down,
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              widget.description,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: widget.color.withValues(alpha: 0.08),
                    borderRadius: AppRadius.mdAll,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.tips_and_updates_outlined,
                          color: widget.color, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.tips,
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              crossFadeState:
                  _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 300),
            ),
          ],
        ),
      ),
    );
  }
}
