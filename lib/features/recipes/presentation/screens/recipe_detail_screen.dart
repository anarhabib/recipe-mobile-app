import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/core/widgets/ask_plan.dart';
import 'package:nush/core/widgets/fly_to_target.dart';
import 'package:nush/features/basket/data/shopping_list.dart';
import 'package:nush/features/community/data/friend_cards.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/own_recipes/data/own_recipe_cards.dart';
import 'package:nush/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:nush/features/own_recipes/presentation/open_own_recipe.dart';
import 'package:nush/features/planner/data/meal_plan_store.dart';
import 'package:nush/features/planner/data/plan_day.dart';
import 'package:nush/features/recipes/data/favorite_recipes.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/providers/recipe_detail_controller.dart';
import 'package:nush/features/recipes/presentation/recipe_menu.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_error.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_loading.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_scaffold.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_sheet_actions.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_sheet_content.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_top_bar.dart';

/// One recipe: its photo, and a sheet with servings, nutrition, ingredients
/// and the buttons to cook or shop.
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

  /// When an own recipe is deleted in its form, nothing is left here.
  Future<void> _edit(OwnRecipe own) async {
    if (await openOwnRecipe(context, own.id) && mounted) _back();
  }

  void _howToMake() {
    unawaited(
      context.pushNamed(
        AppRoute.cook.name,
        pathParameters: {'id': widget.recipeId},
      ),
    );
  }

  void _keepAtHome() {
    ref.read(_provider.notifier).keepInPantry();

    final texts = AppLocalizations.of(context);
    AppToast.show(
      context,
      title: texts.recipeKeptAtHome,
      message: texts.recipeKeptAtHomeMore,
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

  /// Starts on the coming day the Diary was planning, if any, and then
  /// forgets it.
  Future<void> _planMeal() async {
    final recipe = ref.read(_provider).value?.recipe;
    if (recipe == null) return;

    final languageCode = ref.read(appLocaleProvider).languageCode;
    final planDay = ref.read(planDayProvider.notifier);
    final plan = await askPlan(
      context,
      dish: MealDish.recipe(recipe.id),
      name: recipe.title.resolve(languageCode),
      now: ref.read(clockProvider)(),
      languageCode: languageCode,
      preferredDay: ref.read(planDayProvider),
    );
    if (plan == null || !mounted) return;

    ref.read(mealPlanStoreProvider.notifier).add(plan);
    planDay.set(null);
    showPlanned(context, plan, languageCode);
  }

  RecipeSheetActions get _actions {
    final controller = ref.read(_provider.notifier);

    return RecipeSheetActions(
      addServing: controller.addServing,
      removeServing: controller.removeServing,
      toggleHave: controller.toggleHave,
      keepAtHome: _keepAtHome,
      howToMake: _howToMake,
      addMissing: _addMissing,
      openBasket: _openBasket,
      logMeal: controller.logMeal,
      openDiary: _openDiary,
      planMeal: () => unawaited(_planMeal()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final detail = ref.watch(_provider);
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    final recipe = detail.value?.recipe ?? widget.initialRecipe;
    final own = ref.watch(shownOwnRecipeProvider(widget.recipeId));
    final post = ref.watch(friendPostProvider(widget.recipeId));
    final hasMenu =
        recipe != null &&
        RecipeMenu.choicesFor(widget.recipeId, post).isNotEmpty;

    return RecipeDetailScaffold(
      recipe: recipe,
      languageCode: languageCode,
      topBar: RecipeTopBar(
        basketKey: _basketKey,
        basketCount: ref.watch(basketCountProvider),
        isFavorite: ref
            .watch(favoriteRecipesProvider)
            .contains(widget.recipeId),
        onBack: _back,
        onFavorite: () =>
            ref.read(favoriteRecipesProvider.notifier).toggle(widget.recipeId),
        onBasket: _openBasket,
        onMore: hasMenu
            ? () => unawaited(RecipeMenu.open(context, ref, widget.recipeId))
            : null,
        onEdit: own == null ? null : () => unawaited(_edit(own)),
      ),
      content: detail.when(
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
      ),
    );
  }
}
