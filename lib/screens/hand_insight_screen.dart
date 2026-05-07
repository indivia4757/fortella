import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/fortune_result.dart';
import '../models/report_history.dart';
import '../services/chatgpt_service.dart';
import '../services/credit_service.dart';
import '../services/feature_usage_service.dart';
import '../services/image_service.dart';
import '../services/language_service.dart';
import '../services/report_history_service.dart';
import '../services/user_profile_service.dart';
import '../widgets/common_states.dart';
import '../widgets/credit_purchase_sheet.dart';
import '../widgets/fortune_result_view.dart';
import '../widgets/observatory.dart';

class HandInsightScreen extends StatefulWidget {
  const HandInsightScreen({super.key});

  @override
  State<HandInsightScreen> createState() => _HandInsightScreenState();
}

class _HandInsightScreenState extends State<HandInsightScreen> {
  File? _leftImage;
  File? _rightImage;
  FortuneResult? _result;
  bool _isLoading = false;
  DateTime? _analysisStartTime;
  int _estimatedSeconds = 0;
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _pickHandImage(bool isLeftHand, ImageSource source) async {
    try {
      HapticFeedback.lightImpact();
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 1024,
        maxHeight: 1024,
      );
      if (picked == null) return;

      // image_picker가 imageQuality 적용 시 고정 경로(scaled_*.jpg)에 저장하여
      // 왼손/오른손 연속 촬영 시 파일이 덮어써지는 문제 회피
      final tempDir = await getTemporaryDirectory();
      final unique =
          'palm_${isLeftHand ? "L" : "R"}_${DateTime.now().microsecondsSinceEpoch}.jpg';
      final image = await File(picked.path).copy('${tempDir.path}/$unique');

      if (!mounted) return;
      setState(() {
        if (isLeftHand) {
          _leftImage = image;
        } else {
          _rightImage = image;
        }
        _result = null;
      });
    } catch (e) {
      if (!mounted) return;
      _showErrorDialog('${AppLocalizations.of(context)!.error}: $e');
    }
  }

  Future<void> _analyze() async {
    if (_leftImage == null && _rightImage == null) return;
    final creditService = context.read<CreditService>();
    if (creditService.hasCredits) {
      await creditService.useCredit();
      await _performAnalysis();
    } else {
      final purchased = await showCreditPurchaseSheet(context);
      if (purchased && mounted) {
        final cs = context.read<CreditService>();
        if (cs.hasCredits) {
          await cs.useCredit();
          await _performAnalysis();
        }
      }
    }
  }

  Future<void> _performAnalysis() async {
    final hasLeft = _leftImage != null;
    final hasRight = _rightImage != null;
    final userProfile = UserProfileService().currentProfile;
    final hasProfile = userProfile?.hasCompleteProfile ?? false;

    final estimatedTime = (hasLeft && hasRight)
        ? (hasProfile ? 48 : 43)
        : (hasProfile ? 33 : 28);

    setState(() {
      _isLoading = true;
      _analysisStartTime = DateTime.now();
      _estimatedSeconds = estimatedTime;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });

    try {
      final lang = context.read<LanguageService>().currentLocale.languageCode;

      final leftBase64 = _leftImage != null
          ? await ImageService.convertToBase64(_leftImage!)
          : null;
      final rightBase64 = _rightImage != null
          ? await ImageService.convertToBase64(_rightImage!)
          : null;

      final result = await ChatGPTService.analyzeFortuneWithProfile(
        leftHandImage: leftBase64,
        rightHandImage: rightBase64,
        fortuneType: 'palm',
        language: lang,
      );

      if (!mounted) return;
      setState(() {
        _result = result;
        _isLoading = false;
        _analysisStartTime = null;
      });

      context.read<ReportHistoryService>().save(
            type: ReportType.palm,
            result: result,
          );
      context.read<FeatureUsageService>().recordUsage(ReportType.palm);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _analysisStartTime = null;
      });
      _showErrorDialog('${AppLocalizations.of(context)!.error}: $e');
    }
  }

  Future<bool> _onWillPop() async {
    if (!_isLoading) return true;
    final l10n = AppLocalizations.of(context)!;
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.xlAll),
        title: Text(l10n.analysisInterrupted),
        content: Text(l10n.analysisInterruptedMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.continueAnalysis),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.stopAndExit),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  void _showErrorDialog(String message) {
    final l10n = AppLocalizations.of(context)!;
    showAppErrorDialog(context,
        title: l10n.error, message: message, buttonText: l10n.ok);
  }

  Future<void> _copyResult() async {
    if (_result == null) return;
    try {
      await Clipboard.setData(ClipboardData(text: _result!.toShareText()));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.copiedToClipboard),
          backgroundColor: AppColors.surfaceLight,
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      _showErrorDialog(
          AppLocalizations.of(context)!.copyFailed(e.toString()));
    }
  }

  Future<void> _shareResult() async {
    if (_result == null) return;
    try {
      final l10n = AppLocalizations.of(context)!;
      final body =
          '${l10n.shareTitle}\n\n${_result!.toShareText()}\n\n--- Fortella ---';
      await Share.share(body, subject: l10n.shareTitle);
    } catch (e) {
      if (!mounted) return;
      _showErrorDialog(
          AppLocalizations.of(context)!.shareFailed(e.toString()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hasAny = _leftImage != null || _rightImage != null;

    return PopScope(
      canPop: !_isLoading,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) Navigator.of(context).pop();
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: const ObservatoryAppBar(title: '· palm · capture ·'),
        body: StarfieldBackground(
          child: SafeArea(
            child: ListView(
              controller: _scrollController,
              padding: EdgeInsets.fromLTRB(
                AppResponsive.horizontalPadding(context),
                8,
                AppResponsive.horizontalPadding(context),
                40,
              ),
              children: [
                MonoLabel('· a slow reading · 1 credit ·',
                    color: AppColors.gold),
                const SizedBox(height: 12),
                SerifHeadline(
                  text: '두 손을 ',
                  italicAccent: '보여주세요',
                  size: 28,
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.handInsightSubtitle,
                  style: AppTypography.serifBody(
                      size: 13, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 24),
                _HandCard(
                  label: l10n.leftHand,
                  imageFile: _leftImage,
                  onTap: _isLoading ? null : () => _showCaptureSheet(true),
                ),
                const SizedBox(height: 12),
                _HandCard(
                  label: l10n.rightHand,
                  imageFile: _rightImage,
                  onTap: _isLoading ? null : () => _showCaptureSheet(false),
                ),
                const SizedBox(height: 18),
                Center(
                  child: Text(
                    l10n.palmAnalysisDescription,
                    textAlign: TextAlign.center,
                    style: AppTypography.serifBody(
                        size: 12, color: AppColors.textTertiary),
                  ),
                ),
                const SizedBox(height: 22),
                PillButton(
                  label: l10n.handInsightAnalyze,
                  trailingIcon: Icons.arrow_forward,
                  onTap: (!hasAny || _isLoading) ? null : _analyze,
                ),
                if (_isLoading) ...[
                  const SizedBox(height: 18),
                  _buildLoadingCard(l10n),
                ],
                if (_result != null) ...[
                  const SizedBox(height: 22),
                  FortuneResultView(
                    result: _result!,
                    onShare: _shareResult,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _copyResult,
                          icon: const Icon(Icons.copy,
                              size: 18, color: AppColors.gold),
                          label: Text(
                            l10n.copyResult,
                            style: const TextStyle(color: AppColors.gold),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                                color: AppColors.gold, width: 1),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                                borderRadius: AppRadius.smAll),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _shareResult,
                          icon: const Icon(Icons.share, size: 18),
                          label: Text(l10n.shareResult),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.accent,
                            foregroundColor: AppColors.textOnPrimary,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                                borderRadius: AppRadius.smAll),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingCard(AppLocalizations l10n) {
    return StreamBuilder(
      stream: Stream.periodic(const Duration(seconds: 1)),
      builder: (context, _) {
        final elapsed = _analysisStartTime != null
            ? DateTime.now().difference(_analysisStartTime!).inSeconds
            : 0;
        final remaining =
            (_estimatedSeconds - elapsed).clamp(0, _estimatedSeconds);
        final progress = _estimatedSeconds > 0 ? elapsed / _estimatedSeconds : 0.0;
        return Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            borderRadius: AppRadius.lgAll,
            border: Border.all(color: AppColors.hairGold, width: 1),
            color: AppColors.gold.withValues(alpha: 0.04),
          ),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 60,
                    height: 60,
                    child: CircularProgressIndicator(
                      value: progress > 1.0 ? null : progress.toDouble(),
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(AppColors.gold),
                      backgroundColor: AppColors.hair,
                      strokeWidth: 5,
                    ),
                  ),
                  Text(
                    remaining > 0 ? '${remaining}s' : '...',
                    style: AppTypography.sans(
                      size: 13,
                      weight: FontWeight.bold,
                      color: AppColors.gold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Text(l10n.analysisInProgress,
                  style: AppTypography.serifTitle(size: 16)),
              const SizedBox(height: 6),
              Text(
                l10n.estimatedTime(_estimatedSeconds.toString()),
                style: AppTypography.serifBody(
                    size: 12, color: AppColors.textSecondary),
              ),
              if (elapsed > _estimatedSeconds) ...[
                const SizedBox(height: 6),
                Text(
                  l10n.almostDone,
                  style: AppTypography.serifBody(
                      size: 12, italic: true, color: AppColors.gold),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  void _showCaptureSheet(bool isLeftHand) {
    final l10n = AppLocalizations.of(context)!;
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        decoration: BoxDecoration(
          color: AppColors.ink,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border.all(color: AppColors.hairGold, width: 1),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.hair,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 14),
            MonoLabel(isLeftHand ? '· left hand ·' : '· right hand ·'),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined,
                  color: AppColors.gold),
              title:
                  Text(l10n.camera, style: AppTypography.serifTitle(size: 16)),
              onTap: () {
                Navigator.pop(context);
                _pickHandImage(isLeftHand, ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined,
                  color: AppColors.gold),
              title: Text(l10n.gallery,
                  style: AppTypography.serifTitle(size: 16)),
              onTap: () {
                Navigator.pop(context);
                _pickHandImage(isLeftHand, ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------

class _HandCard extends StatelessWidget {
  final String label;
  final File? imageFile;
  final VoidCallback? onTap;
  const _HandCard({
    required this.label,
    required this.imageFile,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final done = imageFile != null;
    final disabled = onTap == null;
    return Opacity(
      opacity: disabled ? 0.5 : 1.0,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.xlAll,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: AppRadius.xlAll,
              border: Border.all(
                color: done ? AppColors.goldLine : AppColors.hair,
                width: 1,
              ),
              color: done
                  ? AppColors.gold.withValues(alpha: 0.04)
                  : AppColors.textPrimary.withValues(alpha: 0.02),
            ),
          child: Row(
            children: [
              SizedBox(
                width: 72,
                height: 72,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: AppRadius.lgAll,
                    color: done ? AppColors.goldSoft : AppColors.hair,
                    border: Border.all(
                      color: done ? AppColors.goldLine : AppColors.hair,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: imageFile != null
                      ? Image.file(imageFile!, fit: BoxFit.cover)
                      : Icon(
                          Icons.camera_alt_outlined,
                          color: done ? AppColors.gold : AppColors.textTertiary,
                          size: 22,
                        ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: AppTypography.serifTitle(size: 18)),
                    const SizedBox(height: 3),
                    Text(
                      done ? '담겼어요' : '아직 기다리는 중',
                      style: AppTypography.serifBody(
                          size: 11, color: AppColors.textTertiary),
                    ),
                  ],
                ),
              ),
              Icon(
                done ? Icons.refresh : Icons.add,
                color: done ? AppColors.gold : AppColors.textTertiary,
                size: 18,
              ),
            ],
          ),
          ),
        ),
      ),
    );
  }
}
