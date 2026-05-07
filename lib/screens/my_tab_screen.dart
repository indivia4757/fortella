import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../services/language_service.dart';
import '../services/user_profile_service.dart';
import '../services/report_history_service.dart';
import '../services/auth_service.dart';
import '../services/credit_service.dart';
import '../services/referral_service.dart';
import '../utils/page_transitions.dart';
import '../widgets/observatory.dart';
import 'profile_screen.dart';
import 'auth/account_settings_screen.dart';
import 'auth/privacy_policy_screen.dart';

class MyTabScreen extends StatefulWidget {
  const MyTabScreen({super.key});

  @override
  State<MyTabScreen> createState() => _MyTabScreenState();
}

class _MyTabScreenState extends State<MyTabScreen> {
  final _referralCodeController = TextEditingController();

  @override
  void dispose() {
    _referralCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final profileService = UserProfileService();
    final profile = profileService.currentProfile;
    final hasProfile = profile?.hasCompleteProfile ?? false;

    return Scaffold(
      body: StarfieldBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              AppResponsive.horizontalPadding(context), 14,
              AppResponsive.horizontalPadding(context), 32,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const MonoLabel('· you · 나의 페이지 ·'),
                const SizedBox(height: 14),
                SerifHeadline(
                  text: '나의 ',
                  italicAccent: '페이지',
                  size: 30,
                ),
                const SizedBox(height: 22),
                _buildProfileCard(context, l10n, profile, hasProfile),
                const SizedBox(height: 16),
                _buildReferralCard(context, l10n),
                const SizedBox(height: 24),
                _buildSettingsSection(context, l10n),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard(
    BuildContext context,
    AppLocalizations l10n,
    dynamic profile,
    bool hasProfile,
  ) {
    return InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
        Navigator.push(context, SlideUpRoute(page: const ProfileScreen()));
      },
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
              radius: 28,
              backgroundColor: Colors.white.withValues(alpha: 0.2),
              child: Icon(
                hasProfile ? Icons.person : Icons.person_add,
                color: Colors.white,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hasProfile && profile!.name != null && profile.name!.isNotEmpty
                        ? profile.name!
                        : l10n.profileRequired,
                    style: AppTypography.headingSmall.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    hasProfile
                        ? l10n.profileSettings
                        : l10n.onboardingSetupProfile,
                    style: AppTypography.caption.copyWith(
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReferralCard(BuildContext context, AppLocalizations l10n) {
    final referralService = context.watch<ReferralService>();
    final myCode = referralService.myCode ?? '------';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.card_giftcard, color: AppColors.accent, size: 22),
              const SizedBox(width: 8),
              Text(
                l10n.referralTitle,
                style: AppTypography.labelLarge.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            l10n.referralDesc,
            style: AppTypography.caption.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 14),
          // 내 추천 코드
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: AppRadius.mdAll,
            ),
            child: Row(
              children: [
                Text(
                  l10n.referralMyCode,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  myCode,
                  style: AppTypography.labelLarge.copyWith(
                    color: AppColors.accent,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                InkWell(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: myCode));
                    HapticFeedback.lightImpact();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.copiedToClipboard),
                        backgroundColor: AppColors.surfaceLight,
                      ),
                    );
                  },
                  child: const Icon(Icons.copy, color: AppColors.textTertiary, size: 18),
                ),
                const SizedBox(width: 12),
                InkWell(
                  onTap: () {
                    Share.share(l10n.referralShareText(myCode));
                  },
                  child: const Icon(Icons.share, color: AppColors.accent, size: 18),
                ),
              ],
            ),
          ),
          if (referralService.referralCount > 0)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                l10n.referralCount(referralService.referralCount),
                style: AppTypography.caption.copyWith(
                  color: AppColors.accent,
                ),
              ),
            ),
          const SizedBox(height: 14),
          // 추천 코드 입력
          if (!referralService.hasAppliedCode) ...[
            Text(
              l10n.referralEnterCode,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _referralCodeController,
                    textCapitalization: TextCapitalization.characters,
                    maxLength: 6,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: InputDecoration(
                      counterText: '',
                      hintText: 'XXXXXX',
                      hintStyle: const TextStyle(color: AppColors.textTertiary),
                      filled: true,
                      fillColor: AppColors.surface,
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      border: OutlineInputBorder(
                        borderRadius: AppRadius.mdAll,
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _applyReferralCode(context, l10n),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
                  ),
                  child: Text(l10n.referralApply),
                ),
              ],
            ),
          ] else
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.1),
                borderRadius: AppRadius.mdAll,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check_circle, color: AppColors.success, size: 16),
                  const SizedBox(width: 6),
                  Text(
                    l10n.referralAlreadyApplied,
                    style: AppTypography.caption.copyWith(color: AppColors.success),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _applyReferralCode(BuildContext context, AppLocalizations l10n) async {
    final code = _referralCodeController.text.trim();
    if (code.isEmpty) return;

    final referralService = context.read<ReferralService>();
    final creditService = context.read<CreditService>();
    final result = await referralService.applyCode(code, creditService);

    if (!context.mounted) return;

    final String message;
    switch (result) {
      case ReferralResult.success:
        message = l10n.referralSuccess(ReferralService.rewardCredits);
        _referralCodeController.clear();
        break;
      case ReferralResult.invalidCode:
        message = l10n.referralInvalidCode;
        break;
      case ReferralResult.ownCode:
        message = l10n.referralOwnCode;
        break;
      case ReferralResult.alreadyUsed:
        message = l10n.referralAlreadyUsed;
        break;
      case ReferralResult.error:
        message = l10n.referralError;
        break;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: result == ReferralResult.success
            ? AppColors.success
            : AppColors.surfaceLight,
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.settingsTitle,
          style: AppTypography.headingSmall.copyWith(
            color: AppColors.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: AppRadius.lgAll,
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            children: [
              _buildSettingsTile(
                context,
                icon: Icons.person_outline,
                title: l10n.accountSettings,
                subtitle: _getAccountStatusText(context),
                onTap: () {
                  HapticFeedback.lightImpact();
                  Navigator.push(context, SlideUpRoute(page: const AccountSettingsScreen()));
                },
              ),
              Divider(height: 1, color: AppColors.divider),
              _buildSettingsTile(
                context,
                icon: Icons.language,
                title: _getCurrentLanguageName(context),
                onTap: () => _showLanguagePicker(context),
              ),
              Divider(height: 1, color: AppColors.divider),
              _buildSettingsTile(
                context,
                icon: Icons.privacy_tip_outlined,
                title: l10n.privacyPolicy,
                onTap: () {
                  HapticFeedback.lightImpact();
                  Navigator.push(context, SlideUpRoute(page: const PrivacyPolicyScreen()));
                },
              ),
              Divider(height: 1, color: AppColors.divider),
              _buildSettingsTile(
                context,
                icon: Icons.delete_outline,
                title: l10n.clearAllData,
                onTap: () => _showClearDataDialog(context, l10n),
                isDestructive: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  String? _getAccountStatusText(BuildContext context) {
    final authService = context.watch<AuthService>();
    if (authService.isAuthenticated) {
      final provider = authService.providerName;
      switch (provider) {
        case 'apple':
          return 'Apple';
        case 'google':
          return 'Google';
        default:
          return provider;
      }
    }
    return null; // anonymous
  }

  Widget _buildSettingsTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
    String? subtitle,
  }) {
    final color = isDestructive ? Colors.red : AppColors.textPrimary;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.bodyMedium.copyWith(color: color),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: AppTypography.caption.copyWith(color: AppColors.textTertiary),
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textTertiary, size: 20),
          ],
        ),
      ),
    );
  }

  String _getCurrentLanguageName(BuildContext context) {
    final languageService = context.watch<LanguageService>();
    final current = LanguageService.supportedLanguages.firstWhere(
      (l) => l['code'] == languageService.currentLocale.languageCode,
      orElse: () => LanguageService.supportedLanguages.first,
    );
    return '${current['flag']} ${current['name']}';
  }

  void _showLanguagePicker(BuildContext context) {
    final languageService = Provider.of<LanguageService>(context, listen: false);

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textTertiary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            ...LanguageService.supportedLanguages.map((language) {
              final isSelected = languageService.currentLocale.languageCode == language['code'];
              return ListTile(
                leading: Text(language['flag']!, style: const TextStyle(fontSize: 24)),
                title: Text(
                  language['name']!,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                trailing: isSelected
                    ? const Icon(Icons.check_circle, color: AppColors.accent)
                    : null,
                onTap: () {
                  languageService.changeLanguage(language['code']!);
                  Navigator.pop(ctx);
                },
              );
            }),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _showClearDataDialog(BuildContext context, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.clearAllData),
        content: Text(l10n.clearAllDataConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await context.read<ReportHistoryService>().clearAll();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.dataCleared)),
                );
              }
            },
            child: Text(l10n.clearAllData, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
