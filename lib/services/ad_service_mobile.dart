import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:sparkleforge/services/ad_ids.dart';

class AdService {
  AdService._internal();
  static final AdService instance = AdService._internal();

  bool _initialized = false;
  BannerAd? _bannerAd;
  RewardedAd? _rewardedAd;

  Future<void> initialize() async {
    if (_initialized) return;
    await MobileAds.instance.initialize();
    _initialized = true;
  }

  String _bannerId() {
    if (Platform.isIOS) return AdIds.iosBanner;
    return AdIds.androidBanner;
  }

  String _rewardedId() {
    if (Platform.isIOS) return AdIds.iosRewarded;
    return AdIds.androidRewarded;
  }

  Widget banner({double height = 60}) {
    // Lazily create a banner
    _bannerAd ??= BannerAd(
      adUnitId: _bannerId(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          print('Banner ad loaded successfully');
        },
        onAdFailedToLoad: (ad, error) {
          print(
            'Banner ad failed to load: ${error.message} (code: ${error.code})',
          );
          ad.dispose();
          _bannerAd = null;
        },
      ),
      request: const AdRequest(),
    )..load();

    return SizedBox(
      height: height,
      child: _bannerAd == null ? const SizedBox() : AdWidget(ad: _bannerAd!),
    );
  }

  Future<bool> showRewardedAd({BuildContext? context}) async {
    try {
      if (_rewardedAd == null) {
        final completer = Completer<bool>();
        await RewardedAd.load(
          adUnitId: _rewardedId(),
          request: const AdRequest(),
          rewardedAdLoadCallback: RewardedAdLoadCallback(
            onAdLoaded: (ad) {
              print('Rewarded ad loaded successfully');
              _rewardedAd = ad;
              completer.complete(true);
            },
            onAdFailedToLoad: (error) {
              print(
                'Rewarded ad failed to load: ${error.message} (code: ${error.code})',
              );
              completer.complete(false);
            },
          ),
        );
        final loaded = await completer.future;
        if (!loaded) return false;
      }

      var rewarded = false;
      _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdShowedFullScreenContent: (ad) {
          print('Rewarded ad showed fullscreen content');
        },
        onAdDismissedFullScreenContent: (ad) {
          print('Rewarded ad dismissed fullscreen content');
          ad.dispose();
          _rewardedAd = null;
        },
        onAdFailedToShowFullScreenContent: (ad, err) {
          print(
            'Rewarded ad failed to show fullscreen content: ${err.message}',
          );
          ad.dispose();
          _rewardedAd = null;
        },
      );

      await _rewardedAd!.show(
        onUserEarnedReward: (ad, rewardItem) {
          print('User earned reward: ${rewardItem.amount} ${rewardItem.type}');
          rewarded = true;
        },
      );

      return rewarded;
    } catch (e) {
      print('Error showing rewarded ad: $e');
      return false;
    }
  }
}
