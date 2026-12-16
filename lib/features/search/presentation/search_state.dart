import 'package:bookworm/core/models/book.dart';
import 'package:bookworm/core/network/api_exceptions.dart';
import 'package:equatable/equatable.dart';

enum SearchStatus { initial, loading, success, failure }

class SearchState extends Equatable {
  const SearchState({
    this.query = '',
    this.status = SearchStatus.initial,
    this.books = const [],
    this.totalFound = 0,
    this.page = 0,
    this.isLoadingMore = false,
    this.error,
  });

  final String query;
  final SearchStatus status;
  final List<Book> books;
  final int totalFound;
  final int page;
  final bool isLoadingMore;
  final ApiException? error;

  bool get hasMore => books.length < totalFound;

  SearchState copywith({
    String? query,
    SearchStatus? status,
    List<Book>? books,
    int? totalFound,
    int? page,
    bool? isLoadingMore,
    ApiException? error,
  }) {
    return SearchState(
      query: query ?? this.query,
      status: status ?? this.status,
      books: books ?? this.books,
      totalFound: totalFound ?? this.totalFound,
      page: page ?? this.page,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    query,
    status,
    books,
    totalFound,
    page,
    isLoadingMore,
    error,
  ];
}
