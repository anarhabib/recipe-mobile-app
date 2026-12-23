import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';

import '../../../../app/open_app.dart';
import 'discover_test_helpers.dart';

Future<void> _openFavorites(WidgetTester tester, List<String> ids) {
  tester.view
    ..physicalSize = const Size(390, 844)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  return openApp(
    tester,
    language: 'az',
    route: AppRoute.favorites,
    store: MemoryLocalStore({StoreKey.favorites: jsonEncode(ids)}),
  );
}

void main() {
  testWidgets('lists the saved recipes, newest first', (tester) async {
    await _openFavorites(tester, ['shah-plov', 'menemen']);

    expect(find.text('Sevimlilər'), findsOneWidget);
    expect(listedDishes(tester), ['shah-plov', 'menemen']);
  });

  testWidgets('says how to save one while there are none', (tester) async {
    await _openFavorites(tester, const []);

    expect(
      find.text(
        'Hələ sevimli resept yoxdur. Kəşf bölməsində kartı sağa sürüşdür.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('a saved recipe that is gone is left out', (tester) async {
    await _openFavorites(tester, ['no-such-dish', 'menemen']);

    expect(listedDishes(tester), ['menemen']);
  });
}
