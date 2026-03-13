import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/report_history.dart';
import '../services/report_history_service.dart';
import '../services/language_service.dart';
import '../services/user_profile_service.dart';
import '../utils/page_transitions.dart';
import '../widgets/empty_state.dart';
import '../widgets/report_filter_chips.dart';
import 'profile_screen.dart';
import 'report_detail_screen.dart';
import 'today_fortune_screen.dart';

class MyReportsScreen extends StatefulWidget {
  const MyReportsScreen({super.key});

  @override
  State<MyReportsScreen> createState() => _MyReportsScreenState();
}

class _MyReportsScreenState extends State<MyReportsScreen> {
  ReportType? _selectedFilter;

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
                  child: Row(
                    children: [
                      Text(
                        l10n.myReportsTitle,
                        style: AppTypography.headingLarge.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const Spacer(),
                      _buildLanguageSelector(context),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppResponsive.horizontalPadding(context), 16,
                    AppResponsive.horizontalPadding(context), 16,
                  ),
                  child: _ProfileCard(),
                ),
              ),
              // 통계 카드
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppResponsive.horizontalPadding(context),
                  ),
                  child: _buildStatsCard(context),
                ),
              ),
              // 필터 칩
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppResponsive.horizontalPadding(context), 12,
                    0, 8,
                  ),
                  child: ReportFilterChips(
                    selectedType: _selectedFilter,
                    onSelected: (type) => setState(() => _selectedFilter = type),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppResponsive.horizontalPadding(context), 8,
                    AppResponsive.horizontalPadding(context), 8,
                  ),
                  child: Text(
                    l10n.myReportsRecent,
                    style: AppTypography.headingSmall.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
              ),
              _ReportList(filterType: _selectedFilter),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsCard(BuildContext context) {
    final reportHistory = context.watch<ReportHistoryService>();
    final reports = reportHistory.reports;
    if (reports.isEmpty) return const SizedBox.shrink();

    final totalCount = reports.length;
    final avgScore = reports
            .where((r) => r.result.overallScore > 0)
            .fold<int>(0, (sum, r) => sum + r.result.overallScore) /
        reports.where((r) => r.result.overallScore > 0).length.clamp(1, 99999);

    // 가장 많이 한 유형
    final typeCounts = <ReportType, int>{};
    for (final r in reports) {
      typeCounts[r.type] = (typeCounts[r.type] ?? 0) + 1;
    }
    final topType = typeCounts.entries.reduce((a, b) => a.value >= b.value ? a : b).key;

    return Container(
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          _buildStatItem('$totalCount', '총 횟수'),
          _buildStatDivider(),
          _buildStatItem(topType.displayIcon, '최다'),
          _buildStatDivider(),
          _buildStatItem('${avgScore.round()}', '평균 점수'),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppTypography.caption.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatDivider() {
    return Container(
      width: 1,
      height: 30,
      color: AppColors.divider,
    );
  }

  Widget _buildLanguageSelector(BuildContext context) {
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

class _ProfileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final profileService = UserProfileService();
    final profile = profileService.currentProfile;
    final hasProfile = profile?.hasCompleteProfile ?? false;
    final l10n = AppLocalizations.of(context)!;

    return InkWell(
      onTap: () => Navigator.push(
        context,
        SlideUpRoute(page: const ProfileScreen()),
      ),
      borderRadius: AppRadius.lgAll,
      child: Ink(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: AppColors.buttonGradient,
          ),
          borderRadius: AppRadius.lgAll,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.white.withValues(alpha: 0.2),
              child: Icon(
                hasProfile ? Icons.person : Icons.person_add,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hasProfile && profile!.name != null && profile.name!.isNotEmpty
                        ? profile.name!
                        : l10n.tabProfile,
                    style: AppTypography.labelLarge.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    hasProfile
                        ? l10n.homeGreetingSubtitle
                        : l10n.profileRequired,
                    style: AppTypography.caption.copyWith(
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.white.withValues(alpha: 0.8)),
          ],
        ),
      ),
    );
  }
}

class _ReportList extends StatelessWidget {
  final ReportType? filterType;

  const _ReportList({this.filterType});

  @override
  Widget build(BuildContext context) {
    final reportHistory = context.watch<ReportHistoryService>();
    final allReports = reportHistory.reports;
    final reports = filterType == null
        ? allReports
        : allReports.where((r) => r.type == filterType).toList();
    final l10n = AppLocalizations.of(context)!;

    if (reports.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: AppEmptyState(
          icon: Icons.auto_awesome,
          title: l10n.myReportsEmpty,
          subtitle: l10n.myReportsEmptyHint,
          actionLabel: l10n.emptyStateFirstFortune,
          onAction: () => Navigator.push(
            context,
            SlideUpRoute(page: const TodayFortuneScreen()),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.symmetric(
        horizontal: AppResponsive.horizontalPadding(context),
      ),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            if (index >= reports.length) return null;
            final report = reports[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _ReportCard(report: report),
            );
          },
          childCount: reports.length,
        ),
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  final ReportHistory report;

  const _ReportCard({required this.report});

  String _getReportTypeName(BuildContext context, ReportType type) {
    final l10n = AppLocalizations.of(context)!;
    switch (type) {
      case ReportType.palm:
        return l10n.reportTypePalm;
      case ReportType.coupleCompatibility:
        return l10n.reportTypeCouple;
      case ReportType.saju:
        return l10n.reportTypeSaju;
      case ReportType.todayFortune:
        return l10n.reportTypeToday;
      case ReportType.monthlyFortune:
        return l10n.reportTypeMonthly;
      case ReportType.biorhythm:
        return l10n.reportTypeBiorhythm;
      case ReportType.tarot:
        return l10n.tarotReading;
      case ReportType.faceReading:
        return l10n.reportTypeFace;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final typeName = _getReportTypeName(context, report.type);
    final score = report.result.overallScore;
    final date = _formatDate(report.createdAt);

    return Dismissible(
      key: Key(report.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red.withValues(alpha: 0.3),
          borderRadius: AppRadius.lgAll,
        ),
        child: const Icon(Icons.delete_outline, color: Colors.red),
      ),
      confirmDismiss: (_) async {
        return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l10n.myReportsDelete),
            content: Text(l10n.myReportsDeleteConfirm),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.cancel),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.myReportsDelete,
                    style: const TextStyle(color: Colors.red)),
              ),
            ],
          ),
        );
      },
      onDismissed: (_) {
        context.read<ReportHistoryService>().delete(report.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.myReportsDeleteDone)),
        );
      },
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          SlideUpRoute(page: ReportDetailScreen(report: report)),
        ),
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
              Text(report.type.displayIcon, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      report.result.title.isNotEmpty ? report.result.title : typeName,
                      style: AppTypography.labelLarge.copyWith(
                        color: AppColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$typeName · $date',
                      style: AppTypography.caption.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
              if (score > 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _scoreColor(score).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '$score',
                    style: AppTypography.labelMedium.copyWith(
                      color: _scoreColor(score),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Color _scoreColor(int score) {
    if (score >= 80) return Colors.green;
    if (score >= 60) return Colors.amber;
    return Colors.orange;
  }

  String _formatDate(DateTime dt) {
    return '${dt.month}/${dt.day} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }
}
