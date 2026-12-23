import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/own_recipes/domain/entities/recipe_audience.dart';
import 'package:nush/features/recipes/presentation/recipe_menu.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_menu_sheet.dart';

import '../../community/example_community.dart';

void main() {
  test("a friend's recipe can be remixed or reported", () {
    final post = leylasPorridge;

    expect(RecipeMenu.choicesFor(post.recipeId, post), [
      RecipeChoice.remix,
      RecipeChoice.report,
    ]);
  });

  test('a family recipe can only be reported', () {
    final post = leylasPorridge.copyWith(
      recipe: leylasPorridge.recipe.copyWith(audience: RecipeAudience.family),
    );

    expect(RecipeMenu.choicesFor(post.recipeId, post), [RecipeChoice.report]);
  });

  test('our recipes can be remixed and shared, own ones have no menu', () {
    expect(RecipeMenu.choicesFor('shah-plov', null), [
      RecipeChoice.remix,
      RecipeChoice.share,
    ]);
    expect(RecipeMenu.choicesFor('my:k3x9', null), isEmpty);
  });
}
