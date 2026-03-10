import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:provider/provider.dart';
import '../services/user_profile_service.dart';
import '../services/chatgpt_service.dart';
import '../services/credit_service.dart';
import '../services/language_service.dart';
import '../services/report_history_service.dart';
import '../services/feature_usage_service.dart';
import '../services/image_service.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/fortune_result.dart';
import '../models/report_history.dart';
import '../widgets/fortune_result_view.dart';
import '../widgets/common_states.dart';
import '../widgets/credit_purchase_sheet.dart';
import 'package:image_picker/image_picker.dart';

class FaceReadingScreen extends StatefulWidget {
  const FaceReadingScreen({super.key});

  @override
  State<FaceReadingScreen> createState() => _FaceReadingScreenState();
}

class _FaceReadingScreenState extends State<FaceReadingScreen> {
  final _profileService = UserProfileService();

  File? _faceImage;
  FortuneResult? _result;
  bool _isLoading = false;

  Future<void> _pickImage(ImageSource source) async {
    try {
      final image = source == ImageSource.camera
          ? await ImageService.pickImageFromCamera()
          : await ImageService.pickImageFromGallery();
      if (image != null) {
        setState(() => _faceImage = image);
      }
    } catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.imageSelectionFailed(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _checkCreditsAndAnalyze() async {
    if (_faceImage == null) return;

    final creditService = context.read<CreditService>();
    if (creditService.hasCredits) {
      await creditService.useCredit();
      _analyzeFace();
    } else {
      final purchased = await showCreditPurchaseSheet(context);
      if (purchased && mounted) {
        final cs = context.read<CreditService>();
        if (cs.hasCredits) {
          await cs.useCredit();
          _analyzeFace();
        }
      }
    }
  }

  Future<void> _analyzeFace() async {
    if (_faceImage == null) return;

    setState(() => _isLoading = true);

    try {
      final languageService = Provider.of<LanguageService>(context, listen: false);
      final profile = _profileService.currentProfile;

      final result = await ChatGPTService.analyzeFaceReading(
        faceImage: _faceImage!,
        profile: profile,
        language: languageService.currentLocale.languageCode,
      );

      setState(() {
        _result = result;
        _isLoading = false;
      });
      _saveReport(result);
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!
                .fortuneGenerationError(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _saveReport(FortuneResult result) {
    context.read<ReportHistoryService>().save(
          type: ReportType.faceReading,
          result: result,
        );
    context.read<FeatureUsageService>().recordUsage(ReportType.faceReading);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          l10n.faceReadingTitle,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        actions: [
          if (_result != null)
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: l10n.refresh,
              onPressed: () => setState(() {
                _result = null;
                _faceImage = null;
              }),
            ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: AppColors.backgroundGradient,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                if (_isLoading)
                  AppLoadingWidget(
                    message: l10n.analyzingFaceReading,
                    subMessage: 'AI Face Reading...',
                  )
                else if (_result != null) ...[
                  FortuneResultView(
                    result: _result!,
                    onShare: _shareResult,
                  ),
                  const SizedBox(height: 16),
                  _buildActionButtons(l10n),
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
                ] else
                  _buildCaptureScreen(l10n),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCaptureScreen(AppLocalizations l10n) {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: AppRadius.lgAll,
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            children: [
              const Icon(Icons.face, size: 56, color: AppColors.accent),
              const SizedBox(height: 16),
              Text(
                l10n.faceReadingTitle,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.faceInstruction,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Image preview or capture buttons
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: AppRadius.lgAll,
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            children: [
              if (_faceImage != null) ...[
                ClipRRect(
                  borderRadius: AppRadius.mdAll,
                  child: Image.file(
                    _faceImage!,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton.icon(
                      onPressed: () => _pickImage(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt, size: 18),
                      label: Text(l10n.retakePhoto),
                    ),
                    const SizedBox(width: 16),
                    TextButton.icon(
                      onPressed: () => _pickImage(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library, size: 18),
                      label: Text(l10n.selectAgain),
                    ),
                  ],
                ),
              ] else ...[
                Row(
                  children: [
                    Expanded(
                      child: _buildImageSourceButton(
                        icon: Icons.camera_alt,
                        label: l10n.takeFromCamera,
                        onTap: () => _pickImage(ImageSource.camera),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildImageSourceButton(
                        icon: Icons.photo_library,
                        label: l10n.selectFromGallery,
                        onTap: () => _pickImage(ImageSource.gallery),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),

        if (_faceImage != null) ...[
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _checkCreditsAndAnalyze,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
              ),
              child: Text(
                l10n.analyzeFaceReading,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildImageSourceButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      borderRadius: AppRadius.mdAll,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 32),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: AppRadius.mdAll,
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.accent, size: 36),
            const SizedBox(height: 10),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: Material(
            color: AppColors.surfaceLight,
            borderRadius: AppRadius.mdAll,
            child: InkWell(
              borderRadius: AppRadius.mdAll,
              onTap: _copyResult,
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
              onTap: _shareResult,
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

  Future<void> _copyResult() async {
    if (_result != null) {
      await Clipboard.setData(ClipboardData(text: _result!.toShareText()));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.copiedToClipboard),
            backgroundColor: AppColors.surfaceLight,
          ),
        );
      }
    }
  }

  void _shareResult() {
    if (_result != null) {
      final profile = _profileService.currentProfile;
      final l10n = AppLocalizations.of(context)!;
      final now = DateTime.now();
      final shareText = '''
${l10n.shareFaceReadingTitle(profile?.name ?? '', '${now.year}.${now.month}.${now.day}')}

${_result!.toShareText()}

${l10n.shareAppFooter}
      ''';
      Share.share(shareText);
    }
  }
}
