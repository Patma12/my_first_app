import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_first_app/main.dart';

void main() {
  testWidgets('Add, edit, and delete a todo', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField), 'ซื้อของ');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('ซื้อของ'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).last, 'ซื้อผัก');
    await tester.tap(find.text('บันทึก'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('ซื้อผัก'), findsOneWidget);
    expect(find.text('ซื้อของ'), findsNothing);

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilledButton, 'ลบ'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('ซื้อผัก'), findsNothing);
    expect(find.text('ยังไม่มีรายการ'), findsOneWidget);
  });
}
