import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/food_ai/domain/entities/guessed_line.dart';

part 'meal_idea.freezed.dart';

/// A meal the AI thought up from what is at home.
@freezed
abstract class MealIdea with _$MealIdea {
  const factory({
    required String name,
    required int servings,

    /// For all the [servings] together, before cooking.
    required List<GuessedLine> lines,

    /// How to cook it, in the app's language.
    required List<String> steps,
  }) = _MealIdea;
}
