import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hiraan/utils/languages.dart';
import 'package:hiraan/utils/theme/colors.dart';
import 'package:hiraan/view/error_widget/app_error_widget.dart';
import 'package:hiraan/view/hirran/hiraan_page.dart';
import 'package:hiraan/view/dalialy/home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showcaseview/showcaseview.dart';

import 'controller/hiraan_controller.dart';
import 'controller/question_controller.dart';
import 'database/app_db_controller.dart';
import 'utils/constant_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  unawaited(MobileAds.instance.initialize());
  final prefs = await SharedPreferences.getInstance();
  Get.put(prefs);
  Get.put(AppDataBaseController());
  Get.put(HirranController());
  Get.put(QuestionController());

  // تخصيص الـ Error Widget فقط في الـ Release Mode
  if (kReleaseMode) {
    ErrorWidget.builder = (FlutterErrorDetails details) {
      // سجل الخطأ في الـ Console أو أي مكان ثاني
      debugPrint('Error Caught by ErrorWidget: ${details.exception}');
      return const AppErrorWidget();
    };
  }
  String languageApp =
      ConstantApp.language = PlatformDispatcher.instance.locale.languageCode;

  if (languageApp != "en" && languageApp != "ar") {
    languageApp = "en";
  }

  ConstantApp.language =
      Get.find<SharedPreferences>().getString("language") ?? languageApp;
  ConstantApp.showClarification =
      Get.find<SharedPreferences>().getBool('showClarification') ?? true;
  ConstantApp.playSound =
      Get.find<SharedPreferences>().getBool('playSound') ?? true;

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ShowCaseWidget(builder: (context) {
      return GetMaterialApp(
        translations: Languages(),
        locale: ConstantApp.language == "en"
            ? const Locale('en', 'US')
            : const Locale('ar', 'AR'),
        fallbackLocale: ConstantApp.language == "en"
            ? const Locale('en', 'US')
            : const Locale('ar', 'AR'),
        title: 'Hiraan',
        debugShowCheckedModeBanner: false,
        theme: appTheme,
        home: HiraanPage(null),
      );
    });
  }
}

// Gemini Key
// AIzaSyCQpTF5RFi8l8RdHt2Fspa2MI89nCVvi0w
