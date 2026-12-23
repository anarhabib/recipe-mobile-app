import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/nav_layout.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_shadows.dart';

/// The solid white circle behind the open tab's icon (animation 30). It
/// slides to the tapped tab.
///
/// It returns a `Positioned`, so it must sit directly in a `Stack`.
class NavActiveCircle extends StatelessWidget {
  const new({
    required this.index,
    required this.slot,
    this.axis = .horizontal,
    super.key,
  });

  /// The open tab.
  final int index;

  /// From one tab's start to the next one's. It shrinks to 0 while
  /// search is open, when the other tabs fold away.
  final double slot;

  /// Vertical in the tab bar at the left of a wide screen.
  final Axis axis;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: index.toDouble()),
      duration: ReducedMotion.duration(context, AppDurations.navSlide),
      curve: AppCurves.softSpring,
      builder: (context, place, circle) => Positioned(
        left: axis == .horizontal ? place * slot : 0,
        top: axis == .vertical ? place * slot : 0,
        child: circle ?? const SizedBox.shrink(),
      ),
      child: const DecoratedBox(
        decoration: BoxDecoration(
          shape: .circle,
          color: AppColors.onDark,
          boxShadow: AppShadows.navActive,
        ),
        child: SizedBox.square(dimension: NavLayout.circle),
      ),
    );
  }
}
