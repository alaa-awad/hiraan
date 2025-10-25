import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';


class InterstitialAdScreen extends StatefulWidget {
  final Widget nextPage; // الصفحة المستهدفة

  const InterstitialAdScreen({super.key, required this.nextPage});

  @override
  _InterstitialAdScreenState createState() => _InterstitialAdScreenState();
}

class _InterstitialAdScreenState extends State<InterstitialAdScreen> {
  InterstitialAd? _interstitialAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadInterstitialAd();
  }

  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: "ca-app-pub-3940256099942544/1033173712", // معرف الاختبار
      // adUnitId: "ca-app-pub-4104816153193900/1990703709", // المعرف الحقيقي
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          setState(() {
            _interstitialAd = ad;
            _isAdLoaded = true;
          });
        },
        onAdFailedToLoad: (LoadAdError error) {
          print("فشل تحميل الإعلان: $error");
          _isAdLoaded = false;
        },
      ),
    );
  }

  void _showInterstitialAd() {
    if (_isAdLoaded && _interstitialAd != null) {
      _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          // إذا شاهد المستخدم الإعلان، ينتقل إلى الصفحة التالية
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => widget.nextPage),
          );
          ad.dispose();
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          print("فشل عرض الإعلان: $error");
          ad.dispose();
        },
      );
      _interstitialAd!.show();
    } else {
      // إذا لم يتم تحميل الإعلان، يبقى المستخدم في نفس الصفحة
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: ElevatedButton(
          onPressed: _showInterstitialAd,
          child: const Text("You have to watch the ads to see the image"),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _interstitialAd?.dispose();
    super.dispose();
  }

}