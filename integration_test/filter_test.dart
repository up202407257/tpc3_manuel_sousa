import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter/material.dart';
import 'package:filter_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Filter LEIC + ESof shows summaries', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    // Tap filter
    await tester.tap(find.byKey(const Key('filterButton')));
    await tester.pumpAndSettle();

    // Select LEIC
    await tester.tap(find.byKey(const Key('courseDropdown')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('LEIC').last);
    await tester.pumpAndSettle();

    // Select ESof
    await tester.tap(find.byKey(const Key('subjectDropdown')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ESof').last);
    await tester.pumpAndSettle();

    // Apply
    await tester.tap(find.byKey(const Key('applyFilterButton')));
    await tester.pumpAndSettle();

    // Verify result
    expect(find.byKey(const Key('summaryCard')), findsOneWidget);
  });
}