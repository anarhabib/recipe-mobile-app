import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/sliding_pill_selector.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/kitchen_chip.dart';

/// The glass row of kitchens on Discover. A light olive pill slides under
/// the picked one (animation 6).
class KitchenSelector extends StatelessWidget {
  const new({
    required this.kitchens,
    required this.selectedIndex,
    required this.languageCode,
    required this.recipeOf,
    required this.onSelected,
    super.key,
  });

  final List<Kitchen> kitchens;
  final int selectedIndex;
  final String languageCode;

  /// The kitchen's tonight recipe, whose photo stands for the kitchen.
  final Recipe? Function(Kitchen kitchen) recipeOf;
  final ValueChanged<Kitchen> onSelected;

  @override
  Widget build(BuildContext context) {
    String labelOf(int index) =>
        kitchens[index].shortName.resolve(languageCode);
    final pillColor = Theme.of(context).colorScheme.primaryContainer
        .withValues(alpha: DiscoverLayout.kitchenPillFill);

    return Padding(
      padding: const .symmetric(horizontal: DiscoverLayout.selectorSide),
      child: GlassSurface(
        borderRadius: AppRadii.card,
        child: Padding(
          padding: const .all(DiscoverLayout.selectorPadding),
          child: SlidingPillSelector(
            itemCount: kitchens.length,
            selectedIndex: selectedIndex,
            onSelected: (index) => onSelected(kitchens[index]),
            labelOf: labelOf,
            pillColor: pillColor,
            pillRadius: AppRadii.listCardLarge,
            duration: AppDurations.kitchenPillSlide,
            itemBuilder: (context, index, isSelected) => KitchenChip(
              label: labelOf(index),
              recipe: recipeOf(kitchens[index]),
              isSelected: isSelected,
            ),
          ),
        ),
      ),
    );
  }
}
