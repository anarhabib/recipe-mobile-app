import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/providers/discover_state.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_picks.dart';
import 'package:nush/features/recipes/presentation/widgets/dish_of_week_card.dart';
import 'package:nush/features/recipes/presentation/widgets/open_sections_button.dart';
import 'package:nush/features/recipes/presentation/widgets/section_sheet.dart';

/// Discover below the headline: the deck of the open section's cards, with
/// the button that opens the other sections under it.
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

  void _select(SectionChoice choice) {
    onCategorySelected(choice.category);
    final kitchenId = choice.kitchenId;
    if (kitchenId != null) onKitchenSelected(kitchenId);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      children: [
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
            above: state.friends == null ? 0 : DishOfWeekCard.slot,
            section: OpenSectionsButton(
              state: state,
              languageCode: languageCode,
              onSelected: _select,
            ),
          ),
        ),
      ],
    );
  }
}
