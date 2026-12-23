import 'package:nush/features/nutrition/data/all_ingredients.dart';
import 'package:nush/features/nutrition/data/own_meals.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_calculator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'own_meal_summaries.g.dart';

/// Every own meal with its numbers, hidden ones too, so the diary finds the
/// meals of past days. Throws the failure when the ingredients can't be
/// read.
@Riverpod(keepAlive: true)
Future<List<OwnMealSummary>> ownMealSummaries(Ref ref) async {
  final meals = ref.watch(ownMealsProvider);
  final ingredients = await ref.watch(allIngredientsProvider.future);
  final ingredientsById = {
    for (final ingredient in ingredients) ingredient.id: ingredient,
  };

  return [
    for (final meal in meals)
      OwnMealCalculator.summarize(meal, ingredientsById),
  ];
}
