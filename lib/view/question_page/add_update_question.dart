import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hiraan/controller/question_controller.dart';
import 'package:hiraan/database/app_db.dart';
import '../../utils/ads/banner_widget.dart';
import '../../utils/constant_app.dart';
import '../../utils/theme/colors.dart';

class AddUpdateQuestion extends StatefulWidget {
  QuestionEntityData? question;

  AddUpdateQuestion(this.question, {super.key});

  @override
  State<AddUpdateQuestion> createState() => _AddUpdateQuestionState();
}

class _AddUpdateQuestionState extends State<AddUpdateQuestion> {
  late TextEditingController _questionController;
  late TextEditingController optionsController;
  late List<String> options;
  final _formKey = GlobalKey<FormState>();
  var questionController = Get.find<QuestionController>();

  @override
  void initState() {
    _questionController = TextEditingController();
    optionsController = TextEditingController();
    options = [];

    if (widget.question != null) {
      _questionController.text = widget.question!.name;
      for (var element in widget.question!.options) {
        options.add(element ?? "");
      }
    }

    super.initState();
  }

  @override
  void dispose() {
    _questionController.dispose();
    optionsController.dispose();
    options = [];
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            widget.question != null ? "Update Question".tr : "Add Question".tr),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      "Enter your Question".tr,
                      style: ConstantApp.getTextStyle(
                          context: context,
                          size: 8,
                          color: primaryColor,
                          fontWeight: FontWeight.bold),
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),
                  TextFormField(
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
                    validator: (val) {
                      if (val == null || val.isEmpty) {
                        return "Question cannot be empty".tr;
                      } else {
                        return null;
                      }
                    },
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
                            Expanded(
                              child: Text(options[index],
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

                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: optionsController,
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
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () => _addOption(optionsController.text),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  ElevatedButton(
                    onPressed: () async {
                      widget.question == null
                          ? await _saveOption(context)
                          : await _updateOption(context);

                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                    ),
                    child: Text(
                        widget.question != null ? "Update".tr : "Save".tr,
                        style: const TextStyle(fontSize: 18)),
                  ),
                  const SizedBox(height: 70),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
                alignment: Alignment.bottomCenter, child: BannerAdWidget()),
          ),
        ],
      ),
    );
  }

  void _addOption(String option) {
    if (option.trim().isEmpty) return;
    setState(() {
      options.add(option.trim());
      optionsController.clear();
    });
  }

  Future<void> _saveOption(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      if (options.length < 2) {
        ConstantApp.showSnakeBarError(
            context, "The Options must be at least 2".tr);
        return;
      } else {
        await questionController.addQuestion(
            name: _questionController.text,
            date: DateTime.now(),
            options: options);
        ConstantApp.showSnakeBarSuccess(context, "Add Success".tr);
        await questionController.getAllQuestion();
        Get.back();
      }
    }
  }

  Future<void> _updateOption(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      if (options.length < 2) {
        ConstantApp.showSnakeBarError(
            context, "The Options must be at least 2".tr);
        return;
      } else {
        if (widget.question != null) {
          await questionController.updateQuestion(
              id: widget.question!.id,
              name: _questionController.text,
              date: DateTime.now(),
              options: options);
          await questionController.getAllQuestion();
          Get.back();
        }
        ConstantApp.showSnakeBarSuccess(context, "Update Success".tr);
      }
    }
  }
}
