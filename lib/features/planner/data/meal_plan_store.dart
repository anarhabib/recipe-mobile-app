import 'dart:async';
import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logging/logging.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/nutrition/data/dtos/meal_log_dto.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'meal_plan_store.g.dart';

/// The meals planned for coming days, in the order they were planned. A
/// planned meal has the same shape as a diary line: a day, a meal of the
/// day and a dish; it just isn't eaten yet.
///
/// Every change is saved on the phone, and `MealPlanTable` takes it to the
/// account. It is the user's own data, so nothing here is deleted for space.
@Riverpod(keepAlive: true)
class MealPlanStore extends _$MealPlanStore {
  static final _log = Logger('MealPlanStore');

  @override
  List<MealLog> build() {
    final saved = ref.watch(localStoreProvider).read(StoreKey.mealPlan);
    if (saved == null) return const [];

    try {
      return _decode(saved);
    } on FormatException catch (error) {
      _log.warning('Could not read the meal plan', error);
    } on CheckedFromJsonException catch (error) {
      _log.warning('Could not read the meal plan', error);
    }

    return const [];
  }

  void add(MealLog meal) => addAll([meal]);

  /// Adds a whole week menu at once.
  void addAll(List<MealLog> meals) => _save([...state, ...meals]);

  /// Takes [meal] out. Of two equal ones, only one goes.
  void remove(MealLog meal) => _save([...state]..remove(meal));

  /// Takes over the plan from the account.
  void replaceAll(List<MealLog> meals) => _save(meals);

  void _save(List<MealLog> meals) {
    state = meals;
    final dtos = [for (final meal in meals) MealLogDto.fromEntity(meal)];

    unawaited(
      ref.read(localStoreProvider).write(StoreKey.mealPlan, jsonEncode(dtos)),
    );
  }

  static List<MealLog> _decode(String text) {
    final json = jsonDecode(text);
    if (json is! List<Object?>) {
      throw FormatException('The meal plan is not a list', text);
    }

    return [
      for (final item in json.whereType<Map<String, Object?>>())
        MealLogDto.fromJson(item).toEntity(),
    ];
  }
}
