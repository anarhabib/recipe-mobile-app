import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/pantry/data/pantry_store.dart';
import 'package:mise/features/pantry/presentation/providers/pantry_ingredients.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_chips.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_error.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_loading.dart';

/// What can be added: the usual things at first, every ingredient while
/// searching.
class PantryAddChips extends ConsumerWidget {
  const new({
    required this.search,
    required this.picked,
    required this.onToggle,
    super.key,
  });

  static const _usualIds = {
    'eggs',
    'onion',
    'potato',
    'tomato',
    'garlic',
    'butter',
    'milk',
    'yogurt',
    'flour',
    'medium-grain-rice',
    'carrot',
    'sunflower-oil',
    'salt',
    'sugar',
  };

  final TextEditingController search;
  final Set<String> picked;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ingredients = ref.watch(pantryIngredientsProvider);
    final atHome = ref.watch(pantryStoreProvider);
    final languageCode = ref.watch(appLocaleProvider).languageCode;

    return SingleChildScrollView(
      child: ingredients.when(
        data: (all) => ValueListenableBuilder(
          valueListenable: search,
          builder: (context, value, _) {
            final isTyped = value.text.trim().isNotEmpty;

            return Column(
              crossAxisAlignment: .stretch,
              spacing: AppSpacing.gap8,
              children: [
                if (!isTyped)
                  Text(
                    AppLocalizations.of(context).pantryCommon,
                    style: AppTypography.labelStrong,
                  ),
                PantryChips(
                  ingredients: [
                    for (final ingredient in all)
                      if (!atHome.containsKey(ingredient.id) &&
                          (isTyped || _usualIds.contains(ingredient.id)))
                        ingredient,
                  ],
                  query: value.text,
                  languageCode: languageCode,
                  atHomeIds: picked,
                  onToggle: onToggle,
                ),
              ],
            );
          },
        ),
        loading: () => const PantryLoading(),
        error: (_, _) => PantryError(
          onRetry: () => ref.invalidate(pantryIngredientsProvider),
        ),
      ),
    );
  }
}
