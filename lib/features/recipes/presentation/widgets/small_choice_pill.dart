import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/recipes/presentation/widgets/choice_pill.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// A small pill with only a name, for the choices in a `ChoiceRow`.
class SmallChoicePill extends StatelessWidget {
  const new({
    required this.name,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String name;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoicePill(
      label: name,
      isSelected: isSelected,
      onTap: onTap,
      height: DiscoverLayout.kitchenChipHeight,
      padding: const .symmetric(horizontal: DiscoverLayout.kitchenChipSide),
      textStyle: AppTypography.captionStrong,
      child: Center(widthFactor: 1, heightFactor: 1, child: Text(name)),
    );
  }
}
