import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_item.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/basket_target.dart';

/// The dark floating nav. An olive pill slides under the open tab and
/// stretches to fit its label (animation 30 in `docs/DESIGN.md`).
class NavPill extends ConsumerWidget {
  const new({required this.currentIndex, required this.onTap, super.key});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    // Same order as the branches in app_router.dart.
    final tabs = [
      (icon: Icons.home_outlined, label: texts.navDiscover),
      (icon: Icons.schedule, label: texts.navDiary),
      (icon: Icons.shopping_basket_outlined, label: texts.navBasket),
      (icon: Icons.person_outline, label: texts.navProfile),
    ];
    final openWidth = NavItem.openWidth(context, tabs[currentIndex].label);
    // Dots added to the basket fly to its icon.
    const basketIndex = 2;
    final basketKey = ref.watch(basketTargetProvider);

    // Every tab before the open one is closed, so its left edge is simple.
    const closedSlot = AppSpacing.navItem + AppSpacing.gap6;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.inverseSurface,
        borderRadius: AppRadii.pill,
      ),
      child: Padding(
        padding: const .all(AppSpacing.gap8),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: ReducedMotion.duration(context, AppDurations.navSlide),
              curve: AppCurves.spring,
              left: currentIndex * closedSlot,
              top: 0,
              bottom: 0,
              width: openWidth,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: AppRadii.pill,
                ),
              ),
            ),
            Row(
              mainAxisSize: .min,
              spacing: AppSpacing.gap6,
              children: [
                for (var index = 0; index < tabs.length; index++)
                  NavItem(
                    icon: tabs[index].icon,
                    label: tabs[index].label,
                    isActive: index == currentIndex,
                    width: index == currentIndex
                        ? openWidth
                        : AppSpacing.navItem,
                    onTap: () => onTap(index),
                    iconKey: index == basketIndex ? basketKey : null,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
