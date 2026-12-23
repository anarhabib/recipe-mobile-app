import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/recipes/presentation/widgets/choice_pill.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_layout.dart';

/// One meal category: a small round photo and its name.
class CategoryChip extends StatelessWidget {
  const new({
    required this.label,
    required this.photo,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String label;

  /// A round picture, [DiscoverLayout.chipPhoto] wide.
  final Widget photo;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoicePill(
      label: label,
      isSelected: isSelected,
      onTap: onTap,
      height: DiscoverLayout.chipHeight,
      padding: const .only(
        left: DiscoverLayout.chipStart,
        right: DiscoverLayout.chipEnd,
      ),
      textStyle: AppTypography.labelStrong,
      child: Row(
        mainAxisSize: .min,
        spacing: AppSpacing.gap8,
        children: [photo, Text(label)],
      ),
    );
  }
}
