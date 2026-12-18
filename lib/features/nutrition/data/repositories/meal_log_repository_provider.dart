import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/features/nutrition/data/repositories/local_meal_log_repository.dart';
import 'package:mise/features/nutrition/domain/repositories/meal_log_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'meal_log_repository_provider.g.dart';

/// Where the app gets logged meals and saves them: on the phone.
@riverpod
MealLogRepository mealLogRepository(Ref ref) {
  return LocalMealLogRepository(ref.watch(localStoreProvider));
}
