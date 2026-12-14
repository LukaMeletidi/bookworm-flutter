import 'dart:convert';
import 'dart:io';

import 'package:bookworm/features/search/data/book_dto.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses the real Open Library response', () {
    final text = File('test/fixtures/search_dune.json').readAsStringSync();
    final json = jsonDecode(text) as Map<String, dynamic>;
    final docs = json['docs'] as List<dynamic>;

    expect(docs, isNotEmpty);
    for (final doc in docs) {
      final book = BookDto.fromJson(doc as Map<String, dynamic>).toBook();
      expect(book.id, startsWith('/works/'));
      expect(book.title, isNotEmpty);
    }
  });

  test('uses defaults when optional fields are missing', () {
    final book = BookDto.fromJson({'key': '/works/OL1W', 'title': 'Some book'})
        .toBook();

    expect(book.authors, isEmpty);
    expect(book.firstPublishYear, isNull);
    expect(book.coverUrl, isNull);
  });

  test('builds the cover url from cover_i', () {
    final book = BookDto.fromJson({
      'key': '/works/OL1W',
      'title': 'Some book',
      'cover_i': 123,
    }).toBook();

    expect(book.coverUrl, 'https://covers.openlibrary.org/b/id/123-M.jpg');
  });

  test('throws when the title is missing', () {
    expect(
      () => BookDto.fromJson({'key': '/works/OL1W'}),
      throwsA(isA<TypeError>()),
    );
  });
}
