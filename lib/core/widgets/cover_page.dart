import 'package:flutter/physics.dart';
import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_radii.dart';

/// A page with a cross that covers the one below, such as How to make. It
/// slides up, and a `PullDownToClose` on it lets a finger pull it away.
class CoverPage<T> extends Page<T> {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Route<T> createRoute(BuildContext context) => CoverRoute<T>(this);
}

/// The route of a [CoverPage]. Its animation is the page's place: 1 covers
/// the screen and 0 is below it.
class CoverRoute<T> extends PageRoute<T> {
  new(CoverPage<T> page) : super(settings: page, fullscreenDialog: true);

  /// Let go below this share of the screen, the page closes.
  static const _closeShare = 0.25;

  /// A flick faster than this (screens per second) decides by itself.
  static const _flick = 0.8;

  /// At 0 the route would count as gone while the finger still holds it.
  static const _lowest = 0.01;

  /// The finger's speed when it let go, in screens per second downwards.
  double _speed = 0;

  CoverPage<T> get _page => settings as CoverPage<T>;

  @override
  Duration get transitionDuration {
    final context = navigator?.context;
    if (context == null) return AppDurations.cover;

    return ReducedMotion.duration(context, AppDurations.cover);
  }

  @override
  bool get maintainState => true;

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  /// Moves the page down by [share] of the screen, under the finger.
  void pull(double share) {
    final controller = this.controller;
    if (controller == null || !isCurrent) return;

    controller.value = (controller.value - share).clamp(_lowest, 1);
  }

  /// The finger let go at [speed]. Returns whether the page should close;
  /// if not, it slides back up.
  bool release(double speed) {
    final controller = this.controller;
    if (controller == null || !isCurrent || controller.value == 1) {
      return false;
    }

    final closes = speed.abs() > _flick
        ? speed > 0
        : controller.value < 1 - _closeShare;
    _speed = speed;
    if (closes) return true;

    final back = createSimulation(forward: true);
    if (back == null) {
      controller.value = 1;
    } else {
      controller.animateWith(back);
    }

    return false;
  }

  /// A spring without a bounce, which goes on at the finger's speed.
  @override
  Simulation? createSimulation({required bool forward}) {
    final speed = _speed;
    _speed = 0;
    if (transitionDuration == Duration.zero) return null;

    return SpringSimulation(
      SpringDescription.withDurationAndBounce(duration: transitionDuration),
      controller?.value ?? 0,
      forward ? 1 : 0,
      -speed,
      snapToEnd: true,
    );
  }

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return Semantics(
      scopesRoute: true,
      explicitChildNodes: true,
      child: _page.child,
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return SlideTransition(
      position: animation.drive(
        Tween(begin: const Offset(0, 1), end: Offset.zero),
      ),
      // Round at the top while it moves, like a sheet.
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, child) => ClipRRect(
          borderRadius: AppRadii.sheet,
          clipBehavior: animation.isCompleted ? .none : .antiAlias,
          child: child,
        ),
        child: child,
      ),
    );
  }
}
