import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/recipes/domain/entities/recipe_credit.dart';

part 'recipe_credit_dto.freezed.dart';
part 'recipe_credit_dto.g.dart';

/// One row of the `photo_credits` table, which comes with its recipe.
@freezed
abstract class RecipeCreditDto with _$RecipeCreditDto {
  const factory({
    required String title,
    required String sourceUrl,
    required String author,
    required String license,
    required String licenseUrl,
  }) = _RecipeCreditDto;

  const new _();

  factory fromJson(Map<String, Object?> json) =>
      _$RecipeCreditDtoFromJson(json);

  /// Throws a [FormatException] for a link that can't be read.
  RecipeCredit toEntity() {
    return RecipeCredit(
      title: title,
      source: Uri.parse(sourceUrl),
      author: author,
      license: license,
      licenseLink: Uri.parse(licenseUrl),
    );
  }
}
