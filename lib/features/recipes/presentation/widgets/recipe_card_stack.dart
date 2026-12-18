import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/widgets/card_swap.dart';
import 'package:mise/features/recipes/presentation/widgets/card_tilt.dart';
import 'package:mise/features/recipes/presentation/widgets/cook_this_button.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/quick_add_button.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_hero_card.dart';

/// Tonight's recipe on Discover: the olive card over a light one, with Cook
/// this and + hanging below. The whole stack tilts toward the finger, and
/// the cards slide in when the recipe changes.
class RecipeCardStack extends StatelessWidget {
  const new({
    required this.recipe,
    required this.languageCode,
    required this.onCook,
    super.key,
  });

  final Recipe recipe;
  final String languageCode;
  final VoidCallback onCook;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: DiscoverLayout.stackHeight,
      child: CardTilt(
        child: Stack(
          clipBehavior: .none,
          children: [
            Positioned.fill(
              child: CardSwap(
                swapKey: recipe.id,
                back: const _BackCard(),
                front: RecipeHeroCard(
                  recipe: recipe,
                  languageCode: languageCode,
                ),
              ),
            ),
            Positioned(
              left: DiscoverLayout.cardPadding,
              bottom: 0,
              child: Row(
                spacing: AppSpacing.gap10,
                children: [
                  CookThisButton(onTap: onCook),
                  const QuickAddButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The light olive card peeking out behind the recipe card, turned 5°.
class _BackCard extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: DiscoverLayout.backCardAngle,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: AppRadii.card,
        ),
      ),
    );
  }
}
