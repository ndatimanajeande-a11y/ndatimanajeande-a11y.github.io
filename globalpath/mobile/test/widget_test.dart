import 'package:flutter_test/flutter_test.dart';
import 'package:globalpath_app/main.dart';

void main() {
  testWidgets('GlobalPath opens Discover and navigates between sections',
      (tester) async {
    await tester.pumpWidget(const GlobalPathApp());

    expect(find.text('Find your next\npossibility.'), findsOneWidget);
    expect(find.text('Explore opportunities'), findsOneWidget);
    expect(find.text('Preview mode: listings below are sample content, not verified or open opportunities.'),
        findsOneWidget);

    await tester.tap(find.text('Saved').last);
    await tester.pumpAndSettle();
    expect(find.text('Saved opportunities'), findsOneWidget);
    expect(find.text('Nothing saved yet'), findsOneWidget);

    await tester.tap(find.text('Discover').last);
    await tester.pumpAndSettle();
    expect(find.text('Explore opportunities'), findsOneWidget);
  });
}
