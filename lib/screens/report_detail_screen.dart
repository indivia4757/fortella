import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/report_history.dart';
import '../services/report_history_service.dart';
import '../widgets/fortune_result_view.dart';
import '../widgets/observatory.dart';

class ReportDetailScreen extends StatefulWidget {
  final ReportHistory report;

  const ReportDetailScreen({super.key, required this.report});

  @override
  State<ReportDetailScreen> createState() => _ReportDetailScreenState();
}

class _ReportDetailScreenState extends State<ReportDetailScreen> {
  late TextEditingController _diaryController;
  String? _selectedMood;
  bool _isEditingDiary = false;

  static const List<String> moodOptions = [
    '\u{1F60A}', // 😊
    '\u{1F914}', // 🤔
    '\u{1F62E}', // 😮
    '\u{1F60D}', // 😍
    '\u{1F622}', // 😢
    '\u{1F4AA}', // 💪
    '\u{2728}',  // ✨
    '\u{1F31F}', // 🌟
  ];

  @override
  void initState() {
    super.initState();
    _diaryController = TextEditingController(text: widget.report.diaryNote ?? '');
    _selectedMood = widget.report.mood;
  }

  @override
  void dispose() {
    _diaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final typeName = _getReportTypeName(context, widget.report.type);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: ObservatoryAppBar(
        title: '· ${typeName.toLowerCase()} ·',
      ),
      body: StarfieldBackground(
        child: SafeArea(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              FortuneResultView(
                result: widget.report.result,
                onShare: () => _shareResult(context),
              ),
              const SizedBox(height: 16),
              _buildDiarySection(context, l10n),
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
        )),
      ),
    );
  }

  Widget _buildDiarySection(BuildContext context, AppLocalizations l10n) {
    final hasDiary = widget.report.hasDiary;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.lgAll,
        border: Border.all(
          color: hasDiary
              ? AppColors.accent.withValues(alpha: 0.3)
              : AppColors.cardBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.book_outlined, color: AppColors.accent, size: 20),
              const SizedBox(width: 8),
              Text(
                l10n.diaryTitle,
                style: AppTypography.labelLarge.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              if (!_isEditingDiary)
                InkWell(
                  onTap: () => setState(() => _isEditingDiary = true),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(
                      hasDiary ? Icons.edit_outlined : Icons.add,
                      color: AppColors.accent,
                      size: 20,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          // 감정 선택
          if (_isEditingDiary || _selectedMood != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Wrap(
                spacing: 8,
                children: moodOptions.map((mood) {
                  final isSelected = _selectedMood == mood;
                  return GestureDetector(
                    onTap: _isEditingDiary
                        ? () => setState(() {
                              _selectedMood = isSelected ? null : mood;
                            })
                        : null,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.accent.withValues(alpha: 0.2)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: isSelected
                            ? Border.all(color: AppColors.accent.withValues(alpha: 0.5))
                            : null,
                      ),
                      child: Text(mood, style: TextStyle(fontSize: isSelected ? 24 : 20)),
                    ),
                  );
                }).toList(),
              ),
            ),
          // 메모
          if (_isEditingDiary)
            Column(
              children: [
                TextField(
                  controller: _diaryController,
                  maxLines: 3,
                  style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: l10n.diaryHint,
                    hintStyle: const TextStyle(color: AppColors.textTertiary),
                    filled: true,
                    fillColor: AppColors.surface,
                    border: OutlineInputBorder(
                      borderRadius: AppRadius.mdAll,
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => setState(() {
                        _isEditingDiary = false;
                        _diaryController.text = widget.report.diaryNote ?? '';
                        _selectedMood = widget.report.mood;
                      }),
                      child: Text(l10n.cancel,
                          style: const TextStyle(color: AppColors.textTertiary)),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _saveDiary,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: AppRadius.mdAll,
                        ),
                      ),
                      child: Text(l10n.diarySave),
                    ),
                  ],
                ),
              ],
            )
          else if (hasDiary)
            Text(
              widget.report.diaryNote ?? '',
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            )
          else
            Text(
              l10n.diaryEmpty,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textTertiary,
                fontStyle: FontStyle.italic,
              ),
            ),
        ],
      ),
    );
  }

  void _saveDiary() {
    final service = context.read<ReportHistoryService>();
    service.updateDiary(
      widget.report.id,
      diaryNote: _diaryController.text.trim().isEmpty ? null : _diaryController.text.trim(),
      mood: _selectedMood,
    );
    HapticFeedback.lightImpact();
    setState(() => _isEditingDiary = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context)!.diarySaved),
        backgroundColor: AppColors.surfaceLight,
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: Material(
            color: Colors.transparent,
            borderRadius: AppRadius.mdAll,
            child: InkWell(
              borderRadius: AppRadius.mdAll,
              onTap: () => _copyResult(context, l10n),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: AppRadius.mdAll,
                  border: Border.all(color: AppColors.accent, width: 1),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.copy, color: AppColors.accent, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      l10n.copyResult,
                      style: const TextStyle(
                        color: AppColors.accent,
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
    await Clipboard.setData(ClipboardData(text: widget.report.result.toShareText()));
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
${widget.report.result.title}

${widget.report.result.toShareText()}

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
