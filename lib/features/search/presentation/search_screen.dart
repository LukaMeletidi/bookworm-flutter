import 'package:bookworm/core/network/api_exceptions.dart';
import 'package:bookworm/core/widgets/book_tile.dart';
import 'package:bookworm/features/search/presentation/error_message.dart';
import 'package:bookworm/features/search/presentation/search_cubit.dart';
import 'package:bookworm/features/search/presentation/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              onChanged: context.read<SearchCubit>().queryChanged,
              textInputAction: TextInputAction.search,
              decoration: const InputDecoration(
                hintText: 'Title or author',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          const Expanded(child: _SearchResults()),
        ],
      ),
    );
  }
}

class _SearchResults extends StatelessWidget {
  const _SearchResults();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        return switch (state.status) {
          SearchStatus.initial => const _Message(
            icon: Icons.menu_book_outlined,
            text: 'Search for a book to get started',
          ),
          SearchStatus.loading => const Center(
            child: CircularProgressIndicator(),
          ),
          SearchStatus.failure => _ErrorView(
            error: state.error,
            onRetry: context.read<SearchCubit>().retry,
          ),
          SearchStatus.success =>
            state.books.isEmpty
                ? const _Message(icon: Icons.search_off, text: 'No books found')
                : _BookList(state: state),
        };
      },
    );
  }
}

class _BookList extends StatelessWidget {
  const _BookList({required this.state});

  final SearchState state;

  @override
  Widget build(BuildContext context) {
    final books = state.books;
    final hasFooter = state.isLoadingMore || state.error != null;

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (state.error == null && notification.metrics.extentAfter < 300) {
          context.read<SearchCubit>().loadMore();
        }
        return false;
      },
      child: ListView.builder(
        itemCount: books.length + (hasFooter ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < books.length) {
            return BookTile(key: ValueKey(books[index].id), book: books[index]);
          }
          if (state.isLoadingMore) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: TextButton(
                onPressed: () => context.read<SearchCubit>().loadMore(),
                child: const Text('Could not load more. Tap to try again'),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48),
            const SizedBox(height: 12),
            Text(text, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.error, required this.onRetry});

  final ApiException? error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48),
            const SizedBox(height: 12),
            Text(errorMessage(error), textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton.tonal(
              onPressed: onRetry,
              child: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
