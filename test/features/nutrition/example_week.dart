import 'package:mise/core/errors/result.dart';
import 'package:mise/features/nutrition/domain/entities/meal_dish.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';
import 'package:mise/features/nutrition/domain/repositories/meal_log_repository.dart';
import 'package:mise/features/nutrition/domain/services/week_days.dart';

/// Three meals a day from Monday to [today], of real seed recipes.
class ExampleWeek implements MealLogRepository {
  const new({required this.today});

  final DateTime today;

  static const List<MealSlot> _slots = [
    MealSlot.breakfast,
    MealSlot.lunch,
    MealSlot.dinner,
  ];

  // Recipe ids for the slots above.
  static const Map<int, List<String>> _mealsByWeekday = {
    DateTime.monday: ['menemen', 'red-lentil-soup', 'salmon-poke-bowl'],
    DateTime.tuesday: ['kuku-herbs', 'black-bean-bowl', 'lamb-dolma'],
    DateTime.wednesday: ['menemen', 'pesto-gnocchi', 'lula-kebab'],
    DateTime.thursday: ['kuku-herbs', 'shah-plov', 'qutab-greens'],
    DateTime.friday: ['menemen', 'red-lentil-soup', 'qutab-greens'],
    DateTime.saturday: ['kuku-herbs', 'salmon-poke-bowl', 'red-lentil-soup'],
    DateTime.sunday: ['menemen', 'lamb-dolma', 'black-bean-bowl'],
  };

  @override
  Future<Result<List<MealLog>>> logs() async => Ok([
    for (final date in WeekDays.containing(today))
      if (!date.isAfter(today)) ..._logsOf(date),
  ]);

  @override
  Future<Result<void>> save(List<MealLog> logs) async => const Ok(null);

  static List<MealLog> _logsOf(DateTime date) {
    final recipeIds = _mealsByWeekday[date.weekday] ?? const [];

    return [
      for (final (index, recipeId) in recipeIds.indexed)
        MealLog(
          date: date,
          slot: _slots[index],
          dish: MealDish.recipe(recipeId),
        ),
    ];
  }
}
