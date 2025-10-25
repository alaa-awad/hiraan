import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hiraan/controller/question_controller.dart';
import 'package:hiraan/utils/constant_app.dart';
import 'package:hiraan/utils/theme/colors.dart';
import 'package:hiraan/view/gemini/gemini_screen.dart';
import 'package:hiraan/view/setting/setting_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showcaseview/showcaseview.dart';
import '../../database/app_db.dart';
import '../../model/option_item.dart';
import '../../utils/ads/banner_widget.dart';
import '../../utils/show_case_view.dart';
import '../question_page/question_page.dart';

class HiraanPage extends StatefulWidget {
  QuestionEntityData? question;

  HiraanPage(this.question, {super.key});

  @override
  _HiraanPageState createState() => _HiraanPageState();
}

class _HiraanPageState extends State<HiraanPage> {
  final TextEditingController _questionController = TextEditingController();
  final TextEditingController _optionsController = TextEditingController();

  List<OptionItem> options = [];
  String? result;
  bool isLoading = false;
  bool isSave = false;
  String? currentShowingOption;
  final player = AudioPlayer();

  late GlobalKey _settingKey;
  late GlobalKey _refreshKey;
  late GlobalKey _questionKey;
  late GlobalKey _optionKey;
  late GlobalKey _addNewOptionKey;
  late GlobalKey _decideNewOptionKey;

  void playSound() async {
    if (ConstantApp.playSound) {
      await player.play(AssetSource('sound/success.mp3'));
    }
  }

  void _addOption(String option) {
    if (option.trim().isEmpty) return;
    setState(() {
      options.add(OptionItem(option.trim(), true));
      _optionsController.clear();
    });
  }

  void _chooseRandom() async {
    // 1. فلترة الخيارات: الحصول فقط على الخيارات التي تم تحديدها (isSelected = true)
    final List<OptionItem> selectedOptions =
        options.where((item) => item.isSelected).toList();

    // 2. التحقق إذا كانت هناك أي خيارات مختارة
    if (selectedOptions.length < 2) {
      Get.snackbar(
        "Error".tr, // أو "Error".tr
        "Please select at least one option to continue."
            .tr, // أو "Please select at least one option to proceed.".tr
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return; // الخروج من الدالة إذا لم يتم اختيار أي خيار
    }

    setState(() {
      isLoading = true;
      result = null;
      currentShowingOption = null;
    });

    final random = Random();

    // 3. استخدام قائمة الخيارات المختارة فقط
    for (int i = 0; i < 10; i++) {
      await Future.delayed(const Duration(milliseconds: 500));
      setState(() {
        // اختيار عشوائي من قائمة selectedOptions
        currentShowingOption =
            selectedOptions[random.nextInt(selectedOptions.length)].text;
      });
    }

    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      result = currentShowingOption;
      isLoading = false;
      playSound();
    });
  }

  // void _chooseRandom() async {
  //   if (options.isEmpty) return;
  //   setState(() {
  //     isLoading = true;
  //     result = null;
  //     currentShowingOption = null;
  //   });
  //
  //   final random = Random();
  //
  //   for (int i = 0; i < 10; i++) {
  //     await Future.delayed(const Duration(milliseconds: 500));
  //     setState(() {
  //       currentShowingOption = options[random.nextInt(options.length)].text;
  //     });
  //   }
  //
  //   await Future.delayed(const Duration(seconds: 1));
  //   setState(() {
  //     result = currentShowingOption;
  //     isLoading = false;
  //     playSound();
  //   });
  // }

  @override
  void initState() {
    if (widget.question != null) {
      _questionController.text = widget.question!.name;
      for (var element in widget.question!.options) {
        options.add(OptionItem(element ?? "", true));
      }
    }

    _settingKey = GlobalKey();
    _refreshKey = GlobalKey();
    _questionKey = GlobalKey();
    _optionKey = GlobalKey();
    _addNewOptionKey = GlobalKey();
    _decideNewOptionKey = GlobalKey();
    isSave = widget.question != null ? true : false;
    if (ConstantApp.showClarification && widget.question == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ShowCaseWidget.of(context).startShowCase([
          _questionKey,
          _optionKey,
          _addNewOptionKey,
          _decideNewOptionKey,
          _settingKey,
          _refreshKey,
        ]);
      });
      Get.find<SharedPreferences>().setBool('showClarification', false);
      ConstantApp.showClarification = false;
    }
    super.initState();
  }

  @override
  void dispose() {
    _questionController.dispose();
    _optionsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Enjoy with Hiraan".tr,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: primaryColor,
        actions: [
          ShowCaseView(
            title: "Refresh".tr,
            description: "Make a new decision".tr,
            globalKey: _refreshKey,
            child: IconButton(
                onPressed: () {
                  _questionController.clear();
                  _optionsController.clear();
                  options.clear();
                  result = null;
                  isSave = false;
                  setState(() {});
                },
                icon: const Icon(Icons.refresh)),
          ),
          // IconButton(onPressed: (){
          //   Get.to(()=>const GeminiScreen());
          // }, icon: const Icon(Icons.mark_unread_chat_alt)),
          // ShowCaseView(
          //   title: "Setting".tr,
          //   description: "Change the language and contact us".tr,
          //   globalKey: settingKey,
          //   child: IconButton(
          //       onPressed: () {
          //         Get.to(() => const SettingPage());
          //       },
          //       icon: const Icon(Icons.settings)),
          // ),
          PopupMenuButton(
            tooltip: "Action".tr,
            icon: const Icon(Icons.more_vert_rounded),
            itemBuilder: (BuildContext context) {
              return <PopupMenuItem<Widget>>[
                PopupMenuItem<Widget>(
                  onTap: () async {
                    await Get.find<QuestionController>().getAllQuestion();
                    Get.to(() => const QuestionPage());
                  },
                  child: Row(
                    children: [
                      Icon(
                        Icons.question_answer_outlined,
                        color: primaryColor,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(child: Text("Question Page".tr)),
                    ],
                  ),
                ),
                PopupMenuItem<Widget>(
                  onTap: () async {
                    Get.to(() => const GeminiScreen());
                  },
                  child: Row(
                    children: [
                      Icon(
                        Icons.mark_unread_chat_alt,
                        color: primaryColor,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(child: Text("Ask AI".tr)),
                    ],
                  ),
                ),
                PopupMenuItem<Widget>(
                  onTap: () {
                    Get.to(() => const SettingPage());
                  },
                  child: Row(
                    children: [
                      Icon(
                        Icons.settings,
                        color: primaryColor,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(child: Text("Setting Page".tr)),
                    ],
                  ),
                ),
              ];
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    "What's the question that’s been puzzling you?".tr,
                    style: ConstantApp.getTextStyle(
                        context: context,
                        size: 8,
                        color: primaryColor,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                // Align(
                //   alignment: AlignmentDirectional.centerStart,
                //   child: AnimatedTextKit(
                //     key: ValueKey(Localizations.localeOf(context).languageCode),
                //     animatedTexts: [
                //       TyperAnimatedText(
                //         "What's the question that’s been puzzling you?".tr,
                //         textStyle: ConstantApp.getTextStyle(
                //             context: context,
                //             size: 8,
                //             color: primaryColor,
                //             fontWeight: FontWeight.bold),
                //         textAlign: TextAlign.start,
                //         speed: const Duration(milliseconds: 100),
                //       ),
                //     ],
                //     totalRepeatCount: 1,
                //   ),
                // ),
                const SizedBox(
                  height: 10,
                ),
                // سؤال المستخدم
                ShowCaseView(
                  title: "Question".tr,
                  description:
                      "What's the question that’s been puzzling you? Write it here!"
                          .tr,
                  globalKey: _questionKey,
                  child: TextField(
                    controller: _questionController,
                    decoration: InputDecoration(
                      labelText: "Write your question here".tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: primaryColor,
                          width: 1,
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                if (options.isEmpty)
                  Column(
                    children: [
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          "Add your First Choose".tr,
                          style: ConstantApp.getTextStyle(
                              context: context,
                              size: 8,
                              color: primaryColor,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      // Align(
                      //   alignment: AlignmentDirectional.centerStart,
                      //   child: AnimatedTextKit(
                      //     key: ValueKey(Localizations.localeOf(context).languageCode),
                      //     animatedTexts: [
                      //       TyperAnimatedText(
                      //         "Add your First Choose".tr,
                      //         textStyle: ConstantApp.getTextStyle(
                      //             context: context,
                      //             size: 8,
                      //             color: primaryColor,
                      //             fontWeight: FontWeight.bold),
                      //         textAlign: TextAlign.start,
                      //         speed: const Duration(milliseconds: 100),
                      //       ),
                      //     ],
                      //     totalRepeatCount: 1,
                      //   ),
                      // ),
                      const SizedBox(height: 10),
                    ],
                  ),

                // عرض الخيارات المدخلة
                if (options.isNotEmpty) ...[
                  Align(
                    alignment: ConstantApp.language == "en"
                        ? Alignment.centerLeft
                        : Alignment.centerRight,
                    child: Text("Your options:".tr,
                        style: ConstantApp.getTextStyle(
                            context: context,
                            size: 8,
                            color: primaryColor,
                            fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 10),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: options.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 8),
                    itemBuilder: (context, index) => Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: const [
                          BoxShadow(color: Colors.black12, blurRadius: 3)
                        ],
                      ),
                      child: Row(
                        children: [
                          Checkbox(
                              value: options[index].isSelected,
                              onChanged: (val) {
                                setState(() {
                                  options[index].isSelected = val!;
                                });
                              }),
                          Expanded(
                            child: Text(options[index].text,
                                style: const TextStyle(fontSize: 16)),
                          ),
                          IconButton(
                              onPressed: () {
                                setState(() {
                                  options.removeAt(index);
                                });
                              },
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              )),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],

                // إضافة خيار جديد
                Row(
                  children: [
                    Expanded(
                      child: ShowCaseView(
                        title: "Option".tr,
                        description: "What would you choose? Type it here".tr,
                        globalKey: _optionKey,
                        child: TextField(
                          controller: _optionsController,
                          onSubmitted: _addOption,
                          decoration: InputDecoration(
                            labelText: "New option".tr,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: primaryColor,
                                width: 1,
                              ),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ShowCaseView(
                      title: "New Option".tr,
                      description:
                          "Expand your choices by adding a new option!".tr,
                      globalKey: _addNewOptionKey,
                      child: ElevatedButton(
                        onPressed: () => _addOption(_optionsController.text),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Icon(Icons.add),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 30),

                // زر الاختيار
                ShowCaseView(
                  title: "Decide".tr,
                  description:
                      "Let us choose for you! Just click here and enjoy!".tr,
                  globalKey: _decideNewOptionKey,
                  child: ElevatedButton(
                    onPressed: (isLoading || options.length < 2)
                        ? null
                        : _chooseRandom,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                    ),
                    child: Text("Decide for me".tr,
                        style: const TextStyle(fontSize: 18)),
                  ),
                ),
                const SizedBox(height: 20),

                // أثناء التحميل
                if (isLoading && currentShowingOption != null)
                  Column(
                    children: [
                      Text("Thinking... 🤔".tr,
                          style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 10),
                      Text(currentShowingOption!,
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold)),
                    ],
                  ),

                // عرض النتيجة
                if (result != null && !isLoading)
                  Column(
                    children: [
                      // const Text("النتيجة 🧠:", style: TextStyle(fontSize: 18)),
                      // const SizedBox(height: 10),
                      Text(result!,
                          style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal)),
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            result = null;
                            currentShowingOption = null;
                            _chooseRandom();
                          });
                        },
                        child: Text(
                          "Try again".tr,
                          style: TextStyle(color: primaryColor),
                        ),
                      )
                    ],
                  ),

                const SizedBox(height: 70),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
                alignment: Alignment.bottomCenter, child: BannerAdWidget()),
          ),
        ],
      ),
      floatingActionButton: (options.length < 2 || isSave)
          ? null
          : FloatingActionButton(
              onPressed: () async {
                await Get.find<QuestionController>().addQuestion(
                    name: _questionController.text,
                    date: DateTime.now(),
                    options: options.map((e) => e.text).toList());
                ConstantApp.showSnakeBarSuccess(
                    context,
                    "The Question is Save , to update it go to question page"
                        .tr);
                setState(() {
                  isSave = true;
                });
              },
              child: const Icon(Icons.save),
            ),
    );
  }
}
