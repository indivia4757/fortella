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
  static const String _testRewardedAdUnitId = 'ca-app-pub-3940256099942544/5224354917';
  
  // 🚀 실제 광고 ID - AdMob 콘솔에서 발급받은 실제 ID
  static const String _androidBannerAdUnitId = 'ca-app-pub-5533174363400065/7068316047';
  static const String _iosBannerAdUnitId = 'ca-app-pub-5533174363400065/4565657234';
  static const String _androidInterstitialAdUnitId = 'ca-app-pub-5533174363400065/9817983916';
  static const String _iosInterstitialAdUnitId = 'ca-app-pub-5533174363400065/4250581011';
  static const String _androidRewardedAdUnitId = 'ca-app-pub-5533174363400065/2847004586';
  static const String _iosRewardedAdUnitId = 'ca-app-pub-5533174363400065/2847004586';
  
  // 디버그 모드에서는 자동으로 테스트 광고 사용
  static bool get _useTestAds => kDebugMode;

  InterstitialAd? _interstitialAd;
  bool _isInterstitialAdLoaded = false;
  RewardedAd? _rewardedAd;
  bool _isRewardedAdLoaded = false;
  bool _isShowingAd = false;
  bool _adWasWatched = false;

  // AdMob 초기화
  static Future<void> initialize() async {
    if (!_isInitialized) {
      try {
        final status = await MobileAds.instance.initialize();
        for (final entry in status.adapterStatuses.entries) {
          debugPrint('AdService: Adapter [${entry.key}] state=${entry.value.state} latency=${entry.value.latency}ms');
        }
        _isInitialized = true;
        debugPrint('AdService: MobileAds initialized successfully');
      } catch (e) {
        debugPrint('AdService: MobileAds initialization FAILED: $e');
      }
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

  String get rewardedAdUnitId {
    if (_useTestAds) {
      return _testRewardedAdUnitId;
    }
    if (Platform.isAndroid) {
      return _androidRewardedAdUnitId;
    } else if (Platform.isIOS) {
      return _iosRewardedAdUnitId;
    }
    return _testRewardedAdUnitId;
  }

  // 배너 광고 생성
  BannerAd createBannerAd() {
    return BannerAd(
      adUnitId: bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          debugPrint('AdService: Banner ad loaded');
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint('AdService: Banner ad failed to load: $error');
          ad.dispose();
        },
        onAdOpened: (ad) {
          debugPrint('AdService: Banner ad opened');
        },
        onAdClosed: (ad) {
          debugPrint('AdService: Banner ad closed');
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
          debugPrint('AdService: Interstitial ad loaded');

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
          debugPrint('AdService: Interstitial ad failed: $error');
          _isInterstitialAdLoaded = false;

          if (!completer.isCompleted) {
            completer.complete(false);
          }
        },
      ),
    );

    return completer.future;
  }

  // 리워드 광고 로드
  Future<bool> loadRewardedAd() async {
    debugPrint('AdService: loadRewardedAd() called. initialized=$_isInitialized adUnitId=$rewardedAdUnitId useTestAds=$_useTestAds');

    if (!_isInitialized) {
      debugPrint('AdService: WARNING - MobileAds not initialized! Attempting init...');
      await initialize();
    }

    final Completer<bool> completer = Completer<bool>();

    try {
      await RewardedAd.load(
        adUnitId: rewardedAdUnitId,
        request: const AdRequest(),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (RewardedAd ad) {
            _rewardedAd = ad;
            _isRewardedAdLoaded = true;
            debugPrint('AdService: Rewarded ad loaded successfully');
            ad.setImmersiveMode(false);
            if (!completer.isCompleted) {
              completer.complete(true);
            }
          },
          onAdFailedToLoad: (LoadAdError error) {
            debugPrint('AdService: Rewarded ad FAILED to load: code=${error.code} domain=${error.domain} message=${error.message}');
            _isRewardedAdLoaded = false;
            if (!completer.isCompleted) {
              completer.complete(false);
            }
          },
        ),
      );
    } catch (e) {
      debugPrint('AdService: Exception during RewardedAd.load(): $e');
      if (!completer.isCompleted) {
        completer.complete(false);
      }
    }

    return completer.future.timeout(
      const Duration(seconds: 30),
      onTimeout: () {
        debugPrint('AdService: Rewarded ad load TIMED OUT after 30s');
        return false;
      },
    );
  }

  // 리워드 광고 표시
  Future<void> showRewardedAd({
    VoidCallback? onAdClosed,
    VoidCallback? onAdWatched,
  }) async {
    if (_isShowingAd) return;
    if (_rewardedAd != null && _isRewardedAdLoaded) {
      _isShowingAd = true;
      _adWasWatched = false;
      _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdShowedFullScreenContent: (Ad ad) {
          debugPrint('AdService: Rewarded ad shown');
          _setSystemUIForAd(visible: true);
        },
        onAdDismissedFullScreenContent: (Ad ad) {
          debugPrint('AdService: Rewarded ad dismissed');
          ad.dispose();
          _rewardedAd = null;
          _isRewardedAdLoaded = false;
          _setSystemUIForAd(visible: false);
          if (_adWasWatched) {
            onAdWatched?.call();
          }
          onAdClosed?.call();
          _isShowingAd = false;
          loadRewardedAd();
        },
        onAdFailedToShowFullScreenContent: (Ad ad, AdError error) {
          debugPrint('AdService: Rewarded ad failed to show: $error');
          ad.dispose();
          _rewardedAd = null;
          _isRewardedAdLoaded = false;
          _adWasWatched = false;
          _isShowingAd = false;
          onAdClosed?.call();
        },
      );
      await _rewardedAd!.show(
        onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
          _adWasWatched = true;
        },
      );
    } else {
      debugPrint('AdService: Rewarded ad not ready');
      onAdClosed?.call();
    }
  }

  // 리워드 광고가 로드되었는지 확인
  bool get isRewardedAdReady => _isRewardedAdLoaded;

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
      debugPrint('AdService: System UI error: $e');
    }
  }

  // 리소스 정리
  void dispose() {
    _interstitialAd?.dispose();
    _interstitialAd = null;
    _isInterstitialAdLoaded = false;
    _rewardedAd?.dispose();
    _rewardedAd = null;
    _isRewardedAdLoaded = false;
    _adWasWatched = false;
    _isShowingAd = false;
  }
}
