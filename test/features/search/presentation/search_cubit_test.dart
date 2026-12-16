import 'package:bloc_test/bloc_test.dart';
import 'package:bookworm/core/models/book.dart';
import 'package:bookworm/core/network/api_exceptions.dart';
import 'package:bookworm/features/search/data/book_search_repository.dart';
import 'package:bookworm/features/search/domain/book_search_result.dart';
import 'package:bookworm/features/search/presentation/search_cubit.dart';
import 'package:bookworm/features/search/presentation/search_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockBookSearchRepository extends Mock implements BookSearchRepository {}

const dune = Book(id: '/works/OL1W', title: 'Dune', authors: ['Frank Herbert']);
const messiah = Book(
  id: '/works/OL2W',
  title: 'Dune Messiah',
  authors: ['Frank Herbert'],
);
const potter = Book(
  id: '/works/OL3W',
  title: 'Harry Potter',
  authors: ['J. K. Rowling'],
);

void main() {
  late MockBookSearchRepository repository;

  setUp(() {
    repository = MockBookSearchRepository();
  });

  SearchCubit buildCubit() =>
      SearchCubit(repository, debounce: const Duration(milliseconds: 10));

  test('starts with an empty state', () async {
    final cubit = buildCubit();
    addTearDown(cubit.close);

    expect(cubit.state, const SearchState());
  });

  blocTest<SearchCubit, SearchState>(
    'emits loading and then success after the debounce',
    setUp: () {
      when(() => repository.search('dune')).thenAnswer(
        (_) async =>
            const BookSearchResult(books: [dune, messiah], totalFound: 2),
      );
    },
    build: buildCubit,
    act: (cubit) => cubit.queryChanged('dune'),
    wait: const Duration(milliseconds: 50),
    expect: () => [
      const SearchState(query: 'dune', status: SearchStatus.loading),
      const SearchState(
        query: 'dune',
        status: SearchStatus.success,
        books: [dune, messiah],
        totalFound: 2,
        page: 1,
      ),
    ],
  );

  blocTest<SearchCubit, SearchState>(
    'searches only once when the user types quickly',
    setUp: () {
      when(() => repository.search('dune')).thenAnswer(
        (_) async => const BookSearchResult(books: [dune], totalFound: 1),
      );
    },
    build: buildCubit,
    act: (cubit) {
      cubit
        ..queryChanged('d')
        ..queryChanged('du')
        ..queryChanged('dune');
    },
    wait: const Duration(milliseconds: 50),
    verify: (_) {
      verify(() => repository.search('dune')).called(1);
      verifyNever(() => repository.search('d'));
      verifyNever(() => repository.search('du'));
    },
  );

  blocTest<SearchCubit, SearchState>(
    'emits failure with the error when the search fails',
    setUp: () {
      when(() => repository.search('dune'))
          .thenAnswer((_) async => throw const NoConnectionException());
    },
    build: buildCubit,
    act: (cubit) => cubit.queryChanged('dune'),
    wait: const Duration(milliseconds: 50),
    expect: () => [
      const SearchState(query: 'dune', status: SearchStatus.loading),
      isA<SearchState>()
          .having((s) => s.status, 'status', SearchStatus.failure)
          .having((s) => s.error, 'error', isA<NoConnectionException>()),
    ],
  );

  blocTest<SearchCubit, SearchState>(
    'goes back to the initial state when the text is cleared',
    setUp: () {
      when(() => repository.search('dune')).thenAnswer(
        (_) async => const BookSearchResult(books: [dune], totalFound: 1),
      );
    },
    build: buildCubit,
    act: (cubit) async {
      cubit.queryChanged('dune');
      await Future<void>.delayed(const Duration(milliseconds: 50));
      cubit.queryChanged('   ');
    },
    expect: () => [
      const SearchState(query: 'dune', status: SearchStatus.loading),
      const SearchState(
        query: 'dune',
        status: SearchStatus.success,
        books: [dune],
        totalFound: 1,
        page: 1,
      ),
      const SearchState(),
    ],
  );

  blocTest<SearchCubit, SearchState>(
    'loadMore adds the next page to the list',
    setUp: () {
      when(() => repository.search('dune')).thenAnswer(
        (_) async => const BookSearchResult(books: [dune], totalFound: 2),
      );
      when(() => repository.search('dune', page: 2)).thenAnswer(
        (_) async => const BookSearchResult(books: [messiah], totalFound: 2),
      );
    },
    build: buildCubit,
    act: (cubit) async {
      cubit.queryChanged('dune');
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await cubit.loadMore();
    },
    expect: () => [
      const SearchState(query: 'dune', status: SearchStatus.loading),
      const SearchState(
        query: 'dune',
        status: SearchStatus.success,
        books: [dune],
        totalFound: 2,
        page: 1,
      ),
      const SearchState(
        query: 'dune',
        status: SearchStatus.success,
        books: [dune],
        totalFound: 2,
        page: 1,
        isLoadingMore: true,
      ),
      const SearchState(
        query: 'dune',
        status: SearchStatus.success,
        books: [dune, messiah],
        totalFound: 2,
        page: 2,
      ),
    ],
  );

  blocTest<SearchCubit, SearchState>(
    'loadMore does nothing when all books are already loaded',
    setUp: () {
      when(() => repository.search('dune')).thenAnswer(
        (_) async => const BookSearchResult(books: [dune], totalFound: 1),
      );
    },
    build: buildCubit,
    act: (cubit) async {
      cubit.queryChanged('dune');
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await cubit.loadMore();
    },
    expect: () => [
      const SearchState(query: 'dune', status: SearchStatus.loading),
      const SearchState(
        query: 'dune',
        status: SearchStatus.success,
        books: [dune],
        totalFound: 1,
        page: 1,
      ),
    ],
    verify: (_) {
      verifyNever(() => repository.search('dune', page: 2));
    },
  );

  blocTest<SearchCubit, SearchState>(
    'ignores a slow response of an older search',
    setUp: () {
      when(() => repository.search('dune')).thenAnswer((_) async {
        await Future<void>.delayed(const Duration(milliseconds: 80));
        return const BookSearchResult(books: [dune], totalFound: 1);
      });
      when(() => repository.search('harry')).thenAnswer(
        (_) async => const BookSearchResult(books: [potter], totalFound: 1),
      );
    },
    build: buildCubit,
    act: (cubit) async {
      cubit.queryChanged('dune');
      await Future<void>.delayed(const Duration(milliseconds: 30));
      cubit.queryChanged('harry');
    },
    wait: const Duration(milliseconds: 150),
    expect: () => [
      const SearchState(query: 'dune', status: SearchStatus.loading),
      const SearchState(query: 'harry', status: SearchStatus.loading),
      const SearchState(
        query: 'harry',
        status: SearchStatus.success,
        books: [potter],
        totalFound: 1,
        page: 1,
      ),
    ],
  );

  blocTest<SearchCubit, SearchState>(
    'does not search when the text is shorter than 3 characters',
    build: buildCubit,
    act: (cubit) => cubit.queryChanged('du'),
    wait: const Duration(milliseconds: 50),
    expect: () => <SearchState>[],
    verify: (_) {
      verifyNever(() => repository.search('du'));
    },
  );

  blocTest<SearchCubit, SearchState>(
    'resets to the initial state when the text becomes too short',
    build: buildCubit,
    seed: () => const SearchState(
      query: 'dune',
      status: SearchStatus.success,
      totalFound: 1,
      page: 1,
    ),
    act: (cubit) => cubit.queryChanged('du'),
    wait: const Duration(milliseconds: 50),
    expect: () => [const SearchState()],
  );
}
