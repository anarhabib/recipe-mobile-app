import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// The dish photo on its way between a card and Recipe detail (animation 11).
///
/// It is drawn above both pages, so at the recipe's end it leaves out what
/// the sheet covers there. Else it would jump over the sheet's top. At the
/// card's end it fades into the card's own photo, with its name on it.
class FlyingPhoto extends StatelessWidget {
  const new({
    required this.animation,
    required this.covered,
    required this.photo,
    required this.shade,
    super.key,
  });

  /// 0 on the card, 1 on Recipe detail.
  final Animation<double> animation;

  /// The height the sheet covers at the photo's bottom. 0 without a sheet.
  final double covered;
  final Widget photo;

  /// The shade at the top of Recipe detail.
  final Widget shade;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      child: photo,
      builder: (context, photo) {
        final progress = animation.value.clamp(0.0, 1.0);

        return Opacity(
          opacity: (progress / RecipeDetailLayout.photoLanding).clamp(0, 1),
          child: ClipPath(
            clipper: FlyingPhotoClipper(progress: progress, covered: covered),
            child: Stack(
              fit: .expand,
              children: [
                ?photo,
                Opacity(opacity: progress, child: shade),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// From the card's round corners to the shape above the sheet: square at the
/// top, and at the bottom cut out around the sheet's round corners.
class FlyingPhotoClipper extends CustomClipper<Path> {
  const new({required this.progress, required this.covered});

  final double progress;
  final double covered;

  @override
  Path getClip(Size size) {
    final card = DiscoverLayout.cardRadius.topLeft.x;
    final sheet = covered > 0 ? AppRadii.sheet.topLeft.x : 0.0;
    // The corners are round soon after the photo leaves Recipe detail.
    final roundness = ((1 - progress) / RecipeDetailLayout.photoRounding).clamp(
      0.0,
      1.0,
    );
    final top = Radius.circular(card * roundness);
    // Above 0 the photo is round itself. Below 0 it goes around the sheet.
    final corner = lerpDouble(-sheet, card, roundness) ?? 0;
    final bottom = Radius.circular(corner.abs());
    final edge = size.height - covered * progress;

    return Path()
      ..moveTo(0, top.y)
      ..arcToPoint(Offset(top.x, 0), radius: top)
      ..lineTo(size.width - top.x, 0)
      ..arcToPoint(Offset(size.width, top.y), radius: top)
      ..lineTo(size.width, edge - corner)
      ..arcToPoint(
        Offset(size.width - corner.abs(), edge),
        radius: bottom,
        clockwise: corner > 0,
      )
      ..lineTo(corner.abs(), edge)
      ..arcToPoint(
        Offset(0, edge - corner),
        radius: bottom,
        clockwise: corner > 0,
      )
      ..close();
  }

  @override
  bool shouldReclip(FlyingPhotoClipper oldClipper) {
    return oldClipper.progress != progress || oldClipper.covered != covered;
  }
}
