import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/profile/presentation/widgets/profile_link_row.dart';
import 'package:nush/features/recipes/data/food_preferences_store.dart';
import 'package:nush/features/recipes/presentation/food_texts.dart';

/// The Profile row that opens "My food choices", saying what is picked.
class FoodPreferencesRow extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final preferences = ref.watch(foodPreferencesStoreProvider);
    final count =
        preferences.allergens.length + preferences.ingredientIds.length;

    return ProfileLinkRow(
      icon: Icons.no_food_outlined,
      iconColor: Theme.of(context).colorScheme.primary,
      title: texts.allergyTitle,
      detail: switch (count) {
        0 => texts.allergyNone,
        1 when preferences.allergens.length == 1 => FoodTexts.allergen(
          texts,
          preferences.allergens.single,
        ),
        _ => '$count',
      },
      onTap: () => unawaited(context.pushNamed(AppRoute.foodPreferences.name)),
    );
  }
}
