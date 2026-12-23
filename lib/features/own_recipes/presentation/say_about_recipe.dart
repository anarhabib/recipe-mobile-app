import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/app_toast.dart';

/// Says that the phone couldn't save the recipe.
void sayRecipeNotSaved(BuildContext context) {
  final texts = AppLocalizations.of(context);
  AppToast.show(
    context,
    title: texts.ownRecipeSaveFailed,
    message: texts.shareListErrorMore,
  );
}

/// Says that an unfinished recipe is kept as a draft.
void sayRecipeIsDraft(BuildContext context) {
  final texts = AppLocalizations.of(context);
  AppToast.show(
    context,
    title: texts.ownRecipeDraftSaved,
    message: texts.ownRecipeDraftSavedMore,
  );
}
