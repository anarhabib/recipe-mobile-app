import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/providers/discover_state.dart';
import 'package:nush/features/recipes/presentation/widgets/category_selector.dart';
import 'package:nush/features/recipes/presentation/widgets/choice_row_slot.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_picks.dart';
import 'package:nush/features/recipes/presentation/widgets/dish_of_week_card.dart';
import 'package:nush/features/recipes/presentation/widgets/kitchen_chip_row.dart';

/// Discover below the headline: the meal categories, the world kitchens
/// when they are picked, and the deck of recipe cards.
class DiscoverBody extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onCategorySelected,
    required this.onKitchenSelected,
    required this.onOpen,
    required this.onSeeAll,
    super.key,
  });

  final DiscoverState state;
  final String languageCode;
  final ValueChanged<MealCategory> onCategorySelected;
  final ValueChanged<String> onKitchenSelected;
  final ValueChanged<Recipe> onOpen;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        const SizedBox(height: AppSpacing.gap16),
        RiseIn(
          order: 1,
          child: CategorySelector(
            categories: state.offeredCategories,
            selected: state.category,
            coverOf: state.coverOf,
            collage: state.collage,
            onSelected: onCategorySelected,
          ),
        ),
        ChoiceRowSlot(
          row: state.category == .kitchens
              ? KitchenChipRow(
                  kitchens: state.offeredKitchens,
                  selectedId: state.openKitchenId,
                  languageCode: languageCode,
                  onSelected: onKitchenSelected,
                )
              : null,
        ),
        // Part of the community, which is on while there are friends.
        if (state.friends != null)
          Padding(
            padding: const .fromLTRB(
              AppSpacing.screenSide,
              AppSpacing.gap12,
              AppSpacing.screenSide,
              0,
            ),
            child: RiseIn(
              order: 1,
              child: DishOfWeekCard(
                recipes: state.offered,
                languageCode: languageCode,
                onOpen: onOpen,
              ),
            ),
          ),
        const SizedBox(height: AppSpacing.gap8),
        Padding(
          padding: const .symmetric(horizontal: AppSpacing.screenSide),
          child: DiscoverPicks(
            state: state,
            languageCode: languageCode,
            onOpen: onOpen,
            onSeeAll: onSeeAll,
          ),
        ),
      ],
    );
  }
}
