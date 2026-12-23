import 'package:nush/features/basket/domain/entities/basket_entry.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';

/// Turns the planned recipes into basket entries: what to buy for them,
/// minus what is at home.
abstract final class PlanShopping {
  /// What the plan from [today] on adds to [basket]: one entry per planned
  /// recipe, for as many servings as are planned (one and a half buys for
  /// two), with its ingredients that can be bought and are not in
  /// [pantryIds].
  ///
  /// Own meals are left out: the basket holds recipes. A recipe already in
  /// the basket for as many servings or more, with all of those
  /// ingredients, is left out too, so adding twice changes nothing.
  static List<BasketEntry> entriesFor({
    required List<MealLog> plans,
    required List<Recipe> recipes,
    required Set<String> pantryIds,
    required List<BasketEntry> basket,
    required DateTime today,
  }) {
    final byId = {for (final recipe in recipes) recipe.id: recipe};
    final servings = <String, double>{};
    for (final plan in plans) {
      if (plan.date.isBefore(today)) continue;
      if (plan.dish case RecipeDish(:final id) when byId.containsKey(id)) {
        servings[id] = (servings[id] ?? 0) + plan.servings;
      }
    }

    return [
      for (final MapEntry(key: id, value: count) in servings.entries)
        ?_entryOf(byId[id], count.ceil(), pantryIds, basket),
    ];
  }

  static BasketEntry? _entryOf(
    Recipe? recipe,
    int servings,
    Set<String> pantryIds,
    List<BasketEntry> basket,
  ) {
    if (recipe == null) return null;

    final toBuy = [
      for (final line in recipe.ingredients)
        if (line.ingredient.isShoppable &&
            !pantryIds.contains(line.ingredient.id))
          line.ingredient.id,
    ];
    if (toBuy.isEmpty) return null;

    final old = basket.where((entry) => entry.recipeId == recipe.id);
    if (old.isNotEmpty && _covers(old.first, servings, toBuy)) return null;

    return BasketEntry(
      recipeId: recipe.id,
      servings: old.isEmpty || old.first.servings < servings
          ? servings
          : old.first.servings,
      ingredientIds: toBuy,
    );
  }

  static bool _covers(BasketEntry entry, int servings, List<String> toBuy) {
    return entry.servings >= servings &&
        entry.ingredientIds.toSet().containsAll(toBuy);
  }

  /// How many different ingredients [entries] ask for.
  static int itemCount(List<BasketEntry> entries) {
    return {for (final entry in entries) ...entry.ingredientIds}.length;
  }
}
