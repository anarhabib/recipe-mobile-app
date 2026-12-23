import 'package:material_ui/material_ui.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';

/// Fades the tab bar's contents during the search morph (animation 33).
///
/// Incoming content waits [AppDurations.searchFadeDelay], then fades in over
/// [AppDurations.searchFade]. Outgoing content is gone within the delay, so
/// the two never mix. Hidden content can't be tapped and screen readers skip
/// it.
class NavFade extends StatelessWidget {
  const new({required this.visible, required this.child, super.key});

  final bool visible;
  final Widget child;

  static final Duration _total =
      AppDurations.searchFadeDelay + AppDurations.searchFade;
  static final double _delayShare =
      AppDurations.searchFadeDelay.inMicroseconds / _total.inMicroseconds;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !visible,
      child: ExcludeSemantics(
        excluding: !visible,
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: ReducedMotion.duration(context, _total),
          curve: visible
              ? Interval(_delayShare, 1, curve: AppCurves.smoothOut)
              : Interval(0, _delayShare),
          child: child,
        ),
      ),
    );
  }
}
