import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:to_do_list_app/main.dart';

void main() {
  testWidgets('Add task test', (WidgetTester tester) async {
    // Load app
    await tester.pumpWidget(ToDoApp(false));

    // Verify no tasks initially
    expect(find.text("No tasks yet"), findsOneWidget);

    // Tap add button
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // Enter text
    await tester.enterText(find.byType(TextField), "Learn Flutter");

    // Tap Add button
    await tester.tap(find.text("Add"));
    await tester.pumpAndSettle();

    // Verify task added
    expect(find.text("Learn Flutter"), findsOneWidget);
  });
}