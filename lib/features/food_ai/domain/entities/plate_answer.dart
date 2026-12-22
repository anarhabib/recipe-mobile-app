import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

part 'plate_answer.freezed.dart';

/// What is on a plate, ready for the user to confirm.
@freezed
abstract class PlateAnswer with _$PlateAnswer {
  const factory({
    /// The dish of ours that it looks like, or null.
    required Recipe? recipe,

    /// How much of [recipe] is on the plate, in servings.
    required double portion,

    /// The plate as a meal of ingredients, for when it isn't [recipe]. Not
    /// saved yet.
    required OwnMeal meal,
  }) = _PlateAnswer;
}
