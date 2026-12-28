import 'dart:async';
import 'dart:convert';

import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/recipes/domain/entities/allergen.dart';
import 'package:nush/features/recipes/domain/entities/food_preferences.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'food_preferences_store.g.dart';

/// What the user doesn't want to eat. It is health data, so it stays on the
/// phone.
@Riverpod(keepAlive: true)
class FoodPreferencesStore extends _$FoodPreferencesStore {
  @override
  FoodPreferences build() {
    final text = ref.watch(localStoreProvider).read(StoreKey.foodPreferences);
    if (text == null) return const FoodPreferences();

    final json = jsonDecode(text) as Map<String, Object?>;

    return FoodPreferences(
      allergens: {
        for (final code in _strings(json['allergens']))
          ?Allergen.fromCode(code),
      },
      ingredientIds: _strings(json['ingredient_ids']).toSet(),
      kitchenIds: _strings(json['kitchen_ids']).toSet(),
      onlyKitchens: json['only_kitchens'] == true,
      hidesUncertain: json['hides_uncertain'] != false,
    );
  }

  static Iterable<String> _strings(Object? value) {
    return value is List<Object?> ? value.whereType<String>() : const [];
  }

  void toggleAllergen(Allergen allergen) {
    _save(state.copyWith(allergens: _toggled(state.allergens, allergen)));
  }

  void toggleIngredient(String id) {
    _save(state.copyWith(ingredientIds: _toggled(state.ingredientIds, id)));
  }

  void toggleKitchen(String id) {
    _save(state.copyWith(kitchenIds: _toggled(state.kitchenIds, id)));
  }

  /// The picked kitchens stay, and now mean the other thing.
  void setOnlyKitchens({required bool only}) {
    _save(state.copyWith(onlyKitchens: only));
  }

  void toggleHidesUncertain() {
    _save(state.copyWith(hidesUncertain: !state.hidesUncertain));
  }

  static Set<T> _toggled<T>(Set<T> values, T value) {
    return values.contains(value)
        ? values.difference({value})
        : {...values, value};
  }

  void _save(FoodPreferences preferences) {
    state = preferences;
    unawaited(
      ref
          .read(localStoreProvider)
          .write(
            StoreKey.foodPreferences,
            jsonEncode({
              'allergens': [for (final it in preferences.allergens) it.code],
              'ingredient_ids': preferences.ingredientIds.toList(),
              'kitchen_ids': preferences.kitchenIds.toList(),
              'only_kitchens': preferences.onlyKitchens,
              'hides_uncertain': preferences.hidesUncertain,
            }),
          ),
    );
  }
}
