import 'package:drift/drift.dart';

class QuestionEntity extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  DateTimeColumn get createAt => dateTime()();
  TextColumn get options => text().map(const StringListConverter())();
}


class StringListConverter extends TypeConverter<List<String?>, String> {
  const StringListConverter();

  @override
  List<String?> fromSql(String fromDb) {
    if (fromDb.isEmpty) {}
    return fromDb.split(',');
  }

  @override
  String toSql(List<String?> value) {
    if (value.isEmpty) {}
    return value.join(',');
  }
}