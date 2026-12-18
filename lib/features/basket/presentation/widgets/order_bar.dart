import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';
import 'package:mise/features/basket/presentation/widgets/soon_tag.dart';

/// One slim line for ordering with Wolt Market, so the list keeps the
/// screen for people who do the shopping themselves. A tap opens the order
/// card in a sheet.
class OrderBar extends StatelessWidget {
  const new({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return MergeSemantics(
      child: Pressable(
        onTap: onTap,
        child: GlassSurface(
          borderRadius: BasketLayout.orderBarRadius,
          fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
          // See ShoppingListCard: no blur on the smooth gradient.
          blurred: false,
          child: Padding(
            padding: const .all(BasketLayout.orderInset),
            child: Row(
              spacing: AppSpacing.gap12,
              children: [
                const _Bag(),
                Expanded(
                  child: Text(
                    AppLocalizations.of(context).basketMarket,
                    style: AppTypography.titleSmall,
                  ),
                ),
                const SoonTag(),
                Padding(
                  padding: const .only(right: AppSpacing.gap6),
                  child: Icon(
                    Icons.keyboard_arrow_up_rounded,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Bag extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: BasketLayout.orderBarCircle,
      height: BasketLayout.orderBarCircle,
      decoration: BoxDecoration(color: colors.inverseSurface, shape: .circle),
      child: Icon(
        Icons.shopping_bag_outlined,
        size: BasketLayout.orderBarIcon,
        color: colors.onInverseSurface,
      ),
    );
  }
}
