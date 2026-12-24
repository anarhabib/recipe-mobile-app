import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// The warnings about allergens and unwanted food, one under the other.
/// Takes no room without any.
class FoodNote extends StatelessWidget {
  const new({required this.warnings, super.key});

  final List<String> warnings;

  @override
  Widget build(BuildContext context) {
    if (warnings.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const .only(top: AppSpacing.gap10),
      child: Row(
        crossAxisAlignment: .start,
        spacing: AppSpacing.gap8,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            size: RecipeDetailLayout.noteIcon,
            color: AppPalette.of(context).tomato,
          ),
          Expanded(
            child: Text(
              warnings.join('\n'),
              style: AppTypography.captionStrong,
            ),
          ),
        ],
      ),
    );
  }
}
