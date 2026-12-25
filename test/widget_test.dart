import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:transity_app/main.dart';

void main() {
  testWidgets('Transity dashboard renders', (WidgetTester tester) async {
    await tester.pumpWidget(const TransityApp());
    expect(find.text('Transity'), findsWidgets);
    expect(find.byIcon(Icons.build_circle), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Manage repairs'), findsOneWidget);
  });
}
