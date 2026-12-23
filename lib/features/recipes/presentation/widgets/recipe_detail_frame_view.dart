import 'package:flutter/widgets.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_pull_sheet.dart';

/// Places the photo, the sheet over its bottom, and the top bar.
class RecipeDetailFrameView extends StatelessWidget {
  const new({
    required this.frame,
    required this.photo,
    required this.sheet,
    required this.topBar,
    super.key,
  });

  final RecipeDetailFrame frame;
  final Widget? photo;
  final Widget sheet;
  final Widget topBar;

  @override
  Widget build(BuildContext context) {
    final photo = this.photo;

    return Stack(
      children: [
        if (photo != null)
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: frame.photoHeight,
            child: photo,
          ),
        RecipePullSheet(frame: frame, child: sheet),
        Positioned(
          left:
              AppSpacing.screenSide -
              (AppSpacing.tapTarget - AppSpacing.iconButton) / 2,
          right:
              AppSpacing.screenSide -
              (AppSpacing.tapTarget - AppSpacing.iconButton) / 2,
          top: MediaQuery.paddingOf(context).top + AppSpacing.screenTop,
          child: topBar,
        ),
      ],
    );
  }
}
