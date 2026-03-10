import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/report_history.dart';
import '../widgets/fortune_result_view.dart';

class ReportDetailScreen extends StatelessWidget {
  final ReportHistory report;

  const ReportDetailScreen({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final typeName = _getReportTypeName(context, report.type);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          typeName,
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              FortuneResultView(
                result: report.result,
                onShare: () => _shareResult(context),
              ),
              const SizedBox(height: 16),
              _buildActionButtons(context, l10n),
              const SizedBox(height: 12),
              Text(
                l10n.fortuneDisclaimer,
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: Material(
            color: AppColors.surfaceLight,
            borderRadius: AppRadius.mdAll,
            child: InkWell(
              borderRadius: AppRadius.mdAll,
              onTap: () => _copyResult(context, l10n),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.copy, color: AppColors.textOnPrimary, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      l10n.copyResult,
                      style: const TextStyle(
                        color: AppColors.textOnPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Material(
            color: AppColors.accent,
            borderRadius: AppRadius.mdAll,
            child: InkWell(
              borderRadius: AppRadius.mdAll,
              onTap: () => _shareResult(context),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.share, color: AppColors.textOnPrimary, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      l10n.shareResult,
                      style: const TextStyle(
                        color: AppColors.textOnPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _copyResult(BuildContext context, AppLocalizations l10n) async {
    await Clipboard.setData(ClipboardData(text: report.result.toShareText()));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.copiedToClipboard),
          backgroundColor: AppColors.surfaceLight,
        ),
      );
    }
  }

  void _shareResult(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final shareText = '''
${report.result.title}

${report.result.toShareText()}

${l10n.shareAppFooter}
    ''';
    Share.share(shareText.trim());
  }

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
}
