import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/features/recipes/data/food_preferences_store.dart';
import 'package:nush/features/recipes/domain/entities/allergen.dart';
import 'package:nush/features/recipes/presentation/food_texts.dart';
import 'package:nush/features/recipes/presentation/widgets/small_choice_pill.dart';

/// A pill for each of the 14 allergens.
class AllergenPills extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final picked = ref.watch(foodPreferencesStoreProvider).allergens;
    final store = ref.read(foodPreferencesStoreProvider.notifier);

    return Wrap(
      spacing: AppSpacing.gap8,
      runSpacing: AppSpacing.gap8,
      children: [
        for (final allergen in Allergen.values)
          SmallChoicePill(
            name: FoodTexts.allergen(texts, allergen),
            isSelected: picked.contains(allergen),
            onTap: () => store.toggleAllergen(allergen),
          ),
      ],
    );
  }
}
