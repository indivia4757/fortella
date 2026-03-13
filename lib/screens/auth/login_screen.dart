import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../config/app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../services/auth_service.dart';
import '../../widgets/social_sign_in_button.dart';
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
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: AppColors.backgroundGradient,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppResponsive.horizontalPadding(context),
            ),
            child: Column(
              children: [
                const Spacer(flex: 2),
                // App logo & welcome
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: AppColors.buttonGradient,
                    ),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Icon(
                    Icons.auto_awesome,
                    size: 48,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.signInTitle,
                  style: AppTypography.headingLarge.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.signInSubtitle,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Spacer(flex: 2),
                // Sign in buttons
                SocialSignInButton(
                  provider: SocialProvider.apple,
                  isLoading: _isAppleLoading,
                  onPressed: _isAnyLoading
                      ? () {}
                      : () => _handleSignIn(
                            () => authService.signInWithApple(),
                            'apple',
                          ),
                ),
                const SizedBox(height: 12),
                SocialSignInButton(
                  provider: SocialProvider.google,
                  isLoading: _isGoogleLoading,
                  onPressed: _isAnyLoading
                      ? () {}
                      : () => _handleSignIn(
                            () => authService.signInWithGoogle(),
                            'google',
                          ),
                ),
                const SizedBox(height: 20),
                // Continue without account
                TextButton(
                  onPressed: _isAnyLoading
                      ? null
                      : () => _handleSignIn(
                            () => authService.signInAnonymously(),
                            'anonymous',
                          ),
                  child: _isAnonymousLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.textSecondary,
                          ),
                        )
                      : Text(
                          l10n.continueWithoutAccount,
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.textSecondary,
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
                      style: AppTypography.caption.copyWith(
                        color: AppColors.textTertiary,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.textTertiary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
