import 'package:flutter/material.dart';
import '../config/app_colors.dart';
import '../models/report_history.dart';

extension ReportTypeVisuals on ReportType {
  IconData get icon {
    switch (this) {
      case ReportType.palm:
        return Icons.back_hand_outlined;
      case ReportType.coupleCompatibility:
        return Icons.favorite_border;
      case ReportType.saju:
        return Icons.auto_graph;
      case ReportType.todayFortune:
        return Icons.wb_sunny_outlined;
      case ReportType.monthlyFortune:
        return Icons.calendar_month_outlined;
      case ReportType.biorhythm:
        return Icons.monitor_heart_outlined;
      case ReportType.tarot:
        return Icons.style_outlined;
      case ReportType.faceReading:
        return Icons.face_retouching_natural_outlined;
    }
  }

  Color get accentColor {
    switch (this) {
      case ReportType.palm:
        return const Color(0xFFE6B95A);
      case ReportType.coupleCompatibility:
        return const Color(0xFFE889A5);
      case ReportType.saju:
        return const Color(0xFF8FC7FF);
      case ReportType.todayFortune:
        return const Color(0xFFFFD166);
      case ReportType.monthlyFortune:
        return const Color(0xFFA8B6FF);
      case ReportType.biorhythm:
        return const Color(0xFF70D6C8);
      case ReportType.tarot:
        return const Color(0xFFD7B4FF);
      case ReportType.faceReading:
        return const Color(0xFFFFB088);
    }
  }
}

class ReportTypeBadge extends StatelessWidget {
  final ReportType? type;
  final bool selected;
  final double size;
  final double iconSize;

  const ReportTypeBadge({
    super.key,
    required this.type,
    this.selected = false,
    this.size = 34,
    this.iconSize = 18,
  });

  @override
  Widget build(BuildContext context) {
    final icon = type?.icon ?? Icons.grid_view_rounded;
    final color = type?.accentColor ?? AppColors.accent;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: selected
            ? color.withValues(alpha: 0.18)
            : AppColors.surfaceLight.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(size * 0.38),
        border: Border.all(
          color: selected ? color : AppColors.cardBorder,
          width: selected ? 1.2 : 1,
        ),
      ),
      child: Icon(
        icon,
        size: iconSize,
        color: selected ? color : AppColors.textSecondary,
      ),
    );
  }
}
