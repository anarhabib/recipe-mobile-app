import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// A second row of small choices, such as the world kitchens. It rises in
/// when it first appears (animation 34) and scrolls sideways.
class ChoiceRow extends StatelessWidget {
  const new({required this.label, required this.children, super.key});

  /// What the choices are, for screen readers.
  final String label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: ReducedMotion.duration(context, AppDurations.kitchenRowReveal),
      curve: AppCurves.smoothOut,
      builder: (context, shown, row) => Opacity(
        opacity: shown,
        child: Transform.translate(
          offset: Offset(0, DiscoverLayout.riseDistance * (1 - shown)),
          child: row,
        ),
      ),
      child: Semantics(
        container: true,
        explicitChildNodes: true,
        label: label,
        child: SingleChildScrollView(
          scrollDirection: .horizontal,
          padding: const .symmetric(horizontal: AppSpacing.screenSide),
          child: Row(spacing: AppSpacing.gap6, children: children),
        ),
      ),
    );
  }
}
