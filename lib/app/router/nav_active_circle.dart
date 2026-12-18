import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_layout.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_shadows.dart';

/// The solid white circle behind the open tab's icon (animation 30).
///
/// It slides to the tapped tab with a spring. The first time it shows, it
/// grows from a small circle and fades in.
///
/// It returns a `Positioned`, so it must sit directly in a `Stack`.
class NavActiveCircle extends StatefulWidget {
  const new({required this.index, required this.slot, super.key});

  /// The open tab.
  final int index;

  /// From one tab's left edge to the next one's. It shrinks to 0 while
  /// search is open, when the other tabs fold away.
  final double slot;

  @override
  State<NavActiveCircle> createState() => _NavActiveCircleState();
}

class _NavActiveCircleState extends State<NavActiveCircle>
    with SingleTickerProviderStateMixin {
  // The intro's delay is part of its controller, so no timer is needed.
  late final _intro = AnimationController(
    vsync: this,
    duration: AppDurations.navCircleIntroDelay + AppDurations.navCircleIntro,
  );

  late final CurvedAnimation _grow = CurvedAnimation(
    parent: _intro,
    curve: Interval(_delayShare, 1, curve: AppCurves.spring),
  );
  late final CurvedAnimation _fade = CurvedAnimation(
    parent: _intro,
    curve: Interval(_delayShare, 1, curve: AppCurves.smoothOut),
  );
  late final Animation<double> _scale = Tween<double>(
    begin: NavLayout.introScale,
    end: 1,
  ).animate(_grow);

  static final double _delayShare =
      AppDurations.navCircleIntroDelay.inMicroseconds /
      (AppDurations.navCircleIntroDelay + AppDurations.navCircleIntro)
          .inMicroseconds;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (ReducedMotion.isOn(context)) {
      _intro.value = 1;
    } else if (_intro.isDismissed) {
      _intro.forward();
    }
  }

  @override
  void dispose() {
    _grow.dispose();
    _fade.dispose();
    _intro.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: widget.index.toDouble()),
      duration: ReducedMotion.duration(context, AppDurations.navSlide),
      curve: AppCurves.spring,
      builder: (context, place, circle) =>
          Positioned(left: place * widget.slot, top: 0, child: circle!),
      child: FadeTransition(
        opacity: _fade,
        child: ScaleTransition(
          scale: _scale,
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: .circle,
              color: Theme.of(context).colorScheme.surface,
              boxShadow: AppShadows.navActive,
            ),
            child: const SizedBox.square(dimension: NavLayout.circle),
          ),
        ),
      ),
    );
  }
}
