import 'package:flutter_test/flutter_test.dart';

/// Swipes the row that [finder] finds to the left until it is removed.
Future<void> swipeAway(WidgetTester tester, Finder finder) async {
  final row = finder.first;
  await tester.drag(row, Offset(-tester.getSize(row).width * 0.8, 0));
  await tester.pumpAndSettle();
}
