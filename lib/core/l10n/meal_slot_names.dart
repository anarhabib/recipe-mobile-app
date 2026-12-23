import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';

/// The name of a meal of the day, such as "Nahar".
String mealSlotName(AppLocalizations texts, MealSlot slot) {
  return switch (slot) {
    .breakfast => texts.mealBreakfast,
    .lunch => texts.mealLunch,
    .dinner => texts.mealDinner,
    .snack => texts.mealSnack,
  };
}
