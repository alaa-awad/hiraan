import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hiraan/view/dalialy/government_transactionsPage.dart';
import 'package:hiraan/view/setting/setting_page.dart';
import '../../utils/theme/colors.dart';
import '../hirran/hiraan_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hiraan 😵‍💫".tr,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: primaryColor,
        actions: [
          IconButton(
            onPressed: () {
              Get.to(() => const SettingPage());
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.count(
          crossAxisCount: 2, // عنصرين في كل صف
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            InkWell(
              onTap: () {
                Get.to(() => HiraanPage(null));
              },
              child: Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Center(
                    child: Text(
                      "Enjoy with Hiraan".tr,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                Get.to(() => const GovernmentTransactionsPage());
              },
              child: Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Center(
                    child: Text(
                      "Government transactions".tr,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
