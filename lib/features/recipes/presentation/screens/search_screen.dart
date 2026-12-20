import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/features/recipes/presentation/providers/discover_controller.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_error.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_loading.dart';
import 'package:mise/features/recipes/presentation/widgets/search_filters.dart';
import 'package:mise/features/recipes/presentation/widgets/search_results.dart';

/// Search over the open tab: the filters and the recipes they leave. The
/// text field is in the tab bar, which stays on screen.
class SearchScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final discover = ref.watch(discoverControllerProvider);
    final languageCode = ref.watch(appLocaleProvider).languageCode;

    return NotificationListener<ScrollUpdateNotification>(
      onNotification: _hideKeyboard,
      child: LightPage(
        // The filters scroll to the screen's edge.
        side: 0,
        children: discover.when(
          data: (state) => [
            SearchFilters(
              kitchens: state.offeredKitchens,
              languageCode: languageCode,
            ),
            Padding(
              padding: const .symmetric(horizontal: AppSpacing.screenSide),
              child: SearchResults(state: state, languageCode: languageCode),
            ),
          ],
          loading: () => const [DiscoverLoading()],
          error: (error, _) => [
            DiscoverError(
              error: error,
              onRetry: () => ref.invalidate(discoverControllerProvider),
            ),
          ],
        ),
      ),
    );
  }

  /// A finger that scrolls the results puts the keyboard away. [LightPage]
  /// only does that for text fields inside it.
  bool _hideKeyboard(ScrollUpdateNotification scroll) {
    if (scroll.dragDetails != null && scroll.metrics.axis == .vertical) {
      FocusManager.instance.primaryFocus?.unfocus();
    }

    return false;
  }
}
