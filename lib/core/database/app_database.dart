import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../features/shelf/domain/shelf_status.dart';

part 'app_database.g.dart';

// Stores a list of authors as one JSON text in one column.
class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) =>
      (jsonDecode(fromDb) as List).cast<String>();

  @override
  String toSql(List<String> value) => jsonEncode(value);
}

class ShelfEntries extends Table {
  TextColumn get bookId => text()();
  TextColumn get title => text()();
  TextColumn get authors => text().map(const StringListConverter())();
  IntColumn get firstPublishYear => integer().nullable()();
  TextColumn get coverUrl => text().nullable()();
  TextColumn get status => textEnum<ShelfStatus>()();
  DateTimeColumn get addedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {bookId};
}

@DriftDatabase(tables: [ShelfEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'bookworm'));

  // Tests pass an in-memory database here.
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;
}