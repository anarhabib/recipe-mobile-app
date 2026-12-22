import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/nutrition/domain/entities/meal_dish.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/planner/domain/entities/menu_task.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

part 'menu_item.freezed.dart';

/// The dish chosen for one task of the week menu.
@freezed
abstract class MenuItem with _$MenuItem {
  const factory({
    required MenuTask task,
    required Recipe recipe,

    /// Eaten at each meal of [task], not at all of them together.
    required double servings,
  }) = _MenuItem;

  const new _();

  /// The planned meals this becomes.
  List<MealLog> get plans => [
    for (final meal in task.meals)
      MealLog(
        date: meal.date,
        slot: meal.slot,
        dish: MealDish.recipe(recipe.id),
        servings: servings,
      ),
  ];
}
