import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';

/// Places the shopping list and the order card. On tall phones the card
/// stays above the tab bar while the list scrolls; on short ones it comes
/// after the list.
///
/// The list keeps its place in the tree when the card appears, so the text
/// field in it keeps the keyboard.
class BasketBody extends StatelessWidget {
  const new({required this.list, required this.orderCard, super.key});

  final Widget list;

  /// Null while the basket is empty.
  final Widget? orderCard;

  @override
  Widget build(BuildContext context) {
    // The bottom padding includes the tab bar, and the keyboard while the
    // search field is open. The card doesn't climb on top of the keyboard.
    final keyboard = MediaQueryData.fromView(View.of(context)).viewInsets;
    final bottom =
        MediaQuery.paddingOf(context).bottom -
        keyboard.bottom +
        AppSpacing.gap12;
    final hasCard = orderCard != null;
    final card = Padding(
      padding: .fromLTRB(
        BasketLayout.orderSide,
        0,
        BasketLayout.orderSide,
        bottom,
      ),
      child: orderCard,
    );
    // Without the card, the list itself ends above the tab bar.
    final lastList = Padding(
      padding: .only(bottom: hasCard ? 0 : bottom),
      child: list,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        // Bigger texts make the card taller, so they need more room.
        final needed = MediaQuery.textScalerOf(context)
            .scale(BasketLayout.pinnedRoom);
        final isPinned = constraints.maxHeight - bottom >= needed;

        if (!isPinned) {
          return SingleChildScrollView(
            child: Column(children: [lastList, if (hasCard) card]),
          );
        }

        return Column(
          children: [
            Expanded(
              child: _BottomFade(child: SingleChildScrollView(child: lastList)),
            ),
            if (hasCard) card,
          ],
        );
      },
    );
  }
}

/// Fades the list out just above the order card, instead of cutting it.
class _BottomFade extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    const visible = AppColors.ink;

    return ShaderMask(
      // Keeps the list only where the gradient is solid; its color doesn't
      // matter.
      blendMode: .dstIn,
      shaderCallback: (bounds) => LinearGradient(
        begin: .bottomCenter,
        end: .topCenter,
        colors: [visible.withValues(alpha: 0), visible],
        stops: [0, BasketLayout.listFade / bounds.height],
      ).createShader(bounds),
      child: child,
    );
  }
}
