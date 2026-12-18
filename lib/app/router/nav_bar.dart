import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_active_circle.dart';
import 'package:mise/app/router/nav_layout.dart';
import 'package:mise/app/router/nav_tab.dart';
import 'package:mise/app/router/nav_tabs.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/widgets/basket_target.dart';
import 'package:mise/core/widgets/glass_surface.dart';

/// The light glass bar holding the 4 tab circles (`docs/DESIGN.md` §1c).
///
/// While search opens, the other circles fold to nothing, so the bar
/// shrinks around the open tab. Tapping that tab then closes search.
class NavBar extends ConsumerWidget {
  const new({
    required this.tabs,
    required this.currentIndex,
    required this.onTap,
    required this.isSearching,
    required this.onBack,
    required this.progress,
    super.key,
  });

  final List<NavTabInfo> tabs;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool isSearching;

  /// Closes search.
  final VoidCallback onBack;

  /// How far search has opened, from 0 to 1. The spring can overshoot.
  final double progress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    // Dots added to the basket fly to its icon (animation 10).
    final basketKey = ref.watch(basketTargetProvider);
    final shown = (1 - progress).clamp(0.0, 1.0);
    // While searching, the open tab's name says that it closes search.
    final backLabel = AppLocalizations.of(context)
        .navBackToTab(tabs[currentIndex].label);

    return GlassSurface(
      borderRadius: NavLayout.barRadius,
      fill: colors.surface.withValues(alpha: AppGlass.barFill),
      shadows: AppShadows.glassBar,
      child: Padding(
        padding: const .all(NavLayout.barInset),
        child: Stack(
          children: [
            NavActiveCircle(index: currentIndex, slot: NavLayout.slot * shown),
            Row(
              mainAxisSize: .min,
              spacing: NavLayout.circleGap * shown,
              children: [
                for (var index = 0; index < tabs.length; index++)
                  Opacity(
                    opacity: index == currentIndex ? 1 : shown,
                    child: NavTab(
                      icon: tabs[index].icon,
                      label: _isBack(index) ? backLabel : tabs[index].label,
                      isActive: index == currentIndex,
                      isHidden: isSearching && index != currentIndex,
                      onTap: _isBack(index) ? onBack : () => onTap(index),
                      width: index == currentIndex
                          ? NavLayout.circle
                          : NavLayout.circle * shown,
                      iconKey: index == basketTabIndex ? basketKey : null,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  bool _isBack(int index) => isSearching && index == currentIndex;
}
