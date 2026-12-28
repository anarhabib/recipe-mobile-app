import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/widgets/section_picture.dart';

/// One kitchen in the list of all: its round photo, its name and how many
/// recipes it has. The open one has a tick.
class KitchenListRow extends StatelessWidget {
  const new({
    required this.name,
    required this.count,
    required this.cover,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  static const _pictureSize = 44.0;

  final String name;

  /// How many recipes, as text.
  final String count;
  final Recipe? cover;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      selected: isSelected,
      child: Pressable(
        onTap: onTap,
        child: Padding(
          padding: const .symmetric(vertical: AppSpacing.gap6),
          child: Row(
            spacing: AppSpacing.gap12,
            children: [
              SectionPicture(
                category: .kitchens,
                cover: cover,
                size: _pictureSize,
              ),
              Expanded(child: Text(name, style: AppTypography.labelStrong)),
              Text(
                count,
                style: AppTypography.captionStrong.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              // Keeps its place, so the counts stay in one line.
              Visibility.maintain(
                visible: isSelected,
                child: Icon(Icons.check_rounded, color: colors.onSurface),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
