import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/app.dart';
import 'package:mise/app/router/app_router.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';

/// Turns animations off for one test, as the phone's setting does.
///
/// Welcome has endless loops (the spinning plate, the bobbing tags), so
/// `pumpAndSettle` would never finish with animations on.
void turnOffAnimations(WidgetTester tester) {
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
}

/// Opens the whole app with animations off, on [route].
///
/// [language] sets the app language. Null keeps the app's own start
/// language.
Future<void> openApp(
  WidgetTester tester, {
  String? language,
  AppRoute route = AppRoute.welcome,
}) async {
  turnOffAnimations(tester);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        if (language != null)
          appLocaleProvider.overrideWithValue(Locale(language)),
      ],
      child: const App(),
    ),
  );

  if (route != AppRoute.welcome) {
    final container = ProviderScope.containerOf(
      tester.element(find.byType(App)),
    );
    container.read(appRouterProvider).go(route.path);
  }
  await tester.pumpAndSettle();
}
