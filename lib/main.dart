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
import 'services/referral_service.dart';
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

  // ReferralService 초기화
  final referralService = ReferralService();
  await referralService.load();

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
        ChangeNotifierProvider.value(value: referralService),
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
            scaffoldBackgroundColor: AppColors.midnight,
            primaryColor: AppColors.gold,
            canvasColor: AppColors.midnight,
            colorScheme: ColorScheme.dark(
              primary: AppColors.gold,
              onPrimary: AppColors.textOnPrimary,
              secondary: AppColors.lavender,
              onSecondary: AppColors.midnight,
              surface: AppColors.ink,
              onSurface: AppColors.textPrimary,
              surfaceContainerHighest: AppColors.surface,
              error: AppColors.error,
              outline: AppColors.hair,
            ),
            textTheme: TextTheme(
              displayLarge: AppTypography.serifDisplay(size: 40),
              displayMedium: AppTypography.serifDisplay(size: 32),
              displaySmall: AppTypography.serifHeadline(size: 28),
              headlineLarge: AppTypography.serifHeadline(size: 26),
              headlineMedium: AppTypography.serifHeadline(size: 22),
              headlineSmall: AppTypography.serifTitle(size: 18),
              titleLarge: AppTypography.serifTitle(size: 20),
              titleMedium: AppTypography.serifTitle(size: 17),
              titleSmall: AppTypography.sans(size: 14, weight: FontWeight.w600),
              bodyLarge: AppTypography.sans(size: 15),
              bodyMedium: AppTypography.sans(size: 14),
              bodySmall: AppTypography.sans(size: 13),
              labelLarge: AppTypography.sans(size: 14, weight: FontWeight.w600),
              labelMedium: AppTypography.mono(size: 10, color: AppColors.gold, letterSpacing: 2.8),
              labelSmall: AppTypography.mono(size: 9, color: AppColors.textTertiary, letterSpacing: 2.4),
            ),
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.transparent,
              elevation: 0,
              surfaceTintColor: Colors.transparent,
              foregroundColor: AppColors.textPrimary,
              titleTextStyle: AppTypography.monoLabel(size: 10, color: AppColors.textTertiary),
              iconTheme: const IconThemeData(color: AppColors.textPrimary, size: AppSizes.iconMedium),
            ),
            bottomNavigationBarTheme: BottomNavigationBarThemeData(
              backgroundColor: AppColors.midnight,
              selectedItemColor: AppColors.gold,
              unselectedItemColor: AppColors.textTertiary,
              selectedLabelStyle: AppTypography.mono(size: 9, color: AppColors.gold, letterSpacing: 2.2),
              unselectedLabelStyle: AppTypography.mono(size: 9, color: AppColors.textTertiary, letterSpacing: 2.2),
              type: BottomNavigationBarType.fixed,
              elevation: 0,
            ),
            snackBarTheme: SnackBarThemeData(
              backgroundColor: AppColors.surface,
              contentTextStyle: AppTypography.sans(size: 13, color: AppColors.textPrimary),
              shape: RoundedRectangleBorder(borderRadius: AppRadius.lgAll),
              behavior: SnackBarBehavior.floating,
              elevation: 0,
            ),
            dialogTheme: DialogThemeData(
              backgroundColor: AppColors.ink,
              surfaceTintColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.xlAll,
                side: BorderSide(color: AppColors.hairGold, width: 1),
              ),
              titleTextStyle: AppTypography.serifTitle(size: 22),
              contentTextStyle: AppTypography.sans(size: 14, color: AppColors.textSecondary),
            ),
            inputDecorationTheme: InputDecorationTheme(
              labelStyle: AppTypography.mono(size: 10, color: AppColors.textTertiary, letterSpacing: 2.4),
              hintStyle: AppTypography.serifBody(size: 15, color: AppColors.textTertiary),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.hair, width: 1),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.gold, width: 1),
              ),
            ),
            dividerTheme: DividerThemeData(color: AppColors.hair, thickness: 1, space: 1),
            iconTheme: const IconThemeData(color: AppColors.textPrimary, size: AppSizes.iconMedium),
            splashColor: AppColors.goldSoft,
            highlightColor: AppColors.goldSoft,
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
