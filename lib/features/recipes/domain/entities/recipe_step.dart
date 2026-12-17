import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/core/l10n/localized_text.dart';

part 'recipe_step.freezed.dart';

/// One step of the How to make screen.
@freezed
abstract class RecipeStep with _$RecipeStep {
  const factory({
    /// Counts from 1.
    required int stepNumber,

    /// A one-word label, such as "Prep".
    required LocalizedText tag,
    required LocalizedText title,
    required LocalizedText text,

    /// How long the step's timer runs, or `null` for a step without one.
    Duration? timer,

    /// The ingredients shown as chips on this step.
    @Default(<String>[]) List<String> ingredientIds,
    String? image,
  }) = _RecipeStep;
}
