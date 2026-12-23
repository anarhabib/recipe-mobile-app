import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/core/widgets/content_width.dart';
import 'package:nush/core/widgets/empty_note.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/basket/data/basket_store.dart';
import 'package:nush/features/basket/data/shopping_list.dart';
import 'package:nush/features/basket/presentation/ask_to_clear.dart';
import 'package:nush/features/basket/presentation/providers/basket_controller.dart';
import 'package:nush/features/basket/presentation/providers/basket_state.dart';
import 'package:nush/features/basket/presentation/widgets/basket_body.dart';
import 'package:nush/features/basket/presentation/widgets/basket_header.dart';
import 'package:nush/features/basket/presentation/widgets/basket_home.dart';
import 'package:nush/features/basket/presentation/widgets/basket_loading.dart';
import 'package:nush/features/basket/presentation/widgets/basket_message.dart';
import 'package:nush/features/basket/presentation/widgets/basket_mode_switch.dart';
import 'package:nush/features/basket/presentation/widgets/plan_to_basket_card.dart';
import 'package:nush/features/basket/presentation/widgets/share_bar.dart';
import 'package:nush/features/basket/presentation/widgets/shopping_list_card.dart';
import 'package:nush/features/planner/data/plan_to_buy.dart';
import 'package:nush/features/planner/domain/services/plan_shopping.dart';

/// The Basket tab: one shopping list for all recipes, and the bar
/// that shares it.
/// Design: `docs/DESIGN.md` §5 for the list, and
/// `design/screens/Basket.dc.html` for the rest.
class BasketScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<BasketScreen> createState() => _BasketScreenState();
}

class _BasketScreenState extends ConsumerState<BasketScreen> {
  /// Whether "At home" is shown instead of the shopping list.
  var _showsHome = false;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final basket = ref.watch(basketControllerProvider);

    return SafeArea(
      bottom: false,
      child: ContentWidth(
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            BasketHeader(
              // The count and the bin belong to the shopping list.
              state: _showsHome ? null : basket.value,
              onClear: () async {
                final controller = ref.read(basketControllerProvider.notifier);
                if (await askToClearBasket(context)) controller.clear();
              },
            ),
            BasketModeSwitch(
              toBuyCount: basket.value?.leftCount ?? 0,
              showsHome: _showsHome,
              onChanged: (showsHome) => setState(() => _showsHome = showsHome),
            ),
            Expanded(
              child: _showsHome
                  ? const BasketHome()
                  : basket.when(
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
      ),
    );
  }
}

/// The loaded basket. With nothing left to buy there is nothing to share, so
/// the bar is left out.
class _Content extends StatelessWidget {
  const new({required this.state});

  final BasketState state;

  @override
  Widget build(BuildContext context) {
    return BasketBody(
      list: RiseIn(order: 1, child: _List(state: state)),
      shareBar: state.leftCount == 0
          ? null
          : RiseIn(order: 2, child: ShareBar(state: state)),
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
          onItemRemove: controller.remove,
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
          Padding(
            padding: const .symmetric(horizontal: AppSpacing.screenSide),
            child: RiseIn(
              order: 1,
              child: EmptyNote(
                icon: Icons.shopping_basket_outlined,
                text: texts.basketEmpty,
                actionLabel: texts.basketFindRecipe,
                onAction: () => context.goNamed(AppRoute.discover.name),
              ),
            ),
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
