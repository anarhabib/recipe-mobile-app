import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_pill.dart';
import 'package:mise/core/theme/app_spacing.dart';

/// The frame around the 4 tabs, with the floating pill nav at the bottom.
///
/// [navigationShell] is the open tab. go_router keeps every tab alive, so a
/// tab keeps its scroll position and its own back stack.
class ShellScaffold extends StatelessWidget {
  const new({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    // extendBody lets the tab run under the floating nav instead of stopping
    // above it.
    return Scaffold(
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: SafeArea(
        minimum: const .only(bottom: AppSpacing.navBottom),
        child: Row(
          mainAxisAlignment: .center,
          children: [
            NavPill(
              currentIndex: navigationShell.currentIndex,
              onTap: _openTab,
            ),
          ],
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
