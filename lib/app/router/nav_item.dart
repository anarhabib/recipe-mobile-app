import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/animate_once.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/pressable.dart';

/// One tab of the nav: a round icon, which widens to show its label when the
/// tab is open. The olive pill behind it belongs to `NavPill`.
class NavItem extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.width,
    required this.onTap,
    this.iconKey,
    super.key,
  });

  final IconData icon;
  final String label;
  final bool isActive;

  /// [AppSpacing.navItem] when closed, [openWidth] when open.
  final double width;
  final VoidCallback onTap;

  /// Lets other widgets find the icon, such as the basket that added items
  /// fly to.
  final Key? iconKey;

  // Centers the icon in a closed, round item.
  static const double _iconInset =
      (AppSpacing.navItem - AppSpacing.navIcon) / 2;

  /// How wide an open item with [label] is. The pill needs it before the
  /// item is laid out, so it measures the label itself.
  static double openWidth(BuildContext context, String label) {
    final painter = TextPainter(
      text: TextSpan(text: label, style: _labelStyle(context)),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final labelWidth = painter.width;
    painter.dispose();

    return _iconInset +
        AppSpacing.navIcon +
        AppSpacing.gap8 +
        labelWidth +
        AppSpacing.gap16;
  }

  static TextStyle? _labelStyle(BuildContext context) {
    return Theme.of(context).textTheme.labelLarge;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final duration = ReducedMotion.duration(context, AppDurations.navSlide);
    final contentColor = isActive
        ? colors.onPrimaryContainer
        : colors.onInverseSurface;

    return Semantics(
      button: true,
      selected: isActive,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: Pressable(
        onTap: onTap,
        child: AnimatedContainer(
          duration: duration,
          curve: AppCurves.spring,
          width: width,
          height: AppSpacing.navItem,
          // While the width changes, the content may be wider than the item.
          child: ClipRect(
            child: OverflowBox(
              alignment: .centerLeft,
              maxWidth: double.infinity,
              child: Padding(
                padding: const .only(left: _iconInset),
                child: Row(
                  mainAxisSize: .min,
                  spacing: AppSpacing.gap8,
                  children: [
                    TweenAnimationBuilder<Color?>(
                      tween: ColorTween(end: contentColor),
                      duration: duration,
                      curve: AppCurves.smoothOut,
                      builder: (context, color, _) => Icon(
                        icon,
                        key: iconKey,
                        size: AppSpacing.navIcon,
                        color: color,
                      ),
                    ),
                    if (isActive)
                      Text(
                            label,
                            style: _labelStyle(context)
                                ?.copyWith(color: contentColor),
                          )
                          .animateOnce(context)
                          .fadeIn(
                            duration: duration,
                            curve: AppCurves.smoothOut,
                          ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
