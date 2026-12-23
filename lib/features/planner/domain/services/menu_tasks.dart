import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';
import 'package:nush/features/planner/domain/entities/menu_request.dart';
import 'package:nush/features/planner/domain/entities/menu_task.dart';

/// Works out which dishes a week menu needs: breakfast, lunch and dinner
/// of every day, without the meals that are planned already.
abstract final class MenuTasks {
  static List<MenuTask> of(MenuRequest request) {
    final taken = <MenuMeal>{
      for (final meal in request.kept)
        (date: meal.log.date, slot: meal.log.slot),
    };
    final tasks = <MenuTask>[];

    void addTask(List<MenuMeal> meals) {
      tasks.add(MenuTask(meals: meals));
      taken.addAll(meals);
    }

    for (final (index, day) in request.days.indexed) {
      for (final slot in const <MealSlot>[.breakfast, .lunch]) {
        final meal = (date: day, slot: slot);
        if (!taken.contains(meal)) addTask([meal]);
      }

      final dinner = (date: day, slot: MealSlot.dinner);
      if (taken.contains(dinner)) continue;

      final lunch = _lunchAfter(index, request);
      addTask([dinner, if (lunch != null && !taken.contains(lunch)) lunch]);
    }

    return tasks;
  }

  /// The lunch that the dinner of day [index] can also be, or null.
  static MenuMeal? _lunchAfter(int index, MenuRequest request) {
    if (!request.cooksAhead || index + 1 >= request.days.length) return null;

    return (date: request.days[index + 1], slot: MealSlot.lunch);
  }
}
