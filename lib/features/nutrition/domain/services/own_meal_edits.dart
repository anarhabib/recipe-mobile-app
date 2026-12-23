import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_line.dart';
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

  /// [servings] kept between [minServings] and [maxServings].
  static OwnMeal withServings(OwnMeal meal, int servings) {
    return meal.copyWith(servings: servings.clamp(minServings, maxServings));
  }

  /// [amount] kept between [minAmount] and [maxAmount].
  static double clampAmount(IngredientUnit unit, double amount) {
    return amount.clamp(minAmount(unit), maxAmount(unit));
  }
}
