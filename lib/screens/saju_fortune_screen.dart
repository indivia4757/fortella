import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../services/chatgpt_service.dart';
import '../services/language_service.dart';
import '../services/ad_service.dart';
import '../services/report_service.dart';
import '../services/user_profile_service.dart';
import '../config/app_colors.dart';
import '../l10n/app_localizations.dart';
import 'profile_screen.dart';

class SajuFortuneScreen extends StatefulWidget {
  const SajuFortuneScreen({super.key});

  @override
  State<SajuFortuneScreen> createState() => _SajuFortuneScreenState();
}

class _SajuFortuneScreenState extends State<SajuFortuneScreen> {
  String? _fortuneResult;
  bool _isLoading = false;
  final ScrollController _scrollController = ScrollController();
  final AdService _adService = AdService();

  @override
  void initState() {
    super.initState();
    _adService.loadInterstitialAd();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _adService.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  Future<void> _showAdAndAnalyze() async {
    _adService.resetAdWatchedStatus();

    if (_adService.isInterstitialAdReady) {
      await _adService.showInterstitialAd(
        onAdWatched: () async {
          final localizations = AppLocalizations.of(context)!;
          print(localizations.adWatchedAutoAnalysis);
          await _performSajuAnalysis();
        },
        onAdClosed: () {
          if (!_adService.wasAdWatched) {
            final localizations = AppLocalizations.of(context)!;
            print(localizations.adNotWatchedMessage);
            _showAdSkippedMessage();
          }
        },
      );
    } else {
      final localizations = AppLocalizations.of(context)!;
      print(localizations.adLoadingWaitMessage);
      _showAdLoadingMessage();
      _adService.loadInterstitialAd();
    }
  }

  Future<void> _performSajuAnalysis() async {
    final profileService = UserProfileService();
    final profile = profileService.currentProfile;

    if (profile == null || !profile.hasCompleteProfile) {
      _showErrorDialog(AppLocalizations.of(context)!.profileRequired);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    _scrollToBottom();

    try {
      final languageService = Provider.of<LanguageService>(context, listen: false);
      final currentLanguage = languageService.currentLocale.languageCode;

      final result = await ChatGPTService.analyzeSajuFortune(
        profile: profile,
        language: currentLanguage,
      );

      setState(() {
        _fortuneResult = result;
        _isLoading = false;
      });

      _adService.loadInterstitialAd();
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showErrorDialog('${AppLocalizations.of(context)!.error}: $e');

      _adService.loadInterstitialAd();
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          AppLocalizations.of(context)!.error,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          message,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 15,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              backgroundColor: AppColors.accent.withValues(alpha: 0.1),
              side: BorderSide(color: AppColors.accent, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              AppLocalizations.of(context)!.ok,
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAdSkippedMessage() {
    if (!mounted) return;

    final localizations = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          localizations.adSkippedSajuMessage,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: AppColors.surfaceLight,
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: localizations.ok,
          textColor: AppColors.accent,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  void _showAdLoadingMessage() {
    if (!mounted) return;

    final localizations = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          localizations.adLoadingWaitMessage,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: AppColors.surfaceLight,
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: localizations.ok,
          textColor: AppColors.accent,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  Future<void> _copyResult() async {
    if (_fortuneResult != null) {
      try {
        await Clipboard.setData(ClipboardData(text: _fortuneResult!));

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context)!.copiedToClipboard,
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: AppColors.surfaceLight,
              duration: const Duration(seconds: 2),
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          final localizations = AppLocalizations.of(context)!;
          _showErrorDialog(localizations.copyFailed(e.toString()));
        }
      }
    }
  }

  Future<void> _shareResult() async {
    if (_fortuneResult != null) {
      try {
        await Share.share(
          '${AppLocalizations.of(context)!.shareSajuTitle}\n\n$_fortuneResult\n\n${AppLocalizations.of(context)!.shareAppFooter}',
          subject: AppLocalizations.of(context)!.shareSajuTitle,
        );
      } catch (e) {
        if (mounted) {
          final localizations = AppLocalizations.of(context)!;
          _showErrorDialog(localizations.shareFailed(e.toString()));
        }
      }
    }
  }

  void _showReportDialog() {
    final TextEditingController reasonController = TextEditingController();
    final localizations = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          localizations.reportTitle,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localizations.reportDescription,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              maxLines: 4,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: localizations.reportReasonHint,
                hintStyle: const TextStyle(color: AppColors.textTertiary),
                filled: true,
                fillColor: AppColors.cardBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.accent),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              localizations.cancel,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 15,
              ),
            ),
          ),
          TextButton(
            onPressed: () async {
              final reason = reasonController.text.trim();
              if (reason.isNotEmpty) {
                Navigator.pop(context);
                await _submitReport(reason);
              }
            },
            child: Text(
              localizations.submit,
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _submitReport(String reason) async {
    try {
      final localizations = AppLocalizations.of(context)!;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          backgroundColor: AppColors.surface,
          content: Row(
            children: [
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
              ),
              const SizedBox(width: 16),
              Text(
                localizations.reportProcessing,
                style: const TextStyle(color: AppColors.textPrimary),
              ),
            ],
          ),
        ),
      );

      final success = await ReportService.submitReport(reason, _fortuneResult ?? '');

      if (mounted) {
        Navigator.pop(context);
      }

      if (success) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context)!.reportSubmitted,
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: AppColors.surfaceLight,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      } else {
        if (mounted) {
          final localizations = AppLocalizations.of(context)!;
          _showErrorDialog(localizations.reportError(localizations.unknownError));
        }
      }
    } catch (e) {
      if (mounted) {
        Navigator.pop(context);
        final localizations = AppLocalizations.of(context)!;
        _showErrorDialog(localizations.reportError(e.toString()));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final profileService = UserProfileService();
    final profile = profileService.currentProfile;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.sajuFortune,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.surface,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primary),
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
            controller: _scrollController,
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildInstructionCard(),
                const SizedBox(height: 20),
                if (profile?.hasCompleteProfile == true) ...[
                  _buildProfileSummaryCard(profile!),
                  const SizedBox(height: 20),
                  _buildAnalyzeButton(),
                ] else
                  _buildNoProfileCard(),
                const SizedBox(height: 20),
                if (_isLoading) _buildLoadingWidget(localizations),
                if (_fortuneResult != null) _buildFortuneResult(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInstructionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Icon(
            Icons.auto_awesome,
            size: 60,
            color: AppColors.accent,
          ),
          const SizedBox(height: 15),
          Text(
            AppLocalizations.of(context)!.sajuAnalysisTitle,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            AppLocalizations.of(context)!.sajuAnalysisDescription,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSummaryCard(UserProfile profile) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.myProfile,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          _buildInfoRow(AppLocalizations.of(context)!.nameLabel, profile.name ?? ''),
          if (profile.chineseName != null && profile.chineseName!.isNotEmpty)
            _buildInfoRow(AppLocalizations.of(context)!.chineseName, profile.chineseName!),
          _buildInfoRow(AppLocalizations.of(context)!.birthDate, '${profile.birthDate!.year}.${profile.birthDate!.month}.${profile.birthDate!.day}'),
          _buildInfoRow(AppLocalizations.of(context)!.birthTime, profile.birthTime!.format()),
          _buildInfoRow(AppLocalizations.of(context)!.genderLabel, profile.gender ?? ''),
          const SizedBox(height: 8),
          _buildInfoRow(AppLocalizations.of(context)!.chineseZodiacLabel, profile.chineseZodiac ?? ''),
          _buildInfoRow(AppLocalizations.of(context)!.zodiacSignLabel, profile.zodiacSign ?? ''),
          if (profile.fourPillars.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)!.fourPillars,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${profile.fourPillars['year']} ${profile.fourPillars['month']} ${profile.fourPillars['day']} ${profile.fourPillars['hour']}',
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontFamily: 'monospace',
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoProfileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Icon(
            Icons.person_outline,
            size: 60,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 20),
          Text(
            AppLocalizations.of(context)!.profileRequiredTitle,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            AppLocalizations.of(context)!.sajuProfileRequiredMessage,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfileScreen(),
                ),
              );
            },
            icon: const Icon(Icons.arrow_forward, size: 20),
            label: Text(
              AppLocalizations.of(context)!.goToProfileSettings,
              style: const TextStyle(fontSize: 16),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: AppColors.textOnPrimary,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalyzeButton() {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.accent, AppColors.accentLight],
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: _showAdAndAnalyze,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.auto_awesome, color: AppColors.textOnPrimary, size: 24),
              const SizedBox(width: 10),
              Text(
                AppLocalizations.of(context)!.viewSajuFortune,
                style: const TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingWidget(AppLocalizations localizations) {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
          ),
          const SizedBox(height: 20),
          Text(
            localizations.analyzingSaju,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFortuneResult() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.auto_awesome,
                color: AppColors.accent,
                size: 24,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.sajuResultTitle,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            _fortuneResult!,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _copyResult(),
                  icon: const Icon(Icons.copy, size: 18),
                  label: Text(AppLocalizations.of(context)!.copyResult),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.surfaceLight,
                    foregroundColor: AppColors.textOnPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _shareResult(),
                  icon: const Icon(Icons.share, size: 18),
                  label: Text(AppLocalizations.of(context)!.shareResult),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: AppColors.textOnPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _showReportDialog(),
              icon: const Icon(Icons.report, size: 18),
              label: Text(AppLocalizations.of(context)!.reportContent),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade700,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
