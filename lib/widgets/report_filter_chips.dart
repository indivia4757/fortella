import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/app_colors.dart';
import '../models/report_history.dart';

/// 리포트 필터 칩 행 (가로 스크롤)
class ReportFilterChips extends StatelessWidget {
  final ReportType? selectedType;
  final ValueChanged<ReportType?> onSelected;

  const ReportFilterChips({
    super.key,
    required this.selectedType,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final filters = <_FilterItem>[
      _FilterItem(null, 'All', '📋'),
      _FilterItem(ReportType.todayFortune, '', '☀️'),
      _FilterItem(ReportType.monthlyFortune, '', '📅'),
      _FilterItem(ReportType.palm, '', '🤚'),
      _FilterItem(ReportType.faceReading, '', '👤'),
      _FilterItem(ReportType.tarot, '', '🃏'),
      _FilterItem(ReportType.saju, '', '🔮'),
      _FilterItem(ReportType.coupleCompatibility, '', '💕'),
      _FilterItem(ReportType.biorhythm, '', '📊'),
    ];

    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = filter.type == selectedType;

          return GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              onSelected(filter.type);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withValues(alpha: 0.2)
                    : AppColors.cardBackground,
                borderRadius: BorderRadius.circular(19),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.cardBorder,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(filter.emoji, style: const TextStyle(fontSize: 14)),
                  if (filter.label.isNotEmpty) ...[
                    const SizedBox(width: 6),
                    Text(
                      filter.label,
                      style: TextStyle(
                        color: isSelected
                            ? AppColors.primaryLight
                            : AppColors.textSecondary,
                        fontSize: 12,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FilterItem {
  final ReportType? type;
  final String label;
  final String emoji;

  const _FilterItem(this.type, this.label, this.emoji);
}
