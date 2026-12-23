import 'package:go_router/go_router.dart';
import 'package:nush/app/router/page_above.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/app/router/stacked_page.dart';
import 'package:nush/features/community/presentation/screens/author_screen.dart';
import 'package:nush/features/community/presentation/screens/family_screen.dart';
import 'package:nush/features/community/presentation/screens/friends_screen.dart';
import 'package:nush/features/cooked/presentation/screens/cooks_screen.dart';

/// Finding friends, the user's family, the public profile of one user, and
/// who cooked a recipe.
final List<RouteBase> communityPages = [
  pageAbove(AppRoute.friends, const FriendsScreen()),
  pageAbove(AppRoute.family, const FamilyScreen()),
  GoRoute(
    path: AppRoute.familyJoin.path,
    name: AppRoute.familyJoin.name,
    pageBuilder: (context, state) => stackedPage(
      context,
      state,
      FamilyScreen(code: state.pathParameters['code']),
    ),
  ),
  GoRoute(
    path: AppRoute.author.path,
    name: AppRoute.author.name,
    pageBuilder: (context, state) => stackedPage(
      context,
      state,
      AuthorScreen(handle: state.pathParameters['handle'] ?? ''),
    ),
  ),
  GoRoute(
    path: AppRoute.cooks.path,
    name: AppRoute.cooks.name,
    pageBuilder: (context, state) => stackedPage(
      context,
      state,
      CooksScreen(
        recipeId: state.pathParameters['id'] ?? '',
        firstPostId: int.tryParse(
          state.uri.queryParameters[AppRoute.firstPost] ?? '',
        ),
      ),
    ),
  ),
];
