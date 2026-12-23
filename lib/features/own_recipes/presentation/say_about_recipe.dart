import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';

/// Says that the phone couldn't save the recipe.
void sayRecipeNotSaved(BuildContext context) {
  final texts = AppLocalizations.of(context);
  AppToast.show(
    context,
    title: texts.ownRecipeSaveFailed,
    message: texts.shareListErrorMore,
  );
}

/// Says that an unfinished [recipe] is kept as a draft, or where a new remix
/// is, because the page goes back to the recipe it was made from. Any other
/// recipe is seen at once, so nothing is said.
void sayRecipeIsKept(
  BuildContext context,
  OwnRecipe recipe, {
  required bool isNewRemix,
}) {
  final texts = AppLocalizations.of(context);
  if (!recipe.isComplete) {
    AppToast.show(
      context,
      title: texts.ownRecipeDraftSaved,
      message: texts.ownRecipeDraftSavedMore,
    );
  } else if (isNewRemix) {
    AppToast.show(
      context,
      title: texts.remixSaved,
      message: texts.remixSavedMore,
    );
  }
}

/// Says that the recipe to remix couldn't be loaded.
void sayRemixFailed(BuildContext context) {
  final texts = AppLocalizations.of(context);
  AppToast.show(
    context,
    title: texts.communityFailed,
    message: texts.communityFailedMore,
  );
}
