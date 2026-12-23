import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// A nutrient's name and grams over a thin bar that fills to [share] of a
/// day's need, after [delay] (animation 13).
class MacroBar extends StatelessWidget {
  const new({
    required this.name,
    required this.grams,
    required this.share,
    required this.color,
    required this.delay,
    super.key,
  });

  final String name;
  final int grams;

  /// From 0 to 1.
  final double share;
  final Color color;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    final total = ReducedMotion.duration(
      context,
      delay + AppDurations.macroBar,
    );
    // The delay is the start of one longer animation, so no timer is needed.
    final delayShare = total == Duration.zero
        ? 0.0
        : delay.inMicroseconds / total.inMicroseconds;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: RecipeDetailLayout.barLabelGap,
      children: [
        Row(
          children: [
            Expanded(child: Text(name, style: AppTypography.captionSmall)),
            Text(
              AppLocalizations.of(context).gramsShort(grams),
              style: AppTypography.captionSmallStrong,
            ),
          ],
        ),
        ClipRRect(
          borderRadius: AppRadii.pill,
          child: ColoredBox(
            color: AppPalette.of(context).track,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: share),
              duration: total,
              curve: Interval(delayShare, 1, curve: AppCurves.smoothOut),
              builder: (context, filled, _) => FractionallySizedBox(
                alignment: .centerLeft,
                widthFactor: filled,
                child: ColoredBox(
                  color: color,
                  child: const SizedBox(height: RecipeDetailLayout.barHeight),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
