import 'package:bookworm/core/models/book.dart';

class BookSearchResult {
  const BookSearchResult({required this.books, required this.totalFound});

  final List<Book> books;
  final int totalFound;
}
