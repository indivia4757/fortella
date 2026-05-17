import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/app_colors.dart';
import '../models/report_history.dart';
import 'report_type_badge.dart';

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
    const filters = <_FilterItem>[
      _FilterItem(null, 'All'),
      _FilterItem(ReportType.todayFortune, ''),
      _FilterItem(ReportType.monthlyFortune, ''),
      _FilterItem(ReportType.palm, ''),
      _FilterItem(ReportType.faceReading, ''),
      _FilterItem(ReportType.tarot, ''),
      _FilterItem(ReportType.saju, ''),
      _FilterItem(ReportType.coupleCompatibility, ''),
      _FilterItem(ReportType.biorhythm, ''),
    ];

    return SizedBox(
      height: 80,
      child: GridView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisExtent: 42,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
        itemCount: filters.length,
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
              padding: EdgeInsets.fromLTRB(
                filter.label.isEmpty ? 4 : 5,
                4,
                filter.label.isEmpty ? 4 : 12,
                4,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.cardBackground.withValues(alpha: 0.95)
                    : AppColors.cardBackground,
                borderRadius: BorderRadius.circular(21),
                border: Border.all(
                  color: isSelected
                      ? (filter.type?.accentColor ?? AppColors.accent)
                      : AppColors.cardBorder,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ReportTypeBadge(
                    type: filter.type,
                    selected: isSelected,
                    size: 30,
                    iconSize: filter.type == null ? 15 : 17,
                  ),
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

  const _FilterItem(this.type, this.label);
}
