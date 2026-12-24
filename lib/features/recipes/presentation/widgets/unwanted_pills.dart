import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/features/nutrition/data/all_ingredients.dart';
import 'package:nush/features/nutrition/presentation/widgets/ingredient_picker_sheet.dart';
import 'package:nush/features/recipes/data/food_preferences_store.dart';
import 'package:nush/features/recipes/presentation/widgets/small_choice_pill.dart';

/// The single foods the user left out, and a pill to add one. Tapping a
/// food takes it back.
class UnwantedPills extends ConsumerWidget {
  const new({super.key});

  static Future<void> _add(BuildContext context, WidgetRef ref) async {
    final picked = await showIngredientPicker(context);
    if (picked == null || !context.mounted) return;

    final ids = ref.read(foodPreferencesStoreProvider).ingredientIds;
    if (ids.contains(picked.id)) return;

    ref.read(foodPreferencesStoreProvider.notifier).toggleIngredient(picked.id);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    final ids = ref.watch(foodPreferencesStoreProvider).ingredientIds;
    final all = ref.watch(allIngredientsProvider).value ?? const [];
    final store = ref.read(foodPreferencesStoreProvider.notifier);

    return Wrap(
      spacing: AppSpacing.gap8,
      runSpacing: AppSpacing.gap8,
      children: [
        for (final ingredient in all)
          if (ids.contains(ingredient.id))
            SmallChoicePill(
              name: '${ingredient.name.resolve(languageCode)}  ✕',
              isSelected: true,
              onTap: () => store.toggleIngredient(ingredient.id),
            ),
        SmallChoicePill(
          name: '+ ${AppLocalizations.of(context).allergyAdd}',
          isSelected: false,
          onTap: () => unawaited(_add(context, ref)),
        ),
      ],
    );
  }
}
