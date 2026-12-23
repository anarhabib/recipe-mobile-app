import 'package:material_ui/material_ui.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_typography.dart';

/// A small number on a corner of an icon, such as how many things are in
/// the basket. Zero shows nothing.
///
/// When [count] goes up, the old number stays until the dot that flies to
/// the basket lands, and then the new one grows in (animation 10).
///
/// It is a drawing: the button around it says the number to screen readers.
class CountBadge extends StatefulWidget {
  const new({required this.count, super.key});

  final int count;

  @override
  State<CountBadge> createState() => _CountBadgeState();
}

class _CountBadgeState extends State<CountBadge>
    with SingleTickerProviderStateMixin {
  static const _size = 20.0;
  static const _sidePadding = 5.0;

  /// A number that was there already grows from this size, not from nothing.
  static const _popFrom = 0.8;

  static const Duration _wait = AppDurations.badgePopDelay;
  static final Duration _total = _wait + AppDurations.badgePop;
  static final double _landed = _wait.inMilliseconds / _total.inMilliseconds;

  late final AnimationController _pop;
  var _oldCount = 0;

  @override
  void initState() {
    super.initState();
    // Starts finished: a badge that was there before doesn't pop.
    _pop = AnimationController(vsync: this, duration: _total, value: 1);
  }

  @override
  void didUpdateWidget(CountBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.count == oldWidget.count) return;

    if (widget.count < oldWidget.count || ReducedMotion.isOn(context)) {
      _pop.value = 1;

      return;
    }

    _oldCount = oldWidget.count;
    _pop.forward(from: 0);
  }

  @override
  void dispose() {
    _pop.dispose();
    super.dispose();
  }

  /// The number shown right now, and its size from 0 to 1.
  ({int count, double scale}) _frameAt(double time) {
    if (time < _landed) return (count: _oldCount, scale: 1);

    final isNew = _oldCount == 0;
    final curve = isNew ? AppCurves.softSpring : AppCurves.tapSpring;
    final progress = curve.transform((time - _landed) / (1 - _landed));
    final from = isNew ? 0.0 : _popFrom;

    return (count: widget.count, scale: from + (1 - from) * progress);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pop,
      builder: (context, _) {
        final (:count, :scale) = _frameAt(_pop.value);
        if (count <= 0) return const SizedBox.shrink();

        return ExcludeSemantics(
          child: Transform.scale(
            scale: scale,
            child: Container(
              height: _size,
              constraints: const BoxConstraints(minWidth: _size),
              padding: const .symmetric(horizontal: _sidePadding),
              decoration: BoxDecoration(
                color: AppPalette.of(context).saffron,
                borderRadius: AppRadii.pill,
              ),
              child: Center(
                widthFactor: 1,
                child: Text(
                  '$count',
                  // The badge is part of the icon, so it keeps its size
                  // when the phone's text is bigger.
                  textScaler: .noScaling,
                  style: AppTypography.badge.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
