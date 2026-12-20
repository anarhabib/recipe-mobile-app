import 'package:mise/features/recipes/domain/entities/health_limit.dart';
import 'package:mise/features/recipes/domain/entities/health_warning.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/serving_health.dart';

/// Whether a dish is healthy. Calories don't count: a big plate of beans is
/// healthy, and a small piece of fatty meat is not.
///
/// One serving needs enough good food, and not far too much saturated fat,
/// added sugar or salt. Too much of them alone gives a warning, not a "no". The
/// sources, and what this can't know, are in `docs/HEALTHY_FOOD.md`.
abstract final class HealthyCheck {
  /// Nearly a whole portion of vegetables and fruit is enough.
  static const _enoughFresh = 0.9;
  static const _enoughGood = 2.0;

  /// A dish with this share of vegetables and fruit, such as a plain salad,
  /// doesn't need a second kind of food.
  static const _nearlyOnlyFresh = 0.9;

  /// Tap water weighs a lot in a soup, but it isn't food.
  static const _waterId = 'water';

  /// False also when an ingredient's facts are unknown.
  static bool isHealthy(Recipe recipe) {
    final serving = _servingOf(recipe);
    if (serving == null || serving.hasProcessedMeat) return false;

    return _hasGoodFood(serving) &&
        HealthLimit.values.every(
          (limit) => serving.amountOf(limit) <= limit.most,
        );
  }

  /// What one serving has more of than is good, also for a healthy dish.
  /// Empty when an ingredient's facts are unknown.
  static List<HealthWarning> warningsOf(Recipe recipe) {
    return _servingOf(recipe)?.warnings ?? const [];
  }

  /// Null when an ingredient's facts are unknown.
  static ServingHealth? _servingOf(Recipe recipe) {
    final serving = ServingHealth();

    for (final line in recipe.ingredients) {
      final ingredient = line.ingredient;
      if (ingredient.id == _waterId) continue;

      final facts = ingredient.healthPer100g;
      if (facts == null) return null;

      serving.add(
        ingredient,
        facts,
        line.amount * ingredient.gramsPerUnit / recipe.servings,
      );
    }

    return serving;
  }

  static bool _hasGoodFood(ServingHealth serving) {
    final isNearlyOnlyFresh =
        serving.vegetablesAndFruit >= serving.weight * _nearlyOnlyFresh;

    return serving.freshPortions >= _enoughFresh &&
        serving.goodPortions >= _enoughGood &&
        (serving.families >= 2 || isNearlyOnlyFresh);
  }
}
