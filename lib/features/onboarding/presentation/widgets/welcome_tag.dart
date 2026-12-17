import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';

/// A small floating label next to the Welcome plate, light or dark.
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

    return DecoratedBox(
      decoration: BoxDecoration(
        color: isDark ? colors.inverseSurface : colors.surface,
        borderRadius: isCard ? AppRadii.listCardSmall : AppRadii.pill,
        // A light shadow would not show under the dark tag.
        boxShadow: isDark ? null : AppShadows.soft,
      ),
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
