import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_layout.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/widgets/pressable.dart';

/// One icon-only tab of the glass tab bar (`docs/DESIGN.md` §1c).
///
/// The open tab's icon turns olive, gets a light olive fill, grows a little
/// and shows a dot under it. The capsule behind it belongs to `NavPill`.
class NavTab extends StatelessWidget {
  const new({
    required this.icon,
    required this.filledIcon,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.iconKey,
    super.key,
  });

  final IconData icon;

  /// The filled form of [icon], drawn faintly under it as the open tab's fill.
  final IconData filledIcon;

  /// Read by screen readers. The tab shows no text.
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  /// Lets other widgets find the icon, such as the basket that added items
  /// fly to.
  final Key? iconKey;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final duration = ReducedMotion.duration(context, AppDurations.navSlide);
    final iconColor = isActive ? colors.primary : colors.onSurface;

    return Semantics(
      button: true,
      selected: isActive,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: Pressable(
        onTap: onTap,
        pressedScale: NavLayout.lensScale,
        duration: AppDurations.lensPress,
        child: Column(
          mainAxisAlignment: .center,
          spacing: NavLayout.dotGap,
          children: [
            AnimatedScale(
              scale: isActive ? NavLayout.activeIconScale : 1,
              duration: duration,
              curve: AppCurves.spring,
              child: Stack(
                children: [
                  AnimatedOpacity(
                    opacity: isActive ? NavLayout.activeIconFill : 0,
                    duration: duration,
                    child: Icon(
                      filledIcon,
                      size: NavLayout.tabIcon,
                      color: colors.primary,
                    ),
                  ),
                  TweenAnimationBuilder<Color?>(
                    tween: ColorTween(end: iconColor),
                    duration: duration,
                    curve: AppCurves.smoothOut,
                    builder: (context, color, _) => Icon(
                      icon,
                      key: iconKey,
                      size: NavLayout.tabIcon,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
            AnimatedOpacity(
              opacity: isActive ? 1 : 0,
              duration: duration,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: .circle,
                  color: colors.primary,
                ),
                child: const SizedBox.square(dimension: NavLayout.dot),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
