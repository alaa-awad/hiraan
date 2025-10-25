import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../gemini/api_rate_limiter.dart';


class RewardAdScreen extends StatefulWidget {
  final ApiRateLimiter rateLimiter;

  const RewardAdScreen({super.key, required this.rateLimiter});

  @override
  State<RewardAdScreen> createState() => _RewardAdScreenState();
}

class _RewardAdScreenState extends State<RewardAdScreen> {
  RewardedAd? _rewardedAd;
  bool _isAdLoaded = false;
  bool _isAdLoading = false;

  final String _adUnitId = 'ca-app-pub-4104816153193900/8258244830'; // Android Test ID
  // For iOS, use: 'ca-app-pub-3940256099942544/1712485360';

  @override
  void initState() {
    super.initState();
    _loadRewardedAd();
  }

  @override
  void dispose() {
    _rewardedAd?.dispose();
    super.dispose();
  }

  void _loadRewardedAd() {
    if (_isAdLoading) return;

    setState(() {
      _isAdLoading = true;
    });

    RewardedAd.load(
      adUnitId: _adUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          setState(() {
            _rewardedAd = ad;
            _isAdLoaded = true;
            _isAdLoading = false;
          });
          _setRewardedAdListener();
        },
        onAdFailedToLoad: (error) {
          setState(() {
            _rewardedAd = null;
            _isAdLoaded = false;
            _isAdLoading = false;
          });
          print('RewardedAd failed to load: $error');
          _showMessage('فشل تحميل الإعلان. حاول مرة أخرى لاحقًا.');
        },
      ),
    );
  }

  void _setRewardedAdListener() {
    _rewardedAd?.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        print('الإعلان بدأ العرض.');
      },
      onAdDismissedFullScreenContent: (ad) {
        print('الإعلان تم إغلاقه.');
        ad.dispose();
        setState(() {
          _rewardedAd = null;
          _isAdLoaded = false;
        });
        _loadRewardedAd();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        print('فشل عرض الإعلان: $error');
        ad.dispose();
        setState(() {
          _rewardedAd = null;
          _isAdLoaded = false;
        });
        _showMessage('حدث خطأ أثناء عرض الإعلان.');
        _loadRewardedAd();
      },
    );
  }

  void _showRewardedAd() {
    if (_rewardedAd != null && _isAdLoaded) {
      _rewardedAd?.show(
        onUserEarnedReward: (ad, reward) {
          widget.rateLimiter.addBonusRequests(10); // إضافة 10 طلبات إضافية
          print('المستخدم كسب مكافأة: ${reward.amount} ${reward.type}');
          _showMessage('تهانينا! حصلت على 10 طلبات إضافية.');
          Navigator.pop(context, true); // إغلاق الصفحة والعودة مع إشارة المكافأة
        },
      );
    } else {
      _showMessage('الإعلان غير جاهز بعد. يرجى المحاولة لاحقًا.');
      _loadRewardedAd();
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الحصول على طلبات إضافية'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'شاهد إعلانًا قصيرًا للحصول على 10 طلبات إضافية لليوم.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),
            if (_isAdLoading)
              const CircularProgressIndicator()
            else
              ElevatedButton.icon(
                onPressed: _isAdLoaded ? _showRewardedAd : null,
                icon: const Icon(Icons.videocam),
                label: Text(_isAdLoaded ? 'شاهد الإعلان' : 'جاري تحميل الإعلان...'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  textStyle: const TextStyle(fontSize: 20),
                ),
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('العودة'),
            ),
          ],
        ),
      ),
    );
  }
}