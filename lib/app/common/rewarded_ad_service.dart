import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Production ad unit IDs — swap _kTestRewardedAdUnitId for testing
class AdUnitIds {
  // ── Real ad unit (used in production / release builds) ──────────────────
  static const String rewardedAndroid = 'ca-app-pub-9183657798562205/4806531391';
  static const String rewardedIOS     = 'ca-app-pub-9183657798562205/4806531391'; // replace with iOS unit if different

  // ── Test ad unit (safe for development / Play Store review) ─────────────
  static const String testRewarded = 'ca-app-pub-3940256099942544/5224354917';

  /// Set this to [true] during development / QA, [false] before release.
  /// In a CI pipeline you can override this via --dart-define=USE_TEST_ADS=true
  static const bool useTestAds = bool.fromEnvironment(
    'USE_TEST_ADS',
    defaultValue: kDebugMode, // automatically true in debug, false in release
  );

  /// Returns the correct rewarded ad unit for the current platform & build mode.
  static String get rewarded {
    if (useTestAds) return testRewarded;
    return Platform.isIOS ? rewardedIOS : rewardedAndroid;
  }
}

// ─────────────────────────────────────────────────────────────────────────────
/// Callback signatures
// ─────────────────────────────────────────────────────────────────────────────
typedef OnRewardEarned   = void Function(RewardItem reward);
typedef OnAdDismissed    = void Function();
typedef OnAdShowFailed   = void Function(String error);

// ─────────────────────────────────────────────────────────────────────────────
/// [RewardedAdService]
///
/// Responsible for loading, showing, and reloading rewarded ads.
/// Usage:
///   final _adService = RewardedAdService();
///   await _adService.loadAd();
///   _adService.showAd(onRewardEarned: (r) { ... });
// ─────────────────────────────────────────────────────────────────────────────
class RewardedAdService {
  RewardedAd? _rewardedAd;

  /// Whether an ad is ready to be shown.
  bool get isAdLoaded => _rewardedAd != null;

  // ── Observable state (use ValueNotifier so UI can react without GetX) ────
  final ValueNotifier<bool> isLoading  = ValueNotifier(false);
  final ValueNotifier<bool> adReady    = ValueNotifier(false);

  /// Max number of automatic reload attempts on failure.
  static const int _maxRetries = 3;
  int _retryCount = 0;

  // ── Load ─────────────────────────────────────────────────────────────────
  /// Loads a new rewarded ad. Safe to call multiple times — ignores the call
  /// if an ad is already loaded or currently loading.
  Future<void> loadAd() async {
    if (Platform.isIOS) return;
    if (isAdLoaded || isLoading.value) return;

    isLoading.value = true;
    adReady.value   = false;

    debugPrint('[RewardedAdService] Loading ad: ${AdUnitIds.rewarded}');

    await RewardedAd.load(
      adUnitId: AdUnitIds.rewarded,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          debugPrint('[RewardedAdService] ✅ Ad loaded');
          _rewardedAd     = ad;
          _retryCount     = 0;
          isLoading.value = false;
          adReady.value   = true;
          _setFullScreenContentCallbacks();
        },
        onAdFailedToLoad: (error) {
          debugPrint('[RewardedAdService] ❌ Failed to load: ${error.message}');
          _rewardedAd     = null;
          isLoading.value = false;
          adReady.value   = false;
          _retryLoad();
        },
      ),
    );
  }

  // ── Show ─────────────────────────────────────────────────────────────────
  /// Shows the loaded ad.
  /// [onRewardEarned] is triggered when the user completes the ad.
  /// [onDismissed]    is triggered when the ad is closed (reward or not).
  /// [onShowFailed]   is triggered if the ad could not be shown.
  void showAd({
    required OnRewardEarned onRewardEarned,
    OnAdDismissed? onDismissed,
    OnAdShowFailed? onShowFailed,
  }) {
    if (_rewardedAd == null) {
      debugPrint('[RewardedAdService] ⚠️ No ad available to show');
      onShowFailed?.call('Ad not loaded yet');
      loadAd(); // attempt to pre-load for next time
      return;
    }

    _rewardedAd!.show(
      onUserEarnedReward: (ad, reward) {
        debugPrint(
          '[RewardedAdService] 🎁 Reward earned: ${reward.amount} ${reward.type}',
        );
        onRewardEarned(reward);
      },
    );

    // Store callbacks so the full-screen content handler can fire them
    _onDismissed   = onDismissed;
    _onShowFailed  = onShowFailed;
  }

  // ── Full-screen content callbacks ─────────────────────────────────────────
  OnAdDismissed?  _onDismissed;
  OnAdShowFailed? _onShowFailed;

  void _setFullScreenContentCallbacks() {
    _rewardedAd?.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        debugPrint('[RewardedAdService] 📺 Ad shown full screen');
      },
      onAdDismissedFullScreenContent: (ad) {
        debugPrint('[RewardedAdService] 👋 Ad dismissed — reloading');
        ad.dispose();
        _rewardedAd   = null;
        adReady.value = false;
        _onDismissed?.call();
        _onDismissed  = null;
        _onShowFailed = null;
        loadAd(); // immediately pre-load next ad
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        debugPrint('[RewardedAdService] ❌ Failed to show: ${error.message}');
        ad.dispose();
        _rewardedAd   = null;
        adReady.value = false;
        _onShowFailed?.call(error.message);
        _onDismissed  = null;
        _onShowFailed = null;
        loadAd();
      },
      onAdClicked: (_) {
        debugPrint('[RewardedAdService] 👆 Ad clicked');
      },
      onAdImpression: (_) {
        debugPrint('[RewardedAdService] 👁 Ad impression recorded');
      },
    );
  }

  // ── Retry logic ───────────────────────────────────────────────────────────
  void _retryLoad() {
    if (_retryCount >= _maxRetries) {
      debugPrint('[RewardedAdService] 🚫 Max retries reached, giving up');
      return;
    }
    _retryCount++;
    final delay = Duration(seconds: _retryCount * 2); // 2s, 4s, 6s back-off
    debugPrint('[RewardedAdService] 🔄 Retry $_retryCount in ${delay.inSeconds}s');
    Future.delayed(delay, loadAd);
  }

  // ── Dispose ───────────────────────────────────────────────────────────────
  void dispose() {
    _rewardedAd?.dispose();
    _rewardedAd = null;
    isLoading.dispose();
    adReady.dispose();
    debugPrint('[RewardedAdService] 🗑 Disposed');
  }
}