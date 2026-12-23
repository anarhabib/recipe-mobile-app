import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_icon.dart';

/// An ingredient's line icon on a soft tint of its own color.
///
/// A rounded square, or a circle when [isRound], for pills.
///
/// It is hidden from screen readers: the name is next to it.
class IngredientTile extends StatelessWidget {
  const new({
    required this.icon,
    required this.color,
    this.isRound = false,
    this.dimension = size,
    super.key,
  });

  static const size = 36.0;
  static const _iconSize = 22.0;
  static const _tint = 0.45;

  final IngredientIcon icon;
  final Color color;
  final bool isRound;

  /// The tile's side. The icon grows with it.
  final double dimension;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: dimension,
      height: dimension,
      alignment: .center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: _tint),
        borderRadius: isRound ? AppRadii.pill : AppRadii.tileSmall,
      ),
      child: SvgPicture.asset(
        icon.asset,
        width: _iconSize * dimension / size,
        height: _iconSize * dimension / size,
        excludeFromSemantics: true,
        colorFilter: .mode(Theme.of(context).colorScheme.onSurface, .srcIn),
      ),
    );
  }
}
