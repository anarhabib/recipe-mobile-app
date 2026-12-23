import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/l10n/recipe_labels.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/recipe_photo.dart';
import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/widgets/category_chip.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/kitchen_collage.dart';

/// The row of meal categories on Discover. It scrolls sideways.
class CategorySelector extends StatelessWidget {
  const new({
    required this.categories,
    required this.selected,
    required this.coverOf,
    required this.collage,
    required this.onSelected,
    super.key,
  });

  final List<MealCategory> categories;
  final MealCategory selected;

  /// The recipe whose photo stands for a category.
  final Recipe? Function(MealCategory category) coverOf;

  /// The dishes on the world kitchens chip.
  final List<Recipe> collage;
  final ValueChanged<MealCategory> onSelected;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: texts.discoverCategories,
      child: SingleChildScrollView(
        scrollDirection: .horizontal,
        padding: const .symmetric(horizontal: AppSpacing.screenSide),
        child: Row(
          spacing: AppSpacing.gap8,
          children: [
            for (final category in categories)
              CategoryChip(
                label: RecipeLabels.mealCategory(texts, category),
                photo: switch (category) {
                  .pantry => const _IconCover(Icons.kitchen_outlined),
                  .friends => const _IconCover(Icons.group_outlined),
                  .goals => const _IconCover(Icons.track_changes_rounded),
                  .kitchens => KitchenCollage(recipes: collage),
                  _ => _CoverPhoto(recipe: coverOf(category)),
                },
                isSelected: category == selected,
                onTap: () => onSelected(category),
              ),
          ],
        ),
      ),
    );
  }
}

/// An icon in a circle as big as the photos: the pantry's fridge from
/// Profile, or the goals' target.
class _IconCover extends StatelessWidget {
  const new(this.icon);

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: DiscoverLayout.chipPhoto,
      height: DiscoverLayout.chipPhoto,
      decoration: BoxDecoration(
        color: AppPalette.of(context).oliveTint,
        shape: .circle,
      ),
      child: Icon(
        icon,
        size: DiscoverLayout.chipIcon,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}

/// The small round photo of a category's first recipe.
class _CoverPhoto extends StatelessWidget {
  const new({required this.recipe});

  final Recipe? recipe;

  @override
  Widget build(BuildContext context) {
    return RecipePhoto(
      image: recipe?.image,
      fallbackColors: [
        for (final color in recipe?.plateColors ?? const <int>[]) Color(color),
      ],
      size: DiscoverLayout.chipPhoto,
      ringWidth: 0,
      shadows: const [],
    );
  }
}
