import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/recipes/domain/entities/user_recipe_id.dart';

part 'remix_source.freezed.dart';

/// The recipe that a remix was made from.
@freezed
abstract class RemixSource with _$RemixSource {
  const factory({
    /// Its id among all recipes, such as `shah-plov` or `by:<author>:k3x9`.
    required String recipeId,

    /// The unique name of the user who wrote it, without the @. Null for one
    /// of the app's recipes, and when the author can't be named any more.
    String? handle,
  }) = _RemixSource;

  const new _();

  /// Whether it is one of the app's own recipes, which everyone can open.
  bool get isOurs => !UserRecipeId.isUsers(recipeId);
}
