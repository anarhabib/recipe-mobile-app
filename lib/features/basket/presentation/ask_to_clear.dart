import 'package:flutter/widgets.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/ask_sheet.dart';

/// Asks before the whole basket is emptied. Gives true when the user is sure.
Future<bool> askToClearBasket(BuildContext context) async {
  final texts = AppLocalizations.of(context);
  final isSure = await showAskSheet(
    context,
    title: texts.basketClearTitle,
    text: texts.basketClearText,
    mainLabel: texts.basketClear,
    quietLabel: texts.cancel,
  );

  return isSure ?? false;
}
