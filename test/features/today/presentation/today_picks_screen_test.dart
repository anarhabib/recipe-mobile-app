import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/nutrition/domain/repositories/ingredient_request_repository.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_photo_card.dart';

import '../../../app/open_app.dart';
import '../../../app/seeded_recipe_repository.dart';
import '../../food_ai/presentation/food_ai_test_helpers.dart' show tapText;
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';

class _Requests implements IngredientRequestRepository {
  final sent = <String>[];

  @override
  Future<Result<void>> send(String name, {required String languageCode}) async {
    sent.add(name);

    return const Ok(null);
  }
}

void main() {
  testWidgets('three dishes of ours, without Plus only these', (tester) async {
    final phone = MemoryLocalStore();
    setScreen(tester, const Size(390, 2000));
    await openApp(tester, route: AppRoute.todayPicks, store: phone);

    expect(find.byType(RecipePhotoCard), findsNWidgets(3));
    expect(
      find.text('Gündə 1 təklif pulsuzdur. Nush Plus-da daha çoxdur.'),
      findsOneWidget,
    );
    expect(find.text('Başqa 3 yemək'), findsNothing);
    expect(phone.read(StoreKey.todayPicks), isNotNull);
  });

  testWidgets('when none of ours suits, a dish can be asked for', (
    tester,
  ) async {
    final everything = {
      for (final recipe in await seededRecipes())
        for (final line in recipe.ingredients) line.ingredient.id,
    };
    final phone = MemoryLocalStore({
      StoreKey.foodPreferences: jsonEncode({
        'ingredient_ids': everything.toList(),
      }),
    });
    final requests = _Requests();
    setScreen(tester, const Size(390, 844));
    await openApp(
      tester,
      route: AppRoute.todayPicks,
      store: phone,
      dishRequests: requests,
    );

    expect(find.text('Sənə uyğun resept tapmadıq.'), findsOneWidget);
    await tapText(tester, 'Bu yeməyi istəyirəm');
    await tester.enterText(find.byType(EditableText), 'Ramen');
    await tester.pumpAndSettle();
    await tapText(tester, 'Göndər');

    expect(requests.sent, ['Ramen']);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });
}
