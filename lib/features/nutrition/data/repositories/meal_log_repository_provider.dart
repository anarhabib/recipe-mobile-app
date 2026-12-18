import 'package:mise/core/utils/today.dart';
import 'package:mise/features/nutrition/data/repositories/fake_meal_log_repository.dart';
import 'package:mise/features/nutrition/domain/repositories/meal_log_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'meal_log_repository_provider.g.dart';

/// Where the app gets logged meals. Phase 3 swaps this one line for a
/// repository that saves them on the phone.
@riverpod
MealLogRepository mealLogRepository(Ref ref) {
  return FakeMealLogRepository(today: ref.watch(todayProvider));
}
