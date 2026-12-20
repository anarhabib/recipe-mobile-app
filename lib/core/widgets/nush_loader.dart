import 'package:flutter/widgets.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/widgets/nush_logo.dart';

/// The app's loading sign (animation 49): the logo's dot becomes three, one
/// after another, and starts again. The logo itself never moves.
///
/// The first new dot takes half a second, so a quick load shows only the
/// logo. With animations off, the three dots are simply there.
class NushLoader extends StatefulWidget {
  const new({
    required this.style,
    required this.color,
    required this.dotColor,
    this.isLoading = true,
    super.key,
  });

  final TextStyle style;
  final Color color;
  final Color dotColor;

  /// When it turns false, the new dots fade out and the logo is left.
  final bool isLoading;

  @override
  State<NushLoader> createState() => _NushLoaderState();
}

class _NushLoaderState extends State<NushLoader>
    with SingleTickerProviderStateMixin {
  late final _loop = AnimationController(
    vsync: this,
    duration: AppDurations.loaderLoop,
  );
  late final Animation<double> _second = _loop.drive(_dot(0.3));
  late final Animation<double> _third = _loop.drive(_dot(0.5));

  /// A dot's strength: it comes at [start], and both leave at the end.
  static Animatable<double> _dot(double start) {
    const comes = 0.15;
    const leaves = 0.15;

    return TweenSequence([
      TweenSequenceItem(tween: ConstantTween(0), weight: start),
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 0,
          end: 1,
        ).chain(CurveTween(curve: AppCurves.smoothOut)),
        weight: comes,
      ),
      TweenSequenceItem(
        tween: ConstantTween(1),
        weight: 1 - start - comes - leaves,
      ),
      TweenSequenceItem(tween: Tween(begin: 1, end: 0), weight: leaves),
    ]);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _follow();
  }

  @override
  void didUpdateWidget(NushLoader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isLoading != widget.isLoading) _follow();
  }

  void _follow() {
    if (!widget.isLoading) {
      _loop.stop();
    } else if (ReducedMotion.isOn(context)) {
      // A moment at which all dots are there.
      _loop.value = 0.75;
    } else if (!_loop.isAnimating) {
      _loop
        ..value = 0
        ..repeat();
    }
  }

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: .none,
      children: [
        NushLogo(
          style: widget.style,
          color: widget.color,
          dotColor: widget.dotColor,
        ),
        // Outside the logo's own box, so the logo stays in the middle.
        Positioned(
          left: 0,
          top: 0,
          child: ExcludeSemantics(
            child: AnimatedOpacity(
              opacity: widget.isLoading ? 1 : 0,
              duration: ReducedMotion.duration(
                context,
                AppDurations.loaderLeave,
              ),
              curve: AppCurves.smoothOut,
              child: AnimatedBuilder(
                animation: _loop,
                builder: (context, _) => _dots(context),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// The logo again, invisible, so the new dots stand exactly behind it.
  Widget _dots(BuildContext context) {
    final dot = widget.dotColor;

    return Text.rich(
      TextSpan(
        text: '${AppLocalizations.of(context).logoWordmark}.',
        children: [
          for (final strength in [_second, _third])
            TextSpan(
              text: '.',
              style: TextStyle(color: dot.withValues(alpha: strength.value)),
            ),
        ],
      ),
      style: widget.style.copyWith(color: dot.withValues(alpha: 0)),
      softWrap: false,
      textScaler: .noScaling,
    );
  }
}
