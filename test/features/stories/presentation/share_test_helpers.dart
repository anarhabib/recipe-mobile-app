import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/app/app.dart';
import 'package:nush/app/router/app_router.dart';

/// Opens the page at [path], such as `/recipe/shah-plov/share`.
Future<void> goToPath(WidgetTester tester, String path) async {
  ProviderScope.containerOf(tester.element(find.byType(App)))
      .read(appRouterProvider)
      .go(path);
  await tester.pumpAndSettle();
}

/// Taps [label] and waits for the picture. Making one takes real time,
/// which a test's clock doesn't give.
Future<void> tapAndShare(WidgetTester tester, String label) async {
  await tester.runAsync(() async {
    await tester.tap(find.text(label));
    await Future<void>.delayed(const Duration(seconds: 1));
  });
  await tester.pump(const Duration(milliseconds: 500));
}
