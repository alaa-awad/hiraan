import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../utils/constant_app.dart';
import '../../../../utils/theme/colors.dart';


class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  List lang = ['us', 'ar'];
  String l = '';

  @override
  void initState() {
    l = ConstantApp.language == "en" ? "us" : "ar";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Setting Page".tr,
            style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SizedBox(
          width: ConstantApp.getWidth(context),
          height: ConstantApp.getHeight(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                title: Row(
                  children: [
                    Text('Languages'.tr),
                    const Spacer(),
                    DropdownButton(
                        //  icon: const Icon(Icons.language),
                        hint: Text(
                          'Languages'.tr,
                          style: ConstantApp.getTextStyle(
                            context: context,
                            size: 8,
                            color: secondaryColor,
                          ),
                        ),
                        value: l.isEmpty ? null : l,
                        items: lang
                            .map((item) => DropdownMenuItem<String>(
                                  value: item,
                                  child: Text(
                                    item.toString().tr,
                                    overflow: TextOverflow.ellipsis,
                                    style: ConstantApp.getTextStyle(
                                      context: context,
                                      size: 8,
                                      color: secondaryColor,
                                    ),
                                  ),
                                ))
                            .toList(),
                        onChanged: (value) async {
                          l = value!;
                          ConstantApp.language = value;
                          if (value == 'us') {
                            ConstantApp.language = "en";
                            Get.find<SharedPreferences>()
                                .setString('language', "en");
                            Get.updateLocale(const Locale('en', 'US'));
                          } else {
                            ConstantApp.language = "ar";
                            Get.find<SharedPreferences>()
                                .setString('language', "ar");
                            Get.updateLocale(const Locale('ar', 'AR'));
                          }
                        }),
                  ],
                ),
                leading: const Icon(
                  FontAwesomeIcons.earthAmericas,
                  size: 17,
                ),
              ),
              ListTile(
                title: Text(
                  "Email".tr,
                ),
                leading: const Icon(
                  FontAwesomeIcons.envelope,
                  size: 17,
                ),
                onTap: openEmail,
              ),
              CheckboxListTile(
                title: Row(
                  children: [
                    const Icon(
                      FontAwesomeIcons.music,
                      size: 17,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    Text("Play Sound".tr),
                  ],
                ),
                value: ConstantApp.playSound,
                activeColor: secondaryColor,
                onChanged: (value) {
                  ConstantApp.playSound = value!;
                  Get.find<SharedPreferences>().setBool("playSound", value);
                  setState(() {});
                },
              ),
              ListTile(
                title: Text(
                  "Developed before Eng Alaa Awad".tr,
                  style: const TextStyle(fontSize: 10),
                ),
              ),
            ],
          )),
    );
  }
}

void openEmail() async {
  launch("mailto:${'al3la.design@gmail.com'}?subject");
}
