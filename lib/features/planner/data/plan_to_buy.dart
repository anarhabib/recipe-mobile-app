import 'package:nush/core/utils/today.dart';
import 'package:nush/features/basket/data/basket_store.dart';
import 'package:nush/features/basket/data/shopping_list.dart';
import 'package:nush/features/basket/domain/entities/basket_entry.dart';
import 'package:nush/features/pantry/data/pantry_ids.dart';
import 'package:nush/features/planner/data/meal_plan_store.dart';
import 'package:nush/features/planner/domain/services/plan_shopping.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'plan_to_buy.g.dart';

/// What the coming plan would add to the basket, minus what is at home and
/// what is already there. Empty until the basket and recipes are loaded.
@riverpod
List<BasketEntry> planToBuy(Ref ref) {
  final basket = ref.watch(basketStoreProvider).value;
  final recipes = ref.watch(basketRecipesProvider).value;
  if (basket == null || recipes == null) return const [];

  return PlanShopping.entriesFor(
    plans: ref.watch(mealPlanStoreProvider),
    recipes: recipes,
    pantryIds: ref.watch(pantryIdsProvider),
    basket: basket,
    today: ref.watch(todayProvider),
  );
}
