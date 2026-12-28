import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/l10n/localized_text.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/kitchen_shortlist.dart';

import '../../../../app/seeded_recipe_repository.dart';

Kitchen _kitchen(String id) {
  final name = LocalizedText(az: id, ru: id, en: id);

  return Kitchen(id: id, name: name, shortName: name);
}

void main() {
  late Recipe dish;

  setUpAll(() async {
    final result = await seededRecipeRepository().recipes();
    dish = switch (result) {
      Ok(:final value) => value.first,
      Err(:final failure) => throw failure,
    };
  });

  List<Recipe> recipes(Map<String, int> counts) {
    return [
      for (final MapEntry(:key, :value) in counts.entries)
        for (var i = 0; i < value; i++)
          dish.copyWith(id: '$key-$i', kitchenId: key),
    ];
  }

  List<String> picked(int kitchens, {String? openId}) {
    return KitchenShortlist.pick(
      kitchens: [for (var i = 0; i < kitchens; i++) _kitchen('k$i')],
      recipes: recipes({'k9': 3, 'k4': 2, 'k1': 1}),
      openId: openId,
    ).map((kitchen) => kitchen.id).toList();
  }

  test('all kitchens stand while they fit, in their own order', () {
    expect(picked(8), [for (var i = 0; i < 8; i++) 'k$i']);
  });

  test('with more, the seven with the most recipes stand', () {
    expect(picked(12), ['k9', 'k4', 'k1', 'k0', 'k2', 'k3', 'k5']);
  });

  test('the open kitchen is always one of them', () {
    expect(picked(12, openId: 'k11'), [
      'k9', 'k4', 'k1', 'k0', 'k2', 'k3', 'k11', //
    ]);
  });
}
