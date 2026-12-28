import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/profile/presentation/widgets/profile_link_row.dart';
import 'package:nush/features/recipes/data/food_preferences_store.dart';
import 'package:nush/features/recipes/presentation/food_texts.dart';

/// The row that opens "My food choices", saying what is picked: on Profile
/// and in the sheet of Discover.
class FoodPreferencesRow extends ConsumerWidget {
  const new({this.closesSheet = false, super.key});

  /// Closes the sheet the row is in before the page opens.
  final bool closesSheet;

  void _open(BuildContext context) {
    // Read first: the row is gone once the sheet is closed.
    final router = GoRouter.of(context);
    if (closesSheet) Navigator.of(context).pop();

    unawaited(router.pushNamed(AppRoute.foodPreferences.name));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final preferences = ref.watch(foodPreferencesStoreProvider);
    final count =
        preferences.allergens.length +
        preferences.ingredientIds.length +
        preferences.kitchenIds.length;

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
      onTap: () => _open(context),
    );
  }
}
