import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/l10n/localized_text.dart';
import 'package:nush/features/nutrition/data/dtos/meal_log_dto.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';
import 'package:nush/features/nutrition/domain/services/diary_calculator.dart';
import 'package:nush/features/nutrition/domain/services/snack_portions.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_icon.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';

Ingredient _food(IngredientUnit unit, double gramsPerUnit) {
  return Ingredient(
    id: 'apricot',
    name: const LocalizedText(az: 'Ərik'),
    unit: unit,
    gramsPerUnit: gramsPerUnit,
    nutritionPer100g: const Nutrition(
      calories: 48,
      protein: 1.4,
      carbs: 11,
      fat: 0.4,
      fiber: 2,
    ),
    color: 0xFFF2A65A,
    icon: IngredientIcon.apricot,
  );
}

void main() {
  final log = MealLog(
    date: DateTime(2026, 12, 23),
    slot: MealSlot.snack,
    dish: const MealDish.food('apricot'),
    servings: 3,
  );

  test('a food counts the amount eaten, in its own unit', () {
    final meals = DiaryCalculator.meals(
      [log],
      const [],
      foods: [_food(IngredientUnit.piece, 35)],
    );

    expect(meals.single.nutrition.calories, closeTo(48 * 1.05, 0.001));
  });

  test('a food is saved and read back', () {
    final dto = MealLogDto.fromEntity(log);

    expect(dto.recipeId, 'food:apricot');
    expect(dto.toEntity(), log);
  });

  test('the suggested amount depends on the unit', () {
    double amountOf(IngredientUnit unit, double grams) {
      return SnackPortions.defaultAmount(_food(unit, grams));
    }

    expect(amountOf(IngredientUnit.piece, 35), 1);
    expect(amountOf(IngredientUnit.piece, 7), 3);
    expect(amountOf(IngredientUnit.gram, 1), 100);
  });
}
