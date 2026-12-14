import 'package:bookworm/core/models/book.dart';

class BookDto {
  const BookDto({
    required this.key,
    required this.title,
    required this.authors,
    this.firstPublishYear,
    this.coverId,
  });

  final String key;
  final String title;
  final List<String> authors;
  final int? firstPublishYear;
  final int? coverId;

  factory BookDto.fromJson(Map<String, dynamic> json) {
    return BookDto(
      key: json['key'] as String,
      title: json['title'] as String,
      authors: (json['author_name'] as List<dynamic>? ?? const [])
          .whereType<String>()
          .toList(),
      firstPublishYear: json['first_publish_year'] as int?,
      coverId: json['cover_i'] as int?,
    );
  }

  Book toBook() {
    return Book(
      id: key,
      title: title,
      authors: authors,
      firstPublishYear: firstPublishYear,
      coverUrl: coverId == null
          ? null
          : 'https://covers.openlibrary.org/b/id/$coverId-M.jpg',
    );
  }
}
