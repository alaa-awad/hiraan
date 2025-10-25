// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_db.dart';

// ignore_for_file: type=lint
class $QuestionEntityTable extends QuestionEntity
    with TableInfo<$QuestionEntityTable, QuestionEntityData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuestionEntityTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createAtMeta =
      const VerificationMeta('createAt');
  @override
  late final GeneratedColumn<DateTime> createAt = GeneratedColumn<DateTime>(
      'create_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _optionsMeta =
      const VerificationMeta('options');
  @override
  late final GeneratedColumnWithTypeConverter<List<String?>, String> options =
      GeneratedColumn<String>('options', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<List<String?>>($QuestionEntityTable.$converteroptions);
  @override
  List<GeneratedColumn> get $columns => [id, name, createAt, options];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'question_entity';
  @override
  VerificationContext validateIntegrity(Insertable<QuestionEntityData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('create_at')) {
      context.handle(_createAtMeta,
          createAt.isAcceptableOrUnknown(data['create_at']!, _createAtMeta));
    } else if (isInserting) {
      context.missing(_createAtMeta);
    }
    context.handle(_optionsMeta, const VerificationResult.success());
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuestionEntityData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuestionEntityData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      createAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}create_at'])!,
      options: $QuestionEntityTable.$converteroptions.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}options'])!),
    );
  }

  @override
  $QuestionEntityTable createAlias(String alias) {
    return $QuestionEntityTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String?>, String> $converteroptions =
      const StringListConverter();
}

class QuestionEntityData extends DataClass
    implements Insertable<QuestionEntityData> {
  final int id;
  final String name;
  final DateTime createAt;
  final List<String?> options;
  const QuestionEntityData(
      {required this.id,
      required this.name,
      required this.createAt,
      required this.options});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['create_at'] = Variable<DateTime>(createAt);
    {
      map['options'] = Variable<String>(
          $QuestionEntityTable.$converteroptions.toSql(options));
    }
    return map;
  }

  QuestionEntityCompanion toCompanion(bool nullToAbsent) {
    return QuestionEntityCompanion(
      id: Value(id),
      name: Value(name),
      createAt: Value(createAt),
      options: Value(options),
    );
  }

  factory QuestionEntityData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuestionEntityData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      createAt: serializer.fromJson<DateTime>(json['createAt']),
      options: serializer.fromJson<List<String?>>(json['options']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'createAt': serializer.toJson<DateTime>(createAt),
      'options': serializer.toJson<List<String?>>(options),
    };
  }

  QuestionEntityData copyWith(
          {int? id,
          String? name,
          DateTime? createAt,
          List<String?>? options}) =>
      QuestionEntityData(
        id: id ?? this.id,
        name: name ?? this.name,
        createAt: createAt ?? this.createAt,
        options: options ?? this.options,
      );
  QuestionEntityData copyWithCompanion(QuestionEntityCompanion data) {
    return QuestionEntityData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createAt: data.createAt.present ? data.createAt.value : this.createAt,
      options: data.options.present ? data.options.value : this.options,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuestionEntityData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createAt: $createAt, ')
          ..write('options: $options')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, createAt, options);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuestionEntityData &&
          other.id == this.id &&
          other.name == this.name &&
          other.createAt == this.createAt &&
          other.options == this.options);
}

class QuestionEntityCompanion extends UpdateCompanion<QuestionEntityData> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> createAt;
  final Value<List<String?>> options;
  const QuestionEntityCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createAt = const Value.absent(),
    this.options = const Value.absent(),
  });
  QuestionEntityCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime createAt,
    required List<String?> options,
  })  : name = Value(name),
        createAt = Value(createAt),
        options = Value(options);
  static Insertable<QuestionEntityData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? createAt,
    Expression<String>? options,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createAt != null) 'create_at': createAt,
      if (options != null) 'options': options,
    });
  }

  QuestionEntityCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<DateTime>? createAt,
      Value<List<String?>>? options}) {
    return QuestionEntityCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      createAt: createAt ?? this.createAt,
      options: options ?? this.options,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createAt.present) {
      map['create_at'] = Variable<DateTime>(createAt.value);
    }
    if (options.present) {
      map['options'] = Variable<String>(
          $QuestionEntityTable.$converteroptions.toSql(options.value));
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuestionEntityCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createAt: $createAt, ')
          ..write('options: $options')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDataBase extends GeneratedDatabase {
  _$AppDataBase(QueryExecutor e) : super(e);
  $AppDataBaseManager get managers => $AppDataBaseManager(this);
  late final $QuestionEntityTable questionEntity = $QuestionEntityTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [questionEntity];
}

typedef $$QuestionEntityTableCreateCompanionBuilder = QuestionEntityCompanion
    Function({
  Value<int> id,
  required String name,
  required DateTime createAt,
  required List<String?> options,
});
typedef $$QuestionEntityTableUpdateCompanionBuilder = QuestionEntityCompanion
    Function({
  Value<int> id,
  Value<String> name,
  Value<DateTime> createAt,
  Value<List<String?>> options,
});

class $$QuestionEntityTableTableManager extends RootTableManager<
    _$AppDataBase,
    $QuestionEntityTable,
    QuestionEntityData,
    $$QuestionEntityTableFilterComposer,
    $$QuestionEntityTableOrderingComposer,
    $$QuestionEntityTableCreateCompanionBuilder,
    $$QuestionEntityTableUpdateCompanionBuilder> {
  $$QuestionEntityTableTableManager(
      _$AppDataBase db, $QuestionEntityTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$QuestionEntityTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$QuestionEntityTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<DateTime> createAt = const Value.absent(),
            Value<List<String?>> options = const Value.absent(),
          }) =>
              QuestionEntityCompanion(
            id: id,
            name: name,
            createAt: createAt,
            options: options,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required DateTime createAt,
            required List<String?> options,
          }) =>
              QuestionEntityCompanion.insert(
            id: id,
            name: name,
            createAt: createAt,
            options: options,
          ),
        ));
}

class $$QuestionEntityTableFilterComposer
    extends FilterComposer<_$AppDataBase, $QuestionEntityTable> {
  $$QuestionEntityTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createAt => $state.composableBuilder(
      column: $state.table.createAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnWithTypeConverterFilters<List<String?>, List<String>, String>
      get options => $state.composableBuilder(
          column: $state.table.options,
          builder: (column, joinBuilders) => ColumnWithTypeConverterFilters(
              column,
              joinBuilders: joinBuilders));
}

class $$QuestionEntityTableOrderingComposer
    extends OrderingComposer<_$AppDataBase, $QuestionEntityTable> {
  $$QuestionEntityTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createAt => $state.composableBuilder(
      column: $state.table.createAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get options => $state.composableBuilder(
      column: $state.table.options,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

class $AppDataBaseManager {
  final _$AppDataBase _db;
  $AppDataBaseManager(this._db);
  $$QuestionEntityTableTableManager get questionEntity =>
      $$QuestionEntityTableTableManager(_db, _db.questionEntity);
}
