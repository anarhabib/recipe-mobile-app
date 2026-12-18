import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';

/// An on/off switch whose thumb overshoots, comes back and settles
/// (animation 22 in `docs/DESIGN.md`).
///
/// It is a drawing: the row around it takes the tap and tells screen
/// readers whether it is on.
class BounceSwitch extends StatefulWidget {
  const new({required this.isOn, super.key});

  final bool isOn;

  @override
  State<BounceSwitch> createState() => _BounceSwitchState();
}

class _BounceSwitchState extends State<BounceSwitch>
    with SingleTickerProviderStateMixin {
  static const _width = 56.0;
  static const _height = 32.0;
  static const _thumb = 24.0;
  static const double _inset = (_height - _thumb) / 2;
  static const double _travel = _width - _thumb - 2 * _inset;

  /// How far the thumb goes past its place.
  static const _kick = 6.0;
  static const _offFill = 0.18;
  static const _borderWidth = 1.5;

  late final AnimationController _controller;
  late Animation<double> _shift;

  @override
  void initState() {
    super.initState();
    // Starts finished, with the thumb at rest.
    _controller = AnimationController(
      vsync: this,
      duration: AppDurations.switchBounce,
      value: 1,
    );
    _shift = _bounceTo(isOn: widget.isOn);
  }

  @override
  void didUpdateWidget(BounceSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isOn == widget.isOn) return;

    _shift = _bounceTo(isOn: widget.isOn);
    if (!ReducedMotion.isOn(context)) _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// From the other side: 6 px too far, 3 px back, then into place.
  Animation<double> _bounceTo({required bool isOn}) {
    final from = isOn ? 0.0 : _travel;
    final to = isOn ? _travel : 0.0;
    final kick = isOn ? _kick : -_kick;

    TweenSequenceItem<double> part(double begin, double end, double weight) {
      return TweenSequenceItem(
        tween: Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: AppCurves.switchBounce)),
        weight: weight,
      );
    }

    return TweenSequence([
      part(from, to + kick, 55),
      part(to + kick, to - kick / 2, 20),
      part(to - kick / 2, to, 25),
    ]).animate(_controller);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: ReducedMotion.duration(context, AppDurations.chipSelect),
      curve: AppCurves.smoothOut,
      width: _width,
      height: _height,
      decoration: BoxDecoration(
        color: widget.isOn
            ? colors.primary
            : colors.onSurface.withValues(alpha: _offFill),
        borderRadius: AppRadii.pill,
      ),
      // The pale track alone is hard to see, so it gets a darker outline.
      foregroundDecoration: BoxDecoration(
        borderRadius: AppRadii.pill,
        border: Border.all(
          color: widget.isOn ? colors.primary : colors.onSurfaceVariant,
          width: _borderWidth,
        ),
      ),
      child: AnimatedBuilder(
        animation: _shift,
        builder: (context, thumb) => Stack(
          clipBehavior: .none,
          children: [
            Positioned(
              left: _inset + _shift.value,
              top: _inset,
              child: thumb ?? const SizedBox.shrink(),
            ),
          ],
        ),
        child: const DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.paper,
            shape: .circle,
            boxShadow: AppShadows.small,
          ),
          child: SizedBox.square(dimension: _thumb),
        ),
      ),
    );
  }
}
