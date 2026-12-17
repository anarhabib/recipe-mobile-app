import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mise/core/motion/animate_once.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_food_colors.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/widgets/food_plate.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_toppings_painter.dart';

/// The big Welcome plate. It drops in, growing and turning into place
/// (animation 2), then keeps spinning slowly.
class WelcomePlate extends StatelessWidget {
  const new({super.key});

  // Wedge colors and sizes from the SVG in design/screens/Main.dc.html.
  static const List<Color> _colors = [
    AppFoodColors.rice,
    AppFoodColors.greens,
    AppFoodColors.tomato,
    AppFoodColors.avocado,
    AppFoodColors.carrot,
  ];
  static const _weights = [110.0, 70.0, 50.0, 70.0, 60.0];

  @override
  Widget build(BuildContext context) {
    const drop = AppDurations.plateDrop;

    return const DecoratedBox(
          decoration: BoxDecoration(
            shape: .circle,
            boxShadow: AppShadows.plate,
          ),
          child: FoodPlate(
            size: WelcomeLayout.plateSize,
            colors: _colors,
            weights: _weights,
            toppings: WelcomeToppingsPainter(),
          ),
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
        )
        .rotate(
          begin: WelcomeLayout.plateDropTurns,
          end: 0,
          duration: drop,
          curve: AppCurves.plateDrop,
        );
  }
}
