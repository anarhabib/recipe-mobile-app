import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/layout/window_size.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/status_bar.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_frame_view.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_panes.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_header_photo.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_sheet.dart';

/// Recipe detail around its content: a sheet over the photo, or on a wide
/// screen a page next to it.
class RecipeDetailScaffold extends StatelessWidget {
  const new({
    required this.recipe,
    required this.languageCode,
    required this.content,
    required this.topBar,
    super.key,
  });

  /// Null while it loads: then there is no photo yet.
  final Recipe? recipe;
  final String languageCode;
  final Widget content;
  final Widget topBar;

  @override
  Widget build(BuildContext context) {
    final isWide = WindowSize.of(context).isExpanded;
    final recipe = this.recipe;
    final photo = recipe == null
        ? null
        : RecipeHeaderPhoto(
            recipe: recipe,
            languageCode: languageCode,
            isBesidePage: isWide,
          );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Light status bar icons on the shaded top of the photo.
      value: isWide ? statusBarFor(context) : SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppPalette.of(context).meshBase,
        body: isWide
            ? RecipeDetailPanes(photo: photo, page: content, topBar: topBar)
            : LayoutBuilder(
                builder: (context, constraints) => RecipeDetailFrameView(
                  frame: RecipeDetailLayout.frameFor(
                    constraints.biggest,
                    safeTop: MediaQuery.paddingOf(context).top,
                  ),
                  photo: photo,
                  sheet: RecipeSheet(child: content),
                  topBar: topBar,
                ),
              ),
      ),
    );
  }
}
