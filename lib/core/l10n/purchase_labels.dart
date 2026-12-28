import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/l10n/recipe_labels.dart';
import 'package:nush/features/basket/domain/entities/purchase.dart';
import 'package:nush/features/basket/domain/entities/shopping_item.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:nush/features/recipes/domain/entities/pack_kind.dart';
import 'package:nush/features/recipes/domain/entities/pack_unit.dart';

/// Writes the shopping list's amounts in the app's language.
abstract final class PurchaseLabels {
  static const _thousand = 1000;
  static const _noBreakSpace = '\u00A0';

  // Stands before an amount that can be different in the shop.
  static const _about = '≈';

  /// Whether what to buy is an estimate: the usual size of a pack, or pieces
  /// turned into a weight.
  static bool isEstimate(ShoppingItem item) {
    return switch (item.purchase) {
      PurchasePacks() => true,
      PurchaseWeight(:final grams) =>
        item.ingredient.unit != IngredientUnit.gram || grams != item.needed,
      PurchasePieces() || PurchaseBunches() || PurchaseAsNeeded() => false,
    };
  }

  /// What to buy, such as `≈ 1 paket · 800 q`. Null when it isn't known how
  /// the ingredient is sold.
  static String? toBuy(AppLocalizations texts, ShoppingItem item) {
    final text = _purchase(texts, item);
    if (text == null || !isEstimate(item)) return text;

    return '$_about$_noBreakSpace$text';
  }

  static String? _purchase(AppLocalizations texts, ShoppingItem item) {
    return switch (item.purchase) {
      PurchasePacks(:final count, :final kind, :final size, :final unit) =>
        _packs(texts, kind, count, _size(texts, unit, size)),
      PurchaseWeight(:final grams) => _grams(texts, grams),
      PurchasePieces(:final count) => texts.amountPieces(count),
      PurchaseBunches() => texts.buyBunches,
      PurchaseAsNeeded() => null,
    };
  }

  /// What the recipes need, such as `480 q lazımdır`. Null when that is
  /// exactly what to buy.
  static String? needed(AppLocalizations texts, ShoppingItem item) {
    final amount = _amount(texts, item);

    return amount == toBuy(texts, item) ? null : texts.basketNeeded(amount);
  }

  static String _amount(AppLocalizations texts, ShoppingItem item) {
    final isHeavy =
        item.ingredient.unit == IngredientUnit.gram && item.needed >= _thousand;

    return isHeavy
        ? _grams(texts, item.needed)
        : RecipeLabels.ingredientAmount(texts, item.ingredient, item.needed);
  }

  static String _packs(
    AppLocalizations texts,
    PackKind kind,
    int count,
    String sizeText,
  ) {
    // A long text breaks before the size, not between 8 and its unit.
    final size = sizeText.replaceAll(' ', _noBreakSpace);

    return switch (kind) {
      PackKind.pack => texts.buyPacks(count, size),
      PackKind.jar => texts.buyJars(count, size),
      PackKind.bottle => texts.buyBottles(count, size),
    };
  }

  static String _size(AppLocalizations texts, PackUnit unit, double size) {
    return switch (unit) {
      PackUnit.gram => _grams(texts, size),
      PackUnit.millilitre when size >= _thousand => texts.amountLitres(
        size / _thousand,
      ),
      PackUnit.millilitre => texts.amountMillilitres(size),
      PackUnit.piece => texts.amountPieces(size),
      PackUnit.sheet => texts.amountSheets(size),
    };
  }

  /// From 1000 g it says kilograms, as on a pack.
  static String _grams(AppLocalizations texts, double grams) {
    return grams >= _thousand
        ? texts.amountKilograms(grams / _thousand)
        : texts.amountGrams(grams);
  }
}
