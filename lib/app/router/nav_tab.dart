import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_layout.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';

/// One tab of the tab bar: a dark glass circle with a white icon
/// (`docs/DESIGN.md` §1c v3.1).
///
/// The open tab's glass clears and its icon turns ink, so the white circle
/// sliding behind it (`NavActiveCircle`) shows through.
class NavTab extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.isHidden,
    required this.onTap,
    required this.width,
    this.iconKey,
    this.badge,
    super.key,
  });

  final IconData icon;

  /// Read by screen readers. The tab shows no text.
  final String label;
  final bool isActive;

  /// Folded away while search is open: it can't be tapped or read.
  final bool isHidden;
  final VoidCallback onTap;

  /// The circle's width right now, which shrinks while it folds away.
  final double width;

  /// Lets other widgets find the icon, such as the basket that added items
  /// fly to.
  final Key? iconKey;

  /// Sits on the circle's edge at the top right.
  final Widget? badge;

  @override
  Widget build(BuildContext context) {
    final badge = this.badge;

    return IgnorePointer(
      ignoring: isHidden,
      child: ExcludeSemantics(
        excluding: isHidden,
        child: Semantics(
          button: true,
          selected: isActive,
          label: label,
          onTap: onTap,
          excludeSemantics: true,
          child: SizedBox(
            width: width,
            height: NavLayout.circle,
            child: Pressable(
              onTap: onTap,
              pressedScale: NavLayout.lensScale,
              duration: AppDurations.lensPress,
              child: Stack(
                fit: .expand,
                // The badge sticks out a little.
                clipBehavior: .none,
                children: [
                  _TabCircle(icon: icon, isActive: isActive, iconKey: iconKey),
                  if (badge != null)
                    Positioned(
                      top: -NavLayout.badgeOut,
                      right: -NavLayout.badgeOut,
                      child: badge,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The glass circle and its icon, cross-fading between closed and open.
class _TabCircle extends StatelessWidget {
  const new({required this.icon, required this.isActive, this.iconKey});

  final IconData icon;
  final bool isActive;
  final Key? iconKey;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final duration = ReducedMotion.duration(context, AppDurations.navFill);
    final fill = isActive
        ? AppGlass.darkCircle.withValues(alpha: 0)
        : AppGlass.darkCircle;

    return TweenAnimationBuilder<Color?>(
      tween: ColorTween(end: fill),
      duration: duration,
      curve: AppCurves.smoothOut,
      builder: (context, shownFill, content) => GlassSurface(
        borderRadius: AppRadii.pill,
        fill: shownFill,
        tinted: true,
        // The circles sit on the bar's glass, so they don't blur again.
        blurred: false,
        shadows: isActive ? const [] : AppShadows.navCircle,
        child: content!,
      ),
      child: Center(
        child: TweenAnimationBuilder<Color?>(
          tween: ColorTween(end: isActive ? colors.onSurface : colors.surface),
          duration: duration,
          curve: AppCurves.smoothOut,
          builder: (context, color, _) =>
              Icon(icon, key: iconKey, size: NavLayout.tabIcon, color: color),
        ),
      ),
    );
  }
}
