import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/widgets/draw_check.dart';
import 'package:mise/core/widgets/ingredient_tile.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_icon.dart';

/// The ingredient's icon in a circle, with the check circle over it when
/// [checked].
class PantryChipIcon extends StatelessWidget {
  const new({
    required this.icon,
    required this.color,
    required this.checked,
    super.key,
  });

  final IngredientIcon icon;
  final Color color;
  final bool checked;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Stack(
      children: [
        IngredientTile(icon: icon, color: color, isRound: true),
        AnimatedOpacity(
          opacity: checked ? 1 : 0,
          duration: ReducedMotion.duration(context, AppDurations.rowFill),
          curve: AppCurves.smoothOut,
          child: DrawCheck(
            checked: checked,
            color: colors.primary,
            markColor: colors.onPrimary,
            size: IngredientTile.size,
          ),
        ),
      ],
    );
  }
}
