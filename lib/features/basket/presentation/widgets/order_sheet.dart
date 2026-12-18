import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/widgets/mesh_background.dart';
import 'package:mise/features/basket/presentation/providers/basket_controller.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';
import 'package:mise/features/basket/presentation/widgets/order_card.dart';

/// Slides the order card up over the Basket (animation 42). [onOrdered] is
/// called after the sheet has closed itself.
Future<void> showOrderSheet(
  BuildContext context, {
  required VoidCallback onOrdered,
}) {
  return showModalBottomSheet<void>(
    context: context,
    // Over the tab bar too.
    useRootNavigator: true,
    // As tall as the card, also when that is more than half the screen.
    isScrollControlled: true,
    useSafeArea: true,
    clipBehavior: .antiAlias,
    shape: RoundedRectangleBorder(borderRadius: BasketLayout.orderSheetRadius),
    sheetAnimationStyle: AnimationStyle(
      duration: ReducedMotion.duration(context, AppDurations.orderSheetEnter),
      reverseDuration: ReducedMotion.duration(
        context,
        AppDurations.orderSheetExit,
      ),
      curve: AppCurves.smoothOut,
    ),
    builder: (sheetContext) => _OrderSheet(
      onOrdered: () {
        Navigator.of(sheetContext).pop();
        onOrdered();
      },
    ),
  );
}

class _OrderSheet extends ConsumerWidget {
  const new({required this.onOrdered});

  final VoidCallback onOrdered;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(basketControllerProvider).value;
    if (state == null) return const SizedBox.shrink();

    final bottom = MediaQuery.paddingOf(context).bottom;

    return MeshBackground(
      child: SingleChildScrollView(
        padding: .fromLTRB(
          BasketLayout.orderSide,
          BasketLayout.orderSide,
          BasketLayout.orderSide,
          BasketLayout.orderSide + bottom,
        ),
        child: OrderCard(
          state: state,
          onNotifyTap: ref
              .read(basketControllerProvider.notifier)
              .toggleNotifyMe,
          onOrdered: onOrdered,
        ),
      ),
    );
  }
}
