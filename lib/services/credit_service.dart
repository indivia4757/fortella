import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'credit_sync_service.dart';

/// 크레딧 기반 과금 서비스
/// 분석 1회당 크레딧 1개 소모
class CreditService extends ChangeNotifier {
  static const String _creditsKey = 'user_credits';
  static const String _initialGrantKey = 'initial_credits_granted';
  static const int freeInitialCredits = 3;

  final CreditSyncService? creditSyncService;

  CreditService({this.creditSyncService});

  // IAP Product IDs (App Store / Play Store에 등록 필요)
  static const String productFiveCredits = 'credit_5';
  static const String productFifteenCredits = 'credit_15';
  static const String productThirtyCredits = 'credit_30';

  static const Set<String> _productIds = {
    productFiveCredits,
    productFifteenCredits,
    productThirtyCredits,
  };

  static const Map<String, int> productCredits = {
    productFiveCredits: 5,
    productFifteenCredits: 15,
    productThirtyCredits: 30,
  };

  // 스토어에서 가져온 실제 가격 (로드 전 폴백)
  static const Map<String, String> fallbackPrices = {
    productFiveCredits: '\$1.99',
    productFifteenCredits: '\$3.99',
    productThirtyCredits: '\$6.99',
  };

  int _credits = 0;
  bool _isLoaded = false;
  bool _iapAvailable = false;
  List<ProductDetails> _products = [];
  StreamSubscription<List<PurchaseDetails>>? _purchaseSubscription;

  // 구매 완료 콜백 (UI에서 설정)
  VoidCallback? onPurchaseComplete;
  VoidCallback? onPurchaseError;

  int get credits => _credits;
  bool get hasCredits => _credits > 0;
  bool get iapAvailable => _iapAvailable;
  List<ProductDetails> get products => _products;

  /// 상품 ID로 실제 스토어 가격 반환
  String getPrice(String productId) {
    final product = _products.cast<ProductDetails?>().firstWhere(
      (p) => p?.id == productId,
      orElse: () => null,
    );
    return product?.price ?? fallbackPrices[productId] ?? '';
  }

  Future<void> load() async {
    if (_isLoaded) return;
    final prefs = await SharedPreferences.getInstance();

    // 최초 실행 시 무료 크레딧 지급
    final initialGranted = prefs.getBool(_initialGrantKey) ?? false;
    if (!initialGranted) {
      await prefs.setInt(_creditsKey, freeInitialCredits);
      await prefs.setBool(_initialGrantKey, true);
      _credits = freeInitialCredits;
    } else {
      _credits = prefs.getInt(_creditsKey) ?? 0;
    }

    _isLoaded = true;
    notifyListeners();

    // 클라우드 동기화 (인증된 사용자인 경우)
    _syncOnLoad();

    // IAP 초기화 (비동기, 실패해도 앱 동작에 영향 없음)
    _initializeIAP();
  }

  Future<void> _initializeIAP() async {
    final iap = InAppPurchase.instance;
    _iapAvailable = await iap.isAvailable();

    if (!_iapAvailable) {
      debugPrint('CreditService: IAP not available');
      return;
    }

    // 구매 스트림 리스닝
    _purchaseSubscription = iap.purchaseStream.listen(
      _handlePurchaseUpdates,
      onError: (error) {
        debugPrint('CreditService: Purchase stream error: $error');
      },
    );

    // 상품 정보 로드
    final response = await iap.queryProductDetails(_productIds);
    if (response.notFoundIDs.isNotEmpty) {
      debugPrint('CreditService: Products not found: ${response.notFoundIDs}');
    }
    _products = response.productDetails;
    _products.sort((a, b) {
      final aCredits = productCredits[a.id] ?? 0;
      final bCredits = productCredits[b.id] ?? 0;
      return aCredits.compareTo(bCredits);
    });
    debugPrint('CreditService: Loaded ${_products.length} products');
    notifyListeners();
  }

  /// 상품 구매 시작
  Future<bool> purchaseProduct(String productId) async {
    if (!_iapAvailable) {
      debugPrint('CreditService: IAP not available, using fallback');
      // IAP 미지원 시 (테스트 등) 바로 크레딧 추가
      final credits = productCredits[productId] ?? 0;
      if (credits > 0) {
        await addCredits(credits);
        return true;
      }
      return false;
    }

    final product = _products.cast<ProductDetails?>().firstWhere(
      (p) => p?.id == productId,
      orElse: () => null,
    );

    if (product == null) {
      debugPrint('CreditService: Product $productId not found');
      // 상품을 찾을 수 없으면 폴백
      final credits = productCredits[productId] ?? 0;
      if (credits > 0) {
        await addCredits(credits);
        return true;
      }
      return false;
    }

    final purchaseParam = PurchaseParam(productDetails: product);
    try {
      await iap.buyConsumable(purchaseParam: purchaseParam);
      return true; // 실제 결과는 _handlePurchaseUpdates에서 처리
    } catch (e) {
      debugPrint('CreditService: Purchase error: $e');
      return false;
    }
  }

  InAppPurchase get iap => InAppPurchase.instance;

  void _handlePurchaseUpdates(List<PurchaseDetails> purchases) {
    for (final purchase in purchases) {
      switch (purchase.status) {
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          _deliverCredits(purchase);
          break;
        case PurchaseStatus.error:
          debugPrint('CreditService: Purchase error: ${purchase.error}');
          onPurchaseError?.call();
          break;
        case PurchaseStatus.canceled:
          debugPrint('CreditService: Purchase canceled');
          break;
        case PurchaseStatus.pending:
          debugPrint('CreditService: Purchase pending');
          break;
      }

      // 구매 완료 처리 (Android에서 필수)
      if (purchase.pendingCompletePurchase) {
        iap.completePurchase(purchase);
      }
    }
  }

  Future<void> _deliverCredits(PurchaseDetails purchase) async {
    final credits = productCredits[purchase.productID] ?? 0;
    if (credits > 0) {
      await addCredits(credits);
      debugPrint('CreditService: Delivered $credits credits for ${purchase.productID}');
      onPurchaseComplete?.call();
    }
  }

  /// 로드 시 클라우드와 동기화
  Future<void> _syncOnLoad() async {
    if (creditSyncService == null) return;
    try {
      final merged = await creditSyncService!.mergeCredits(_credits);
      if (merged != _credits) {
        _credits = merged;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setInt(_creditsKey, _credits);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('CreditService: Sync on load failed: $e');
    }
  }

  /// 크레딧 1개 사용. 성공 시 true 반환.
  Future<bool> useCredit() async {
    if (_credits <= 0) return false;

    _credits--;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_creditsKey, _credits);
    notifyListeners();
    // 비동기 클라우드 push
    creditSyncService?.syncToCloud(_credits);
    return true;
  }

  /// 크레딧 추가 (구매 완료 후 호출)
  Future<void> addCredits(int amount) async {
    _credits += amount;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_creditsKey, _credits);
    notifyListeners();
    // 비동기 클라우드 push
    creditSyncService?.syncToCloud(_credits);
  }

  /// 리워드 광고 시청 시 크레딧 1개 지급
  Future<void> addRewardCredit() async {
    await addCredits(1);
  }

  @override
  void dispose() {
    _purchaseSubscription?.cancel();
    super.dispose();
  }
}
