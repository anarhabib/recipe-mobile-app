import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/food_ai/domain/entities/guessed_line.dart';

part 'plate_guess.freezed.dart';

/// What the AI thinks is on a plate. The user corrects and confirms it.
@freezed
abstract class PlateGuess with _$PlateGuess {
  const factory({
    /// One of our recipes, when the plate looks like it.
    required String? recipeId,

    /// How many servings of that recipe are on the plate, in halves.
    required double portion,

    /// The meal's name in the app's language.
    required String name,

    /// What the meal is made of.
    required List<GuessedLine> lines,

    /// Foods seen on the plate that we don't have, by name.
    @Default(<String>[]) List<String> missing,
  }) = _PlateGuess;
}
