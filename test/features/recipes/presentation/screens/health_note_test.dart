import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';

import '../../../../app/open_app.dart';
import 'recipe_detail_test_helpers.dart';

Future<void> _open(
  WidgetTester tester, {
  String language = 'az',
  bool healthyOnly = true,
}) async {
  setScreen(tester, const Size(360, 780));
  final phone = MemoryLocalStore();
  await phone.write(StoreKey.healthyOnly, '$healthyOnly');

  await openApp(
    tester,
    language: language,
    route: AppRoute.discover,
    store: phone,
  );
  await reopenRecipe(tester, id: 'salmon-poke-bowl');
}

void main() {
  for (final (language, text, advice) in [
    ('az', 'Duzu çoxdur: porsiyada 2,4 q', 'azalda bilərsən: Soya sousu'),
    ('ru', 'Много соли: 2,4 г на порцию', 'можно уменьшить: Соевый соус'),
    ('en', 'A lot of salt: 2.4 g per serving', 'use less of this: Soy sauce'),
  ]) {
    testWidgets('a salty healthy dish says so in $language', (tester) async {
      await _open(tester, language: language);

      expect(find.textContaining(text), findsOneWidget);
      expect(find.textContaining(advice), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('without the switch there is no note', (tester) async {
    await _open(tester, healthyOnly: false);

    expect(find.textContaining('Duzu çoxdur'), findsNothing);
  });
}
