import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/glass_tab_bar.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/mesh_background.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/recipes/presentation/providers/recipe_search_controller.dart';

/// The frame around the 4 tabs: the shared mesh gradient behind them
/// (`docs/DESIGN.md` §0) and the floating glass tab bar at the bottom.
///
/// [navigationShell] is the open tab. go_router keeps every tab alive, so a
/// tab keeps its scroll position. While search is open, it shows
/// `SearchScreen` over the tab, and the bar has a text field.
class ShellScaffold extends ConsumerWidget {
  const new({
    required this.navigationShell,
    required this.isSearching,
    super.key,
  });

  final StatefulNavigationShell navigationShell;
  final bool isSearching;

  /// In the order of the router's branches.
  static const _tabs = <AppRoute>[.discover, .diary, .basket, .profile];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // The bar is not lifted by the keyboard on its own, so the open search
    // field would hide behind it.
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;

    // extendBody lets the tab run under the floating bar instead of stopping
    // above it.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Dark status bar icons on the light background.
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        extendBody: true,
        body: Stack(
          children: [
            const Positioned.fill(child: MeshBackground()),
            navigationShell,
          ],
        ),
        bottomNavigationBar: Padding(
          padding: .only(bottom: keyboard),
          child: SafeArea(
            minimum: const .only(
              left: AppSpacing.screenSide,
              right: AppSpacing.screenSide,
              bottom: AppSpacing.navBottom,
            ),
            child: Center(
              heightFactor: 1,
              child: RiseIn(
                child: GlassTabBar(
                  currentIndex: navigationShell.currentIndex,
                  onTap: _openTab,
                  isSearching: isSearching,
                  onSearchOpen: () => _openSearch(context, ref),
                  onSearchClose: () => _openTab(navigationShell.currentIndex),
                  onSearchChanged: (query) => ref
                      .read(recipeSearchControllerProvider.notifier)
                      .search(query),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Always the tab's first screen: the only other one is search, which is
  // over once its tab is left.
  void _openTab(int index) {
    navigationShell.goBranch(index, initialLocation: true);
  }

  void _openSearch(BuildContext context, WidgetRef ref) {
    // The last search may still be fading out with its words and filters.
    ref.invalidate(recipeSearchControllerProvider);
    context.go(_tabs[navigationShell.currentIndex].searchPath);
  }
}
