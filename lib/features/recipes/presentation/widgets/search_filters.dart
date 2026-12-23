import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/l10n/recipe_labels.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/search_criteria.dart';
import 'package:nush/features/recipes/domain/entities/search_facet.dart';
import 'package:nush/features/recipes/presentation/providers/recipe_search_controller.dart';
import 'package:nush/features/recipes/presentation/widgets/choice_row_slot.dart';
import 'package:nush/features/recipes/presentation/widgets/search_facet_pill.dart';
import 'package:nush/features/recipes/presentation/widgets/search_filter_choices.dart';

/// The filters in search: a row of pills, and under it the choices of the
/// one that is open.
class SearchFilters extends ConsumerStatefulWidget {
  const new({required this.kitchens, required this.languageCode, super.key});

  final List<Kitchen> kitchens;
  final String languageCode;

  @override
  ConsumerState<SearchFilters> createState() => _SearchFiltersState();
}

class _SearchFiltersState extends ConsumerState<SearchFilters> {
  SearchFacet? _open;

  // Tapping the open filter closes it.
  void _toggle(SearchFacet facet) {
    setState(() => _open = _open == facet ? null : facet);
  }

  @override
  Widget build(BuildContext context) {
    final criteria = ref.watch(recipeSearchControllerProvider);
    final texts = AppLocalizations.of(context);
    final open = _open;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        SingleChildScrollView(
          scrollDirection: .horizontal,
          padding: const .symmetric(horizontal: AppSpacing.screenSide),
          child: Row(
            spacing: AppSpacing.gap8,
            children: [
              for (final facet in SearchFacet.values)
                SearchFacetPill(
                  name: RecipeLabels.searchFacet(texts, facet),
                  picked: _pickedIn(facet, criteria, texts),
                  isOpen: facet == open,
                  onTap: () => _toggle(facet),
                ),
            ],
          ),
        ),
        ChoiceRowSlot(
          row: open == null
              ? null
              : SearchFilterChoices(
                  // A new row rises in for every filter.
                  key: ValueKey(open),
                  facet: open,
                  kitchens: widget.kitchens,
                  languageCode: widget.languageCode,
                ),
        ),
      ],
    );
  }

  String? _pickedIn(
    SearchFacet facet,
    SearchCriteria criteria,
    AppLocalizations texts,
  ) {
    final SearchCriteria(:category, :kitchenId, :maxCalories, :diets) =
        criteria;

    return switch (facet) {
      .category when category != null => RecipeLabels.mealCategory(
        texts,
        category,
      ),
      .kitchen when kitchenId != null => _kitchenName(kitchenId),
      .calories when maxCalories != null => texts.searchMaxCalories(
        maxCalories,
      ),
      .diet when diets.isNotEmpty =>
        diets.map((diet) => RecipeLabels.diet(texts, diet)).join(', '),
      _ => null,
    };
  }

  String? _kitchenName(String id) {
    for (final kitchen in widget.kitchens) {
      if (kitchen.id == id) {
        return kitchen.shortName.resolve(widget.languageCode);
      }
    }

    return null;
  }
}
