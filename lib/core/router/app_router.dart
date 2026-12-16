import 'package:bookworm/core/shell/app_shell.dart';
import 'package:bookworm/features/search/data/book_search_repository.dart';
import 'package:bookworm/features/search/presentation/search_cubit.dart';
import 'package:bookworm/features/search/presentation/search_screen.dart';
import 'package:bookworm/features/shelf/presentation/shelf_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: '/search',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: ((context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell)),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/search',
              builder: (context, state) => BlocProvider(
                create: (context) =>
                    SearchCubit(context.read<BookSearchRepository>()),
                child: const SearchScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/shelf',
              builder: (context, state) => const ShelfScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
