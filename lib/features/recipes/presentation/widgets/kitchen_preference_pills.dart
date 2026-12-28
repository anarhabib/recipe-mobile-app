import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/alphabet_order.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/own_recipes/data/recipes_with_own.dart';
import 'package:nush/features/recipes/data/food_preferences_store.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/other_kitchen.dart';
import 'package:nush/features/recipes/presentation/widgets/small_choice_pill.dart';

/// The world kitchens the user wants to see only, or not at all.
class KitchenPreferencePills extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    final preferences = ref.watch(foodPreferencesStoreProvider);
    final store = ref.read(foodPreferencesStoreProvider.notifier);
    final mark = preferences.onlyKitchens ? '✓' : '✕';
    final kitchens = [
      for (final kitchen
          in ref.watch(kitchensProvider).value ?? const <Kitchen>[])
        if (kitchen.id != OtherKitchen.kitchen.id)
          (id: kitchen.id, name: kitchen.shortName.resolve(languageCode)),
    ]..sort((a, b) => compareInAlphabet(a.name, b.name, languageCode));

    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap12,
      children: [
        Wrap(
          spacing: AppSpacing.gap8,
          children: [
            for (final only in [false, true])
              SmallChoicePill(
                name: only ? texts.kitchensOnly : texts.kitchensWithout,
                isSelected: preferences.onlyKitchens == only,
                onTap: () => store.setOnlyKitchens(only: only),
              ),
          ],
        ),
        Wrap(
          spacing: AppSpacing.gap8,
          runSpacing: AppSpacing.gap8,
          children: [
            for (final (:id, :name) in kitchens)
              SmallChoicePill(
                name: preferences.kitchenIds.contains(id)
                    ? '$name  $mark'
                    : name,
                isSelected: preferences.kitchenIds.contains(id),
                onTap: () => store.toggleKitchen(id),
              ),
          ],
        ),
        Text(texts.kitchensNoneHint, style: AppTypography.captionStrong),
      ],
    );
  }
}
