import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/glass_tab_bar.dart';
import 'package:nush/app/router/glass_tab_rail.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/layout/app_layout.dart';
import 'package:nush/core/layout/window_size.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/status_bar.dart';
import 'package:nush/core/widgets/mesh_background.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/recipes/presentation/providers/recipe_search_controller.dart';

/// The frame around the 4 tabs: the shared mesh gradient behind them
/// (`docs/DESIGN.md` §0) and the floating glass tab bar, at the bottom or at
/// the left of a wide screen.
///
/// [navigationShell] is the open tab. go_router keeps every tab alive, so a
/// tab keeps its scroll position. While search is open, it shows
/// `SearchScreen` over the tab, and the bar has a text field.
class ShellScaffold extends ConsumerStatefulWidget {
  const new({
    required this.navigationShell,
    required this.isSearching,
    super.key,
  });

  final StatefulNavigationShell navigationShell;
  final bool isSearching;

  @override
  ConsumerState<ShellScaffold> createState() => _ShellScaffoldState();
}

class _ShellScaffoldState extends ConsumerState<ShellScaffold> {
  /// In the order of the router's branches.
  static const _tabs = <AppRoute>[.discover, .diary, .basket, .profile];

  // The field keeps its text when a fold moves the bar.
  final GlobalKey _searchKey = GlobalKey(debugLabel: 'nav search');

  int get _index => widget.navigationShell.currentIndex;

  // Always the tab's first screen: the only other one is search, which is
  // over once its tab is left.
  void _openTab(int index) {
    widget.navigationShell.goBranch(index, initialLocation: true);
  }

  void _openSearch() {
    // The last search may still be fading out with its words and filters.
    ref.invalidate(recipeSearchControllerProvider);
    context.go(_tabs[_index].searchPath);
  }

  void _search(String query) {
    ref.read(recipeSearchControllerProvider.notifier).search(query);
  }

  @override
  Widget build(BuildContext context) {
    final hasRail = WindowSize.of(context).isExpanded;

    // extendBody lets the tab run under the floating bar instead of stopping
    // above it.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: statusBarFor(context),
      child: Scaffold(
        extendBody: true,
        body: Stack(
          children: [
            const Positioned.fill(child: MeshBackground()),
            _BesideRail(hasRail: hasRail, child: widget.navigationShell),
            if (hasRail) Positioned.fill(child: _rail()),
          ],
        ),
        bottomNavigationBar: hasRail ? null : _BottomPlace(child: _bar()),
      ),
    );
  }

  Widget _bar() {
    return GlassTabBar(
      currentIndex: _index,
      onTap: _openTab,
      isSearching: widget.isSearching,
      onSearchOpen: _openSearch,
      onSearchClose: () => _openTab(_index),
      onSearchChanged: _search,
      searchKey: _searchKey,
    );
  }

  Widget _rail() {
    return RiseIn(
      child: GlassTabRail(
        currentIndex: _index,
        onTap: _openTab,
        isSearching: widget.isSearching,
        onSearchOpen: _openSearch,
        onSearchClose: () => _openTab(_index),
        onSearchChanged: _search,
        searchKey: _searchKey,
      ),
    );
  }
}

/// Tells the open tab that the bar at the left takes some of its width, the
/// same way a notch does, so every `SafeArea` stays clear of it.
class _BesideRail extends StatelessWidget {
  const new({required this.hasRail, required this.child});

  final bool hasRail;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final rail = hasRail ? AppLayout.railSpace : 0.0;

    // Also without the rail, so the tab keeps its place in the tree.
    return MediaQuery(
      data: media.copyWith(
        padding: media.padding.copyWith(left: media.padding.left + rail),
      ),
      child: child,
    );
  }
}

/// The bar's place at the bottom of the screen.
class _BottomPlace extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    // The bar is not lifted by the keyboard on its own, so the open search
    // field would hide behind it.
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: .only(bottom: keyboard),
      child: SafeArea(
        minimum: const .only(
          left: AppSpacing.screenSide,
          right: AppSpacing.screenSide,
          bottom: AppSpacing.navBottom,
        ),
        child: Center(heightFactor: 1, child: RiseIn(child: child)),
      ),
    );
  }
}
