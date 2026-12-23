import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';

/// What must still be added to a recipe before it can be saved as finished.
abstract final class OwnRecipeProblem {
  /// Null when nothing is missing. Followers see a dish by its photo, so a
  /// shared one needs it, with food in it ([hasFood]).
  static String? textOf(
    AppLocalizations texts,
    OwnRecipe recipe, {
    required bool hasNewPhoto,
    bool hasFood = true,
  }) {
    if (!recipe.isComplete) return texts.ownRecipeProblem;

    if (!recipe.isShared) return null;

    final hasPhoto = hasNewPhoto || recipe.photo != null;
    if (!hasPhoto) return texts.ownRecipeNeedsPhoto;

    return hasFood ? null : texts.ownRecipeNoFood;
  }
}
