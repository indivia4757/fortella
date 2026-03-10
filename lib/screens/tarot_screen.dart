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
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/fortune_result.dart';
import '../models/report_history.dart';
import '../widgets/fortune_result_view.dart';
import '../widgets/common_states.dart';
import '../widgets/credit_purchase_sheet.dart';
import '../utils/page_transitions.dart';
import 'profile_screen.dart';

class TarotScreen extends StatefulWidget {
  final bool isTab;
  const TarotScreen({super.key, this.isTab = false});

  @override
  State<TarotScreen> createState() => _TarotScreenState();
}

class _TarotScreenState extends State<TarotScreen> {
  final _profileService = UserProfileService();
  final _questionController = TextEditingController();

  String _selectedSpread = 'three_card';
  FortuneResult? _result;
  bool _isLoading = false;

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  Future<void> _checkCreditsAndGenerate() async {
    final profile = _profileService.currentProfile;
    if (profile?.hasCompleteProfile != true) return;

    final creditService = context.read<CreditService>();
    if (creditService.hasCredits) {
      await creditService.useCredit();
      _generateTarotReading();
    } else {
      final purchased = await showCreditPurchaseSheet(context);
      if (purchased && mounted) {
        final cs = context.read<CreditService>();
        if (cs.hasCredits) {
          await cs.useCredit();
          _generateTarotReading();
        }
      }
    }
  }

  Future<void> _generateTarotReading() async {
    final profile = _profileService.currentProfile;
    if (profile?.hasCompleteProfile != true) return;

    setState(() => _isLoading = true);

    try {
      final languageService =
          Provider.of<LanguageService>(context, listen: false);
      final result = await ChatGPTService.generateTarotReading(
        profile: profile!,
        spread: _selectedSpread,
        language: languageService.currentLocale.languageCode,
        question: _questionController.text.trim().isNotEmpty
            ? _questionController.text.trim()
            : null,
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
          type: ReportType.tarot,
          result: result,
          subtitle: _selectedSpread,
        );
    context.read<FeatureUsageService>().recordUsage(ReportType.tarot);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final profile = _profileService.currentProfile;

    if (profile?.hasCompleteProfile != true) {
      if (widget.isTab) {
        return _buildTabProfileRequired(l10n);
      }
      return AppProfileRequiredScreen(
        appBarTitle: l10n.tarotReading,
        title: l10n.profileRequired,
        message: l10n.profileRequiredMessage(l10n.tarotReading),
        actionLabel: l10n.goToProfileSettings,
        onAction: () => Navigator.pop(context),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          l10n.tarotReading,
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
              onPressed: _checkCreditsAndGenerate,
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
                  _buildLoadingWidget()
                else if (_result != null) ...[
                  FortuneResultView(
                    result: _result!,
                    onShare: _shareResult,
                  ),
                  const SizedBox(height: 16),
                  _buildActionButtons(),
                  const SizedBox(height: 12),
                  Text(
                    l10n.tarotDisclaimer,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 11,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ] else
                  _buildInputScreen(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabProfileRequired(AppLocalizations l10n) {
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
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.style, size: 64, color: AppColors.accent),
                  const SizedBox(height: 20),
                  Text(
                    l10n.tarotReading,
                    style: AppTypography.headingMedium.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.profileRequiredMessage(l10n.tarotReading),
                    style: AppTypography.bodyLarge.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.push(
                      context,
                      SlideUpRoute(page: const ProfileScreen()),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                    ),
                    child: Text(l10n.goToProfileSettings),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputScreen() {
    final l10n = AppLocalizations.of(context)!;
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
              const Icon(Icons.auto_awesome, size: 56, color: AppColors.accent),
              const SizedBox(height: 16),
              Text(
                l10n.tarotReading,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.tarotInstruction,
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

        // Spread Selection
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: AppRadius.lgAll,
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.selectSpread,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              _buildSpreadOption('three_card', l10n.threeCardSpread, '3'),
              const SizedBox(height: 8),
              _buildSpreadOption('five_card', l10n.fiveCardSpread, '5'),
              const SizedBox(height: 8),
              _buildSpreadOption('celtic_cross', l10n.celticCrossSpread, '10'),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Question Input
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: AppRadius.lgAll,
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.tarotQuestion,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _questionController,
                style: const TextStyle(color: AppColors.textPrimary),
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: l10n.tarotQuestionHint,
                  hintStyle: const TextStyle(color: AppColors.textTertiary),
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: AppRadius.mdAll,
                    borderSide: const BorderSide(color: AppColors.cardBorder),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: AppRadius.mdAll,
                    borderSide: const BorderSide(color: AppColors.cardBorder),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: AppRadius.mdAll,
                    borderSide: const BorderSide(color: AppColors.accent),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Generate Button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _checkCreditsAndGenerate,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
            ),
            child: Text(
              l10n.startTarotReading,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSpreadOption(String value, String label, String cardCount) {
    final isSelected = _selectedSpread == value;
    return InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
        setState(() => _selectedSpread = value);
      },
      borderRadius: AppRadius.mdAll,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accent.withValues(alpha: 0.15) : AppColors.surface,
          borderRadius: AppRadius.mdAll,
          border: Border.all(
            color: isSelected ? AppColors.accent : AppColors.cardBorder,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: isSelected
                    ? const LinearGradient(colors: AppColors.buttonGradient)
                    : null,
                color: isSelected ? null : AppColors.surfaceLight,
                borderRadius: AppRadius.smAll,
              ),
              child: Center(
                child: Text(
                  cardCount,
                  style: TextStyle(
                    color: isSelected
                        ? AppColors.textOnPrimary
                        : AppColors.textSecondary,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: isSelected
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: AppColors.accent, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingWidget() {
    final l10n = AppLocalizations.of(context)!;
    return AppLoadingWidget(
      message: l10n.generatingTarot,
      subMessage: 'AI Tarot Reading...',
    );
  }

  Widget _buildActionButtons() {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(
            icon: Icons.copy,
            label: l10n.copyResult,
            onTap: _copyResult,
            color: AppColors.surfaceLight,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildActionButton(
            icon: Icons.share,
            label: l10n.shareResult,
            onTap: _shareResult,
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
    if (_result != null) {
      await Clipboard.setData(
          ClipboardData(text: _result!.toShareText()));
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
      final profile = _profileService.currentProfile!;
      final l10n = AppLocalizations.of(context)!;
      final now = DateTime.now();
      final shareText = '''
${l10n.shareTarotTitle(profile.name ?? '', '${now.year}.${now.month}.${now.day}')}

${_result!.toShareText()}

${l10n.shareAppFooter}
      ''';
      Share.share(shareText);
    }
  }
}
