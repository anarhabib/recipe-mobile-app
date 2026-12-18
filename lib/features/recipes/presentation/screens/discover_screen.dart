import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/providers/discover_controller.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_body.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_error.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_header.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_loading.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_rise.dart';

/// The Discover tab: a greeting, the kitchens and tonight's recipe.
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
            const _Side(child: DiscoverRise(child: DiscoverHeader())),
            discover.when(
              data: (state) => DiscoverBody(
                state: state,
                languageCode: languageCode,
                onKitchenSelected: (kitchen) =>
                    controller.selectKitchen(kitchen.id),
                onCook: () => unawaited(_openRecipe(context, state.tonight)),
              ),
              loading: () => const DiscoverLoading(),
              error: (_, _) => DiscoverError(
                onRetry: () => ref.invalidate(discoverControllerProvider),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Opens Recipe detail for [recipe].
///
/// The photo is decoded first, so the header is ready when the card's photo
/// flies into it and the stand-in color never flashes.
Future<void> _openRecipe(BuildContext context, Recipe? recipe) async {
  if (recipe == null) return;

  final image = recipe.image;
  if (image != null) await precacheImage(AssetImage(image), context);
  if (!context.mounted) return;

  await context.pushNamed(
    AppRoute.recipe.name,
    pathParameters: {'id': recipe.id},
    extra: recipe,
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
