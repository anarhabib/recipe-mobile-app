import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';

/// A text that is crossed out from left to right when [struck] turns on,
/// and uncrossed the other way (animation 21 in `docs/DESIGN.md`).
class StrikeText extends StatelessWidget {
  const new(this.text, {required this.struck, required this.style, super.key});

  final String text;
  final bool struck;
  final TextStyle style;

  static const _lineThickness = 1.5;

  @override
  Widget build(BuildContext context) {
    final ink = style.color ?? Theme.of(context).colorScheme.onSurface;

    // The same text again, invisible except for its line. It wraps exactly
    // like the real one, so names on two lines are crossed out too.
    final line = ExcludeSemantics(
      child: Text(
        text,
        style: style.copyWith(
          color: ink.withValues(alpha: 0),
          decoration: .lineThrough,
          decorationColor: ink,
          decorationThickness: _lineThickness,
        ),
      ),
    );

    return TweenAnimationBuilder<double>(
      tween: Tween(end: struck ? 1 : 0),
      duration: ReducedMotion.duration(context, AppDurations.strikeDraw),
      curve: AppCurves.smoothOut,
      builder: (context, progress, name) => Stack(
        children: [
          ?name,
          if (progress > 0)
            Positioned.fill(
              child: ClipRect(clipper: _LeftPartClipper(progress), child: line),
            ),
        ],
      ),
      child: Text(text, style: style),
    );
  }
}

/// Shows only the left [part] of its child, from 0 to 1.
class _LeftPartClipper extends CustomClipper<Rect> {
  const new(this.part);

  final double part;

  @override
  Rect getClip(Size size) => .fromLTWH(0, 0, size.width * part, size.height);

  @override
  bool shouldReclip(_LeftPartClipper oldClipper) => oldClipper.part != part;
}
