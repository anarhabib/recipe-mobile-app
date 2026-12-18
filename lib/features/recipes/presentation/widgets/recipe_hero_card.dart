import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/food_plate.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/like_button.dart';

/// The olive card with tonight's recipe: its plate, protein and carbs, a
/// heart, and the time, calories and title.
class RecipeHeroCard extends StatelessWidget {
  const new({required this.recipe, required this.languageCode, super.key});

  final Recipe recipe;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final nutrition = NutritionCalculator.perServing(recipe);

    return ClipRRect(
      borderRadius: AppRadii.card,
      child: ColoredBox(
        color: colors.primary,
        child: DefaultTextStyle.merge(
          style: TextStyle(color: colors.onPrimary),
          child: Stack(
            children: [
              Positioned(
                right: DiscoverLayout.plateRight,
                top: DiscoverLayout.plateTop,
                child: _Plate(colors: recipe.plateColors),
              ),
              Positioned(
                left: DiscoverLayout.cardPadding,
                top: DiscoverLayout.cardPadding,
                child: _Macros(
                  protein: nutrition.protein.round(),
                  carbs: nutrition.carbs.round(),
                ),
              ),
              const Positioned(
                right: DiscoverLayout.likeInset,
                top: DiscoverLayout.likeInset,
                child: LikeButton(),
              ),
              Positioned(
                left: DiscoverLayout.cardPadding,
                right: DiscoverLayout.titleRight,
                bottom: DiscoverLayout.titleBottom,
                child: _TitleBlock(
                  meta: AppLocalizations.of(context).discoverRecipeMeta(
                    recipe.timeMinutes,
                    nutrition.calories.round(),
                  ),
                  title: recipe.title.resolve(languageCode),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The turning plate, half hidden by the card's right edge.
class _Plate extends StatelessWidget {
  const new({required this.colors});

  final List<int> colors;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        shape: .circle,
        boxShadow: AppShadows.plateOnCard,
      ),
      child: FoodPlate(
        size: DiscoverLayout.plateSize,
        colors: [for (final color in colors) Color(color)],
      ),
    );
  }
}

/// Protein and carbs per serving, in grams.
class _Macros extends StatelessWidget {
  const new({required this.protein, required this.carbs});

  final int protein;
  final int carbs;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .start,
      spacing: DiscoverLayout.macroGap,
      children: [
        _Macro(amount: texts.gramsShort(protein), name: texts.macroProtein),
        _Macro(amount: texts.gramsShort(carbs), name: texts.macroCarbs),
      ],
    );
  }
}

class _Macro extends StatelessWidget {
  const new({required this.amount, required this.name});

  final String amount;
  final String name;

  @override
  Widget build(BuildContext context) {
    final color = DefaultTextStyle.of(context).style.color;

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: amount, style: AppTypography.titleSmall),
          const TextSpan(text: ' '),
          TextSpan(
            text: name,
            style: AppTypography.caption.copyWith(
              color: color?.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}

/// Time and calories above the recipe's title.
class _TitleBlock extends StatelessWidget {
  const new({required this.meta, required this.title});

  final String meta;
  final String title;

  @override
  Widget build(BuildContext context) {
    final color = DefaultTextStyle.of(context).style.color;

    return Column(
      crossAxisAlignment: .start,
      spacing: DiscoverLayout.metaGap,
      children: [
        Text(
          meta,
          style: AppTypography.captionSmall.copyWith(
            color: color?.withValues(alpha: 0.8),
          ),
        ),
        Text(title, maxLines: 3, style: AppTypography.cardTitle),
      ],
    );
  }
}
