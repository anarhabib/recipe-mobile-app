import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/nutrition/presentation/widgets/own_meal_layout.dart';

/// One way to add a meal on the Add sheet: an icon on a tint, a title, a
/// line under it and an arrow.
class AddChoiceRow extends StatelessWidget {
  const new({
    required this.icon,
    required this.title,
    required this.text,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      child: Container(
        padding: const .fromLTRB(
          OwnMealLayout.rowInset,
          OwnMealLayout.rowInset,
          OwnMealLayout.rowEnd,
          OwnMealLayout.rowInset,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: OwnMealLayout.rowRadius,
        ),
        child: Row(
          spacing: AppSpacing.gap12,
          children: [
            Container(
              width: OwnMealLayout.tile,
              height: OwnMealLayout.tile,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: OwnMealLayout.tileRadius,
              ),
              child: Icon(icon, color: colors.primary),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(title, style: AppTypography.labelStrong),
                  Text(
                    text,
                    style: AppTypography.caption.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: OwnMealLayout.chevron,
              color: colors.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
