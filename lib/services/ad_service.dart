import 'dart:io';
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdService {
  static final AdService _instance = AdService._internal();
  factory AdService() => _instance;
  AdService._internal();

  static bool _isInitialized = false;

  // ⚠️ 테스트용 광고 ID - 실제 출시 전 반드시 변경 필요
  static const String _testBannerAdUnitId = 'ca-app-pub-3940256099942544/6300978111';
  static const String _testInterstitialAdUnitId = 'ca-app-pub-3940256099942544/1033173712';
  
  // 🚀 실제 광고 ID - AdMob 콘솔에서 발급받은 실제 ID
  static const String _androidBannerAdUnitId = 'ca-app-pub-5533174363400065/7068316047';
  static const String _iosBannerAdUnitId = 'ca-app-pub-5533174363400065/4565657234';
  static const String _androidInterstitialAdUnitId = 'ca-app-pub-5533174363400065/9817983916';
  static const String _iosInterstitialAdUnitId = 'ca-app-pub-5533174363400065/4250581011';
  
  // 🧪 개발/테스트 모드 플래그 - 검은화면 문제 해결을 위해 임시로 테스트 광고 사용
  static const bool _useTestAds = false; // 실제 광고에서 검은화면 나올 때 true로 변경

  InterstitialAd? _interstitialAd;
  bool _isInterstitialAdLoaded = false;
  bool _adWasWatched = false;

  // AdMob 초기화
  static Future<void> initialize() async {
    if (!_isInitialized) {
      await MobileAds.instance.initialize();
      _isInitialized = true;
    }
  }

  // 배너 광고 ID 가져오기
  String get bannerAdUnitId {
    // 테스트 모드인 경우 테스트 광고 ID 사용
    if (_useTestAds) {
      return _testBannerAdUnitId;
    }
    
    // 실제 모드에서 플랫폼별 광고 ID 사용
    if (Platform.isAndroid) {
      return _androidBannerAdUnitId;
    } else if (Platform.isIOS) {
      return _iosBannerAdUnitId;
    }
    return _testBannerAdUnitId; // fallback
  }

  // 전면 광고 ID 가져오기
  String get interstitialAdUnitId {
    // 테스트 모드인 경우 테스트 광고 ID 사용
    if (_useTestAds) {
      return _testInterstitialAdUnitId;
    }
    
    // 실제 모드에서 플랫폼별 광고 ID 사용
    if (Platform.isAndroid) {
      return _androidInterstitialAdUnitId;
    } else if (Platform.isIOS) {
      return _iosInterstitialAdUnitId;
    }
    return _testInterstitialAdUnitId; // fallback
  }

  // 배너 광고 생성
  BannerAd createBannerAd() {
    return BannerAd(
      adUnitId: bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          print('배너 광고가 로드되었습니다.');
        },
        onAdFailedToLoad: (ad, error) {
          print('배너 광고 로드 실패: $error');
          ad.dispose();
        },
        onAdOpened: (ad) {
          print('배너 광고가 열렸습니다.');
        },
        onAdClosed: (ad) {
          print('배너 광고가 닫혔습니다.');
        },
      ),
    );
  }

  // 전면 광고 로드
  Future<bool> loadInterstitialAd() async {
    final Completer<bool> completer = Completer<bool>();

    await InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          _interstitialAd = ad;
          _isInterstitialAdLoaded = true;
          print('전면 광고가 로드되었습니다.');

          // 광고가 상태바와 소프트키 영역을 침범하지 않도록 강력하게 설정
          ad.setImmersiveMode(false);

          // 시스템 UI 보이게 강제 설정
          SystemChrome.setEnabledSystemUIMode(
            SystemUiMode.manual,
            overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
          );

          if (!completer.isCompleted) {
            completer.complete(true);
          }
        },
        onAdFailedToLoad: (LoadAdError error) {
          print('전면 광고 로드 실패: $error');
          _isInterstitialAdLoaded = false;

          if (!completer.isCompleted) {
            completer.complete(false);
          }
        },
      ),
    );

    return completer.future;
  }

  // 전면 광고 표시
  Future<void> showInterstitialAd({
    VoidCallback? onAdClosed,
    VoidCallback? onAdWatched,
  }) async {
    if (_interstitialAd != null && _isInterstitialAdLoaded) {
      _adWasWatched = false;
      _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdShowedFullScreenContent: (InterstitialAd ad) {
          print('전면 광고가 표시되었습니다.');
          _adWasWatched = true;
          
          // 전면 광고 표시 시 시스템 UI를 적절하게 설정
          _setSystemUIForAd(visible: true);
        },
        onAdDismissedFullScreenContent: (InterstitialAd ad) {
          print('전면 광고가 닫혔습니다.');
          ad.dispose();
          _interstitialAd = null;
          _isInterstitialAdLoaded = false;
          
          // 전면 광고 닫힐 때 시스템 UI를 원래대로 복원
          _setSystemUIForAd(visible: false);
          
          // 광고가 실제로 시청된 경우에만 콜백 호출
          if (_adWasWatched) {
            onAdWatched?.call();
          }
          onAdClosed?.call();
          
          // 다음 광고를 미리 로드
          loadInterstitialAd();
        },
        onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
          print('전면 광고 표시 실패: $error');
          ad.dispose();
          _interstitialAd = null;
          _isInterstitialAdLoaded = false;
          _adWasWatched = false;
          onAdClosed?.call();
        },
      );
      await _interstitialAd!.show();
    } else {
      print('전면 광고가 준비되지 않았습니다.');
      onAdClosed?.call();
    }
  }

  // 전면 광고가 로드되었는지 확인
  bool get isInterstitialAdReady => _isInterstitialAdLoaded;

  // 광고가 시청되었는지 확인
  bool get wasAdWatched => _adWasWatched;

  // 광고 시청 상태 초기화
  void resetAdWatchedStatus() {
    _adWasWatched = false;
  }

  // 전면 광고용 시스템 UI 설정
  void _setSystemUIForAd({required bool visible}) {
    try {
      if (Platform.isAndroid) {
        // 항상 시스템 UI를 표시하도록 강제 설정
        SystemChrome.setEnabledSystemUIMode(
          SystemUiMode.manual,
          overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
        );
        
        if (visible) {
          // 광고 표시 시: 상태바와 네비게이션 바가 광고를 침범하지 않도록 설정
          SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
            statusBarColor: Colors.black87,
            statusBarBrightness: Brightness.dark,
            statusBarIconBrightness: Brightness.light,
            systemNavigationBarColor: Colors.black87,
            systemNavigationBarIconBrightness: Brightness.light,
          ));
        } else {
          // 광고 닫힐 때: 앱 기본 테마로 복원
          SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarBrightness: Brightness.dark,
            statusBarIconBrightness: Brightness.light,
            systemNavigationBarColor: Color(0xFF0F3460),
            systemNavigationBarIconBrightness: Brightness.light,
          ));
        }
        
        // 추가 지연 후 다시 한번 강제 설정
        Future.delayed(const Duration(milliseconds: 100), () {
          SystemChrome.setEnabledSystemUIMode(
            SystemUiMode.manual,
            overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
          );
        });
      }
    } catch (e) {
      print('시스템 UI 설정 중 오류: $e');
    }
  }

  // 리소스 정리
  void dispose() {
    _interstitialAd?.dispose();
    _interstitialAd = null;
    _isInterstitialAdLoaded = false;
    _adWasWatched = false;
  }
}