import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/l10n/shopping_list_text.dart';
import 'package:mise/core/utils/text_sharer.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/basket/data/basket_store.dart';
import 'package:mise/features/basket/data/shopping_list.dart';
import 'package:mise/features/basket/presentation/providers/basket_controller.dart';
import 'package:mise/features/basket/presentation/providers/basket_state.dart';
import 'package:mise/features/basket/presentation/widgets/basket_body.dart';
import 'package:mise/features/basket/presentation/widgets/basket_header.dart';
import 'package:mise/features/basket/presentation/widgets/basket_loading.dart';
import 'package:mise/features/basket/presentation/widgets/basket_message.dart';
import 'package:mise/features/basket/presentation/widgets/order_bar.dart';
import 'package:mise/features/basket/presentation/widgets/order_sheet.dart';
import 'package:mise/features/basket/presentation/widgets/plan_to_basket_card.dart';
import 'package:mise/features/basket/presentation/widgets/shopping_list_card.dart';
import 'package:mise/features/planner/data/plan_to_buy.dart';
import 'package:mise/features/planner/domain/services/plan_shopping.dart';

/// The Basket tab: one shopping list for all recipes, and the order bar.
/// Design: `docs/DESIGN.md` §5 for the list, and
/// `design/screens/Basket.dc.html` for the rest.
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
          BasketHeader(
            state: basket.value,
            onShare: (origin) => _share(context, ref, basket.value, origin),
          ),
          Expanded(
            child: basket.when(
              data: (state) => _Content(state: state),
              loading: () => const BasketLoading(),
              error: (_, _) => SingleChildScrollView(
                child: BasketMessage(
                  text: texts.basketLoadError,
                  action: texts.retry,
                  onAction: () => ref
                    ..invalidate(basketRecipesProvider)
                    ..invalidate(basketStoreProvider)
                    ..invalidate(basketControllerProvider),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Opens the share sheet with what is still to buy. [origin] is the place
  /// of the share button.
  Future<void> _share(
    BuildContext context,
    WidgetRef ref,
    BasketState? state,
    Rect? origin,
  ) async {
    if (state == null) return;

    final texts = AppLocalizations.of(context);
    final text = ShoppingListText.write(
      texts,
      languageCode: ref.read(appLocaleProvider).languageCode,
      items: state.items,
      ownItems: state.ownItems,
    );

    final isOpen = await ref.read(textSharerProvider)(text, origin: origin);
    if (isOpen || !context.mounted) return;

    AppToast.show(
      context,
      title: texts.shareListError,
      message: texts.shareListErrorMore,
    );
  }
}

/// The loaded basket. While it is empty, the order bar is left out.
class _Content extends StatelessWidget {
  const new({required this.state});

  final BasketState state;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return BasketBody(
      list: RiseIn(order: 1, child: _List(state: state)),
      orderBar: state.isEmpty
          ? null
          : RiseIn(
              order: 2,
              child: OrderBar(
                onTap: () => showOrderSheet(
                  context,
                  onOrdered: () => AppToast.show(
                    context,
                    title: texts.basketSaved,
                    message: texts.basketSavedMore,
                  ),
                ),
              ),
            ),
    );
  }
}

/// The list's card, with a way to Discover under it while it is empty.
class _List extends ConsumerWidget {
  const new({required this.state});

  final BasketState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final controller = ref.read(basketControllerProvider.notifier);

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        const _FromPlan(),
        ShoppingListCard(
          state: state,
          languageCode: ref.watch(appLocaleProvider).languageCode,
          onItemTap: controller.toggleBought,
          onAddOwn: controller.addOwn,
          onOwnTap: controller.toggleOwn,
          onOwnRemove: controller.removeOwn,
          onKeepAtHome: () {
            controller.keepBoughtAtHome();
            AppToast.show(
              context,
              title: texts.recipeKeptAtHome,
              message: texts.recipeKeptAtHomeMore,
            );
          },
        ),
        if (state.isEmpty)
          BasketMessage(
            text: texts.basketEmpty,
            action: texts.basketFindRecipe,
            onAction: () => context.goNamed(AppRoute.discover.name),
          ),
      ],
    );
  }
}

/// The plan's card, while the plan needs things that aren't in the list.
class _FromPlan extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(planToBuyProvider);
    if (entries.isEmpty) return const SizedBox.shrink();

    final basket = ref.read(basketStoreProvider.notifier);

    return PlanToBasketCard(
      dishCount: entries.length,
      itemCount: PlanShopping.itemCount(entries),
      onAdd: () async {
        for (final entry in entries) {
          await basket.add(entry);
        }
      },
    );
  }
}
