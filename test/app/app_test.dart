import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/app.dart';
import 'package:mise/core/l10n/app_locale.dart';

void main() {
  group('App', () {
    // The Discover name shows twice: as the screen title and in the nav pill.
    testWidgets('opens on Discover in Azerbaijani on an English phone', (
      tester,
    ) async {
      tester.platformDispatcher.localesTestValue = [const Locale('en')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await tester.pumpWidget(const ProviderScope(child: App()));
      await tester.pumpAndSettle();

      expect(find.text('Kəşf'), findsNWidgets(2));
    });

    testWidgets('shows Russian when the language is Russian', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [appLocaleProvider.overrideWithValue(const Locale('ru'))],
          child: const App(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Обзор'), findsNWidgets(2));
    });

    testWidgets('shows English when the language is English', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [appLocaleProvider.overrideWithValue(const Locale('en'))],
          child: const App(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Discover'), findsNWidgets(2));
    });
  });
}
