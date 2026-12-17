import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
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
            _NavPill(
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

class _NavPill extends StatelessWidget {
  const new({required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    // Same order as the branches in app_router.dart.
    final tabs = [
      (icon: Icons.home_outlined, label: texts.navDiscover),
      (icon: Icons.schedule, label: texts.navDiary),
      (icon: Icons.shopping_basket_outlined, label: texts.navBasket),
      (icon: Icons.person_outline, label: texts.navProfile),
    ];

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.inverseSurface,
        borderRadius: AppRadii.pill,
      ),
      child: Padding(
        padding: const .all(AppSpacing.gap8),
        child: Row(
          mainAxisSize: .min,
          spacing: AppSpacing.gap6,
          children: [
            for (var index = 0; index < tabs.length; index++)
              _NavItem(
                icon: tabs[index].icon,
                label: tabs[index].label,
                isActive: index == currentIndex,
                onTap: () => onTap(index),
              ),
          ],
        ),
      ),
    );
  }
}

/// One tab: a round icon, or an olive pill with a label when it is open.
class _NavItem extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final contentColor = isActive
        ? colors.onPrimaryContainer
        : colors.onInverseSurface;
    final iconWidget = Icon(
      icon,
      size: AppSpacing.navIcon,
      color: contentColor,
    );

    return Semantics(
      button: true,
      selected: isActive,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        behavior: .opaque,
        child: Container(
          height: AppSpacing.navItem,
          constraints: const BoxConstraints(minWidth: AppSpacing.navItem),
          padding: isActive
              ? const .symmetric(horizontal: AppSpacing.gap16)
              : .zero,
          decoration: BoxDecoration(
            color: isActive ? colors.primaryContainer : null,
            borderRadius: AppRadii.pill,
          ),
          child: Row(
            mainAxisSize: .min,
            mainAxisAlignment: .center,
            spacing: AppSpacing.gap8,
            children: [
              iconWidget,
              if (isActive)
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelLarge
                      ?.copyWith(color: contentColor),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
