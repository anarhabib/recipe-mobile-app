import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';

/// Who delivers the order, with a "Soon" tag until ordering works.
class OrderPartner extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final texts = AppLocalizations.of(context);

    return Row(
      spacing: AppSpacing.gap12,
      children: [
        Container(
          width: BasketLayout.orderCircle,
          height: BasketLayout.orderCircle,
          decoration: BoxDecoration(
            color: colors.inverseSurface,
            shape: .circle,
          ),
          child: Icon(
            Icons.shopping_bag_outlined,
            size: BasketLayout.orderIcon,
            color: colors.onInverseSurface,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                texts.basketPartner,
                style: AppTypography.captionSmall.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              Text(texts.basketMarket, style: AppTypography.h2),
            ],
          ),
        ),
        const _SoonTag(),
      ],
    );
  }
}

class _SoonTag extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const .only(right: AppSpacing.gap10),
      child: GlassSurface(
        borderRadius: AppRadii.pill,
        fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
        blurred: false,
        shadows: const [],
        child: Padding(
          padding: const .symmetric(
            horizontal: AppSpacing.gap10,
            vertical: AppSpacing.gap6,
          ),
          child: Text(
            AppLocalizations.of(context).basketSoon,
            style: AppTypography.captionSmallStrong.copyWith(
              color: colors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
