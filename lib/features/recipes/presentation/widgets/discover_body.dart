import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/recipes/domain/entities/meal_category.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/providers/discover_state.dart';
import 'package:mise/features/recipes/presentation/widgets/category_selector.dart';
import 'package:mise/features/recipes/presentation/widgets/category_title.dart';
import 'package:mise/features/recipes/presentation/widgets/choice_row_slot.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_deck.dart';
import 'package:mise/features/recipes/presentation/widgets/goals_left_note.dart';
import 'package:mise/features/recipes/presentation/widgets/kitchen_chip_row.dart';
import 'package:mise/features/recipes/presentation/widgets/pantry_idea_row.dart';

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
        const SizedBox(height: AppSpacing.gap8),
        Padding(
          padding: const .symmetric(horizontal: AppSpacing.screenSide),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              RiseIn(
                order: 1,
                child: CategoryTitle(
                  title: CategoryTitle.textOf(
                    AppLocalizations.of(context),
                    state,
                    languageCode,
                  ),
                  onSeeAll: state.shown.isEmpty && state.almostReady.isEmpty
                      ? null
                      : onSeeAll,
                ),
              ),
              if (state.category == .goals) GoalsLeftNote(left: state.left),
              DiscoverDeck(
                state: state,
                languageCode: languageCode,
                onOpen: onOpen,
              ),
              if (state.category == .pantry && state.pantryIds.isNotEmpty)
                const PantryIdeaRow(),
            ],
          ),
        ),
      ],
    );
  }
}
