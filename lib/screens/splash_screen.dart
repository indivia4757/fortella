import 'package:flutter/material.dart';
import 'dart:async';
import 'package:provider/provider.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../services/auth_service.dart';
import '../utils/page_transitions.dart';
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

    Timer(AppDurations.splashWait, () async {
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
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Semantics(
            label: 'Fortella',
            image: true,
            child: Image.asset(
              'assets/splash/splash_screen.png',
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        ),
      ),
    );
  }
}
