import 'package:nush/features/recipes/domain/entities/food_family.dart';
import 'package:nush/features/recipes/domain/entities/food_group.dart';
import 'package:nush/features/recipes/domain/entities/health_facts.dart';
import 'package:nush/features/recipes/domain/entities/health_limit.dart';
import 'package:nush/features/recipes/domain/entities/health_warning.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';

typedef _Part = ({Ingredient ingredient, double grams, double brings});

/// Adds up what one serving has, for `HealthyCheck`. Everything is in grams,
/// except the portions.
class ServingHealth {
  double weight = 0;
  double vegetablesAndFruit = 0;
  bool hasProcessedMeat = false;

  final Map<FoodFamily, double> _portions = {};

  /// Using less of something is worth it from this share of the limit's total.
  static const _worthIt = 0.25;

  /// With this share of the weight it is the dish itself, such as gnocchi.
  static const _mainPart = 0.5;

  /// How much the serving has of what is limited.
  final Map<HealthLimit, double> _limited = {};

  /// The same, only for what a cook can use less of.
  final Map<HealthLimit, List<_Part>> _changeable = {};

  /// Portions of vegetables and fruit together.
  double get freshPortions =>
      (_portions[FoodFamily.vegetables] ?? 0) +
      (_portions[FoodFamily.fruit] ?? 0);

  /// Portions of all good food together.
  double get goodPortions =>
      _portions.values.fold(0, (sum, portions) => sum + portions);

  /// How many families have at least half a portion.
  int get families => _portions.values.where((it) => it >= 0.5).length;

  /// How much the serving has of [limit].
  double amountOf(HealthLimit limit) => _limited[limit] ?? 0;

  /// Everything there is more of than is good.
  List<HealthWarning> get warnings => [
    for (final limit in HealthLimit.values)
      if (amountOf(limit) > limit.good)
        HealthWarning(
          limit: limit,
          grams: amountOf(limit),
          useLess: _useLessFor(limit),
        ),
  ];

  void add(Ingredient ingredient, HealthFacts facts, double grams) {
    final group = facts.group;

    weight += grams;
    if (group == FoodGroup.processedMeat) hasProcessedMeat = true;
    _addLimited(ingredient, facts, grams);

    final family = group.family;
    if (family == null) return;

    _portions.update(
      family,
      (portions) => portions + grams / group.portion,
      ifAbsent: () => grams / group.portion,
    );
    if (family == FoodFamily.vegetables || family == FoodFamily.fruit) {
      vegetablesAndFruit += grams;
    }
  }

  void _addLimited(Ingredient ingredient, HealthFacts facts, double grams) {
    final group = facts.group;
    final per100g = {
      HealthLimit.salt: facts.salt,
      // Fish, nuts, seeds and soy have good fat.
      if (!group.hasGoodFat) HealthLimit.saturates: facts.saturates,
      if (group == FoodGroup.addedSugar) HealthLimit.addedSugar: facts.sugars,
    };

    for (final MapEntry(key: limit, value: amount) in per100g.entries) {
      final brings = amount * grams / 100;
      _limited[limit] = amountOf(limit) + brings;

      if (!group.canUseLess) continue;
      _changeable.putIfAbsent(limit, () => []).add((
        ingredient: ingredient,
        grams: grams,
        brings: brings,
      ));
    }
  }

  /// What brings the most of [limit], of everything that can be changed.
  Ingredient? _useLessFor(HealthLimit limit) {
    _Part? most;

    for (final part in _changeable[limit] ?? const <_Part>[]) {
      if (part.grams >= weight * _mainPart) continue;
      if (part.brings < amountOf(limit) * _worthIt) continue;
      if (most == null || part.brings > most.brings) most = part;
    }

    return most?.ingredient;
  }
}
