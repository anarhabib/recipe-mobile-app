import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/l10n/own_amount_label.dart';
import 'package:mise/core/l10n/purchase_labels.dart';
import 'package:mise/features/basket/domain/entities/own_item.dart';
import 'package:mise/features/basket/domain/entities/shopping_item.dart';

/// Writes the shopping list as a tidy text, to send or to keep in a notes
/// app.
abstract final class ShoppingListText {
  static const _noBreakSpace = '\u00A0';
  static const _bullet = '▫️';

  /// What is not bought yet, one thing per line, in the order of the
  /// Basket, under the dishes it is for.
  static String write(
    AppLocalizations texts, {
    required String languageCode,
    required List<ShoppingItem> items,
    required List<OwnItem> ownItems,
  }) {
    final left = items.where((item) => !item.isBought).toList();
    final dishes = {
      for (final item in left)
        for (final recipe in item.recipes) recipe.title.resolve(languageCode),
    };

    final lines = [
      '🛒 ${texts.basketToBuy}',
      if (dishes.isNotEmpty) dishes.join(', '),
      '',
      for (final item in ownItems)
        if (!item.isBought) '$_bullet ${_ownLine(texts, item)}',
      for (final item in left) '$_bullet ${_line(texts, item, languageCode)}',
      '',
      if (left.any(PurchaseLabels.isEstimate)) texts.shareListEstimates,
      '${texts.logoWordmark}.',
    ];

    // Other apps break long lines in their own way.
    return lines.join('\n').replaceAll(_noBreakSpace, ' ');
  }

  /// Such as `Çörək: 2 ədəd`.
  static String _ownLine(AppLocalizations texts, OwnItem item) {
    final amount = item.amount;
    if (amount == null) return item.name;

    return '${item.name}: ${ownAmountLabel(texts, amount)}';
  }

  /// Such as `Soğan: ≈ 150 q`. When it isn't known how something is sold,
  /// it says how much is needed.
  static String _line(
    AppLocalizations texts,
    ShoppingItem item,
    String languageCode,
  ) {
    final name = item.ingredient.name.resolve(languageCode);
    final amount =
        PurchaseLabels.toBuy(texts, item) ?? PurchaseLabels.needed(texts, item);

    return amount == null ? name : '$name: $amount';
  }
}
