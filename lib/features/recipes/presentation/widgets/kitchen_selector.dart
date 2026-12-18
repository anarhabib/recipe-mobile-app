import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/widgets/sliding_pill_selector.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/kitchen_chip.dart';

/// The row of kitchens on Discover. A light olive pill slides under the
/// picked one (animation 6).
class KitchenSelector extends StatelessWidget {
  const new({
    required this.kitchens,
    required this.selectedIndex,
    required this.languageCode,
    required this.colorsOf,
    required this.onSelected,
    super.key,
  });

  final List<Kitchen> kitchens;
  final int selectedIndex;
  final String languageCode;

  /// The three colors of a kitchen's small plate.
  final List<Color> Function(Kitchen kitchen) colorsOf;
  final ValueChanged<Kitchen> onSelected;

  @override
  Widget build(BuildContext context) {
    String labelOf(int index) =>
        kitchens[index].shortName.resolve(languageCode);

    return Padding(
      padding: const .symmetric(horizontal: DiscoverLayout.selectorSide),
      child: SlidingPillSelector(
        itemCount: kitchens.length,
        selectedIndex: selectedIndex,
        onSelected: (index) => onSelected(kitchens[index]),
        labelOf: labelOf,
        pillColor: Theme.of(context).colorScheme.primaryContainer,
        pillRadius: AppRadii.card,
        duration: AppDurations.kitchenPillSlide,
        itemBuilder: (context, index, isSelected) => KitchenChip(
          label: labelOf(index),
          colors: colorsOf(kitchens[index]),
          isSelected: isSelected,
        ),
      ),
    );
  }
}
