import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/recipes/domain/entities/allergen.dart';

part 'food_preferences.freezed.dart';

/// What the user doesn't want in their food, for an allergy or a dislike.
@freezed
abstract class FoodPreferences with _$FoodPreferences {
  const factory({
    @Default(<Allergen>{}) Set<Allergen> allergens,

    /// Single ingredients to leave out, by id.
    @Default(<String>{}) Set<String> ingredientIds,

    /// Whether a dish that only may have a picked allergen is hidden. When
    /// false it is shown with a warning.
    @Default(true) bool hidesUncertain,
  }) = _FoodPreferences;

  const new _();

  bool get isEmpty => allergens.isEmpty && ingredientIds.isEmpty;
}
