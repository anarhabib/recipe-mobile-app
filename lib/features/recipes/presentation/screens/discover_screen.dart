import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/community/data/discover_friends.dart';
import 'package:mise/features/community/data/friend_sync.dart';
import 'package:mise/features/recipes/presentation/open_recipe.dart';
import 'package:mise/features/recipes/presentation/providers/discover_controller.dart';
import 'package:mise/features/recipes/presentation/providers/discover_state.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_body.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_error.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_header.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_loading.dart';

/// The Discover tab: a headline, the meal categories and a deck of their
/// recipes to swipe.
/// Design: `design/screens/Home.dc.html`.
class DiscoverScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final discover = ref.watch(discoverControllerProvider);
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    final controller = ref.read(discoverControllerProvider.notifier);

    // The tab runs under the floating nav, and the bottom padding already
    // includes it, so the last card can scroll above the nav.
    final bottom = MediaQuery.paddingOf(context).bottom + AppSpacing.gap16;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: .only(top: AppSpacing.screenTop, bottom: bottom),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            // Search is the tab bar's Search button, not a field here.
            const _Side(child: DiscoverHeader()),
            discover.when(
              data: (state) => DiscoverBody(
                state: state.withFriends(ref.watch(discoverFriendsProvider)),
                languageCode: languageCode,
                onCategorySelected: (category) {
                  controller.selectCategory(category);
                  if (category == .friends) {
                    unawaited(
                      ref.read(friendSyncProvider.notifier).loadIfOld(),
                    );
                  }
                },
                onKitchenSelected: controller.selectKitchen,
                onOpen: (recipe) => unawaited(openRecipe(context, recipe)),
                onSeeAll: () => unawaited(_seeAll(context, state)),
              ),
              loading: () => const DiscoverLoading(),
              error: (error, _) => DiscoverError(
                error: error,
                onRetry: () => ref.invalidate(discoverControllerProvider),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Opens every recipe of the picked category or kitchen.
Future<void> _seeAll(BuildContext context, DiscoverState state) async {
  await context.pushNamed(
    AppRoute.category.name,
    pathParameters: {'category': state.category.name},
    queryParameters: {
      if (state.category == .kitchens) 'kitchen': state.openKitchenId,
    },
  );
}

/// The screen's side padding.
class _Side extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.screenSide),
      child: child,
    );
  }
}
