import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_unit.dart';

/// The short word for [unit] under a number, such as `q` or `ədəd`. It is
/// short enough to need no plural in any of the languages.
String unitWord(AppLocalizations texts, IngredientUnit unit) {
  return switch (unit) {
    IngredientUnit.gram => texts.unitShortGram,
    IngredientUnit.piece => texts.unitShortPiece,
    IngredientUnit.sheet => texts.unitShortSheet,
    IngredientUnit.tablespoon => texts.unitShortTablespoon,
    IngredientUnit.clove => texts.unitShortClove,
  };
}
