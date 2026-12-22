import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/core/widgets/cover_page.dart';
import 'package:mise/core/widgets/light_theme_scope.dart';
import 'package:mise/features/cooking/presentation/cook_mode_screen.dart';

/// The page for `/recipe/:id/cook`. How to make slides up over the recipe.
Page<void> cookPage(BuildContext context, GoRouterState state) {
  return CoverPage<void>(
    key: state.pageKey,
    // Cook mode is dark in both modes.
    child: LightThemeScope(
      child: CookModeScreen(recipeId: state.pathParameters['id'] ?? ''),
    ),
  );
}
