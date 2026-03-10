import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import '../services/user_profile_service.dart';
import '../services/chatgpt_service.dart';
import '../services/ad_service.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../utils/date_formatter.dart';
import '../services/language_service.dart';
import '../models/fortune_result.dart';
import '../widgets/fortune_result_view.dart';
import '../widgets/common_states.dart';
import '../models/report_history.dart';
import '../services/report_history_service.dart';
import '../services/feature_usage_service.dart';
import 'package:provider/provider.dart';

class TodayFortuneScreen extends StatefulWidget {
  const TodayFortuneScreen({super.key});

  @override
  State<TodayFortuneScreen> createState() => _TodayFortuneScreenState();
}

class _TodayFortuneScreenState extends State<TodayFortuneScreen> {
  final _profileService = UserProfileService();
  final _adService = AdService();
  FortuneResult? _fortuneResult;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _adService.loadRewardedAd();
  }

  Future<void> _showAdAndGenerate() async {
    final profile = _profileService.currentProfile;
    if (profile?.hasCompleteProfile != true || !profile!.hasPalmImages) {
      return;
    }

    _adService.resetAdWatchedStatus();

    if (_adService.isRewardedAdReady) {
      await _adService.showRewardedAd(
        onAdWatched: () async {
          _generateTodayFortune();
        },
        onAdClosed: () {
          if (!_adService.wasAdWatched && mounted) {
            _showAdRequiredDialog();
          }
        },
      );
    } else {
      // 광고가 아직 로드되지 않았으면 로드 시도 후 다이얼로그
      await _adService.loadRewardedAd();
      if (_adService.isRewardedAdReady) {
        _showAdAndGenerate();
      } else if (mounted) {
        _showAdRequiredDialog();
      }
    }
  }

  void _showAdRequiredDialog() {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Row(
          children: [
            Icon(Icons.warning_amber_rounded,
                color: AppColors.accent, size: 28),
            const SizedBox(width: 10),
            Text(
              localizations.adRequired,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: Text(
          localizations.todayFortuneAdRequired,
          style: const TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: Text(
              localizations.ok,
              style: const TextStyle(color: AppColors.accent),
            ),
          ),
        ],
      ),
    );

    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _generateTodayFortune() async {
    final profile = _profileService.currentProfile;
    if (profile?.hasCompleteProfile != true || !profile!.hasPalmImages) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final languageService =
          Provider.of<LanguageService>(context, listen: false);
      final fortune = await ChatGPTService.generateTodayFortune(
          profile, languageService.currentLocale.languageCode);
      setState(() {
        _fortuneResult = fortune;
        _isLoading = false;
      });
      _saveReport(fortune);
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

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

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final profile = _profileService.currentProfile;

    if (profile?.hasCompleteProfile != true) {
      return AppProfileRequiredScreen(
        appBarTitle: localizations.todayFortune,
        title: localizations.profileRequired,
        message: localizations.profileRequiredMessage(localizations.todayFortune),
        actionLabel: localizations.goToProfileSettings,
        onAction: () => Navigator.pop(context),
      );
    }

    if (!profile!.hasPalmImages) {
      return AppProfileRequiredScreen(
        appBarTitle: localizations.todayFortune,
        title: localizations.palmImageRequired,
        message: localizations.palmImageRequiredMessage(localizations.todayFortune),
        actionLabel: localizations.goToProfileSettings,
        onAction: () => Navigator.pop(context),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          localizations.todayFortune,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: localizations.refresh,
            onPressed: _showAdAndGenerate,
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
                _buildDateCard(),
                const SizedBox(height: 16),
                _buildProfileSummaryCard(profile),
                const SizedBox(height: 20),
                if (_isLoading)
                  _buildLoadingWidget()
                else if (_fortuneResult != null)
                  FortuneResultView(
                    result: _fortuneResult!,
                    onShare: _shareFortune,
                  )
                else
                  _buildGenerateButton(),
                if (_fortuneResult != null) ...[
                  const SizedBox(height: 16),
                  _buildActionButtons(),
                  const SizedBox(height: 12),
                  Text(
                    localizations.fortuneDisclaimer,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 11,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    final localizations = AppLocalizations.of(context)!;
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(
            icon: Icons.copy,
            label: localizations.copyResult,
            onTap: _copyResult,
            color: AppColors.surfaceLight,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildActionButton(
            icon: Icons.share,
            label: localizations.shareResult,
            onTap: _shareFortune,
            color: AppColors.accent,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required Color color,
  }) {
    return Material(
      color: color,
      borderRadius: AppRadius.mdAll,
      child: InkWell(
        borderRadius: AppRadius.mdAll,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: AppColors.textOnPrimary, size: 18),
              const SizedBox(width: 8),
              Text(
                label,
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
    );
  }

  Future<void> _copyResult() async {
    if (_fortuneResult != null) {
      await Clipboard.setData(
          ClipboardData(text: _fortuneResult!.toShareText()));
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

  Widget _buildDateCard() {
    final now = DateTime.now();
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          const Icon(Icons.calendar_today, color: AppColors.accent, size: 40),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Consumer<LanguageService>(
                builder: (context, languageService, child) {
                  return Text(
                    DateFormatter.formatYearMonthDayWithWeekday(
                        now, languageService.currentLocale.languageCode),
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
              ),
              const SizedBox(height: 5),
              Text(
                AppLocalizations.of(context)!.todayFortune,
                style: const TextStyle(
                    color: AppColors.textSecondary, fontSize: 14),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSummaryCard(UserProfile profile) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.person, color: AppColors.accent, size: 24),
              const SizedBox(width: 10),
              Text(
                AppLocalizations.of(context)!
                    .profileInfoTitle(profile.name ?? ''),
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: _buildInfoItem(
                    AppLocalizations.of(context)!.ageLabel,
                    AppLocalizations.of(context)!
                        .ageYears(profile.age ?? 0)),
              ),
              Expanded(
                child: _buildInfoItem(AppLocalizations.of(context)!.genderLabel,
                    profile.gender ?? ''),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        const SizedBox(height: 2),
        Text(value,
            style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildLoadingWidget() {
    final localizations = AppLocalizations.of(context)!;
    return AppLoadingWidget(
      message: localizations.generatingTodayFortune,
      subMessage: 'GPT-5.2 Deep Analysis...',
    );
  }

  Widget _buildGenerateButton() {
    final localizations = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          const Icon(Icons.auto_awesome, size: 60, color: AppColors.accent),
          const SizedBox(height: 20),
          Text(
            localizations.viewFortune,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            localizations.todayFortuneAnalysisDescription,
            style: const TextStyle(
                color: AppColors.textSecondary, fontSize: 14),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _showAdAndGenerate,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: AppRadius.mdAll),
              ),
              child: Text(
                localizations.generateTodayFortune,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _saveReport(FortuneResult result) {
    context.read<ReportHistoryService>().save(
          type: ReportType.todayFortune,
          result: result,
        );
    context.read<FeatureUsageService>().recordUsage(ReportType.todayFortune);
  }

  void _shareFortune() {
    if (_fortuneResult != null) {
      final now = DateTime.now();
      final profile = _profileService.currentProfile!;
      final localizations = AppLocalizations.of(context)!;
      final shareText = '''
${localizations.shareTodayFortuneTitle(profile.name ?? '', '${now.year}.${now.month}.${now.day}')}

${_fortuneResult!.toShareText()}

${localizations.shareAppFooter}
      ''';

      Share.share(shareText);
    }
  }
}
