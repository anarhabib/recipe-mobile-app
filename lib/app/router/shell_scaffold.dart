import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/glass_tab_bar.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/mesh_background.dart';

/// The frame around the 4 tabs: the shared mesh gradient behind them
/// (`docs/DESIGN.md` §0) and the floating glass tab bar at the bottom.
///
/// [navigationShell] is the open tab. go_router keeps every tab alive, so a
/// tab keeps its scroll position and its own back stack.
class ShellScaffold extends StatelessWidget {
  const new({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    // The bar is not lifted by the keyboard on its own, so the open search
    // field would hide behind it.
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;

    // extendBody lets the tab run under the floating bar instead of stopping
    // above it.
    return Scaffold(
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
            child: GlassTabBar(
              currentIndex: navigationShell.currentIndex,
              onTap: _openTab,
            ),
          ),
        ),
      ),
    );
  }

  // Tapping the open tab again takes it back to its first screen.
  void _openTab(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}
