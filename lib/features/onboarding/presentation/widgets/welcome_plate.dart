import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mise/core/motion/animate_once.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/widgets/recipe_photo.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// The big Welcome photo. It drops in, growing into place (animation 2).
/// Real photos don't spin.
///
/// [recipe] is null while it loads, and the drawn stand-in shows.
class WelcomePlate extends StatelessWidget {
  const new({required this.recipe, super.key});

  final Recipe? recipe;

  @override
  Widget build(BuildContext context) {
    const drop = AppDurations.plateDrop;

    return RecipePhoto(
          image: recipe?.image,
          fallbackColors: [
            for (final color in recipe?.plateColors ?? const <int>[])
              Color(color),
          ],
          size: WelcomeLayout.plateSize,
          ringWidth: WelcomeLayout.photoRing,
        )
        .animateOnce(context, delay: AppDurations.plateDropDelay)
        // plateDrop goes past 1, so the fade uses smoothOut instead.
        .fadeIn(duration: drop, curve: AppCurves.smoothOut)
        .scale(
          begin: const Offset(
            WelcomeLayout.plateDropScale,
            WelcomeLayout.plateDropScale,
          ),
          end: const Offset(1, 1),
          duration: drop,
          curve: AppCurves.plateDrop,
        );
  }
}
