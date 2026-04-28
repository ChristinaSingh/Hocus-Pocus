import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';

import '../../../common/rewarded_ad_service.dart';
import '../../../data/apis/api_methods/auth_service.dart';
import '../../../data/apis/api_models/token_models.dart';
import '../../../data/constants/string_constants.dart';
import '../../home/controllers/home_controller.dart';
import '../views/tokens_screen_view.dart';

class TokensScreenController extends GetxController {
  final _authService = AuthService();

  // ── AdMob service ──────────────────────────────────────────────────────────
  final RewardedAdService _adService = RewardedAdService();

  // ── State ──────────────────────────────────────────────────────────────────
  final availableTokens     = 0.obs;
  final expiresAt           = ''.obs;
  final isLoading           = true.obs;
  final isWatchingAd        = false.obs;
  final isAdLoading         = false.obs;
  final isPurchasing        = false.obs;
  final purchasingPackageId = 0.obs;

  final tokenPackages = <TokenPackage>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadStore();

    _adService.isLoading.addListener(() {
      isAdLoading.value = _adService.isLoading.value;
    });
  }

  // ── Load store data ────────────────────────────────────────────────────────
  Future<void> loadStore() async {
    try {
      isLoading.value = true;
      final result = await _authService.getTokenStore();

      if (result.status == 1) {
        availableTokens.value = result.currentBalance?.tokens ?? 0;
        expiresAt.value       = result.currentBalance?.expiresAt ?? '';
        tokenPackages.value   = result.buyTokens ?? [];
      }

      _adService.loadAd();
    } catch (e) {
      debugPrint('Store load error: $e');
      _showError(StringConstants.failedToLoadPackages.tr);
    } finally {
      isLoading.value = false;
    }
  }

  // ── Refresh balance only ───────────────────────────────────────────────────
  Future<void> refreshBalance() async {
    try {
      final result = await _authService.getTokenBalance();

      if (result.status == 1) {
        availableTokens.value = result.tokens ?? 0;

        if (Get.isRegistered<HomeController>()) {
          final homeController = Get.find<HomeController>();
          await homeController.fetchHomeData();
        }
      }
    } catch (e) {
      debugPrint('Balance refresh error: $e');
    }
  }

  // ── Watch Ad ───────────────────────────────────────────────────────────────
  void watchAd() {
    if (isWatchingAd.value) return;

    if (!_adService.isAdLoaded) {
      _adService.loadAd();
      Get.snackbar(
        StringConstants.adLoadingTitle.tr,
        StringConstants.adStillLoadingMsg.tr,
        backgroundColor: Colors.orange.shade100,
        colorText: Colors.orange.shade900,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 16,
        duration: const Duration(seconds: 3),
        icon: const Icon(Icons.hourglass_top_rounded, color: Colors.orange),
      );
      return;
    }

    isWatchingAd.value = true;

    _adService.showAd(
      onRewardEarned: (reward) async {
        debugPrint('User earned reward: ${reward.amount} ${reward.type}');
        await _callWatchAdApi();
      },
      onDismissed: () {
        isWatchingAd.value = false;
      },
      onShowFailed: (error) {
        isWatchingAd.value = false;
        _showError(StringConstants.couldNotShowAd.tr);
        debugPrint('Ad show failed: $error');
      },
    );
  }

  // ── Call backend after rewarded ad completes ───────────────────────────────
  Future<void> _callWatchAdApi() async {
    try {
      final result = await _authService.watchAd();

      if (result.status == 1) {
        if (result.newBalance != null) {
          availableTokens.value = result.newBalance!;
        }

        if (Get.isRegistered<HomeController>()) {
          Get.find<HomeController>().fetchHomeData();
        }

        Get.snackbar(
          StringConstants.tokensEarnedTitle.tr,
          result.message ?? '+${result.tokensAdded ?? 10} ${StringConstants.tokensSuffix.tr}',
          backgroundColor: const Color(0xffBD00DA),
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
          borderRadius: 16,
          duration: const Duration(seconds: 4),
          icon: const Icon(Icons.stars_rounded, color: Colors.white),
        );
      } else {
        await refreshBalance();
        _showError(StringConstants.couldNotProcessReward.tr);
      }
    } catch (e) {
      debugPrint('Watch-ad API error: $e');
      await refreshBalance();
      _showError(StringConstants.networkErrorTokens.tr);
    } finally {
      isWatchingAd.value = false;
    }
  }

  // ── Purchase flow ──────────────────────────────────────────────────────────
  Future<void> purchaseTokens(TokenPackage package) async {
    if (isPurchasing.value) return;

    try {
      isPurchasing.value        = true;
      purchasingPackageId.value = package.id ?? 0;

      final intent = await _authService.createPurchaseIntent(
        package.id?.toString() ?? '',
      );

      if (intent.status != 1 ||
          intent.clientSecret == null ||
          intent.clientSecret!.isEmpty) {
        _showError(intent.message ?? StringConstants.failedToCreatePayment.tr);
        return;
      }

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: intent.clientSecret!,
          merchantDisplayName: 'Hocus Pocus',
          style: ThemeMode.light,
          appearance: const PaymentSheetAppearance(
            colors: PaymentSheetAppearanceColors(primary: Color(0xffBD00DA)),
            shapes: PaymentSheetShape(borderRadius: 16),
          ),
        ),
      );

      await Stripe.instance.presentPaymentSheet();

      await _confirmWithBackend(
        paymentIntentId: intent.paymentIntentId ?? '',
        package: package,
      );
    } on StripeException catch (e) {
      if (e.error.code == FailureCode.Canceled) {
        debugPrint('Payment cancelled by user');
      } else {
        _showError(
          e.error.localizedMessage ?? StringConstants.somethingWentWrong.tr,
        );
      }
    } catch (e) {
      debugPrint('Purchase error: $e');
      _showError(StringConstants.somethingWentWrong.tr);
    } finally {
      isPurchasing.value        = false;
      purchasingPackageId.value = 0;
    }
  }

  Future<void> _confirmWithBackend({
    required String paymentIntentId,
    required TokenPackage package,
  }) async {
    try {
      final result = await _authService.completePaymentIntent(paymentIntentId);
      await refreshBalance();

      if (result.status == 1) {
        _showSuccessSheet(package);
      } else {
        _showPendingSheet(package);
      }
    } catch (e) {
      await refreshBalance();
      _showPendingSheet(package);
      debugPrint('Backend confirm error: $e');
    }
  }

  // ── Bottom sheets ──────────────────────────────────────────────────────────
  void _showSuccessSheet(TokenPackage package) {
    Get.bottomSheet(
      PaymentSuccessSheet(package: package),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
    );
  }

  void _showPendingSheet(TokenPackage package) {
    Get.bottomSheet(
      PaymentPendingSheet(package: package),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  void _showError(String message) {
    Get.snackbar(
      StringConstants.error.tr,
      message,
      backgroundColor: Colors.red.shade100,
      colorText: Colors.red.shade900,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 16,
      duration: const Duration(seconds: 4),
      icon: const Icon(Icons.error_outline, color: Colors.red),
    );
  }

  // ── Cleanup ────────────────────────────────────────────────────────────────
  @override
  void onClose() {
    _adService.dispose();
    super.onClose();
  }
}