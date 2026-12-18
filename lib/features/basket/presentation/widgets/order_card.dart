import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/glass_glint.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/basket/presentation/providers/basket_state.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';
import 'package:mise/features/basket/presentation/widgets/notify_row.dart';
import 'package:mise/features/basket/presentation/widgets/order_button.dart';
import 'package:mise/features/basket/presentation/widgets/order_fact.dart';
import 'package:mise/features/basket/presentation/widgets/order_partner.dart';

/// The light glass card for ordering with Wolt Market. A highlight sweeps
/// over it once when it appears (animation 23).
class OrderCard extends StatelessWidget {
  const new({
    required this.state,
    required this.onNotifyTap,
    required this.onOrdered,
    super.key,
  });

  final BasketState state;
  final VoidCallback onNotifyTap;
  final VoidCallback onOrdered;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return GlassSurface(
      borderRadius: BasketLayout.orderRadius,
      fill: surface.withValues(alpha: AppGlass.meshCardFill),
      // See ShoppingListCard: no blur on the smooth gradient.
      blurred: false,
      child: Stack(
        children: [
          Padding(
            padding: const .all(BasketLayout.orderInset),
            child: Column(
              crossAxisAlignment: .stretch,
              spacing: AppSpacing.gap8,
              children: [
                const OrderPartner(),
                const _Facts(),
                NotifyRow(isOn: state.notifyMe, onTap: onNotifyTap),
                OrderButton(
                  leftCount: state.leftCount,
                  leftRose: state.leftRose,
                  onOrdered: onOrdered,
                ),
              ],
            ),
          ),
          const Positioned.fill(child: GlassGlint()),
        ],
      ),
    );
  }
}

/// How and where the order arrives.
class _Facts extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    // Both tiles are as tall as the taller one.
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap8,
        children: [
          Expanded(
            child: OrderFact(
              label: texts.basketDelivery,
              value: texts.basketCourier,
            ),
          ),
          Expanded(
            child: OrderFact(
              label: texts.basketAddress,
              value: texts.basketNoAddress,
            ),
          ),
        ],
      ),
    );
  }
}
