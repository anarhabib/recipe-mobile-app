/**
 * One serving's energy and nutrients, added up the same way as in the app:
 * `lib/features/recipes/domain/services/nutrition_calculator.dart`.
 */
export function perServing(recipe, ingredientsById) {
  const total = { calories: 0, protein: 0, carbs: 0, fat: 0 };

  for (const line of recipe.ingredients) {
    const food = ingredientsById.get(line.ingredient_id);
    if (!food) throw new Error(`${recipe.id}: no ${line.ingredient_id}`);

    const share = (line.amount * food.grams_per_unit) / 100;
    total.calories += food.calories_per_100g * share;
    total.protein += food.protein * share;
    total.carbs += food.carbs * share;
    total.fat += food.fat * share;
  }

  for (const key of Object.keys(total)) total[key] /= recipe.servings;

  return total;
}
