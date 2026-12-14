
import 'package:bookworm/core/router/app_router.dart';
import 'package:bookworm/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class BookWormApp extends StatelessWidget {
  const BookWormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'BookWorm',
      routerConfig: appRouter,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
    );
  }
}
