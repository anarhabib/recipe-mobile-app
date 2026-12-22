import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/flags/feature.dart';
import 'package:mise/core/flags/feature_flags.dart';
import 'package:mise/core/utils/today.dart';
import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';
import 'package:mise/features/planner/data/meal_plan_store.dart';
import 'package:mise/features/planner/domain/services/plan_days.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'week_menu_offer.g.dart';

const _previewCount = 4;

/// Some dishes to show on the Diary's week menu card, each from another
/// kitchen. Empty when the menu isn't offered: the user may not use it, or
/// every meal of the coming week is planned.
///
/// Someone without Plus doesn't see it either, until there is a paywall to
/// lead them to.
@riverpod
Future<List<Recipe>> weekMenuOffer(Ref ref) async {
  final isOn = ref.watch(
    featureFlagsProvider.select((flags) => flags.isOn(Feature.weekMenu)),
  );
  if (!isOn || !ref.watch(_hasFreeMealsProvider)) return const [];

  final result = await ref.watch(recipeRepositoryProvider).recipes();
  final byKitchen = <String, Recipe>{};
  if (result case Ok(:final value)) {
    for (final recipe in value.where((it) => it.image != null)) {
      byKitchen.putIfAbsent(recipe.kitchenId, () => recipe);
    }
  }

  return byKitchen.values.take(_previewCount).toList();
}

/// Whether a breakfast, lunch or dinner of the coming week isn't planned.
@riverpod
bool _hasFreeMeals(Ref ref) {
  final days = PlanDays.menuDays(ref.watch(todayProvider)).toSet();
  const slots = <MealSlot>{.breakfast, .lunch, .dinner};
  final planned = {
    for (final plan in ref.watch(mealPlanStoreProvider))
      if (days.contains(plan.date) && slots.contains(plan.slot))
        (plan.date, plan.slot),
  };

  return planned.length < days.length * slots.length;
}
