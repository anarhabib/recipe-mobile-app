import 'package:nush/core/errors/result.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';

/// Where the diary's meals come from, and where changes are saved.
abstract interface class MealLogRepository {
  /// Every meal in the diary, in the order they were logged.
  Future<Result<List<MealLog>>> logs();

  /// Replaces everything that was saved with [logs].
  Future<Result<void>> save(List<MealLog> logs);
}
