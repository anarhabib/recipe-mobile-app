import 'package:mise/core/errors/result.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';

/// Where the diary's meals come from.
abstract interface class MealLogRepository {
  /// The meals from [first] to [last], both days included.
  Future<Result<List<MealLog>>> logsBetween(DateTime first, DateTime last);
}
