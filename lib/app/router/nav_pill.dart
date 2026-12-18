import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_capsule.dart';
import 'package:mise/app/router/nav_fade.dart';
import 'package:mise/app/router/nav_layout.dart';
import 'package:mise/app/router/nav_tab.dart';
import 'package:mise/app/router/nav_tabs.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/widgets/basket_target.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';

/// The glass pill with the 4 icon-only tabs (`docs/DESIGN.md` §1c).
///
/// While search is open, it shrinks to a circle that shows only the open
/// tab's icon. Tapping that circle closes search.
class NavPill extends ConsumerWidget {
  const new({
    required this.tabs,
    required this.currentIndex,
    required this.onTap,
    required this.isSearching,
    required this.onBack,
    required this.backLabel,
    required this.width,
    required this.openWidth,
    super.key,
  });

  final List<NavTabInfo> tabs;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool isSearching;

  /// Closes search.
  final VoidCallback onBack;

  /// Screen reader name of the circle shown while search is open.
  final String backLabel;

  /// The pill's width right now, which changes during the search morph.
  final double width;

  /// The width with all tabs showing.
  final double openWidth;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    // Dots added to the basket fly to its icon (animation 10).
    final basketKey = ref.watch(basketTargetProvider);
    final slotWidth = (openWidth - NavLayout.capsuleInsetX * 2) / tabs.length;

    return GlassSurface(
      borderRadius: AppRadii.pill,
      fill: colors.surface.withValues(alpha: AppGlass.barFill),
      shadows: AppShadows.glassBar,
      child: SizedBox(
        width: width,
        height: NavLayout.height,
        child: Stack(
          children: [
            NavFade(
              visible: !isSearching,
              // The tabs keep their full width while the pill shrinks, and
              // the pill's round clip hides what sticks out.
              child: OverflowBox(
                alignment: .centerLeft,
                minWidth: openWidth,
                maxWidth: openWidth,
                child: Stack(
                  children: [
                    NavCapsule(index: currentIndex, slotWidth: slotWidth),
                    Padding(
                      padding: const .symmetric(
                        horizontal: NavLayout.capsuleInsetX,
                      ),
                      child: Row(
                        children: [
                          for (var index = 0; index < tabs.length; index++)
                            Expanded(
                              child: NavTab(
                                icon: tabs[index].icon,
                                filledIcon: tabs[index].filledIcon,
                                label: tabs[index].label,
                                isActive: index == currentIndex,
                                onTap: () => onTap(index),
                                iconKey: index == basketTabIndex
                                    ? basketKey
                                    : null,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            NavFade(
              visible: isSearching,
              child: Pressable(
                onTap: onBack,
                pressedScale: NavLayout.lensScale,
                duration: AppDurations.lensPress,
                semanticLabel: backLabel,
                child: SizedBox.square(
                  dimension: NavLayout.closedWidth,
                  child: Icon(
                    tabs[currentIndex].icon,
                    size: NavLayout.backIcon,
                    color: colors.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
