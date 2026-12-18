import 'package:mise/core/errors/result.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';
import 'package:mise/features/nutrition/domain/repositories/meal_log_repository.dart';

/// Example meals, so the diary has something to show before meals can be
/// logged (Phase 3). The recipes are real ones from the seed.
///
/// Every week has the same meals, and days after [today] have none.
class FakeMealLogRepository implements MealLogRepository {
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
  Future<Result<List<MealLog>>> logsBetween(
    DateTime first,
    DateTime last,
  ) async {
    final end = last.isAfter(today) ? today : last;
    final logs = <MealLog>[];

    for (
      var date = first;
      !date.isAfter(end);
      date = DateTime(date.year, date.month, date.day + 1)
    ) {
      logs.addAll(_logsOf(date));
    }

    return Ok(logs);
  }

  static List<MealLog> _logsOf(DateTime date) {
    final recipeIds = _mealsByWeekday[date.weekday] ?? const [];

    return [
      for (final (index, recipeId) in recipeIds.indexed)
        MealLog(date: date, slot: _slots[index], recipeId: recipeId),
    ];
  }
}
