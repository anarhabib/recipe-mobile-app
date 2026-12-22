import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logging/logging.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/utils/clock.dart';
import 'package:mise/features/nutrition/data/dtos/own_meal_dto.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'own_meals.g.dart';

/// The meals the user put together, the newest first, hidden ones too.
/// Saved on the phone and in the account. They are the user's own data, so
/// nothing here is ever deleted for space.
@Riverpod(keepAlive: true)
class OwnMeals extends _$OwnMeals {
  static final _log = Logger('OwnMeals');
  static final Random _random = Random();

  /// Ids stay short: the diary keeps them as `own:` and the id, in a column
  /// of at most 100 letters.
  static const _idRadix = 36;
  static const int _idNoise = 1 << 30;

  @override
  List<OwnMeal> build() {
    final saved = ref.watch(localStoreProvider).read(StoreKey.ownMeals);
    if (saved == null) return const [];

    try {
      return _decode(saved);
    } on FormatException catch (error) {
      _log.warning('Could not read the own meals', error);
    } on CheckedFromJsonException catch (error) {
      _log.warning('Could not read the own meals', error);
    }

    return const [];
  }

  /// A new id that no other meal has, made of the time and a random part.
  String newId() {
    final now = ref.read(clockProvider)().microsecondsSinceEpoch;
    final noise = _random.nextInt(_idNoise);

    return '${now.toRadixString(_idRadix)}${noise.toRadixString(_idRadix)}';
  }

  /// The meal with [id], or a new, empty one.
  OwnMeal byIdOrNew(String? id) {
    for (final meal in state) {
      if (meal.id == id) return meal;
    }

    return OwnMeal(id: newId(), name: '');
  }

  /// Saves [meal]: a new one goes first, a changed one stays in its place.
  void save(OwnMeal meal) {
    final isNew = state.every((old) => old.id != meal.id);

    _save([
      if (isNew) meal,
      for (final old in state)
        if (old.id == meal.id) meal else old,
    ]);
  }

  /// Takes the meal with [id] off the list. The diary still finds it.
  void hide(String id) {
    _save([
      for (final meal in state)
        if (meal.id == id) meal.copyWith(isHidden: true) else meal,
    ]);
  }

  /// Takes over the list from the account.
  void replaceAll(List<OwnMeal> meals) => _save(meals);

  void _save(List<OwnMeal> meals) {
    state = meals;
    final dtos = [for (final meal in meals) OwnMealDto.fromEntity(meal)];

    unawaited(
      ref.read(localStoreProvider).write(StoreKey.ownMeals, jsonEncode(dtos)),
    );
  }

  static List<OwnMeal> _decode(String text) {
    final json = jsonDecode(text);
    if (json is! List<Object?>) {
      throw FormatException('The own meals are not a list', text);
    }

    return [
      for (final item in json.whereType<Map<String, Object?>>())
        OwnMealDto.fromJson(item).toEntity(),
    ];
  }
}
