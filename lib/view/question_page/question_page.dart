import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:hiraan/controller/question_controller.dart';
import 'package:hiraan/utils/constant_app.dart';
import '../hirran/hiraan_page.dart';
import 'add_update_question.dart';

class QuestionPage extends StatelessWidget {
  const QuestionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Question Page".tr),
      ),
      body: GetBuilder<QuestionController>(
        builder: (controller) {
          return controller.questions.isEmpty
              ? Center(
                  child: Text("There is no Item".tr),
                )
              : Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: ListView.separated(
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  controller.questions[index].name,
                                  style: ConstantApp.getTextStyle(
                                      context: context,
                                      color: Colors.black54,
                                      fontWeight: FontWeight.w700),
                                ),
                                Row(
                                  children: [
                                    IconButton(
                                        onPressed: () {
                                          Get.offAll(() => HiraanPage(
                                              controller.questions[index]));
                                        },
                                        icon: const Icon(
                                          FontAwesomeIcons.circlePlay,
                                          color: Colors.blue,
                                        )),
                                    IconButton(
                                        onPressed: () {
                                          Get.to(() => AddUpdateQuestion(
                                              controller.questions[index]));
                                        },
                                        icon: const Icon(
                                          Icons.edit,
                                          color: Colors.green,
                                        )),
                                    IconButton(
                                        onPressed: () {
                                          deleteQuestion(
                                              controller.questions[index].id,
                                              context);
                                        },
                                        icon: const Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                        )),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => const SizedBox(
                          height: 10,
                        ),
                    itemCount: controller.questions.length),
              );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Get.to(() => AddUpdateQuestion(null));
        },
      ),
    );
  }

  deleteQuestion(int id, BuildContext context) async {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(
              'Delete Question?'.tr,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            content: Text(
              'Do you really want to delete this question ?'.tr,
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Get.back();
                },
                child: Text(
                  'Cancel'.tr,
                ),
              ),
              TextButton(
                onPressed: () async {
                  try {
                    await Get.find<QuestionController>().deleteOneQuestion(id);
                    Get.back();
                    ConstantApp.showSnakeBarSuccess(
                        context, "Delete Success".tr);
                  } catch (error) {
                    ConstantApp.showSnakeBarError(context, "Delete Failed".tr);
                  }
                },
                child: Text('Delete'.tr,
                    style: const TextStyle(color: Colors.redAccent)),
              ),
            ],
          );
        });
  }
}
