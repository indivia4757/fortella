import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'screens/splash_screen.dart';
import 'services/language_service.dart';
import 'services/ad_service.dart';
import 'services/user_profile_service.dart';
import 'services/report_service.dart';
import 'services/supabase_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // AdMob 초기화
  await AdService.initialize();
  
  // Supabase 초기화 (신고 기능용)
  // Supabase 초기화
  await SupabaseService.initialize();
  await SupabaseService.signInAnonymously();
  
  // ReportService는 이제 SupabaseService를 통해 초기화된 클라이언트를 사용할 수 있음 (별도 초기화 불필요하거나 수정 필요)
  // ReportService.initialize() 내부 로직 확인 필요하지만, 일단 유지
  
  final languageService = LanguageService();
  await languageService.loadLanguage();
  
  // UserProfile 서비스 초기화
  final userProfileService = UserProfileService();
  await userProfileService.initialize();
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: languageService),
        ChangeNotifierProvider.value(value: userProfileService),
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
        print('MyApp: building with locale ${languageService.currentLocale.languageCode}');
        return MaterialApp(
          title: 'Fortella',
          theme: ThemeData(
            primarySwatch: Colors.red,
            fontFamily: 'NotoSans',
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
