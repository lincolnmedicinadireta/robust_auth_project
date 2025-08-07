import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:robust_auth_flutter/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('App Integration Test', () {
    testWidgets('Counter increments smoke test', (WidgetTester tester) async {
      // Start the app
      app.main();

      // Wait for the app to settle
      await tester.pumpAndSettle();

      // Verify the initial counter is 0
      expect(find.text('0'), findsOneWidget);

      // Find and tap the FAB
      final fab = find.byTooltip('Increment');
      await tester.tap(fab);
      await tester.pump();

      // Verify the counter incremented
      expect(find.text('1'), findsOneWidget);
    });

    testWidgets('App title is displayed', (WidgetTester tester) async {
      // Start the app
      app.main();

      // Wait for the app to settle
      await tester.pumpAndSettle();

      // Verify the app title is displayed
      expect(
        find.text('Integration Test Demo Home Page'),
        findsOneWidget,
      );
    });
  });
}
