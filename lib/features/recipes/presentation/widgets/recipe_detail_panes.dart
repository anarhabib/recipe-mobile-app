import 'package:flutter/widgets.dart';
import 'package:mise/core/layout/screen_fold.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/mesh_background.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// Recipe detail on a wide screen: the photo at the left over the whole
/// height with the round buttons on it, and the page at the right
/// (`docs/DESIGN.md` §3b).
class RecipeDetailPanes extends StatelessWidget {
  const new({
    required this.photo,
    required this.page,
    required this.topBar,
    super.key,
  });

  final Widget? photo;
  final Widget page;
  final Widget topBar;

  /// The photo ends in the middle of a crease.
  static double _photoWidth(BuildContext context) {
    final crease = ScreenFold.vertical(context);
    if (crease != null) return crease.center.dx;

    const all = RecipeDetailLayout.photoFlex + RecipeDetailLayout.pageFlex;

    return MediaQuery.sizeOf(context).width *
        RecipeDetailLayout.photoFlex /
        all;
  }

  @override
  Widget build(BuildContext context) {
    final safe = MediaQuery.paddingOf(context);
    // The buttons' tap areas are bigger than their circles.
    const inset =
        AppSpacing.screenSide -
        (AppSpacing.tapTarget - AppSpacing.iconButton) / 2;

    return Row(
      crossAxisAlignment: .stretch,
      children: [
        SizedBox(
          width: _photoWidth(context),
          child: Stack(
            children: [
              if (photo case final photo?) Positioned.fill(child: photo),
              Positioned(
                left: safe.left + inset,
                right: inset,
                top: safe.top + AppSpacing.screenTop,
                child: topBar,
              ),
            ],
          ),
        ),
        Expanded(
          child: MeshBackground(
            child: SafeArea(
              left: false,
              // The bottom bar runs under the system's column at the right.
              // The rest of the page keeps clear of it by itself.
              right: false,
              bottom: false,
              child: page,
            ),
          ),
        ),
      ],
    );
  }
}
