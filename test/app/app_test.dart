import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/app.dart';
import 'package:mise/core/l10n/app_locale.dart';

void main() {
  group('App', () {
    testWidgets('opens in Azerbaijani on an English phone', (tester) async {
      tester.platformDispatcher.localesTestValue = [const Locale('en')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await tester.pumpWidget(const ProviderScope(child: App()));

      expect(find.text('Hər mətbəx, hər dəfə bir boşqab.'), findsOneWidget);
    });

    testWidgets('shows Russian when the language is Russian', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [appLocaleProvider.overrideWithValue(const Locale('ru'))],
          child: const App(),
        ),
      );

      expect(find.text('Каждая кухня — по одной тарелке.'), findsOneWidget);
    });

    testWidgets('shows English when the language is English', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [appLocaleProvider.overrideWithValue(const Locale('en'))],
          child: const App(),
        ),
      );

      expect(find.text('Every kitchen, one plate at a time.'), findsOneWidget);
    });
  });
}
