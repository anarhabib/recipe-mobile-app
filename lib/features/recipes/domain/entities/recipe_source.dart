import 'package:freezed_annotation/freezed_annotation.dart';

part 'recipe_source.freezed.dart';

/// Which part of the recipe page is someone else's work.
enum SourceCovers {
  recipeAndPhoto('recipe_and_photo'),
  recipe('recipe'),
  photo('photo');

  new(this.code);

  final String code;

  static SourceCovers? fromCode(String? code) {
    for (final covers in values) {
      if (covers.code == code) return covers;
    }

    return null;
  }
}

/// Who a recipe comes from, named at the end of its page.
@freezed
abstract class RecipeSource with _$RecipeSource {
  const factory({
    required String name,
    required Uri url,
    required SourceCovers covers,
  }) = _RecipeSource;
}
