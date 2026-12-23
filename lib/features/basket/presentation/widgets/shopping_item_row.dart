import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/l10n/purchase_labels.dart';
import 'package:nush/core/widgets/swipe_to_remove.dart';
import 'package:nush/features/basket/domain/entities/shopping_item.dart';
import 'package:nush/features/basket/presentation/widgets/basket_item_row.dart';

/// One ingredient of the recipes: turns it into words. A tap ticks it off,
/// and a swipe to the left removes it.
class ShoppingItemRow extends StatelessWidget {
  const new({
    required this.item,
    required this.languageCode,
    required this.onTap,
    required this.onRemove,
    this.showsHint = false,
    super.key,
  });

  final ShoppingItem item;
  final String languageCode;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  /// Whether this row shows how it is removed.
  final bool showsHint;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final name = item.ingredient.name.resolve(languageCode);

    return SwipeToRemove(
      semanticLabel: texts.ownItemRemove(name),
      onRemove: onRemove,
      showsHint: showsHint,
      isClipped: true,
      child: BasketItemRow(
        name: name,
        recipes: [
          for (final recipe in item.recipes) recipe.title.resolve(languageCode),
        ].join(', '),
        toBuy: PurchaseLabels.toBuy(texts, item),
        needed: PurchaseLabels.needed(texts, item),
        isBought: item.isBought,
        onTap: onTap,
      ),
    );
  }
}
