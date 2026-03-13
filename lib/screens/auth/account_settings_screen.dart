import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../config/app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../services/auth_service.dart';
import '../../widgets/social_sign_in_button.dart';
import '../../utils/page_transitions.dart';
import 'privacy_policy_screen.dart';

class AccountSettingsScreen extends StatefulWidget {
  const AccountSettingsScreen({super.key});

  @override
  State<AccountSettingsScreen> createState() => _AccountSettingsScreenState();
}

class _AccountSettingsScreenState extends State<AccountSettingsScreen> {
  bool _isLoading = false;

  String _providerDisplayName(String provider) {
    switch (provider) {
      case 'apple':
        return 'Apple';
      case 'google':
        return 'Google';
      case 'anonymous':
        return 'Anonymous';
      default:
        return provider;
    }
  }

  IconData _providerIcon(String provider) {
    switch (provider) {
      case 'apple':
        return Icons.apple;
      case 'google':
        return Icons.g_mobiledata;
      default:
        return Icons.person_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authService = context.watch<AuthService>();
    final provider = authService.providerName;
    final isAuth = authService.isAuthenticated;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          l10n.accountSettings,
          style: AppTypography.headingSmall.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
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
          padding: EdgeInsets.fromLTRB(
            AppResponsive.horizontalPadding(context),
            16,
            AppResponsive.horizontalPadding(context),
            40,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 현재 계정 상태
              _buildAccountStatusCard(context, l10n, authService, provider, isAuth),
              const SizedBox(height: 24),

              if (!isAuth) ...[
                // 계정 연결 섹션
                Text(
                  l10n.linkAccount,
                  style: AppTypography.headingSmall.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 12),
                SocialSignInButton(
                  provider: SocialProvider.apple,
                  isLoading: _isLoading,
                  onPressed: _isLoading ? () {} : () => _linkAccount(authService.signInWithApple),
                ),
                const SizedBox(height: 12),
                SocialSignInButton(
                  provider: SocialProvider.google,
                  isLoading: _isLoading,
                  onPressed: _isLoading ? () {} : () => _linkAccount(authService.signInWithGoogle),
                ),
                const SizedBox(height: 24),
              ],

              if (isAuth) ...[
                // 로그아웃 / 계정 삭제
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: AppRadius.lgAll,
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Column(
                    children: [
                      _buildTile(
                        icon: Icons.logout,
                        title: l10n.signOut,
                        onTap: () => _showSignOutDialog(context, l10n, authService),
                      ),
                      Divider(height: 1, color: AppColors.divider),
                      _buildTile(
                        icon: Icons.delete_forever,
                        title: l10n.deleteAccount,
                        onTap: () => _showDeleteAccountDialog(context, l10n, authService),
                        isDestructive: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // 개인정보처리방침
              Container(
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: AppRadius.lgAll,
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: _buildTile(
                  icon: Icons.privacy_tip_outlined,
                  title: l10n.privacyPolicy,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    Navigator.push(
                      context,
                      SlideUpRoute(page: const PrivacyPolicyScreen()),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAccountStatusCard(
    BuildContext context,
    AppLocalizations l10n,
    AuthService authService,
    String provider,
    bool isAuth,
  ) {
    return Container(
      width: double.infinity,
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
              _providerIcon(provider),
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isAuth
                      ? (authService.userEmail ?? _providerDisplayName(provider))
                      : l10n.continueWithoutAccount,
                  style: AppTypography.headingSmall.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isAuth
                      ? '${l10n.accountLinked} (${_providerDisplayName(provider)})'
                      : 'Anonymous',
                  style: AppTypography.caption.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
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
              child: Text(
                title,
                style: AppTypography.bodyMedium.copyWith(color: color),
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textTertiary, size: 20),
          ],
        ),
      ),
    );
  }

  Future<void> _linkAccount(Future<bool> Function() signIn) async {
    setState(() => _isLoading = true);
    try {
      final success = await signIn();
      if (!mounted) return;
      if (success) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.accountLinked)),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showSignOutDialog(BuildContext context, AppLocalizations l10n, AuthService authService) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.signOut),
        content: Text(l10n.signOutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await authService.signOut();
              if (context.mounted) {
                Navigator.of(context).pop();
              }
            },
            child: Text(l10n.signOut, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog(BuildContext context, AppLocalizations l10n, AuthService authService) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteAccount),
        content: Text(l10n.deleteAccountConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await authService.deleteAccount();
              if (context.mounted) {
                Navigator.of(context).pop();
              }
            },
            child: Text(l10n.deleteAccount, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
