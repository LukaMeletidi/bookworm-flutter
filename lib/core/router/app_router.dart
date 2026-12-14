import 'package:bookworm/core/shell/app_shell.dart';
import 'package:bookworm/features/search/presentation/search_screen.dart';
import 'package:bookworm/features/search/presentation/shelf_screen.dart';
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
              builder: (context, state) => const SearchScreen(),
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
