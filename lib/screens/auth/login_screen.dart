import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../config/app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../services/auth_service.dart';
import '../../widgets/observatory.dart';
import '../../utils/page_transitions.dart';
import '../onboarding_screen.dart';
import '../main_shell.dart';
import 'privacy_policy_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isAppleLoading = false;
  bool _isGoogleLoading = false;
  bool _isAnonymousLoading = false;

  bool get _isAnyLoading => _isAppleLoading || _isGoogleLoading || _isAnonymousLoading;

  Future<void> _handleSignIn(Future<bool> Function() signIn, String type) async {
    setState(() {
      switch (type) {
        case 'apple':
          _isAppleLoading = true;
          break;
        case 'google':
          _isGoogleLoading = true;
          break;
        case 'anonymous':
          _isAnonymousLoading = true;
          break;
      }
    });

    try {
      final success = await signIn();
      if (!mounted) return;

      if (success) {
        _navigateAfterSignIn();
      } else {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.unknownError)),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isAppleLoading = false;
          _isGoogleLoading = false;
          _isAnonymousLoading = false;
        });
      }
    }
  }

  Future<void> _navigateAfterSignIn() async {
    final onboardingDone = await OnboardingScreen.isOnboardingComplete();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      FadeRoute(
        page: onboardingDone ? const MainShell() : const OnboardingScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authService = context.read<AuthService>();

    return Scaffold(
      body: StarfieldBackground(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppResponsive.horizontalPadding(context),
            ),
            child: Column(
              children: [
                const Spacer(flex: 2),
                const Crest(size: 64),
                const SizedBox(height: 28),
                SerifHeadline(
                  text: l10n.signInTitle,
                  size: 30,
                  align: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.signInSubtitle,
                  style: AppTypography.serifBody(size: 14, color: AppColors.textSecondary),
                  textAlign: TextAlign.center,
                ),
                const Spacer(flex: 2),
                // Apple — cream pill
                _SocialButton(
                  onTap: _isAnyLoading ? null : () => _handleSignIn(() => authService.signInWithApple(), 'apple'),
                  loading: _isAppleLoading,
                  cream: true,
                  leading: const Icon(Icons.apple, size: 18, color: AppColors.midnight),
                  label: l10n.signInWithApple,
                ),
                const SizedBox(height: 10),
                // Google — ghost pill
                _SocialButton(
                  onTap: _isAnyLoading ? null : () => _handleSignIn(() => authService.signInWithGoogle(), 'google'),
                  loading: _isGoogleLoading,
                  cream: false,
                  leading: const Icon(Icons.g_mobiledata, size: 24, color: AppColors.gold),
                  label: l10n.signInWithGoogle,
                ),
                const SizedBox(height: 22),
                // subtle "or" divider
                Row(
                  children: [
                    Expanded(child: GoldHairline()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: MonoLabel('or', size: 9, color: AppColors.textTertiary),
                    ),
                    Expanded(child: GoldHairline()),
                  ],
                ),
                const SizedBox(height: 18),
                // Continue without account
                TextButton(
                  onPressed: _isAnyLoading
                      ? null
                      : () => _handleSignIn(() => authService.signInAnonymously(), 'anonymous'),
                  child: _isAnonymousLoading
                      ? const SizedBox(
                          width: 18, height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 1.5,
                            color: AppColors.gold,
                          ),
                        )
                      : Text(
                          l10n.continueWithoutAccount,
                          style: AppTypography.serifBody(
                            size: 14,
                            color: AppColors.gold,
                          ).copyWith(
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.goldLine,
                            decorationThickness: 1,
                          ),
                        ),
                ),
                const Spacer(flex: 1),
                // Privacy policy
                GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    Navigator.push(
                      context,
                      SlideUpRoute(page: const PrivacyPolicyScreen()),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      l10n.privacyPolicy,
                      style: AppTypography.mono(
                        size: 9,
                        color: AppColors.textMuted,
                        letterSpacing: 2.4,
                      ).copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.textMuted,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final VoidCallback? onTap;
  final bool loading;
  final bool cream;
  final Widget leading;
  final String label;

  const _SocialButton({
    required this.onTap,
    required this.loading,
    required this.cream,
    required this.leading,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onTap == null ? 0.6 : 1.0,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.pillAll,
          child: Container(
            height: 52,
            decoration: BoxDecoration(
              color: cream ? AppColors.textPrimary : Colors.transparent,
              borderRadius: AppRadius.pillAll,
              border: Border.all(
                color: cream ? const Color(0xFFE6DFCD) : AppColors.hairGold,
                width: 1,
              ),
            ),
            child: loading
                ? Center(
                    child: SizedBox(
                      width: 18, height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 1.5,
                        color: cream ? AppColors.midnight : AppColors.gold,
                      ),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      leading,
                      const SizedBox(width: 10),
                      Text(
                        label,
                        style: AppTypography.sans(
                          size: 14,
                          weight: FontWeight.w600,
                          color: cream ? AppColors.midnight : AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
