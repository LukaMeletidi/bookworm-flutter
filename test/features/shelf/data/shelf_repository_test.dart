import 'package:bookworm/core/database/app_database.dart';
import 'package:bookworm/core/models/book.dart';
import 'package:bookworm/features/shelf/data/shelf_repository.dart';
import 'package:bookworm/features/shelf/domain/shelf_status.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const dune = Book(
    id: '/works/OL1W',
    title: 'Dune',
    authors: ['Frank Herbert'],
    firstPublishYear: 1965,
    coverUrl: 'https://covers.openlibrary.org/b/id/1-M.jpg',
  );
  const emma = Book(
    id: '/works/OL2W',
    title: 'Emma',
    authors: ['Jane Austen', 'Someone Else'],
  );

  late AppDatabase db;
  late ShelfRepository repository;
  var clock = DateTime(2026, 1, 1);

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    clock = DateTime(2026, 1, 1);
    // Every call moves the time one minute forward.
    repository = ShelfRepository(
      db,
      now: () {
        clock = clock.add(const Duration(minutes: 1));
        return clock;
      },
    );
  });

  tearDown(() => db.close());

  test('stores all fields of a book', () async {
    await repository.setStatus(dune, ShelfStatus.reading);

    final books = await repository.watchBooks(ShelfStatus.reading).first;

    expect(books, hasLength(1));
    expect(books.first.id, dune.id);
    expect(books.first.title, 'Dune');
    expect(books.first.authors, ['Frank Herbert']);
    expect(books.first.firstPublishYear, 1965);
    expect(books.first.coverUrl, dune.coverUrl);
  });

  test('keeps empty optional fields as null and a list of authors', () async {
    await repository.setStatus(emma, ShelfStatus.read);

    final books = await repository.watchBooks(ShelfStatus.read).first;

    expect(books.first.authors, ['Jane Austen', 'Someone Else']);
    expect(books.first.firstPublishYear, isNull);
    expect(books.first.coverUrl, isNull);
  });

  test('shows only the books of the asked shelf, newest first', () async {
    await repository.setStatus(dune, ShelfStatus.wantToRead);
    await repository.setStatus(emma, ShelfStatus.wantToRead);

    final wantToRead =
        await repository.watchBooks(ShelfStatus.wantToRead).first;
    final reading = await repository.watchBooks(ShelfStatus.reading).first;

    expect(wantToRead.map((b) => b.title), ['Emma', 'Dune']);
    expect(reading, isEmpty);
  });

  test('moves a book to another shelf instead of duplicating it', () async {
    await repository.setStatus(dune, ShelfStatus.wantToRead);
    await repository.setStatus(dune, ShelfStatus.reading);

    final wantToRead =
        await repository.watchBooks(ShelfStatus.wantToRead).first;
    final reading = await repository.watchBooks(ShelfStatus.reading).first;

    expect(wantToRead, isEmpty);
    expect(reading.map((b) => b.title), ['Dune']);
  });

  test('tells the shelf of a book, or null if it is on no shelf', () async {
    expect(await repository.watchStatus(dune.id).first, isNull);

    await repository.setStatus(dune, ShelfStatus.read);

    expect(await repository.watchStatus(dune.id).first, ShelfStatus.read);
  });

  test('removes a book from the shelf', () async {
    await repository.setStatus(dune, ShelfStatus.reading);

    await repository.remove(dune.id);

    expect(await repository.watchBooks(ShelfStatus.reading).first, isEmpty);
    expect(await repository.watchStatus(dune.id).first, isNull);
  });
}