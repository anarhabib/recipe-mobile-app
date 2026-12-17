import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';

import 'open_app.dart';

void main() {
  group('App', () {
    testWidgets('opens on Welcome in Azerbaijani on an English phone', (
      tester,
    ) async {
      tester.platformDispatcher.localesTestValue = [const Locale('en')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await openApp(tester);

      expect(find.text('Bişirməyə başla'), findsOneWidget);
    });

    // The Discover name shows twice: as the screen title and in the nav pill.
    testWidgets('shows Russian when the language is Russian', (tester) async {
      await openApp(tester, language: 'ru', route: AppRoute.discover);

      expect(find.text('Обзор'), findsNWidgets(2));
    });

    testWidgets('shows English when the language is English', (tester) async {
      await openApp(tester, language: 'en', route: AppRoute.discover);

      expect(find.text('Discover'), findsNWidgets(2));
    });
  });
}
