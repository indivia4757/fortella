import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'services/language_service.dart';
import 'services/ad_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // AdMob 초기화
  await AdService.initialize();
  
  final languageService = LanguageService();
  await languageService.loadLanguage();
  
  runApp(
    ChangeNotifierProvider.value(
      value: languageService,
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
          home: const HomeScreen(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
