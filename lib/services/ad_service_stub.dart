import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';


/// Web/no-op implementation. Safe for Flutter web and during development.
class AdService {
  AdService._internal();
  static final AdService instance = AdService._internal();

  bool _initialized = false;
  BannerAd? _bannerAd;
  RewardedAd? _rewardedAd;
  InterstitialAd? _interstitialAd;

  /// Initialize the AdMob SDK.
  /// This is a no-op on web.
  /// Must be called before any other methods.
   

  Future<void> initialize() async {
    _initialized = true;
    print('Ads initialized');
  MobileAds.instance.initialize();
  }

  /// Show a banner ad at the bottom of the screen.
  /// This is a no-op on web.
  Future<void> showBannerAd({BuildContext? context, required int height}) async {
    if (!kIsWeb || context == null) return;
    _bannerAd = BannerAd(
      size: AdSize.banner,
      adUnitId: 'ca-app-pub-3940256099942544/6300978111',
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) => print('Banner ad loaded.'),
        onAdFailedToLoad: (ad, error) {
          print('Banner ad failed to load: $error');
          ad.dispose();
        },
      ),
    )..load();
  }

  /// Simulated rewarded ad on web: shows a brief fake ad dialog.
  Future<bool> showRewardedAd({BuildContext? context}) async {
    if (!kIsWeb || context == null) return false;
    var rewarded = false;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        // Auto-close with reward after 5 seconds
        Future.delayed(const Duration(seconds: 5), () {
          rewarded = true;
          if (ctx.mounted) Navigator.of(ctx).pop();
        });
        return  AlertDialog(
          title: const Text('Rewarded Ad'),
          content: const Text('You earned a reward!'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
    return rewarded;
  }

  /// Returns a placeholder banner area on web/stub environments.
  // Widget banner({double height = 60}) {
  //   return Container(
  //     height: height,
  //     decoration: BoxDecoration(
  //       color: Colors.black.withValues(alpha: 0.04),
  //       borderRadius: BorderRadius.circular(12),
  //       border: Border.all(color: Colors.black.withValues(alpha: 0.08)),
  //     ),
  //     alignment: Alignment.center,
  //     child: const Text('Ad Banner Preview', style: TextStyle(color: Colors.black54)),
  //   );
  // }
}
