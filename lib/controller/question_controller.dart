import 'package:get/get.dart';
import 'package:hiraan/database/app_db_controller.dart';
import '../database/app_db.dart';
import 'package:drift/drift.dart' as drift;

class QuestionController extends GetxController {
  RxList<QuestionEntityData> questions = RxList();

  Future getAllQuestion() async {
    questions.value =
        await Get.find<AppDataBaseController>().appDataBase.getAll();
    update();
  }

  Future addQuestion({
    required String name,
    required DateTime date,
    required List<String> options,
  }) async {
    await Get.find<AppDataBaseController>()
        .appDataBase
        .insertQuestion(QuestionEntityCompanion(
          name: drift.Value(name),
          createAt: drift.Value(date),
          options: drift.Value(options),
        ));
    await getAllQuestion();
  }

  Future updateQuestion({
    required int id,
    required String name,
    required DateTime date,
    required List<String> options,
  }) async {
    await Get.find<AppDataBaseController>().appDataBase.updateQuestion(
        QuestionEntityData(
            id: id, name: name, createAt: date, options: options));
    await getAllQuestion();
  }

  Future deleteOneQuestion(int id) async {
    await Get.find<AppDataBaseController>().appDataBase.deleteOneQuestion(id);
    await getAllQuestion();
  }

  Future deleteAllQuestion() async {
    await Get.find<AppDataBaseController>().appDataBase.deleteAllQuestion();
    await getAllQuestion();
  }
}
