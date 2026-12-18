import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';
import 'package:mise/features/basket/presentation/widgets/soon_tag.dart';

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
        const Padding(
          padding: .only(right: AppSpacing.gap10),
          child: SoonTag(),
        ),
      ],
    );
  }
}
