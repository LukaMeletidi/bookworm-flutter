import 'package:bookworm/core/network/dio_client.dart';
import 'package:bookworm/core/router/app_router.dart';
import 'package:bookworm/core/theme/app_theme.dart';
import 'package:bookworm/features/search/data/book_search_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class BookWormApp extends StatelessWidget {
  const BookWormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<BookSearchRepository>(
      create: (_) => BookSearchRepository(createDio()),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'BookWorm',
        routerConfig: appRouter,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.system,
      ),
    );
  }
}
