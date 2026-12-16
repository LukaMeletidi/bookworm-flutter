import 'package:bloc_test/bloc_test.dart';
import 'package:bookworm/core/models/book.dart';
import 'package:bookworm/core/network/api_exceptions.dart';
import 'package:bookworm/features/search/presentation/search_cubit.dart';
import 'package:bookworm/features/search/presentation/search_screen.dart';
import 'package:bookworm/features/search/presentation/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class MockSearchCubit extends MockCubit<SearchState> implements SearchCubit {}

const dune = Book(
  id: '/works/OL1W',
  title: 'Dune',
  authors: ['Frank Herbert'],
  firstPublishYear: 1965,
);

void main() {
  late MockSearchCubit cubit;

  setUp(() {
    cubit = MockSearchCubit();
  });

  Future<void> pumpScreen(WidgetTester tester, SearchState state) async {
    when(() => cubit.state).thenReturn(state);
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<SearchCubit>.value(
          value: cubit,
          child: const SearchScreen(),
        ),
      ),
    );
  }

  testWidgets('shows a hint before the first search', (tester) async {
    await pumpScreen(tester, const SearchState());

    expect(find.text('Search for a book to get started'), findsOneWidget);
  });

  testWidgets('shows a spinner while loading', (tester) async {
    await pumpScreen(
      tester,
      const SearchState(query: 'dune', status: SearchStatus.loading),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows the books', (tester) async {
    await pumpScreen(
      tester,
      const SearchState(
        query: 'dune',
        status: SearchStatus.success,
        books: [dune],
        totalFound: 1,
        page: 1,
      ),
    );

    expect(find.text('Dune'), findsOneWidget);
    expect(find.text('Frank Herbert (1965)'), findsOneWidget);
  });

  testWidgets('shows a message when nothing is found', (tester) async {
    await pumpScreen(
      tester,
      const SearchState(query: 'zzz', status: SearchStatus.success, page: 1),
    );

    expect(find.text('No books found'), findsOneWidget);
  });

  testWidgets('shows the error and retries', (tester) async {
    await pumpScreen(
      tester,
      const SearchState(
        query: 'dune',
        status: SearchStatus.failure,
        error: NoConnectionException(),
      ),
    );

    expect(
      find.text('No connection. Check your internet and try again.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Try again'));

    verify(() => cubit.retry()).called(1);
  });

  testWidgets('sends the typed text to the cubit', (tester) async {
    await pumpScreen(tester, const SearchState());

    await tester.enterText(find.byType(TextField), 'dune');

    verify(() => cubit.queryChanged('dune')).called(1);
  });
}
