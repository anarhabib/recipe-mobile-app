import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/widgets/dish_mesh.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_summary.dart';

/// What is in the place of an own meal's photo, which it never has: the
/// olive glow in its ingredients' colors with its heaviest ingredient's
/// icon (DESIGN.md §1d, `design/screens/OwnMeal.dc.html`).
class OwnMealStandIn extends StatelessWidget {
  const new({required this.summary, super.key});

  final OwnMealSummary summary;

  /// The icon's width as a share of the box.
  static const _iconShare = 0.5;

  @override
  Widget build(BuildContext context) {
    final icon = summary.icon;

    return DishMesh(
      colors: [for (final color in summary.colors) Color(color)],
      child: LayoutBuilder(
        builder: (context, box) {
          if (icon == null) return const SizedBox.expand();

          final size = box.biggest.shortestSide * _iconShare;

          return Center(
            child: SvgPicture.asset(
              icon.asset,
              width: size,
              height: size,
              excludeFromSemantics: true,
              colorFilter: const .mode(AppColors.onDark, .srcIn),
            ),
          );
        },
      ),
    );
  }
}
