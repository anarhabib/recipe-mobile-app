import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/features/nutrition/data/meal_log_store.dart';
import 'package:nush/features/nutrition/domain/entities/diary_meal.dart';
import 'package:nush/features/nutrition/domain/services/snack_portions.dart';
import 'package:nush/features/nutrition/presentation/widgets/amount_sheet.dart';
import 'package:nush/features/nutrition/presentation/widgets/ingredient_picker_sheet.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';

/// Asks which food and how much of it, and writes it down as a snack.
Future<void> addSnack(BuildContext context, WidgetRef ref) async {
  final food = await showIngredientPicker(
    context,
    first: SnackPortions.suggested,
  );
  if (food == null || !context.mounted) return;

  final amount = await showAmountSheet(
    context,
    ingredient: food,
    amount: SnackPortions.defaultAmount(food),
    languageCode: ref.read(appLocaleProvider).languageCode,
  );
  if (amount == null || !context.mounted) return;

  await ref.read(mealLogStoreProvider.notifier).logFoodNow(food.id, amount);
}

/// Changes how much of [food] the diary line [meal] has.
Future<void> changeSnack(
  BuildContext context,
  WidgetRef ref, {
  required DiaryMeal meal,
  required Ingredient food,
}) async {
  final amount = await showAmountSheet(
    context,
    ingredient: food,
    amount: meal.log.servings,
    languageCode: ref.read(appLocaleProvider).languageCode,
  );
  if (amount == null || !context.mounted) return;

  ref
      .read(mealLogStoreProvider.notifier)
      .change(meal.log, meal.log.copyWith(servings: amount));
}
