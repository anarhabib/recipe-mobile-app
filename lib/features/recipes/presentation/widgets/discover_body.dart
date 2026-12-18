import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/recipes/domain/entities/meal_category.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/providers/discover_state.dart';
import 'package:mise/features/recipes/presentation/widgets/category_selector.dart';
import 'package:mise/features/recipes/presentation/widgets/category_title.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_deck.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_rise.dart';
import 'package:mise/features/recipes/presentation/widgets/kitchen_chip_row.dart';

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
        DiscoverRise(
          delay: AppDurations.discoverCategoriesDelay,
          child: CategorySelector(
            selected: state.category,
            coverOf: state.coverOf,
            collage: state.collage,
            onSelected: onCategorySelected,
          ),
        ),
        _KitchenSlot(
          child: state.category == .kitchens
              ? KitchenChipRow(
                  kitchens: state.kitchens,
                  selectedId: state.selectedKitchenId,
                  languageCode: languageCode,
                  onSelected: onKitchenSelected,
                )
              : const SizedBox(width: double.infinity),
        ),
        const SizedBox(height: AppSpacing.gap8),
        Padding(
          padding: const .symmetric(horizontal: AppSpacing.screenSide),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              CategoryTitle(
                title: CategoryTitle.textOf(
                  AppLocalizations.of(context),
                  state,
                  languageCode,
                ),
                onSeeAll: state.shown.isEmpty ? null : onSeeAll,
              ),
              DiscoverDeck(
                state: state,
                languageCode: languageCode,
                onOpen: onOpen,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Grows to make room for the kitchens, so the cards below move smoothly
/// (animation 34).
class _KitchenSlot extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    // AnimatedSize throws when its duration is zero, so it is left out when
    // animations are off.
    if (ReducedMotion.isOn(context)) return child;

    return AnimatedSize(
      duration: AppDurations.kitchenRowReveal,
      curve: AppCurves.smoothOut,
      alignment: .topCenter,
      child: child,
    );
  }
}
