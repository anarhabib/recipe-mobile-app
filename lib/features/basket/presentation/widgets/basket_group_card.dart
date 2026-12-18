import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/l10n/recipe_labels.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/dish_photo.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/basket/domain/entities/basket_group.dart';
import 'package:mise/features/basket/domain/entities/basket_item.dart';
import 'package:mise/features/basket/presentation/widgets/basket_item_row.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// One recipe's glass card with everything to buy for it.
class BasketGroupCard extends StatelessWidget {
  const new({
    required this.group,
    required this.languageCode,
    required this.onItemTap,
    super.key,
  });

  final BasketGroup group;
  final String languageCode;

  final ValueChanged<BasketItem> onItemTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final surface = Theme.of(context).colorScheme.surface;

    return GlassSurface(
      borderRadius: BasketLayout.groupRadius,
      fill: surface.withValues(alpha: AppGlass.meshCardFill),
      // No blur: on the smooth gradient it is invisible and slow.
      blurred: false,
      child: Padding(
        padding: const .all(BasketLayout.groupInset),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            _GroupTitle(
              recipe: group.recipe,
              title: group.recipe.title.resolve(languageCode),
              servings: texts.basketServings(group.servings),
            ),
            const SizedBox(height: AppSpacing.gap8),
            for (final item in group.items)
              BasketItemRow(
                name: item.ingredient.name.resolve(languageCode),
                amount: RecipeLabels.amount(
                  texts,
                  item.ingredient.unit,
                  item.amount,
                ),
                isBought: item.isBought,
                onTap: () => onItemTap(item),
              ),
          ],
        ),
      ),
    );
  }
}

/// The dish's round photo, its name and the servings.
class _GroupTitle extends StatelessWidget {
  const new({
    required this.recipe,
    required this.title,
    required this.servings,
  });

  final Recipe recipe;
  final String title;
  final String servings;

  // Photos are wider than tall, so more than the circle's own width is
  // decoded to stay sharp.
  static const _photoShape = 1.5;

  @override
  Widget build(BuildContext context) {
    const size = BasketLayout.photo;
    final pixels = size * _photoShape * MediaQuery.devicePixelRatioOf(context);

    return Row(
      spacing: AppSpacing.gap10,
      children: [
        ClipOval(
          child: SizedBox.square(
            dimension: size,
            child: DishPhoto(recipe: recipe, decodeWidth: pixels.round()),
          ),
        ),
        Expanded(
          child: Semantics(
            header: true,
            child: Text(title, style: AppTypography.titleSmall),
          ),
        ),
        Text(
          servings,
          style: AppTypography.captionSmall.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
