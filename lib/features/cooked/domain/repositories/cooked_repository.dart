import 'dart:typed_data';

import 'package:nush/core/errors/result.dart';
import 'package:nush/features/cooked/domain/entities/recipe_cooks.dart';

/// The photos of dishes that users cooked. Everybody may know how many
/// cooked a recipe, and only followers see a photo.
abstract interface class CookedRepository {
  /// Also without an account: then there is only the number.
  Future<Result<RecipeCooks>> cooksOf(String recipeId);

  /// Shows [jpeg] under the recipe, in the place of the user's photo before.
  /// Needs an account with a picked `@name`.
  Future<Result<void>> share(String recipeId, Uint8List jpeg);

  /// Takes the user's own photo with [postId] back.
  Future<Result<void>> remove(int postId);

  /// How often others cooked the recipes of the user with [userId].
  Future<Result<int>> totalOf(String userId);

  /// How many dishes the user with [userId] cooked and shared.
  Future<Result<int>> countBy(String userId);
}
