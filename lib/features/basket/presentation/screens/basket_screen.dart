import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/features/basket/data/basket_store.dart';
import 'package:mise/features/basket/presentation/providers/basket_controller.dart';
import 'package:mise/features/basket/presentation/providers/basket_state.dart';
import 'package:mise/features/basket/presentation/widgets/basket_body.dart';
import 'package:mise/features/basket/presentation/widgets/basket_groups.dart';
import 'package:mise/features/basket/presentation/widgets/basket_header.dart';
import 'package:mise/features/basket/presentation/widgets/basket_loading.dart';
import 'package:mise/features/basket/presentation/widgets/basket_message.dart';
import 'package:mise/features/basket/presentation/widgets/basket_rise.dart';
import 'package:mise/features/basket/presentation/widgets/order_card.dart';

/// The Basket tab: what to buy for each recipe, and the order card.
/// Design: `design/screens/Basket.dc.html`.
class BasketScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final basket = ref.watch(basketControllerProvider);

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          BasketHeader(state: basket.value),
          Expanded(
            child: basket.when(
              data: (state) => _Content(state: state),
              loading: () => const BasketLoading(),
              error: (_, _) => BasketMessage(
                text: texts.basketLoadError,
                action: texts.retry,
                onAction: () => ref
                  ..invalidate(basketStoreProvider)
                  ..invalidate(basketControllerProvider),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The loaded basket, or a way to Discover when it is empty.
class _Content extends ConsumerWidget {
  const new({required this.state});

  final BasketState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final controller = ref.read(basketControllerProvider.notifier);

    if (state.groups.isEmpty) {
      return BasketMessage(
        text: texts.basketEmpty,
        action: texts.basketFindRecipe,
        onAction: () => context.goNamed(AppRoute.discover.name),
      );
    }

    return BasketBody(
      list: BasketGroups(
        state: state,
        languageCode: ref.watch(appLocaleProvider).languageCode,
        onItemTap: controller.toggleBought,
      ),
      orderCard: BasketRise(
        order: 2,
        child: OrderCard(
          state: state,
          onNotifyTap: controller.toggleNotifyMe,
          onOrdered: () => AppToast.show(
            context,
            title: texts.basketSaved,
            message: texts.basketSavedMore,
          ),
        ),
      ),
    );
  }
}
