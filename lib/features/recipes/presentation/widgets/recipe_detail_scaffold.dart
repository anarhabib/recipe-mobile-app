import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/layout/window_size.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/status_bar.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_frame_view.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_panes.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_header_photo.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_sheet.dart';

/// Recipe detail around its content: a sheet over the photo, or on a wide
/// screen a page next to it.
class RecipeDetailScaffold extends StatefulWidget {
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
  State<RecipeDetailScaffold> createState() => _RecipeDetailScaffoldState();
}

class _RecipeDetailScaffoldState extends State<RecipeDetailScaffold> {
  /// How far the sheet is pulled up over the photo, in pixels. The flying
  /// photo reads it when the page closes, so nothing has to be rebuilt.
  double _pulled = 0;

  bool _onSheetMoved(DraggableScrollableNotification sheet) {
    final height = context.size?.height ?? 0;
    _pulled = (sheet.extent - sheet.minExtent) * height;

    return false;
  }

  @override
  Widget build(BuildContext context) {
    final RecipeDetailScaffold(:languageCode, :content, :topBar, :recipe) =
        widget;
    final isWide = WindowSize.of(context).isExpanded;
    final photo = recipe == null
        ? null
        : RecipeHeaderPhoto(
            recipe: recipe,
            languageCode: languageCode,
            covered: () =>
                isWide ? 0 : RecipeDetailLayout.photoOverlap + _pulled,
            isBesidePage: isWide,
          );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Light status bar icons on the shaded top of the photo.
      value: isWide ? statusBarFor(context) : SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppPalette.of(context).meshBase,
        body: isWide
            ? RecipeDetailPanes(photo: photo, page: content, topBar: topBar)
            : NotificationListener(
                onNotification: _onSheetMoved,
                child: LayoutBuilder(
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
      ),
    );
  }
}
