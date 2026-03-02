import 'package:flutter_test/flutter_test.dart';
import 'package:raitusetu/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const RaithuSetuApp());

    // Let initial frames render
    await tester.pumpAndSettle();

    // Basic check: app should load without crashing
    expect(find.byType(RaithuSetuApp), findsOneWidget);
  });
}
