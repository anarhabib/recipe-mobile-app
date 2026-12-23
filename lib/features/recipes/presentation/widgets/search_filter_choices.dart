import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/l10n/recipe_labels.dart';
import 'package:nush/features/recipes/domain/entities/diet.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/search_criteria.dart';
import 'package:nush/features/recipes/domain/entities/search_facet.dart';
import 'package:nush/features/recipes/presentation/providers/recipe_search_controller.dart';
import 'package:nush/features/recipes/presentation/widgets/choice_row.dart';
import 'package:nush/features/recipes/presentation/widgets/kitchen_chip_row.dart';
import 'package:nush/features/recipes/presentation/widgets/small_choice_pill.dart';

/// The row of choices in one search filter. A picked one is ink, and tapping
/// it again removes it.
class SearchFilterChoices extends ConsumerWidget {
  const new({
    required this.facet,
    required this.kitchens,
    required this.languageCode,
    super.key,
  });

  final SearchFacet facet;
  final List<Kitchen> kitchens;
  final String languageCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final criteria = ref.watch(recipeSearchControllerProvider);
    final search = ref.read(recipeSearchControllerProvider.notifier);
    final texts = AppLocalizations.of(context);

    return switch (facet) {
      .kitchen => KitchenChipRow(
        kitchens: kitchens,
        selectedId: criteria.kitchenId,
        languageCode: languageCode,
        onSelected: search.toggleKitchen,
      ),
      .category => _row(
        texts,
        SearchCriteria.categoryChoices,
        nameOf: (category) => RecipeLabels.mealCategory(texts, category),
        isPicked: (category) => category == criteria.category,
        onTap: search.toggleCategory,
      ),
      .calories => _row(
        texts,
        SearchCriteria.calorieChoices,
        nameOf: texts.searchMaxCalories,
        isPicked: (limit) => limit == criteria.maxCalories,
        onTap: search.toggleMaxCalories,
      ),
      .diet => _row(
        texts,
        Diet.values,
        nameOf: (diet) => RecipeLabels.diet(texts, diet),
        isPicked: criteria.diets.contains,
        onTap: search.toggleDiet,
      ),
    };
  }

  ChoiceRow _row<T>(
    AppLocalizations texts,
    List<T> choices, {
    required String Function(T choice) nameOf,
    required bool Function(T choice) isPicked,
    required void Function(T choice) onTap,
  }) {
    return ChoiceRow(
      label: RecipeLabels.searchFacet(texts, facet),
      children: [
        for (final choice in choices)
          SmallChoicePill(
            name: nameOf(choice),
            isSelected: isPicked(choice),
            onTap: () => onTap(choice),
          ),
      ],
    );
  }
}
