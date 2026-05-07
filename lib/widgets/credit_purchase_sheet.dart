import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../services/credit_service.dart';
import '../services/ad_service.dart';

/// 크레딧 부족 시 표시되는 구매 바텀시트
/// 반환값: true = 크레딧 사용 가능, false = 취소
Future<bool> showCreditPurchaseSheet(BuildContext context) async {
  final result = await showModalBottomSheet<bool>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => const _CreditPurchaseSheet(),
  );
  return result ?? false;
}

class _CreditPurchaseSheet extends StatefulWidget {
  const _CreditPurchaseSheet();

  @override
  State<_CreditPurchaseSheet> createState() => _CreditPurchaseSheetState();
}

class _CreditPurchaseSheetState extends State<_CreditPurchaseSheet> {
  bool _isLoadingAd = false;
  bool _isPurchasing = false;

  @override
  void initState() {
    super.initState();
    // 구매 완료/실패 콜백 설정
    final creditService = context.read<CreditService>();
    creditService.onPurchaseComplete = () {
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    };
    creditService.onPurchaseError = () {
      if (mounted) {
        setState(() => _isPurchasing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Purchase failed. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    };
  }

  @override
  void dispose() {
    // 콜백 해제
    final creditService = context.read<CreditService>();
    creditService.onPurchaseComplete = null;
    creditService.onPurchaseError = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final creditService = context.watch<CreditService>();

    return Container(
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
        border: Border(
          top: BorderSide(color: AppColors.hairGold, width: 1),
          left: BorderSide(color: AppColors.hairGold, width: 1),
          right: BorderSide(color: AppColors.hairGold, width: 1),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textTertiary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),

              // Credit balance
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: AppColors.buttonGradient,
                  ),
                  borderRadius: AppRadius.lgAll,
                ),
                child: Row(
                  children: [
                    const Icon(Icons.toll, color: Colors.white, size: 32),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.creditBalance,
                            style: AppTypography.caption.copyWith(
                              color: Colors.white70,
                            ),
                          ),
                          Text(
                            l10n.creditCount(creditService.credits),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Text(
                l10n.creditNeeded,
                style: AppTypography.headingSmall.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.creditNeededDesc,
                style: AppTypography.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Purchase options
              _buildPurchaseOption(
                label: l10n.creditPack5,
                price: creditService.getPrice(CreditService.productFiveCredits),
                credits: 5,
                productId: CreditService.productFiveCredits,
                perUnitPrice: '\$0.40/credit',
              ),
              const SizedBox(height: 10),
              _buildPurchaseOption(
                label: l10n.creditPack15,
                price: creditService.getPrice(CreditService.productFifteenCredits),
                credits: 15,
                productId: CreditService.productFifteenCredits,
                badge: '33% OFF',
                perUnitPrice: '\$0.27/credit',
              ),
              const SizedBox(height: 14),
              _buildPurchaseOption(
                label: l10n.creditPack30,
                price: creditService.getPrice(CreditService.productThirtyCredits),
                credits: 30,
                productId: CreditService.productThirtyCredits,
                badge: '42% OFF',
                isPopular: true,
                perUnitPrice: '\$0.23/credit',
              ),
              const SizedBox(height: 16),

              // Watch ad for free credit
              _buildWatchAdButton(l10n),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPurchaseOption({
    required String label,
    required String price,
    required int credits,
    required String productId,
    String? badge,
    bool isPopular = false,
    String? perUnitPrice,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        InkWell(
          onTap: _isPurchasing ? null : () => _handlePurchase(productId),
          borderRadius: AppRadius.mdAll,
          child: Ink(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: isPopular
                  ? AppColors.accent.withValues(alpha: 0.1)
                  : AppColors.cardBackground,
              borderRadius: AppRadius.mdAll,
              border: Border.all(
                color: isPopular ? AppColors.accent : AppColors.cardBorder,
                width: isPopular ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.accent.withValues(alpha: 0.15),
                    borderRadius: AppRadius.smAll,
                  ),
                  child: Center(
                    child: Text(
                      '$credits',
                      style: TextStyle(
                        color: AppColors.accent,
                        fontWeight: FontWeight.bold,
                        fontSize: credits >= 10 ? 14 : 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: AppTypography.labelLarge.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      if (badge != null)
                        Text(
                          badge,
                          style: const TextStyle(
                            color: AppColors.accent,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      if (perUnitPrice != null)
                        Text(
                          perUnitPrice,
                          style: AppTypography.caption.copyWith(
                            color: AppColors.textTertiary,
                          ),
                        ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: AppColors.buttonGradient),
                    borderRadius: AppRadius.xlAll,
                  ),
                  child: Text(
                    price,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (isPopular)
          Positioned(
            top: -8,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: AppColors.buttonGradient),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'BEST',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildWatchAdButton(AppLocalizations l10n) {
    return InkWell(
      onTap: _isLoadingAd ? null : _handleWatchAd,
      borderRadius: AppRadius.mdAll,
      child: Ink(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: AppRadius.mdAll,
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isLoadingAd)
              const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.accent,
                ),
              )
            else
              const Icon(Icons.play_circle_outline, color: AppColors.accent, size: 20),
            const SizedBox(width: 8),
            Text(
              l10n.creditWatchAd,
              style: AppTypography.labelMedium.copyWith(
                color: AppColors.accent,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handlePurchase(String productId) async {
    HapticFeedback.lightImpact();
    setState(() => _isPurchasing = true);

    final creditService = context.read<CreditService>();
    final success = await creditService.purchaseProduct(productId);

    // IAP 미지원이나 상품 미등록 시 바로 결과 반환 (테스트 모드)
    if (success && !creditService.iapAvailable && mounted) {
      Navigator.of(context).pop(true);
      return;
    }

    // IAP 지원 시 purchaseStream 콜백에서 처리
    if (!success && mounted) {
      setState(() => _isPurchasing = false);
    }
  }

  Future<void> _handleWatchAd() async {
    setState(() => _isLoadingAd = true);
    final adService = AdService();

    if (!adService.isRewardedAdReady) {
      await adService.loadRewardedAd();
    }

    if (adService.isRewardedAdReady) {
      adService.resetAdWatchedStatus();
      await adService.showRewardedAd(
        onAdWatched: () async {
          final creditService = context.read<CreditService>();
          await creditService.addRewardCredit();
          if (mounted) {
            setState(() => _isLoadingAd = false);
            Navigator.of(context).pop(true);
          }
        },
        onAdClosed: () {
          if (mounted) {
            setState(() => _isLoadingAd = false);
          }
        },
      );
    } else {
      if (mounted) {
        setState(() => _isLoadingAd = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.adLoadingWaitMessage),
            backgroundColor: AppColors.surfaceLight,
          ),
        );
      }
    }
  }
}
