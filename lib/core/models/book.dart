class Book {
  const Book({
    required this.id,
    required this.title,
    required this.authors,
    this.firstPublishYear,
    this.coverUrl,
  });

  final String id;
  final String title;
  final List<String> authors;
  final int? firstPublishYear;
  final String? coverUrl;
}
