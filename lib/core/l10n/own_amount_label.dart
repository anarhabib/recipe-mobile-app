import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/basket/domain/entities/own_amount.dart';

/// Writes the amount of the user's own item in the app's language, such as
/// `2 ədəd`, whatever language it was typed in.
String ownAmountLabel(AppLocalizations texts, OwnAmount amount) {
  final value = amount.value;

  return switch (amount.unit) {
    OwnUnit.piece => texts.amountPieces(value),
    OwnUnit.pack => texts.amountPacks(value),
    OwnUnit.gram => texts.amountGrams(value),
    OwnUnit.kilogram => texts.amountKilograms(value),
    OwnUnit.millilitre => texts.amountMillilitres(value),
    OwnUnit.litre => texts.amountLitres(value),
  };
}
