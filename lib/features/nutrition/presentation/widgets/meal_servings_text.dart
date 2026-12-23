import 'package:intl/intl.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';

/// "1,5 porsiya": how many servings of a dish, as the user reads it.
String mealServingsText(
  AppLocalizations texts,
  double servings,
  String languageCode,
) {
  return texts.mealServings(
    servings,
    NumberFormat('0.#', languageCode).format(servings),
  );
}
