import 'package:mise/core/sync/synced_table.dart';
import 'package:mise/features/basket/data/basket_table.dart';
import 'package:mise/features/basket/data/own_items_table.dart';
import 'package:mise/features/nutrition/data/daily_goals_table.dart';
import 'package:mise/features/nutrition/data/meals_table.dart';
import 'package:mise/features/nutrition/data/own_meals_table.dart';
import 'package:mise/features/own_recipes/data/own_recipes_table.dart';
import 'package:mise/features/pantry/data/pantry_table.dart';
import 'package:mise/features/planner/data/meal_plan_table.dart';
import 'package:mise/features/recipes/data/favorites_table.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'synced_tables.g.dart';

/// Everything that goes to the user's account.
@Riverpod(keepAlive: true)
List<SyncedTable> syncedTables(Ref ref) {
  return [
    FavoritesTable(ref),
    PantryTable(ref),
    BasketTable(ref),
    OwnItemsTable(ref),
    // Both before the diary and the plan, whose meals can point to them.
    OwnMealsTable(ref),
    OwnRecipesTable(ref),
    MealsTable(ref),
    MealPlanTable(ref),
    DailyGoalsTable(ref),
  ];
}
