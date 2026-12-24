import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/recipes/domain/entities/allergen.dart';
import 'package:nush/features/recipes/domain/entities/food_check.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';

/// The words for allergens and for what a dish has of them.
abstract final class FoodTexts {
  static String allergen(AppLocalizations texts, Allergen allergen) {
    return switch (allergen) {
      .gluten => texts.allergyGluten,
      .milk => texts.allergyMilk,
      .eggs => texts.allergyEggs,
      .fish => texts.allergyFish,
      .crustaceans => texts.allergyCrustaceans,
      .molluscs => texts.allergyMolluscs,
      .peanuts => texts.allergyPeanuts,
      .treeNuts => texts.allergyTreeNuts,
      .soy => texts.allergySoy,
      .sesame => texts.allergySesame,
      .celery => texts.allergyCelery,
      .mustard => texts.allergyMustard,
      .sulphites => texts.allergySulphites,
      .lupin => texts.allergyLupin,
    };
  }

  /// What to warn about, the surest first. Empty for a clear dish.
  static List<String> warnings(
    AppLocalizations texts,
    FoodCheck check,
    Iterable<Ingredient> ingredients,
    String languageCode,
  ) {
    String names(Set<Allergen> allergens) {
      return allergens.map((it) => allergen(texts, it)).join(', ');
    }

    final found = [
      for (final it in check.contains) allergen(texts, it),
      for (final it in ingredients)
        if (check.unwantedIds.contains(it.id)) it.name.resolve(languageCode),
    ];

    return [
      if (found.isNotEmpty) texts.allergyContains(found.join(', ')),
      if (check.mayContain.isNotEmpty)
        texts.allergyMay(names(check.mayContain)),
      if (check.isUnknown) texts.allergyUnknown,
      if (check.isUnchecked) texts.allergyUnchecked,
    ];
  }
}
