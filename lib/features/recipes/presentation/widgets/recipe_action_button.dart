import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_shadows.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// A 56 px tinted glass pill with an icon and a label, at the bottom of
/// Recipe detail. Long labels wrap onto a second line.
///
/// Without [onTap] it is shown, but does nothing and is not announced as a
/// button.
class RecipeActionButton extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.fill,
    required this.contentColor,
    this.onTap,
    this.border,
    this.tinted = true,
    super.key,
  });

  final IconData icon;
  final String label;

  /// The tint with its opacity.
  final Color fill;
  final Color contentColor;
  final VoidCallback? onTap;

  /// A solid outline, for the "in your basket" form.
  final Color? border;

  /// Tinted glass keeps its color; plain light glass doesn't.
  final bool tinted;

  @override
  Widget build(BuildContext context) {
    final border = this.border;
    final pill = GlassSurface(
      borderRadius: AppRadii.pill,
      fill: fill,
      tinted: tinted && border == null,
      // It sits on the glass footer, which already blurs.
      blurred: false,
      shadows: border == null ? AppShadows.glassTinted : const [],
      child: Container(
        height: AppSpacing.ctaHeight,
        padding: const .symmetric(horizontal: AppSpacing.gap14),
        decoration: border == null
            ? null
            : BoxDecoration(
                borderRadius: AppRadii.pill,
                border: Border.all(
                  color: border,
                  width: RecipeDetailLayout.inBasketBorder,
                ),
              ),
        child: Row(
          mainAxisAlignment: .center,
          spacing: AppSpacing.gap6,
          children: [
            Icon(
              icon,
              size: RecipeDetailLayout.buttonIcon,
              color: contentColor,
            ),
            Flexible(
              child: Text(
                label,
                textAlign: .center,
                maxLines: 2,
                overflow: .ellipsis,
                style: AppTypography.labelStrong.copyWith(color: contentColor),
              ),
            ),
          ],
        ),
      ),
    );
    final onTap = this.onTap;

    if (onTap == null) return pill;

    return Pressable(onTap: onTap, child: pill);
  }
}
