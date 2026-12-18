import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_layout.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';

/// The tinted capsule behind the open tab (animation 30).
///
/// It slides to the tapped tab with a spring and squashes a little on the
/// way. The first time it shows, it grows out of a thin tall shape.
///
/// It returns an `AnimatedPositioned`, so it must be a direct child of a
/// `Stack`.
class NavCapsule extends StatefulWidget {
  const new({required this.index, required this.slotWidth, super.key});

  /// The open tab.
  final int index;

  /// The width of one tab.
  final double slotWidth;

  @override
  State<NavCapsule> createState() => _NavCapsuleState();
}

class _NavCapsuleState extends State<NavCapsule> with TickerProviderStateMixin {
  // The intro's delay is part of its controller, so no timer is needed.
  late final _intro = AnimationController(
    vsync: this,
    duration: AppDurations.navCapsuleIntroDelay + AppDurations.navCapsuleIntro,
  );
  late final _squash = AnimationController(
    vsync: this,
    duration: AppDurations.navSlide,
  );

  late final CurvedAnimation _introGrow = CurvedAnimation(
    parent: _intro,
    curve: Interval(_introDelayShare, 1, curve: AppCurves.spring),
  );
  late final CurvedAnimation _introFade = CurvedAnimation(
    parent: _intro,
    curve: Interval(_introDelayShare, 1, curve: AppCurves.smoothOut),
  );

  // TweenSequence breaks with curves that go above 1, so the squash uses a
  // plain ease.
  late final CurvedAnimation _squashEase = CurvedAnimation(
    parent: _squash,
    curve: Curves.easeInOut,
  );

  static final double _introDelayShare =
      AppDurations.navCapsuleIntroDelay.inMicroseconds /
      (AppDurations.navCapsuleIntroDelay + AppDurations.navCapsuleIntro)
          .inMicroseconds;

  static final _squashX = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1, end: 1.15), weight: 1),
    TweenSequenceItem(tween: Tween(begin: 1.15, end: 1), weight: 1),
  ]);
  static final _squashY = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1, end: 0.9), weight: 1),
    TweenSequenceItem(tween: Tween(begin: 0.9, end: 1), weight: 1),
  ]);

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
  void didUpdateWidget(NavCapsule oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.index != widget.index && !ReducedMotion.isOn(context)) {
      _squash.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _introGrow.dispose();
    _introFade.dispose();
    _squashEase.dispose();
    _intro.dispose();
    _squash.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return AnimatedPositioned(
      duration: ReducedMotion.duration(context, AppDurations.navSlide),
      curve: AppCurves.spring,
      left: NavLayout.capsuleInsetX + widget.index * widget.slotWidth,
      top: NavLayout.capsuleInsetY,
      bottom: NavLayout.capsuleInsetY,
      width: widget.slotWidth,
      child: AnimatedBuilder(
        animation: Listenable.merge([_intro, _squash]),
        builder: (context, child) {
          final grow = _introGrow.value;
          final scaleX = (0.35 + 0.65 * grow) * _squashX.evaluate(_squashEase);
          final scaleY = (1.25 - 0.25 * grow) * _squashY.evaluate(_squashEase);

          return Opacity(
            opacity: _introFade.value.clamp(0, 1),
            child: Transform(
              alignment: .center,
              transform: Matrix4.diagonal3Values(scaleX, scaleY, 1),
              child: child,
            ),
          );
        },
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.primaryContainer.withValues(
              alpha: NavLayout.capsuleFill,
            ),
            borderRadius: const .all(.circular(NavLayout.capsuleRadius)),
            border: Border(
              top: BorderSide(
                color: colors.surface.withValues(
                  alpha: NavLayout.capsuleHighlight,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
