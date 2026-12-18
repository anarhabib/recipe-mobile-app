import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mise/core/motion/animate_once.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// Fades [child] in while it rises into place, after [delay]. The nutrition
/// card and each ingredient row on Recipe detail use it once.
class RecipeRise extends StatelessWidget {
  const new({required this.child, this.delay = Duration.zero, super.key});

  final Widget child;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    return child
        .animateOnce(context, delay: delay)
        .fadeIn(duration: AppDurations.recipeRise, curve: AppCurves.smoothOut)
        .moveY(
          begin: RecipeDetailLayout.riseDistance,
          end: 0,
          duration: AppDurations.recipeRise,
          curve: AppCurves.smoothOut,
        );
  }
}
