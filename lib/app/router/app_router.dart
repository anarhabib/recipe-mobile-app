import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/app/router/community_pages.dart';
import 'package:mise/app/router/cook_page.dart';
import 'package:mise/app/router/fade_page.dart';
import 'package:mise/app/router/own_recipe_pages.dart';
import 'package:mise/app/router/page_above.dart';
import 'package:mise/app/router/recipe_page.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/app/router/shell_scaffold.dart';
import 'package:mise/app/router/stacked_page.dart';
import 'package:mise/app/router/tab_stack.dart';
import 'package:mise/core/widgets/cover_page.dart';
import 'package:mise/core/widgets/light_theme_scope.dart';
import 'package:mise/features/basket/presentation/screens/basket_screen.dart';
import 'package:mise/features/food_ai/presentation/screens/fridge_photo_screen.dart';
import 'package:mise/features/food_ai/presentation/screens/pantry_idea_screen.dart';
import 'package:mise/features/food_ai/presentation/screens/plate_photo_screen.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal.dart';
import 'package:mise/features/nutrition/presentation/screens/body_screen.dart';
import 'package:mise/features/nutrition/presentation/screens/diary_screen.dart';
import 'package:mise/features/nutrition/presentation/screens/goals_screen.dart';
import 'package:mise/features/nutrition/presentation/screens/own_meal_screen.dart';
import 'package:mise/features/nutrition/presentation/screens/week_menu_screen.dart';
import 'package:mise/features/onboarding/data/welcome_seen.dart';
import 'package:mise/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:mise/features/pantry/presentation/screens/pantry_screen.dart';
import 'package:mise/features/profile/presentation/screens/account_screen.dart';
import 'package:mise/features/profile/presentation/screens/new_password_screen.dart';
import 'package:mise/features/profile/presentation/screens/photo_credits_screen.dart';
import 'package:mise/features/profile/presentation/screens/pick_handle_screen.dart';
import 'package:mise/features/profile/presentation/screens/profile_screen.dart';
import 'package:mise/features/profile/presentation/screens/sign_in_screen.dart';
import 'package:mise/features/recipes/presentation/screens/category_screen.dart';
import 'package:mise/features/recipes/presentation/screens/discover_screen.dart';
import 'package:mise/features/recipes/presentation/screens/favorites_screen.dart';
import 'package:mise/features/recipes/presentation/screens/search_screen.dart';
import 'package:mise/features/stories/presentation/screens/cooked_share_screen.dart';
import 'package:mise/features/stories/presentation/screens/day_share_screen.dart';
import 'package:mise/features/stories/presentation/screens/recipe_share_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

/// The app's one router: which screen each path opens.
///
/// keepAlive, because a new router would forget every tab's back stack.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    initialLocation: AppRoute.welcome.path,
    routes: [
      GoRoute(
        path: AppRoute.welcome.path,
        name: AppRoute.welcome.name,
        // Only the first start shows Welcome.
        redirect: (context, state) =>
            ref.read(welcomeSeenProvider) ? AppRoute.discover.path : null,
        // Welcome stays on its dark photos in both modes.
        builder: (context, state) =>
            const LightThemeScope(child: WelcomeScreen()),
      ),
      // Above the shell, so it covers the tab bar.
      GoRoute(
        path: AppRoute.recipe.path,
        name: AppRoute.recipe.name,
        pageBuilder: recipePage,
      ),
      GoRoute(
        path: AppRoute.cook.path,
        name: AppRoute.cook.name,
        pageBuilder: cookPage,
      ),
      GoRoute(
        path: AppRoute.cooked.path,
        name: AppRoute.cooked.name,
        pageBuilder: (context, state) => CoverPage<void>(
          key: state.pageKey,
          child: CookedShareScreen(recipeId: state.pathParameters['id'] ?? ''),
        ),
      ),
      GoRoute(
        path: AppRoute.shareRecipe.path,
        name: AppRoute.shareRecipe.name,
        pageBuilder: (context, state) => CoverPage<void>(
          key: state.pageKey,
          child: RecipeShareScreen(recipeId: state.pathParameters['id'] ?? ''),
        ),
      ),
      GoRoute(
        path: AppRoute.shareDay.path,
        name: AppRoute.shareDay.name,
        pageBuilder: (context, state) => CoverPage<void>(
          key: state.pageKey,
          child: DayShareScreen(
            day: DateTime.tryParse(state.pathParameters['day'] ?? ''),
          ),
        ),
      ),
      pageAbove(AppRoute.photoCredits, const PhotoCreditsScreen()),
      pageAbove(AppRoute.favorites, const FavoritesScreen()),
      pageAbove(AppRoute.pantry, const PantryScreen()),
      pageAbove(AppRoute.goals, const GoalsScreen()),
      GoRoute(
        path: AppRoute.body.path,
        name: AppRoute.body.name,
        pageBuilder: (context, state) => stackedPage(
          context,
          state,
          BodyScreen(
            isFirstStart: state.uri.queryParameters.containsKey(
              AppRoute.firstStart,
            ),
          ),
        ),
      ),
      GoRoute(
        path: AppRoute.ownMeal.path,
        name: AppRoute.ownMeal.name,
        pageBuilder: (context, state) => stackedPage(
          context,
          state,
          OwnMealScreen(
            mealId: state.uri.queryParameters[AppRoute.ownMealId],
            draft: switch (state.extra) {
              final OwnMeal draft => draft,
              _ => null,
            },
            planDay: DateTime.tryParse(
              state.uri.queryParameters[AppRoute.ownMealPlanDay] ?? '',
            ),
          ),
        ),
      ),
      ...ownRecipePages,
      ...communityPages,
      pageAbove(AppRoute.platePhoto, const PlatePhotoScreen()),
      pageAbove(AppRoute.fridgePhoto, const FridgePhotoScreen()),
      pageAbove(AppRoute.pantryIdea, const PantryIdeaScreen()),
      pageAbove(AppRoute.weekMenu, const WeekMenuScreen()),
      pageAbove(AppRoute.signIn, const SignInScreen()),
      pageAbove(AppRoute.pickHandle, const PickHandleScreen()),
      pageAbove(AppRoute.newPassword, const NewPasswordScreen()),
      pageAbove(AppRoute.account, const AccountScreen()),
      GoRoute(
        path: AppRoute.category.path,
        name: AppRoute.category.name,
        pageBuilder: (context, state) => stackedPage(
          context,
          state,
          CategoryScreen(
            categoryName: state.pathParameters['category'] ?? '',
            kitchenId: state.uri.queryParameters['kitchen'],
          ),
        ),
      ),
      StatefulShellRoute(
        navigatorContainerBuilder: (context, navigationShell, tabs) =>
            TabStack(currentIndex: navigationShell.currentIndex, tabs: tabs),
        builder: (context, state, navigationShell) => ShellScaffold(
          navigationShell: navigationShell,
          isSearching: AppRoute.isSearch(state.uri.path),
        ),
        // One branch per tab, in the order of the nav pill.
        branches: [
          _tab(AppRoute.discover, const DiscoverScreen()),
          _tab(AppRoute.diary, const DiaryScreen()),
          _tab(AppRoute.basket, const BasketScreen()),
          _tab(AppRoute.profile, const ProfileScreen()),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);

  return router;
}

StatefulShellBranch _tab(AppRoute route, Widget screen) {
  return StatefulShellBranch(
    routes: [
      GoRoute(
        path: route.path,
        name: route.name,
        builder: (context, state) => screen,
        routes: [
          GoRoute(
            path: AppRoute.searchSegment,
            pageBuilder: (context, state) =>
                fadePage(context, state, const SearchScreen()),
          ),
        ],
      ),
    ],
  );
}
