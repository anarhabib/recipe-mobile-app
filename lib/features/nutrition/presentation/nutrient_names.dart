import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/nutrition/domain/entities/nutrient.dart';

/// What a nutrient is called on the goals page.
String nutrientName(Nutrient nutrient, AppLocalizations texts) {
  return switch (nutrient) {
    .calories => texts.goalCalories,
    .protein => texts.macroProtein,
    .carbs => texts.macroCarbs,
    .fat => texts.macroFat,
    .fiber => texts.diaryFiber,
  };
}
