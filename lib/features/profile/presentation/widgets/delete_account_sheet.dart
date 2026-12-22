import 'package:flutter/widgets.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/ask_sheet.dart';

/// Asks before the account is deleted. Gives true when the user is sure.
Future<bool> showDeleteAccountSheet(BuildContext context) async {
  final texts = AppLocalizations.of(context);
  final isSure = await showAskSheet(
    context,
    title: texts.accountDeleteTitle,
    text: texts.accountDeleteText,
    mainLabel: texts.accountDelete,
    quietLabel: texts.cancel,
  );

  return isSure ?? false;
}
