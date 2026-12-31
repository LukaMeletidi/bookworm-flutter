// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ShelfEntriesTable extends ShelfEntries
    with TableInfo<$ShelfEntriesTable, ShelfEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShelfEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _bookIdMeta = const VerificationMeta('bookId');
  @override
  late final GeneratedColumn<String> bookId = GeneratedColumn<String>(
    'book_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> authors =
      GeneratedColumn<String>(
        'authors',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($ShelfEntriesTable.$converterauthors);
  static const VerificationMeta _firstPublishYearMeta = const VerificationMeta(
    'firstPublishYear',
  );
  @override
  late final GeneratedColumn<int> firstPublishYear = GeneratedColumn<int>(
    'first_publish_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _coverUrlMeta = const VerificationMeta(
    'coverUrl',
  );
  @override
  late final GeneratedColumn<String> coverUrl = GeneratedColumn<String>(
    'cover_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ShelfStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ShelfStatus>($ShelfEntriesTable.$converterstatus);
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    bookId,
    title,
    authors,
    firstPublishYear,
    coverUrl,
    status,
    addedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shelf_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShelfEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('book_id')) {
      context.handle(
        _bookIdMeta,
        bookId.isAcceptableOrUnknown(data['book_id']!, _bookIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bookIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('first_publish_year')) {
      context.handle(
        _firstPublishYearMeta,
        firstPublishYear.isAcceptableOrUnknown(
          data['first_publish_year']!,
          _firstPublishYearMeta,
        ),
      );
    }
    if (data.containsKey('cover_url')) {
      context.handle(
        _coverUrlMeta,
        coverUrl.isAcceptableOrUnknown(data['cover_url']!, _coverUrlMeta),
      );
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {bookId};
  @override
  ShelfEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShelfEntry(
      bookId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      authors: $ShelfEntriesTable.$converterauthors.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}authors'],
        )!,
      ),
      firstPublishYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}first_publish_year'],
      ),
      coverUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_url'],
      ),
      status: $ShelfEntriesTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $ShelfEntriesTable createAlias(String alias) {
    return $ShelfEntriesTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterauthors =
      const StringListConverter();
  static JsonTypeConverter2<ShelfStatus, String, String> $converterstatus =
      const EnumNameConverter<ShelfStatus>(ShelfStatus.values);
}

class ShelfEntry extends DataClass implements Insertable<ShelfEntry> {
  final String bookId;
  final String title;
  final List<String> authors;
  final int? firstPublishYear;
  final String? coverUrl;
  final ShelfStatus status;
  final DateTime addedAt;
  const ShelfEntry({
    required this.bookId,
    required this.title,
    required this.authors,
    this.firstPublishYear,
    this.coverUrl,
    required this.status,
    required this.addedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['book_id'] = Variable<String>(bookId);
    map['title'] = Variable<String>(title);
    {
      map['authors'] = Variable<String>(
        $ShelfEntriesTable.$converterauthors.toSql(authors),
      );
    }
    if (!nullToAbsent || firstPublishYear != null) {
      map['first_publish_year'] = Variable<int>(firstPublishYear);
    }
    if (!nullToAbsent || coverUrl != null) {
      map['cover_url'] = Variable<String>(coverUrl);
    }
    {
      map['status'] = Variable<String>(
        $ShelfEntriesTable.$converterstatus.toSql(status),
      );
    }
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  ShelfEntriesCompanion toCompanion(bool nullToAbsent) {
    return ShelfEntriesCompanion(
      bookId: Value(bookId),
      title: Value(title),
      authors: Value(authors),
      firstPublishYear: firstPublishYear == null && nullToAbsent
          ? const Value.absent()
          : Value(firstPublishYear),
      coverUrl: coverUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(coverUrl),
      status: Value(status),
      addedAt: Value(addedAt),
    );
  }

  factory ShelfEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShelfEntry(
      bookId: serializer.fromJson<String>(json['bookId']),
      title: serializer.fromJson<String>(json['title']),
      authors: serializer.fromJson<List<String>>(json['authors']),
      firstPublishYear: serializer.fromJson<int?>(json['firstPublishYear']),
      coverUrl: serializer.fromJson<String?>(json['coverUrl']),
      status: $ShelfEntriesTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'bookId': serializer.toJson<String>(bookId),
      'title': serializer.toJson<String>(title),
      'authors': serializer.toJson<List<String>>(authors),
      'firstPublishYear': serializer.toJson<int?>(firstPublishYear),
      'coverUrl': serializer.toJson<String?>(coverUrl),
      'status': serializer.toJson<String>(
        $ShelfEntriesTable.$converterstatus.toJson(status),
      ),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  ShelfEntry copyWith({
    String? bookId,
    String? title,
    List<String>? authors,
    Value<int?> firstPublishYear = const Value.absent(),
    Value<String?> coverUrl = const Value.absent(),
    ShelfStatus? status,
    DateTime? addedAt,
  }) => ShelfEntry(
    bookId: bookId ?? this.bookId,
    title: title ?? this.title,
    authors: authors ?? this.authors,
    firstPublishYear: firstPublishYear.present
        ? firstPublishYear.value
        : this.firstPublishYear,
    coverUrl: coverUrl.present ? coverUrl.value : this.coverUrl,
    status: status ?? this.status,
    addedAt: addedAt ?? this.addedAt,
  );
  ShelfEntry copyWithCompanion(ShelfEntriesCompanion data) {
    return ShelfEntry(
      bookId: data.bookId.present ? data.bookId.value : this.bookId,
      title: data.title.present ? data.title.value : this.title,
      authors: data.authors.present ? data.authors.value : this.authors,
      firstPublishYear: data.firstPublishYear.present
          ? data.firstPublishYear.value
          : this.firstPublishYear,
      coverUrl: data.coverUrl.present ? data.coverUrl.value : this.coverUrl,
      status: data.status.present ? data.status.value : this.status,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShelfEntry(')
          ..write('bookId: $bookId, ')
          ..write('title: $title, ')
          ..write('authors: $authors, ')
          ..write('firstPublishYear: $firstPublishYear, ')
          ..write('coverUrl: $coverUrl, ')
          ..write('status: $status, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    bookId,
    title,
    authors,
    firstPublishYear,
    coverUrl,
    status,
    addedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShelfEntry &&
          other.bookId == this.bookId &&
          other.title == this.title &&
          other.authors == this.authors &&
          other.firstPublishYear == this.firstPublishYear &&
          other.coverUrl == this.coverUrl &&
          other.status == this.status &&
          other.addedAt == this.addedAt);
}

class ShelfEntriesCompanion extends UpdateCompanion<ShelfEntry> {
  final Value<String> bookId;
  final Value<String> title;
  final Value<List<String>> authors;
  final Value<int?> firstPublishYear;
  final Value<String?> coverUrl;
  final Value<ShelfStatus> status;
  final Value<DateTime> addedAt;
  final Value<int> rowid;
  const ShelfEntriesCompanion({
    this.bookId = const Value.absent(),
    this.title = const Value.absent(),
    this.authors = const Value.absent(),
    this.firstPublishYear = const Value.absent(),
    this.coverUrl = const Value.absent(),
    this.status = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShelfEntriesCompanion.insert({
    required String bookId,
    required String title,
    required List<String> authors,
    this.firstPublishYear = const Value.absent(),
    this.coverUrl = const Value.absent(),
    required ShelfStatus status,
    required DateTime addedAt,
    this.rowid = const Value.absent(),
  }) : bookId = Value(bookId),
       title = Value(title),
       authors = Value(authors),
       status = Value(status),
       addedAt = Value(addedAt);
  static Insertable<ShelfEntry> custom({
    Expression<String>? bookId,
    Expression<String>? title,
    Expression<String>? authors,
    Expression<int>? firstPublishYear,
    Expression<String>? coverUrl,
    Expression<String>? status,
    Expression<DateTime>? addedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (bookId != null) 'book_id': bookId,
      if (title != null) 'title': title,
      if (authors != null) 'authors': authors,
      if (firstPublishYear != null) 'first_publish_year': firstPublishYear,
      if (coverUrl != null) 'cover_url': coverUrl,
      if (status != null) 'status': status,
      if (addedAt != null) 'added_at': addedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShelfEntriesCompanion copyWith({
    Value<String>? bookId,
    Value<String>? title,
    Value<List<String>>? authors,
    Value<int?>? firstPublishYear,
    Value<String?>? coverUrl,
    Value<ShelfStatus>? status,
    Value<DateTime>? addedAt,
    Value<int>? rowid,
  }) {
    return ShelfEntriesCompanion(
      bookId: bookId ?? this.bookId,
      title: title ?? this.title,
      authors: authors ?? this.authors,
      firstPublishYear: firstPublishYear ?? this.firstPublishYear,
      coverUrl: coverUrl ?? this.coverUrl,
      status: status ?? this.status,
      addedAt: addedAt ?? this.addedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (bookId.present) {
      map['book_id'] = Variable<String>(bookId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (authors.present) {
      map['authors'] = Variable<String>(
        $ShelfEntriesTable.$converterauthors.toSql(authors.value),
      );
    }
    if (firstPublishYear.present) {
      map['first_publish_year'] = Variable<int>(firstPublishYear.value);
    }
    if (coverUrl.present) {
      map['cover_url'] = Variable<String>(coverUrl.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $ShelfEntriesTable.$converterstatus.toSql(status.value),
      );
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShelfEntriesCompanion(')
          ..write('bookId: $bookId, ')
          ..write('title: $title, ')
          ..write('authors: $authors, ')
          ..write('firstPublishYear: $firstPublishYear, ')
          ..write('coverUrl: $coverUrl, ')
          ..write('status: $status, ')
          ..write('addedAt: $addedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ShelfEntriesTable shelfEntries = $ShelfEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [shelfEntries];
}

typedef $$ShelfEntriesTableCreateCompanionBuilder =
    ShelfEntriesCompanion Function({
      required String bookId,
      required String title,
      required List<String> authors,
      Value<int?> firstPublishYear,
      Value<String?> coverUrl,
      required ShelfStatus status,
      required DateTime addedAt,
      Value<int> rowid,
    });
typedef $$ShelfEntriesTableUpdateCompanionBuilder =
    ShelfEntriesCompanion Function({
      Value<String> bookId,
      Value<String> title,
      Value<List<String>> authors,
      Value<int?> firstPublishYear,
      Value<String?> coverUrl,
      Value<ShelfStatus> status,
      Value<DateTime> addedAt,
      Value<int> rowid,
    });

class $$ShelfEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ShelfEntriesTable> {
  $$ShelfEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get authors => $composableBuilder(
    column: $table.authors,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get firstPublishYear => $composableBuilder(
    column: $table.firstPublishYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coverUrl => $composableBuilder(
    column: $table.coverUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ShelfStatus, ShelfStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShelfEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ShelfEntriesTable> {
  $$ShelfEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authors => $composableBuilder(
    column: $table.authors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get firstPublishYear => $composableBuilder(
    column: $table.firstPublishYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverUrl => $composableBuilder(
    column: $table.coverUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShelfEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShelfEntriesTable> {
  $$ShelfEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get bookId =>
      $composableBuilder(column: $table.bookId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get authors =>
      $composableBuilder(column: $table.authors, builder: (column) => column);

  GeneratedColumn<int> get firstPublishYear => $composableBuilder(
    column: $table.firstPublishYear,
    builder: (column) => column,
  );

  GeneratedColumn<String> get coverUrl =>
      $composableBuilder(column: $table.coverUrl, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ShelfStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);
}

class $$ShelfEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShelfEntriesTable,
          ShelfEntry,
          $$ShelfEntriesTableFilterComposer,
          $$ShelfEntriesTableOrderingComposer,
          $$ShelfEntriesTableAnnotationComposer,
          $$ShelfEntriesTableCreateCompanionBuilder,
          $$ShelfEntriesTableUpdateCompanionBuilder,
          (
            ShelfEntry,
            BaseReferences<_$AppDatabase, $ShelfEntriesTable, ShelfEntry>,
          ),
          ShelfEntry,
          PrefetchHooks Function()
        > {
  $$ShelfEntriesTableTableManager(_$AppDatabase db, $ShelfEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShelfEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShelfEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShelfEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> bookId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<List<String>> authors = const Value.absent(),
                Value<int?> firstPublishYear = const Value.absent(),
                Value<String?> coverUrl = const Value.absent(),
                Value<ShelfStatus> status = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShelfEntriesCompanion(
                bookId: bookId,
                title: title,
                authors: authors,
                firstPublishYear: firstPublishYear,
                coverUrl: coverUrl,
                status: status,
                addedAt: addedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String bookId,
                required String title,
                required List<String> authors,
                Value<int?> firstPublishYear = const Value.absent(),
                Value<String?> coverUrl = const Value.absent(),
                required ShelfStatus status,
                required DateTime addedAt,
                Value<int> rowid = const Value.absent(),
              }) => ShelfEntriesCompanion.insert(
                bookId: bookId,
                title: title,
                authors: authors,
                firstPublishYear: firstPublishYear,
                coverUrl: coverUrl,
                status: status,
                addedAt: addedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ShelfEntriesTable, ShelfEntry>(table),
                  BaseReferences<_$AppDatabase, $ShelfEntriesTable, ShelfEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShelfEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShelfEntriesTable,
      ShelfEntry,
      $$ShelfEntriesTableFilterComposer,
      $$ShelfEntriesTableOrderingComposer,
      $$ShelfEntriesTableAnnotationComposer,
      $$ShelfEntriesTableCreateCompanionBuilder,
      $$ShelfEntriesTableUpdateCompanionBuilder,
      (
        ShelfEntry,
        BaseReferences<_$AppDatabase, $ShelfEntriesTable, ShelfEntry>,
      ),
      ShelfEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ShelfEntriesTableTableManager get shelfEntries =>
      $$ShelfEntriesTableTableManager(_db, _db.shelfEntries);
}
