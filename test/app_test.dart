import 'package:bookworm/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('switches between Search and My Books', (tester) async {
    await tester.pumpWidget(const BookWormApp());
    await tester.pumpAndSettle();

    expect(find.text('Search books here'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.bookmarks_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Your shelves will appear here'), findsOneWidget);
  });
}
