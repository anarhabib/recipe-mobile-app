import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/layout/app_layout.dart';
import 'package:mise/core/layout/window_size.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/features/recipes/presentation/providers/discover_controller.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_error.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_loading.dart';
import 'package:mise/features/recipes/presentation/widgets/search_filters.dart';
import 'package:mise/features/recipes/presentation/widgets/search_results.dart';

/// Search over the open tab: the filters and the recipes they leave. The
/// text field is in the tab bar, which stays on screen. With the bar at the
/// left, the field is at the top of this page.
class SearchScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final discover = ref.watch(discoverControllerProvider);
    final languageCode = ref.watch(appLocaleProvider).languageCode;

    return NotificationListener<ScrollUpdateNotification>(
      onNotification: _hideKeyboard,
      child: _BelowField(
        child: LightPage(
          maxWidth: double.infinity,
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

/// Leaves room at the top for the field when it is there.
class _BelowField extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final field = WindowSize.of(context).isExpanded
        ? AppLayout.searchSpace
        : 0.0;

    return MediaQuery(
      data: media.copyWith(
        padding: media.padding.copyWith(top: media.padding.top + field),
      ),
      child: child,
    );
  }
}
