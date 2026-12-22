import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/recipes/domain/entities/meal_category.dart';
import 'package:mise/features/recipes/presentation/providers/discover_state.dart';
import 'package:mise/features/recipes/presentation/widgets/category_title.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_list_page.dart';

/// Every recipe of one meal category or world kitchen, from "See all" on
/// Discover.
class CategoryScreen extends ConsumerWidget {
  const new({required this.categoryName, this.kitchenId, super.key});

  /// The name of a [MealCategory]. An unknown one shows the bowls.
  final String categoryName;

  /// For [MealCategory.kitchens]. Null means the first kitchen.
  final String? kitchenId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final languageCode = ref.watch(appLocaleProvider).languageCode;

    return RecipeListPage(
      titleOf: (state) => state == null
          ? ''
          : CategoryTitle.textOf(texts, _picked(state), languageCode),
      recipesOf: (state) => _picked(state).shown,
      missingOf: (state, recipe) => _picked(state).missingOf(recipe),
      moreTitle: texts.pantryAlmostReady,
      moreOf: (state) => _picked(state).almostReady,
      emptyText: categoryName == MealCategory.pantry.name
          ? texts.pantryNothingReady
          : texts.discoverNoRecipes,
      backTo: AppRoute.discover,
    );
  }

  /// Discover's data with this page's own choice, whatever Discover shows.
  DiscoverState _picked(DiscoverState state) {
    return state.copyWith(
      category: MealCategory.values.asNameMap()[categoryName] ?? .bowl,
      selectedKitchenId: kitchenId ?? state.kitchens.first.id,
    );
  }
}
