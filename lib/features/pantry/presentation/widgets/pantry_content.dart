import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/empty_note.dart';
import 'package:nush/features/pantry/data/pantry_store.dart';
import 'package:nush/features/pantry/presentation/providers/pantry_ingredients.dart';
import 'package:nush/features/pantry/presentation/widgets/pantry_error.dart';
import 'package:nush/features/pantry/presentation/widgets/pantry_loading.dart';
import 'package:nush/features/pantry/presentation/widgets/pantry_places_list.dart';

/// Everything at home: on the Basket tab and on the page from Profile.
class PantryContent extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(pantryStoreProvider);
    final ingredients = ref.watch(pantryIngredientsProvider);
    final languageCode = ref.watch(appLocaleProvider).languageCode;

    return ingredients.when(
      data: (all) {
        final atHome = [
          for (final ingredient in all)
            if (items.containsKey(ingredient.id)) ingredient,
        ];
        if (atHome.isEmpty) {
          return EmptyNote(
            icon: Icons.kitchen_outlined,
            text: AppLocalizations.of(context).pantryEmpty,
          );
        }

        return Padding(
          padding: const .only(bottom: AppSpacing.gap16),
          child: PantryPlacesList(
            ingredients: atHome,
            items: items,
            languageCode: languageCode,
          ),
        );
      },
      loading: () => const PantryLoading(),
      error: (_, _) =>
          PantryError(onRetry: () => ref.invalidate(pantryIngredientsProvider)),
    );
  }
}
