import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/recipes/presentation/providers/discover_controller.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_body.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_error.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_header.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_loading.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_rise.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_search_field.dart';

/// The Discover tab: a greeting, search, the kitchens and tonight's recipe.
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
            const _Side(child: DiscoverRise(child: DiscoverHeader())),
            const SizedBox(height: AppSpacing.gap18),
            const _Side(
              child: DiscoverRise(
                delay: AppDurations.discoverSearchDelay,
                child: DiscoverSearchField(),
              ),
            ),
            discover.when(
              data: (state) => DiscoverBody(
                state: state,
                languageCode: languageCode,
                onKitchenSelected: (kitchen) =>
                    controller.selectKitchen(kitchen.id),
                // Recipe detail comes in task 2.11.
                onCook: () {},
                onOpenDiary: () => context.goNamed(AppRoute.diary.name),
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
