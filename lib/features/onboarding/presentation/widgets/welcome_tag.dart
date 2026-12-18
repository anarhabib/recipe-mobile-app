import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';

/// A small floating glass label next to the Welcome photo, light or dark.
///
/// A pill by default. [isCard] gives it card corners, for two lines of text.
class WelcomeTag extends StatelessWidget {
  const new({
    required this.child,
    this.isDark = false,
    this.isCard = false,
    super.key,
  });

  final Widget child;
  final bool isDark;
  final bool isCard;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return GlassSurface(
      borderRadius: isCard ? AppRadii.listCardSmall : AppRadii.pill,
      // The dark tag is tinted glass: ink that stays dark behind light text.
      fill: isDark
          ? colors.inverseSurface.withValues(alpha: WelcomeLayout.darkTagFill)
          : null,
      tinted: isDark,
      shadows: isDark ? AppShadows.glassTinted : AppShadows.glass,
      child: Padding(
        padding: const .symmetric(
          horizontal: AppSpacing.gap14,
          vertical: AppSpacing.gap10,
        ),
        child: DefaultTextStyle.merge(
          style: TextStyle(
            color: isDark ? colors.onInverseSurface : colors.onSurface,
          ),
          child: child,
        ),
      ),
    );
  }
}
