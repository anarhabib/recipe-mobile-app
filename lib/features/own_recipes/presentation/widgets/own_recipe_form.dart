import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/nutrition/data/all_ingredients.dart';
import 'package:mise/features/own_recipes/data/recipes_with_own.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/own_recipes/presentation/widgets/own_recipe_parts.dart';

/// The form below the name, once the app's ingredients and kitchens are
/// there to pick from.
class OwnRecipeForm extends ConsumerWidget {
  const new({required this.recipe, required this.onChanged, super.key});

  final OwnRecipe recipe;

  /// Gets what to do with the recipe as it is then.
  final void Function(OwnRecipe Function(OwnRecipe recipe) change) onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ingredients = ref.watch(allIngredientsProvider);
    final kitchens = ref.watch(kitchensProvider);
    if (ingredients.hasError || kitchens.hasError) {
      return Text(
        AppLocalizations.of(context).ownMealLoadFailed,
        textAlign: .center,
      );
    }

    final all = ingredients.value;
    final shownKitchens = kitchens.value;
    if (all == null || shownKitchens == null) return const SizedBox.shrink();

    return OwnRecipeParts(
      recipe: recipe,
      ingredientsById: {
        for (final ingredient in all) ingredient.id: ingredient,
      },
      kitchens: shownKitchens,
      languageCode: ref.watch(appLocaleProvider).languageCode,
      onChanged: onChanged,
    );
  }
}
