import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_layout.dart';

/// The saffron line around a row that has a similar ingredient.
class SimilarOutline extends StatelessWidget {
  const new({required this.isShown, required this.child, super.key});

  final bool isShown;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: OwnMealLayout.rowRadius,
        border: isShown
            ? Border.all(
                color: AppColors.saffron,
                width: OwnMealLayout.markLine,
              )
            : null,
      ),
      child: child,
    );
  }
}
