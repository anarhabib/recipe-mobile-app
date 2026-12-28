import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_line.dart';
import 'package:nush/features/nutrition/domain/services/cooking_fats.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';

/// The changes the user can make to an own meal, and their limits.
abstract final class OwnMealEdits {
  static const minServings = 1;
  static const maxServings = 20;

  /// A name longer than this is cut, so it fits the account's column.
  static const maxNameLength = 60;

  /// The amount a new line starts with, in the ingredient's unit.
  static double firstAmount(IngredientUnit unit) {
    return unit == IngredientUnit.gram ? 100 : 1;
  }

  /// How much − and + change the amount.
  static double step(IngredientUnit unit) {
    return unit == IngredientUnit.gram ? 10 : 1;
  }

  /// The least of one ingredient: 5 g for salt and spices, or one piece.
  static double minAmount(IngredientUnit unit) {
    return unit == IngredientUnit.gram ? 5 : 1;
  }

  /// The most of one ingredient: 5 kg, or 50 pieces or spoons.
  static double maxAmount(IngredientUnit unit) {
    return unit == IngredientUnit.gram ? 5000 : 50;
  }

  /// Whether [meal] has what saving needs: a name and an ingredient.
  static bool canSave(OwnMeal meal) {
    return meal.name.trim().isNotEmpty && meal.lines.isNotEmpty;
  }

  /// Adds [amount] of an ingredient. One that is there already gets the new
  /// amount, so it is never listed twice.
  static OwnMeal withLine(OwnMeal meal, String ingredientId, double amount) {
    final line = OwnMealLine(ingredientId: ingredientId, amount: amount);
    final isNew = meal.lines.every((old) => old.ingredientId != ingredientId);

    return meal.copyWith(
      lines: [
        for (final old in meal.lines)
          if (old.ingredientId == ingredientId) line else old,
        if (isNew) line,
      ],
    );
  }

  static OwnMeal withoutLine(OwnMeal meal, String ingredientId) {
    return meal.copyWith(
      lines: [
        for (final line in meal.lines)
          if (line.ingredientId != ingredientId) line,
      ],
    );
  }

  /// [to] in the place of [from], with the same weight, as near as the unit
  /// of [to] allows. When [to] is there already, the two are put together.
  static OwnMeal swapped(OwnMeal meal, Ingredient from, Ingredient to) {
    if (from.id == to.id) return meal;

    final old = meal.lines.firstWhere((line) => line.ingredientId == from.id);
    final kept = meal.lines.where((line) => line.ingredientId == to.id);
    final added = old.amount * from.gramsPerUnit / to.gramsPerUnit;
    final amount = clampAmount(
      to.unit,
      added + (kept.firstOrNull?.amount ?? 0),
    );

    return meal.copyWith(
      lines: [
        for (final line in meal.lines)
          if (line.ingredientId == from.id)
            OwnMealLine(ingredientId: to.id, amount: amount)
          else if (line.ingredientId != to.id)
            line,
      ],
    );
  }

  /// [meal] with the amounts of [others]: theirs on the ingredients that both
  /// have, and the ones only they have at the end. When they have a cooking
  /// fat, it takes the place of any other, so the fat isn't counted twice.
  /// Everything else stays.
  static OwnMeal withAmountsOf(OwnMeal meal, List<OwnMealLine> others) {
    final amounts = {for (final line in others) line.ingredientId: line.amount};

    final there = {for (final line in meal.lines) line.ingredientId};

    final hasFat = amounts.keys.any(CookingFats.ids.contains);

    bool isReplaced(String id) {
      return hasFat && CookingFats.ids.contains(id) && !amounts.containsKey(id);
    }

    return meal.copyWith(
      lines: [
        for (final line in meal.lines)
          if (!isReplaced(line.ingredientId))
            line.copyWith(amount: amounts[line.ingredientId] ?? line.amount),
        for (final line in others)
          if (!there.contains(line.ingredientId)) line,
      ],
    );
  }

  /// [servings] kept between [minServings] and [maxServings].
  static OwnMeal withServings(OwnMeal meal, int servings) {
    return meal.copyWith(servings: servings.clamp(minServings, maxServings));
  }

  /// [amount] kept between [minAmount] and [maxAmount].
  static double clampAmount(IngredientUnit unit, double amount) {
    return amount.clamp(minAmount(unit), maxAmount(unit));
  }
}
