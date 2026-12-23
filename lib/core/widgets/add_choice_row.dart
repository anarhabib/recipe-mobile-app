import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/plus_mark.dart';
import 'package:nush/core/widgets/pressable.dart';

/// One way to add something, such as a meal on the Diary's Add sheet: an
/// icon on a tint, a title, a line under it and an arrow.
class AddChoiceRow extends StatelessWidget {
  const new({
    required this.icon,
    required this.title,
    required this.text,
    required this.onTap,
    this.isPlus = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String text;
  final VoidCallback onTap;

  /// Whether the Plus mark stands next to the title.
  final bool isPlus;

  // The tile sits the same distance from three edges.
  static const _inset = 8.0;
  static const _end = 14.0;
  static const _tile = 44.0;
  static const _chevron = 20.0;
  static final BorderRadius _radius = AppRadii.concentric(
    AppRadii.tile,
    _inset,
  );

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      child: Container(
        padding: const .fromLTRB(_inset, _inset, _end, _inset),
        decoration: BoxDecoration(color: colors.surface, borderRadius: _radius),
        child: Row(
          spacing: AppSpacing.gap12,
          children: [
            Container(
              width: _tile,
              height: _tile,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: AppRadii.tile,
              ),
              child: Icon(icon, color: colors.primary),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Wrap(
                    spacing: AppSpacing.gap8,
                    crossAxisAlignment: .center,
                    children: [
                      Text(title, style: AppTypography.labelStrong),
                      if (isPlus) const PlusMark(),
                    ],
                  ),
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
              size: _chevron,
              color: colors.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
