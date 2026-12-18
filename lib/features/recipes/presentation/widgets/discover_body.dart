import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/providers/discover_state.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_rise.dart';
import 'package:mise/features/recipes/presentation/widgets/kitchen_selector.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_card_stack.dart';
import 'package:mise/features/recipes/presentation/widgets/section_title.dart';

/// Discover below the greeting: the kitchens and tonight's recipe.
///
/// The design's "today so far" card waits for Phase 3, when meals can be
/// logged: until then any number on it would be made up.
class DiscoverBody extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onKitchenSelected,
    required this.onCook,
    super.key,
  });

  final DiscoverState state;
  final String languageCode;
  final ValueChanged<Kitchen> onKitchenSelected;
  final VoidCallback onCook;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final kitchenName = state.selectedKitchen.name.resolve(languageCode);

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        const SizedBox(height: AppSpacing.gap22),
        DiscoverRise(
          delay: AppDurations.discoverKitchensTitleDelay,
          child: _Side(child: SectionTitle(texts.discoverKitchens)),
        ),
        const SizedBox(height: AppSpacing.gap10),
        DiscoverRise(
          delay: AppDurations.discoverKitchensDelay,
          child: KitchenSelector(
            kitchens: state.kitchens,
            selectedIndex: state.selectedIndex,
            languageCode: languageCode,
            recipeOf: (kitchen) => state.recipeFor(kitchen.id),
            onSelected: onKitchenSelected,
          ),
        ),
        const SizedBox(height: AppSpacing.gap22),
        _Side(child: SectionTitle(texts.discoverTonight(kitchenName))),
        const SizedBox(height: AppSpacing.gap14),
        _Side(
          child: _Tonight(
            recipe: state.tonight,
            languageCode: languageCode,
            onCook: onCook,
          ),
        ),
      ],
    );
  }
}

/// Tonight's recipe card, or a short note when the kitchen has none.
class _Tonight extends StatelessWidget {
  const new({
    required this.recipe,
    required this.languageCode,
    required this.onCook,
  });

  final Recipe? recipe;
  final String languageCode;
  final VoidCallback onCook;

  @override
  Widget build(BuildContext context) {
    final recipe = this.recipe;
    if (recipe == null) {
      return Text(
        AppLocalizations.of(context).discoverNoRecipe,
        style: AppTypography.body.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      );
    }

    return RecipeCardStack(
      recipe: recipe,
      languageCode: languageCode,
      onCook: onCook,
    );
  }
}

/// The screen's side padding.
class _Side extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.screenSide),
      child: child,
    );
  }
}
