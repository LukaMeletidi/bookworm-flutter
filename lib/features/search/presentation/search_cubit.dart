import 'dart:async';

import 'package:bookworm/core/network/api_exceptions.dart';
import 'package:bookworm/features/search/data/book_search_repository.dart';
import 'package:bookworm/features/search/presentation/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(
    this._repository, {
    this.debounce = const Duration(milliseconds: 500),
  }) : super(const SearchState());

  final BookSearchRepository _repository;
  final Duration debounce;

  static const minQueryLength = 3;

  Timer? _timer;
  int _requestId = 0;

  void queryChanged(String text) {
    _timer?.cancel();
    final query = text.trim();

    if (query.length < minQueryLength) {
      _requestId++;
      if (state != const SearchState()) {
        emit(const SearchState());
      }
      return;
    }

    if (query == state.query && state.status != SearchStatus.failure) return;

    _timer = Timer(debounce, () => _search(query));
  }

  void retry() {
    if (state.query.isEmpty) return;
    unawaited(_search(state.query));
  }

  Future<void> _search(String query) async {
    final requestId = ++_requestId;
    emit(SearchState(query: query, status: SearchStatus.loading));

    try {
      final result = await _repository.search(query);
      if (isClosed || requestId != _requestId) return;
      emit(
        SearchState(
          query: query,
          status: SearchStatus.success,
          books: result.books,
          totalFound: result.totalFound,
          page: 1,
        ),
      );
    } on ApiException catch (error) {
      if (isClosed || requestId != _requestId) return;
      emit(
        SearchState(query: query, status: SearchStatus.failure, error: error),
      );
    }
  }

  Future<void> loadMore() async {
    if (state.status != SearchStatus.success ||
        state.isLoadingMore ||
        !state.hasMore) {
      return;
    }

    final requestId = _requestId;
    final nextPage = state.page + 1;
    emit(state.copywith(isLoadingMore: true));

    try {
      final result = await _repository.search(state.query, page: nextPage);
      if (isClosed || requestId != _requestId) return;
      emit(
        state.copywith(
          books: [...state.books, ...result.books],
          totalFound: result.totalFound,
          page: nextPage,
          isLoadingMore: false,
        ),
      );
    } on ApiException catch (error) {
      if (isClosed || requestId != _requestId) return;
      emit(state.copywith(isLoadingMore: false, error: error));
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
