import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/meal_category.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/category_filter.dart';
import 'package:mise/features/recipes/domain/services/pantry_match.dart';

part 'discover_state.freezed.dart';

/// What Discover shows: every kitchen and recipe, the picked meal category
/// and, for [MealCategory.kitchens], the picked kitchen.
@freezed
abstract class DiscoverState with _$DiscoverState {
  const factory({
    required List<Kitchen> kitchens,
    required List<Recipe> recipes,
    required String selectedKitchenId,
    @Default(MealCategory.bowl) MealCategory category,

    /// The ids of the ingredients at home.
    @Default(<String>{}) Set<String> pantryIds,
  }) = _DiscoverState;

  const new _();

  /// The recipe cards under the category row.
  List<Recipe> get shown => CategoryFilter.recipesFor(
    recipes,
    category,
    kitchenId: selectedKitchenId,
    pantryIds: pantryIds,
  );

  /// How many of [recipe]'s ingredients are not at home. Null outside
  /// [MealCategory.pantry], where the cards don't say it.
  int? missingOf(Recipe recipe) {
    if (category != MealCategory.pantry) return null;

    return PantryMatch.missingCount(recipe, pantryIds);
  }

  /// The recipe whose photo stands for [choice] in the category row, or
  /// null when it has none. Mətbəxlər shows [collage] instead, and the pantry
  /// an icon.
  ///
  /// A bowl can also be fit, so a category skips the covers of the ones
  /// before it and no photo is shown twice.
  Recipe? coverOf(MealCategory choice) {
    if (choice == .kitchens || choice == .pantry) return null;

    final earlier = MealCategory.values.takeWhile((it) => it != choice);
    final taken = {for (final category in earlier) ?coverOf(category)?.id};
    final matching = CategoryFilter.recipesFor(recipes, choice);

    return matching.where((it) => !taken.contains(it.id)).firstOrNull ??
        matching.firstOrNull;
  }

  /// Four dishes for the Mətbəxlər chip: the first recipe of each of the
  /// first four kitchens that have one.
  List<Recipe> get collage {
    final firsts = [
      for (final kitchen in kitchens)
        ?CategoryFilter.recipesFor(
          recipes,
          MealCategory.kitchens,
          kitchenId: kitchen.id,
        ).firstOrNull,
    ];

    return firsts.take(4).toList();
  }

  /// The kitchen picked under Mətbəxlər.
  Kitchen? get selectedKitchen => _kitchenById(selectedKitchenId);

  /// The kitchen [recipe] comes from, or null if the data doesn't have it.
  Kitchen? kitchenOf(Recipe recipe) => _kitchenById(recipe.kitchenId);

  Kitchen? _kitchenById(String id) {
    for (final kitchen in kitchens) {
      if (kitchen.id == id) return kitchen;
    }

    return null;
  }
}
