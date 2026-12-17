import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/core/l10n/localized_text.dart';
import 'package:mise/features/recipes/domain/entities/recipe_step.dart';

part 'recipe_step_dto.freezed.dart';
part 'recipe_step_dto.g.dart';

/// One cooking step as the JSON stores it, with its timer in seconds.
@freezed
abstract class RecipeStepDto with _$RecipeStepDto {
  const factory({
    required int stepNumber,
    required LocalizedText tag,
    required LocalizedText title,
    required LocalizedText text,
    int? timerSeconds,
    @Default(<String>[]) List<String> ingredientIds,
    String? image,
  }) = _RecipeStepDto;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$RecipeStepDtoFromJson(json);

  RecipeStep toEntity() {
    final seconds = timerSeconds;

    return RecipeStep(
      stepNumber: stepNumber,
      tag: tag,
      title: title,
      text: text,
      timer: seconds == null ? null : Duration(seconds: seconds),
      ingredientIds: ingredientIds,
      image: image,
    );
  }
}
