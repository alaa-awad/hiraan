import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart'; // لـ NativeDatabase
import 'package:flutter/foundation.dart'; // لـ debugPrint
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'entity/questions_entity.dart';

part 'app_db.g.dart';

const String _databaseName = 'hiran_app.db';

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, _databaseName));

    debugPrint("Database file path: ${file.path}");

    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [QuestionEntity])
class AppDataBase extends _$AppDataBase {
  AppDataBase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {},
      beforeOpen: (details) async {},
    );
  }

  Future<int> insertQuestion(QuestionEntityCompanion question) async {
    return await into(questionEntity).insert(question);
  }

  Future updateQuestion(QuestionEntityData question) async {
    await update(questionEntity).replace(question);
  }

  Future deleteOneQuestion(int id) async {
    (delete(questionEntity)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future deleteAllQuestion() async {
    (delete(questionEntity)).go();
  }

  Future<List<QuestionEntityData>> getAll() async {
    return await select(questionEntity).get();
  }
}
