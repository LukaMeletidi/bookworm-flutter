import 'package:bookworm/core/models/book.dart';
import 'package:bookworm/core/widgets/book_cover.dart';
import 'package:material_ui/material_ui.dart';

class BookTile extends StatelessWidget {
  const BookTile({super.key, required this.book, this.onTap});

  final Book book;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final authors = book.authors.isEmpty
        ? 'Unknown author'
        : book.authors.join(', ');
    final year = book.firstPublishYear;

    return ListTile(
      onTap: onTap,
      leading: BookCover(url: book.coverUrl),
      title: Text(book.title, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        year == null ? authors : '$authors ($year)',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
