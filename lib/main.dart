import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'screens/splash_screen.dart';
import 'services/language_service.dart';
import 'services/ad_service.dart';
import 'services/user_profile_service.dart';
import 'services/supabase_service.dart';
import 'services/report_history_service.dart';
import 'services/feature_usage_service.dart';
import 'services/credit_service.dart';
import 'services/auth_service.dart';
import 'services/credit_sync_service.dart';
import 'services/streak_service.dart';
import 'config/app_colors.dart';
import 'config/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // AdMob 초기화
  await AdService.initialize();
  // 리워드 광고 미리 로드
  AdService().loadRewardedAd();

  // Supabase 초기화
  await SupabaseService.initialize();

  // AuthService 초기화 (기존 SupabaseService.signInAnonymously() 대체)
  final authService = AuthService();
  await authService.initialize();

  final languageService = LanguageService();
  await languageService.loadLanguage();

  // UserProfile 서비스 초기화
  final userProfileService = UserProfileService();
  await userProfileService.initialize();

  // ReportHistory & FeatureUsage 서비스 초기화
  final reportHistoryService = ReportHistoryService();
  await reportHistoryService.load();
  final featureUsageService = FeatureUsageService();
  await featureUsageService.load();

  // CreditService + CreditSyncService
  final creditSyncService = CreditSyncService(authService);
  final creditService = CreditService(creditSyncService: creditSyncService);
  await creditService.load();

  // StreakService 초기화
  final streakService = StreakService();
  await streakService.load();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: languageService),
        ChangeNotifierProvider.value(value: userProfileService),
        ChangeNotifierProvider.value(value: reportHistoryService),
        ChangeNotifierProvider.value(value: featureUsageService),
        ChangeNotifierProvider.value(value: creditService),
        ChangeNotifierProvider.value(value: authService),
        ChangeNotifierProvider.value(value: streakService),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageService>(
      builder: (context, languageService, child) {
        return MaterialApp(
          title: 'Fortella',
          theme: ThemeData(
            brightness: Brightness.dark,
            fontFamily: AppTypography.fontFamily,
            scaffoldBackgroundColor: AppColors.background,
            primaryColor: AppColors.primary,
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primary,
              secondary: AppColors.accent,
              surface: AppColors.surface,
              onPrimary: AppColors.textOnPrimary,
              onSurface: AppColors.textPrimary,
            ),
            textTheme: const TextTheme(
              headlineLarge: AppTypography.headingLarge,
              headlineMedium: AppTypography.headingMedium,
              headlineSmall: AppTypography.headingSmall,
              bodyLarge: AppTypography.bodyLarge,
              bodyMedium: AppTypography.bodyMedium,
              bodySmall: AppTypography.bodySmall,
              labelLarge: AppTypography.labelLarge,
              labelMedium: AppTypography.labelMedium,
              labelSmall: AppTypography.labelSmall,
            ).apply(
              bodyColor: AppColors.textPrimary,
              displayColor: AppColors.textPrimary,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.transparent,
              elevation: 0,
              foregroundColor: AppColors.textPrimary,
            ),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: AppColors.surface,
              selectedItemColor: AppColors.primary,
              unselectedItemColor: AppColors.textTertiary,
            ),
            snackBarTheme: SnackBarThemeData(
              backgroundColor: AppColors.surfaceLight,
              contentTextStyle: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.mdAll,
              ),
              behavior: SnackBarBehavior.floating,
            ),
            dialogTheme: DialogThemeData(
              backgroundColor: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.xlAll,
              ),
              titleTextStyle: AppTypography.headingSmall.copyWith(
                color: AppColors.textPrimary,
              ),
              contentTextStyle: AppTypography.bodyLarge.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              labelStyle: const TextStyle(color: AppColors.textSecondary),
              hintStyle: const TextStyle(color: AppColors.textTertiary),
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
          // Internationalization settings
          locale: languageService.currentLocale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('ko', ''), // Korean (기본)
            Locale('en', ''), // English
            Locale('zh', ''), // Chinese (Simplified)
            Locale('ja', ''), // Japanese
            Locale('vi', ''), // Vietnamese
            Locale('hi', ''), // Hindi
          ],
          localeResolutionCallback: (locale, supportedLocales) {
            // 사용자가 설정한 언어가 있으면 그것을 우선 사용
            final currentLocale = languageService.currentLocale;
            for (var supportedLocale in supportedLocales) {
              if (supportedLocale.languageCode == currentLocale.languageCode) {
                return supportedLocale;
              }
            }
            
            // 시스템 언어 확인
            if (locale != null) {
              for (var supportedLocale in supportedLocales) {
                if (supportedLocale.languageCode == locale.languageCode) {
                  return supportedLocale;
                }
              }
            }
            
            // 마지막 fallback으로 한국어 반환
            return const Locale('ko', '');
          },
          home: const SplashScreen(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
