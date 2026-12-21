import 'package:flutter_test/flutter_test.dart';
import 'package:globalpath_app/main.dart';

void main() {
  testWidgets('GlobalPath opens Discover and navigates between sections', (tester) async {
    await tester.pumpWidget(const GlobalPathApp());

    expect(find.text('Your next possibility starts here.'), findsOneWidget);
    expect(find.text('Explore opportunities'), findsOneWidget);
    expect(find.textContaining('Prototype preview:'), findsOneWidget);

    await tester.tap(find.text('Saved').last);
    await tester.pumpAndSettle();
    expect(find.text('Saved opportunities'), findsOneWidget);
    expect(find.text('Nothing saved yet'), findsOneWidget);

    await tester.tap(find.text('Discover').last);
    await tester.pumpAndSettle();
    expect(find.text('Explore opportunities'), findsOneWidget);
  });

  testWidgets('Student can create a local application record', (tester) async {
    await tester.pumpWidget(const GlobalPathApp());
    await tester.tap(find.text('Applications').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add an application'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextFormField, 'Programme or opportunity'), 'Example fellowship');
    await tester.enterText(find.widgetWithText(TextFormField, 'Provider or institution'), 'Example organization');
    await tester.tap(find.text('Add').last);
    await tester.pumpAndSettle();

    expect(find.text('Example fellowship'), findsOneWidget);
    expect(find.text('Example organization'), findsOneWidget);
  });

  testWidgets('Student can edit a local profile', (tester) async {
    await tester.pumpWidget(const GlobalPathApp());
    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit profile'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, 'Your name'), 'Student Example');
    await tester.tap(find.text('Save profile'));
    await tester.pumpAndSettle();

    expect(find.text('Student Example'), findsOneWidget);
    expect(find.textContaining('current app session only'), findsOneWidget);
  });
}
