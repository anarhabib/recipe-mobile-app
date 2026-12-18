import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/theme/app_mesh.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/fly_to_target.dart';
import 'package:mise/features/basket/data/basket_store.dart';
import 'package:mise/features/recipes/data/favorite_recipes.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/providers/recipe_detail_controller.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_error.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_loading.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_header_photo.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_pull_sheet.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_sheet.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_sheet_actions.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_sheet_content.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_top_bar.dart';

/// One recipe: its photo across the top, then a sheet with servings,
/// nutrition, ingredients and the buttons to cook or shop.
/// Design: `design/screens/Recipe.dc.html`.
class RecipeDetailScreen extends ConsumerStatefulWidget {
  const new({required this.recipeId, this.initialRecipe, super.key});

  final String recipeId;

  /// The recipe Discover already had. With it, the photo is on the first
  /// frame, so it can fly in from the card (`Hero`) while the rest loads.
  final Recipe? initialRecipe;

  @override
  ConsumerState<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends ConsumerState<RecipeDetailScreen> {
  // The basket button in the top bar, where the added dot lands.
  final GlobalKey _basketKey = GlobalKey(debugLabel: 'recipe basket');

  RecipeDetailControllerProvider get _provider =>
      recipeDetailControllerProvider(widget.recipeId);

  void _back() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.goNamed(AppRoute.discover.name);
    }
  }

  void _openBasket() => context.goNamed(AppRoute.basket.name);

  void _openDiary() => context.goNamed(AppRoute.diary.name);

  void _howToMake() {
    unawaited(
      context.pushNamed(
        AppRoute.cook.name,
        pathParameters: {'id': widget.recipeId},
      ),
    );
  }

  void _addMissing(BuildContext button) {
    unawaited(
      FlyToTarget.fly(
        button,
        to: _basketKey,
        color: AppPalette.of(context).saffron,
      ),
    );
    unawaited(ref.read(_provider.notifier).addMissingToBasket());
  }

  RecipeSheetActions get _actions {
    final controller = ref.read(_provider.notifier);

    return RecipeSheetActions(
      addServing: controller.addServing,
      removeServing: controller.removeServing,
      toggleHave: controller.toggleHave,
      howToMake: _howToMake,
      addMissing: _addMissing,
      openBasket: _openBasket,
      logMeal: controller.logMeal,
      openDiary: _openDiary,
    );
  }

  @override
  Widget build(BuildContext context) {
    final detail = ref.watch(_provider);
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    final recipe = detail.value?.recipe ?? widget.initialRecipe;

    final sheetChild = detail.when(
      data: (state) => RecipeSheetContent(
        state: state,
        languageCode: languageCode,
        actions: _actions,
      ),
      loading: () => const RecipeDetailLoading(),
      error: (error, _) => RecipeDetailError(
        notFound: error is NotFoundFailure,
        onRetry: () => ref.invalidate(_provider),
      ),
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Light status bar icons on the shaded top of the photo.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppMesh.base,
        body: LayoutBuilder(
          builder: (context, constraints) => _Frame(
            frame: RecipeDetailLayout.frameFor(
              constraints.biggest,
              safeTop: MediaQuery.paddingOf(context).top,
            ),
            photo: recipe == null
                ? null
                : RecipeHeaderPhoto(recipe: recipe, languageCode: languageCode),
            sheet: RecipeSheet(child: sheetChild),
            topBar: RecipeTopBar(
              basketKey: _basketKey,
              basketCount: ref.watch(basketCountProvider),
              isFavorite: ref
                  .watch(favoriteRecipesProvider)
                  .contains(widget.recipeId),
              onBack: _back,
              onFavorite: () => ref
                  .read(favoriteRecipesProvider.notifier)
                  .toggle(widget.recipeId),
              onBasket: _openBasket,
            ),
          ),
        ),
      ),
    );
  }
}

/// Places the photo, the sheet over its bottom, and the top bar.
class _Frame extends StatelessWidget {
  const new({
    required this.frame,
    required this.photo,
    required this.sheet,
    required this.topBar,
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
