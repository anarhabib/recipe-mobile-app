import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/app/router/cook_page.dart';
import 'package:mise/app/router/fade_page.dart';
import 'package:mise/app/router/recipe_page.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/app/router/shell_scaffold.dart';
import 'package:mise/app/router/tab_stack.dart';
import 'package:mise/features/basket/presentation/screens/basket_screen.dart';
import 'package:mise/features/nutrition/presentation/screens/diary_screen.dart';
import 'package:mise/features/onboarding/data/welcome_seen.dart';
import 'package:mise/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:mise/features/pantry/presentation/screens/pantry_screen.dart';
import 'package:mise/features/profile/presentation/screens/photo_credits_screen.dart';
import 'package:mise/features/profile/presentation/screens/profile_screen.dart';
import 'package:mise/features/recipes/presentation/screens/category_screen.dart';
import 'package:mise/features/recipes/presentation/screens/discover_screen.dart';
import 'package:mise/features/recipes/presentation/screens/favorites_screen.dart';
import 'package:mise/features/recipes/presentation/screens/search_screen.dart';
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
        builder: (context, state) => const WelcomeScreen(),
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
        path: AppRoute.photoCredits.path,
        name: AppRoute.photoCredits.name,
        pageBuilder: (context, state) =>
            fadePage(context, state, const PhotoCreditsScreen()),
      ),
      GoRoute(
        path: AppRoute.favorites.path,
        name: AppRoute.favorites.name,
        pageBuilder: (context, state) =>
            fadePage(context, state, const FavoritesScreen()),
      ),
      GoRoute(
        path: AppRoute.pantry.path,
        name: AppRoute.pantry.name,
        pageBuilder: (context, state) =>
            fadePage(context, state, const PantryScreen()),
      ),
      GoRoute(
        path: AppRoute.category.path,
        name: AppRoute.category.name,
        pageBuilder: (context, state) => fadePage(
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
