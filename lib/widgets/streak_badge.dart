import 'package:flutter/material.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../services/streak_service.dart';

/// 불꽃 아이콘 + 스트릭 숫자 배지 (펄스 애니메이션)
class StreakBadge extends StatefulWidget {
  final StreakService streakService;

  const StreakBadge({super.key, required this.streakService});

  @override
  State<StreakBadge> createState() => _StreakBadgeState();
}

class _StreakBadgeState extends State<StreakBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.12).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final streak = widget.streakService.currentStreak;
    if (streak == 0) return const SizedBox.shrink();

    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _pulseAnimation.value,
          child: child,
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.warning.withValues(alpha: 0.15),
          borderRadius: AppRadius.xlAll,
          border: Border.all(color: AppColors.warning.withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.local_fire_department,
                color: AppColors.warning, size: 16),
            const SizedBox(width: 4),
            Text(
              '$streak',
              style: const TextStyle(
                color: AppColors.warning,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 출석 진행 카드 (3일 마일스톤 표시)
class StreakProgressCard extends StatelessWidget {
  final StreakService streakService;
  final String title;
  final String rewardText;
  final String congratsText;

  const StreakProgressCard({
    super.key,
    required this.streakService,
    required this.title,
    required this.rewardText,
    required this.congratsText,
  });

  @override
  Widget build(BuildContext context) {
    final streak = streakService.currentStreak;
    final progress = streakService.milestoneProgress;
    final isRewardDay = streak > 0 && progress == 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.lgAll,
        border: Border.all(
          color: isRewardDay
              ? AppColors.starGold.withValues(alpha: 0.5)
              : AppColors.cardBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.local_fire_department,
                color: isRewardDay ? AppColors.starGold : AppColors.warning,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: AppTypography.labelLarge.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              if (isRewardDay)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.starGold.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    congratsText,
                    style: const TextStyle(
                      color: AppColors.starGold,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          // 3개 동그라미 마일스톤
          Row(
            children: List.generate(StreakService.rewardMilestone, (index) {
              final filled = isRewardDay || index < progress;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right:
                        index < StreakService.rewardMilestone - 1 ? 8.0 : 0.0,
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 6,
                        decoration: BoxDecoration(
                          color: filled
                              ? AppColors.warning
                              : AppColors.divider,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 8),
          Text(
            isRewardDay ? congratsText : rewardText,
            style: AppTypography.caption.copyWith(
              color: isRewardDay ? AppColors.starGold : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
