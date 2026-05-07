import 'package:flutter/material.dart';
import 'dart:async';
import 'package:provider/provider.dart';
import '../config/app_theme.dart';
import '../services/auth_service.dart';
import '../utils/page_transitions.dart';
import '../widgets/observatory.dart';
import 'auth/login_screen.dart';
import 'main_shell.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  Timer? _splashTimer;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: AppDurations.splash,
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeIn,
      ),
    );

    _animationController.forward();

    _splashTimer = Timer(AppDurations.splashWait, _handleSplashComplete);
  }

  Future<void> _handleSplashComplete() async {
    if (!mounted) return;
    final authService = context.read<AuthService>();

    // 세션이 없으면 (첫 실행) → LoginScreen
    if (!authService.hasSession) {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        FadeRoute(page: const LoginScreen()),
      );
      return;
    }

    // 세션 있음 → 기존 흐름
    final onboardingDone = await OnboardingScreen.isOnboardingComplete();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      FadeRoute(
        page: onboardingDone ? const MainShell() : const OnboardingScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _splashTimer?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StarfieldBackground(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Crest(size: 82, icon: Icons.star),
                const SizedBox(height: 32),
                SerifHeadline(
                  text: 'Fort',
                  italicAccent: 'ella',
                  size: 52,
                  align: TextAlign.center,
                ),
                const SizedBox(height: 14),
                const MonoLabel('· house of readings ·', centered: true),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
