import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../hirran/hiraan_page.dart';

class AppErrorWidget extends StatelessWidget {
  final VoidCallback? onRetry;

  const AppErrorWidget({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 80, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'An unexpected error occurred'.tr,
                style: const TextStyle(fontSize: 20, color: Colors.black),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onRetry ?? () => _restartApp(context),
                icon: const Icon(Icons.refresh),
                label: Text('Try again'.tr),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _restartApp(BuildContext context) {
    // ارجع لأول صفحة أو أعد تشغيل التطبيق حسب الحاجة
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) =>  HiraanPage(null)),
      (route) => false,
    );
  }
}
