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
import 'package:mise/core/widgets/count_badge.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/basket/data/shopping_list.dart';

/// The light glass bar holding the 4 tab circles (`docs/DESIGN.md` §1c).
///
/// While search opens, the other circles fold to nothing, so the bar
/// shrinks around the open tab. Tapping that tab then closes search.
///
/// On a wide screen the bar stands at the left ([axis] is vertical). There
/// is room for everything, so nothing folds.
class NavBar extends ConsumerWidget {
  const new({
    required this.tabs,
    required this.currentIndex,
    required this.onTap,
    required this.isSearching,
    required this.onBack,
    this.progress = 0,
    this.axis = .horizontal,
    super.key,
  });

  final List<NavTabInfo> tabs;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool isSearching;

  /// Closes search.
  final VoidCallback onBack;

  /// How far search has opened, from 0 to 1.
  final double progress;
  final Axis axis;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    // Dots added to the basket fly to its icon (animation 10).
    final basketKey = ref.watch(basketTargetProvider);
    final folds = axis == .horizontal;
    final shown = (1 - progress).clamp(0.0, 1.0);
    // While searching, the open tab's name says that it closes search.
    final texts = AppLocalizations.of(context);
    final backLabel = texts.navBackToTab(tabs[currentIndex].label);
    // The open Basket shows its count itself.
    final basketCount = currentIndex == basketTabIndex
        ? 0
        : ref.watch(basketCountProvider);

    return GlassSurface(
      borderRadius: NavLayout.barRadius,
      fill: colors.surface.withValues(alpha: AppGlass.barFill),
      shadows: AppShadows.glassBar,
      child: Padding(
        padding: const .all(NavLayout.barInset),
        child: Stack(
          children: [
            NavActiveCircle(
              index: currentIndex,
              slot: NavLayout.slot * shown,
              axis: axis,
            ),
            Flex(
              direction: axis,
              mainAxisSize: .min,
              spacing: NavLayout.circleGap * shown,
              children: [
                for (var index = 0; index < tabs.length; index++)
                  Opacity(
                    opacity: index == currentIndex ? 1 : shown,
                    child: NavTab(
                      icon: tabs[index].icon,
                      label: switch (index) {
                        _ when _isBack(index) => backLabel,
                        basketTabIndex when basketCount > 0 =>
                          texts.basketWithCount(basketCount),
                        _ => tabs[index].label,
                      },
                      isActive: index == currentIndex,
                      isHidden: folds && isSearching && index != currentIndex,
                      onTap: _isBack(index) ? onBack : () => onTap(index),
                      width: index == currentIndex
                          ? NavLayout.circle
                          : NavLayout.circle * shown,
                      iconKey: index == basketTabIndex ? basketKey : null,
                      badge: index == basketTabIndex
                          ? CountBadge(count: basketCount)
                          : null,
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
