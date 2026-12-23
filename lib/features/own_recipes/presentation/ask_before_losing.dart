import 'package:flutter/widgets.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/ask_sheet.dart';

/// Asks before the changes to a finished recipe are lost. Gives true when
/// the user leaves without them.
Future<bool> askToLeaveRecipe(BuildContext context) async {
  final texts = AppLocalizations.of(context);
  final stays = await showAskSheet(
    context,
    title: texts.ownRecipeLeaveTitle,
    text: texts.ownRecipeLeaveText,
    mainLabel: texts.ownRecipeStay,
    quietLabel: texts.ownRecipeLeave,
  );

  return stays == false;
}

/// Asks before a recipe is deleted. Gives true when the user is sure.
Future<bool> askToDeleteRecipe(BuildContext context) async {
  final texts = AppLocalizations.of(context);
  final isSure = await showAskSheet(
    context,
    title: texts.ownRecipeDeleteTitle,
    text: texts.ownRecipeDeleteText,
    mainLabel: texts.ownRecipeDelete,
    quietLabel: texts.cancel,
  );

  return isSure ?? false;
}
