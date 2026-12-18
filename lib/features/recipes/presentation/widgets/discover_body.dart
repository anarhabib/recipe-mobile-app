import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/presentation/providers/discover_state.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_rise.dart';
import 'package:mise/features/recipes/presentation/widgets/kitchen_selector.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_card_stack.dart';
import 'package:mise/features/recipes/presentation/widgets/section_title.dart';
import 'package:mise/features/recipes/presentation/widgets/today_kcal_card.dart';

/// Discover below the search: the kitchens, tonight's recipe and today's
/// calories.
class DiscoverBody extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onKitchenSelected,
    required this.onCook,
    required this.onOpenDiary,
    super.key,
  });

  final DiscoverState state;
  final String languageCode;
  final ValueChanged<Kitchen> onKitchenSelected;
  final VoidCallback onCook;
  final VoidCallback onOpenDiary;

  // Example numbers from the design until the Diary saves meals (Phase 3)
  // and daily goals (Phase 5).
  static const _sampleEaten = 1240;
  static const _sampleGoal = 2100;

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
            colorsOf: (kitchen) => _plateColors(context, kitchen),
            onSelected: onKitchenSelected,
          ),
        ),
        const SizedBox(height: AppSpacing.gap22),
        _Side(child: SectionTitle(texts.discoverTonight(kitchenName))),
        const SizedBox(height: AppSpacing.gap14),
        _Side(child: _tonight(context)),
        const SizedBox(height: AppSpacing.gap16),
        DiscoverRise(
          delay: AppDurations.discoverTodayDelay,
          child: _Side(
            child: TodayKcalCard(
              eaten: _sampleEaten,
              goal: _sampleGoal,
              onTap: onOpenDiary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _tonight(BuildContext context) {
    final recipe = state.tonight;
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

  /// A kitchen's small plate takes three colors of its tonight's recipe,
  /// as in the design.
  List<Color> _plateColors(BuildContext context, Kitchen kitchen) {
    final colors = state.recipeFor(kitchen.id)?.plateColors ?? const [];
    if (colors.length < 4) {
      final palette = AppPalette.of(context);

      return [palette.track, palette.oliveLight, palette.saffron];
    }

    return [Color(colors[0]), Color(colors[1]), Color(colors[3])];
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
