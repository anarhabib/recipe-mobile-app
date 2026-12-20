import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/nutrition/presentation/widgets/own_meal_layout.dart';

/// The small bar at the top of a light sheet that says it can be pulled
/// down.
class SheetGrab extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: OwnMealLayout.grabWidth,
        height: OwnMealLayout.grabHeight,
        margin: const .only(bottom: AppSpacing.gap8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.outlineVariant,
          borderRadius: AppRadii.pill,
        ),
      ),
    );
  }
}
