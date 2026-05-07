import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageService extends ChangeNotifier {
  static const String _languageKey = 'selected_language';
  
  Locale _currentLocale = const Locale('ko', ''); // 기본값: 한국어
  
  Locale get currentLocale => _currentLocale;
  
  // 앱 시작 시 저장된 언어 설정 로드
  Future<void> loadLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final languageCode = prefs.getString(_languageKey) ?? 'ko'; // 기본값 한국어
      _currentLocale = Locale(languageCode, '');
      notifyListeners();
    } catch (e) {
      // SharedPreferences 오류 시 한국어로 fallback
      _currentLocale = const Locale('ko', '');
      notifyListeners();
    }
  }
  
  // 언어 변경
  Future<void> changeLanguage(String languageCode) async {
    print('LanguageService: changeLanguage called with $languageCode');
    print('LanguageService: current locale is ${_currentLocale.languageCode}');
    
    if (_currentLocale.languageCode != languageCode) {
      try {
        _currentLocale = Locale(languageCode, '');
        print('LanguageService: locale changed to $languageCode, calling notifyListeners');
        notifyListeners();
        
        // SharedPreferences에 저장 (비동기)
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_languageKey, languageCode);
        print('LanguageService: language preference saved');
      } catch (e) {
        print('LanguageService: Error changing language: $e');
      }
    } else {
      print('LanguageService: language already set to $languageCode, no change needed');
    }
  }
  
  // 지원되는 언어 목록 (한국어가 기본)
  static const List<Map<String, String>> supportedLanguages = [
    {'code': 'ko', 'name': '한국어', 'flag': '🇰🇷'}, // 기본 언어
    {'code': 'en', 'name': 'English', 'flag': '🇺🇸'},
    {'code': 'zh', 'name': '中文', 'flag': '🇨🇳'},
    {'code': 'ja', 'name': '日本語', 'flag': '🇯🇵'},
    {'code': 'vi', 'name': 'Tiếng Việt', 'flag': '🇻🇳'},
    {'code': 'hi', 'name': 'हिन्दी', 'flag': '🇮🇳'},
  ];
} 