import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/l10n/purchase_labels.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/basket/domain/entities/own_item.dart';
import 'package:mise/features/basket/domain/entities/shopping_item.dart';
import 'package:mise/features/basket/presentation/providers/basket_state.dart';
import 'package:mise/features/basket/presentation/widgets/basket_item_row.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';
import 'package:mise/features/basket/presentation/widgets/own_item_field.dart';
import 'package:mise/features/basket/presentation/widgets/own_item_row.dart';
import 'package:mise/features/basket/presentation/widgets/shopping_list_title.dart';

/// The glass card with everything to buy: first what the user typed in, then
/// every ingredient once.
class ShoppingListCard extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onItemTap,
    required this.onKeepAtHome,
    required this.onAddOwn,
    required this.onOwnTap,
    required this.onOwnRemove,
    super.key,
  });

  final BasketState state;
  final String languageCode;
  final ValueChanged<ShoppingItem> onItemTap;
  final VoidCallback onKeepAtHome;
  final ValueChanged<String> onAddOwn;
  final ValueChanged<OwnItem> onOwnTap;
  final ValueChanged<OwnItem> onOwnRemove;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return Padding(
      padding: const .fromLTRB(
        BasketLayout.listSide,
        0,
        BasketLayout.listSide,
        AppSpacing.gap12,
      ),
      child: GlassSurface(
        borderRadius: BasketLayout.listRadius,
        fill: surface.withValues(alpha: AppGlass.meshCardFill),
        // No blur: on the smooth gradient it is invisible and slow.
        blurred: false,
        child: Padding(
          padding: const .fromLTRB(
            BasketLayout.listInset,
            BasketLayout.listInsetTop,
            BasketLayout.listInset,
            BasketLayout.listInsetBottom,
          ),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              ShoppingListTitle(
                newCount: state.newAtHomeIds.length,
                onKeep: onKeepAtHome,
                hasHint: !state.isEmpty,
              ),
              if (state.items.any(PurchaseLabels.isEstimate))
                const _EstimateNote(),
              // Near the top, where the keyboard never covers it. The key
              // keeps its text when the note above appears.
              OwnItemField(key: const ValueKey('field'), onAdd: onAddOwn),
              for (final (index, item) in state.ownItems.indexed)
                OwnItemRow(
                  key: ValueKey(item.name),
                  item: item,
                  onTap: () => onOwnTap(item),
                  onRemove: () => onOwnRemove(item),
                  showsHint: index == 0,
                ),
              for (final item in state.items)
                _Item(
                  item: item,
                  languageCode: languageCode,
                  onTap: () => onItemTap(item),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Says that the sizes in the shop may be different.
class _EstimateNote extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .only(top: AppSpacing.gap6, bottom: AppSpacing.gap10),
      child: Text(
        AppLocalizations.of(context).basketEstimates,
        style: AppTypography.captionSmall.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}

/// Turns one item into words.
class _Item extends StatelessWidget {
  const new({
    required this.item,
    required this.languageCode,
    required this.onTap,
  });

  final ShoppingItem item;
  final String languageCode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return BasketItemRow(
      name: item.ingredient.name.resolve(languageCode),
      recipes: [
        for (final recipe in item.recipes) recipe.title.resolve(languageCode),
      ].join(', '),
      toBuy: PurchaseLabels.toBuy(texts, item),
      needed: PurchaseLabels.needed(texts, item),
      isBought: item.isBought,
      onTap: onTap,
    );
  }
}
