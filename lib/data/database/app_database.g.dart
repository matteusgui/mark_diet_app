// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DietEscapeDbTable extends DietEscapeDb
    with TableInfo<$DietEscapeDbTable, DietEscapeDbData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DietEscapeDbTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<EscapeType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<EscapeType>($DietEscapeDbTable.$convertertype);
  @override
  List<GeneratedColumn> get $columns => [id, name, date, type];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diet_escape_db';
  @override
  VerificationContext validateIntegrity(
    Insertable<DietEscapeDbData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DietEscapeDbData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DietEscapeDbData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      date:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}date'],
          )!,
      type: $DietEscapeDbTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
    );
  }

  @override
  $DietEscapeDbTable createAlias(String alias) {
    return $DietEscapeDbTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<EscapeType, String, String> $convertertype =
      const EnumNameConverter<EscapeType>(EscapeType.values);
}

class DietEscapeDbData extends DataClass
    implements Insertable<DietEscapeDbData> {
  final int id;
  final String name;
  final DateTime date;
  final EscapeType type;
  const DietEscapeDbData({
    required this.id,
    required this.name,
    required this.date,
    required this.type,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['date'] = Variable<DateTime>(date);
    {
      map['type'] = Variable<String>(
        $DietEscapeDbTable.$convertertype.toSql(type),
      );
    }
    return map;
  }

  DietEscapeDbCompanion toCompanion(bool nullToAbsent) {
    return DietEscapeDbCompanion(
      id: Value(id),
      name: Value(name),
      date: Value(date),
      type: Value(type),
    );
  }

  factory DietEscapeDbData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DietEscapeDbData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      date: serializer.fromJson<DateTime>(json['date']),
      type: $DietEscapeDbTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'date': serializer.toJson<DateTime>(date),
      'type': serializer.toJson<String>(
        $DietEscapeDbTable.$convertertype.toJson(type),
      ),
    };
  }

  DietEscapeDbData copyWith({
    int? id,
    String? name,
    DateTime? date,
    EscapeType? type,
  }) => DietEscapeDbData(
    id: id ?? this.id,
    name: name ?? this.name,
    date: date ?? this.date,
    type: type ?? this.type,
  );
  DietEscapeDbData copyWithCompanion(DietEscapeDbCompanion data) {
    return DietEscapeDbData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      date: data.date.present ? data.date.value : this.date,
      type: data.type.present ? data.type.value : this.type,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DietEscapeDbData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('date: $date, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, date, type);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DietEscapeDbData &&
          other.id == this.id &&
          other.name == this.name &&
          other.date == this.date &&
          other.type == this.type);
}

class DietEscapeDbCompanion extends UpdateCompanion<DietEscapeDbData> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> date;
  final Value<EscapeType> type;
  const DietEscapeDbCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.date = const Value.absent(),
    this.type = const Value.absent(),
  });
  DietEscapeDbCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime date,
    required EscapeType type,
  }) : name = Value(name),
       date = Value(date),
       type = Value(type);
  static Insertable<DietEscapeDbData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? date,
    Expression<String>? type,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (date != null) 'date': date,
      if (type != null) 'type': type,
    });
  }

  DietEscapeDbCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? date,
    Value<EscapeType>? type,
  }) {
    return DietEscapeDbCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      date: date ?? this.date,
      type: type ?? this.type,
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
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $DietEscapeDbTable.$convertertype.toSql(type.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DietEscapeDbCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('date: $date, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DietEscapeDbTable dietEscapeDb = $DietEscapeDbTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [dietEscapeDb];
}

typedef $$DietEscapeDbTableCreateCompanionBuilder =
    DietEscapeDbCompanion Function({
      Value<int> id,
      required String name,
      required DateTime date,
      required EscapeType type,
    });
typedef $$DietEscapeDbTableUpdateCompanionBuilder =
    DietEscapeDbCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> date,
      Value<EscapeType> type,
    });

class $$DietEscapeDbTableFilterComposer
    extends Composer<_$AppDatabase, $DietEscapeDbTable> {
  $$DietEscapeDbTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EscapeType, EscapeType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$DietEscapeDbTableOrderingComposer
    extends Composer<_$AppDatabase, $DietEscapeDbTable> {
  $$DietEscapeDbTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DietEscapeDbTableAnnotationComposer
    extends Composer<_$AppDatabase, $DietEscapeDbTable> {
  $$DietEscapeDbTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EscapeType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);
}

class $$DietEscapeDbTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DietEscapeDbTable,
          DietEscapeDbData,
          $$DietEscapeDbTableFilterComposer,
          $$DietEscapeDbTableOrderingComposer,
          $$DietEscapeDbTableAnnotationComposer,
          $$DietEscapeDbTableCreateCompanionBuilder,
          $$DietEscapeDbTableUpdateCompanionBuilder,
          (
            DietEscapeDbData,
            BaseReferences<_$AppDatabase, $DietEscapeDbTable, DietEscapeDbData>,
          ),
          DietEscapeDbData,
          PrefetchHooks Function()
        > {
  $$DietEscapeDbTableTableManager(_$AppDatabase db, $DietEscapeDbTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$DietEscapeDbTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$DietEscapeDbTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$DietEscapeDbTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<EscapeType> type = const Value.absent(),
              }) => DietEscapeDbCompanion(
                id: id,
                name: name,
                date: date,
                type: type,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime date,
                required EscapeType type,
              }) => DietEscapeDbCompanion.insert(
                id: id,
                name: name,
                date: date,
                type: type,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DietEscapeDbTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DietEscapeDbTable,
      DietEscapeDbData,
      $$DietEscapeDbTableFilterComposer,
      $$DietEscapeDbTableOrderingComposer,
      $$DietEscapeDbTableAnnotationComposer,
      $$DietEscapeDbTableCreateCompanionBuilder,
      $$DietEscapeDbTableUpdateCompanionBuilder,
      (
        DietEscapeDbData,
        BaseReferences<_$AppDatabase, $DietEscapeDbTable, DietEscapeDbData>,
      ),
      DietEscapeDbData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DietEscapeDbTableTableManager get dietEscapeDb =>
      $$DietEscapeDbTableTableManager(_db, _db.dietEscapeDb);
}
