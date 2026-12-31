import 'package:bookworm/core/database/app_database.dart';
import 'package:bookworm/core/models/book.dart';
import 'package:bookworm/features/shelf/domain/shelf_status.dart';
import 'package:drift/drift.dart';

class ShelfRepository {
  ShelfRepository(this._db, {DateTime Function()? now})
      : _now = now ?? DateTime.now;

  final AppDatabase _db;
  // Passed in so tests can control the time.
  final DateTime Function() _now;

  // Books on one shelf, newest first. Emits again when the table changes.
  Stream<List<Book>> watchBooks(ShelfStatus status) {
    final query = _db.select(_db.shelfEntries)
      ..where((row) => row.status.equalsValue(status))
      ..orderBy([(row) => OrderingTerm.desc(row.addedAt)]);
    return query.watch().map((rows) => rows.map(_toBook).toList());
  }

  // The shelf of one book, or null if it is not on any shelf.
  Stream<ShelfStatus?> watchStatus(String bookId) {
    final query = _db.select(_db.shelfEntries)
      ..where((row) => row.bookId.equals(bookId));
    return query.watchSingleOrNull().map((row) => row?.status);
  }

  // Adds the book, or moves it if it is already on a shelf.
  Future<void> setStatus(Book book, ShelfStatus status) {
    return _db.into(_db.shelfEntries).insertOnConflictUpdate(
          ShelfEntriesCompanion.insert(
            bookId: book.id,
            title: book.title,
            authors: book.authors,
            firstPublishYear: Value(book.firstPublishYear),
            coverUrl: Value(book.coverUrl),
            status: status,
            addedAt: _now(),
          ),
        );
  }

  Future<void> remove(String bookId) {
    return (_db.delete(_db.shelfEntries)
          ..where((row) => row.bookId.equals(bookId)))
        .go();
  }

  Book _toBook(ShelfEntry row) {
    return Book(
      id: row.bookId,
      title: row.title,
      authors: row.authors,
      firstPublishYear: row.firstPublishYear,
      coverUrl: row.coverUrl,
    );
  }
}