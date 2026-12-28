import 'dart:math';

import 'package:nush/features/pantry/domain/entities/pantry_item.dart';
import 'package:nush/features/pantry/domain/services/pantry_overview.dart';
import 'package:nush/features/pantry/domain/services/shelf_life.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:nush/features/recipes/domain/services/pantry_match.dart';

/// Orders our recipes for today by rules alone: no AI, so nothing is made
/// up and it costs nothing.
abstract final class TodayPicks {
  /// How many dishes one suggestion shows.
  static const size = 3;

  /// A food is used first when it has at most this many days left.
  static const _soonDays = 2;

  /// The best first. In this order: what fits the calories left today, uses
  /// more food that has to be eaten soon, and misses less at home.
  ///
  /// [recipes] must already be safe for the user. A dish in [eatenIds] is
  /// left out. [caloriesLeft] is null while it isn't known.
  static List<Recipe> ranked(
    List<Recipe> recipes, {
    required Map<String, PantryItem> pantry,
    required Set<String> eatenIds,
    required DateTime today,
    double? caloriesLeft,
  }) {
    final soon = soonIds(pantry, today);
    final atHome = pantry.keys.toSet();
    final fresh = [
      for (final recipe in recipes)
        if (!eatenIds.contains(recipe.id)) recipe,
    ];
    final order = _turned(fresh, today);
    final keys = {
      for (final (index, recipe) in order.indexed)
        recipe.id: [
          if (_fits(recipe, caloriesLeft)) 0 else 1,
          -_uses(recipe, soon),
          _gap(recipe, atHome),
          index,
        ],
    };

    return order..sort((a, b) => _compare(keys[a.id]!, keys[b.id]!));
  }

  /// The ids of what is at home and has to be eaten soon.
  static Set<String> soonIds(Map<String, PantryItem> pantry, DateTime today) {
    return {
      for (final item in pantry.values)
        if (_isSoon(item, today)) item.id,
    };
  }

  static bool _isSoon(PantryItem item, DateTime today) {
    final limit = ShelfLife.fridgeDays[item.id];
    final days = PantryOverview.daysAtHome(item, today);
    if (limit == null || days == null) return false;
    if (PantryOverview.placeOf(item) != PantryPlace.fridge) return false;

    return limit - days <= _soonDays;
  }

  /// How far from cookable: 0 to 2 missing, and one step for all the rest,
  /// so that short recipes don't win every day while little is at home.
  static int _gap(Recipe recipe, Set<String> atHome) {
    const far = PantryMatch.maxMissing + 1;
    final usesPantry = _uses(recipe, atHome) > 0;
    if (!usesPantry) return far;

    return min(PantryMatch.missingCount(recipe, atHome), far);
  }

  static bool _fits(Recipe recipe, double? caloriesLeft) {
    if (caloriesLeft == null) return true;

    return NutritionCalculator.perServing(recipe).calories <= caloriesLeft;
  }

  static int _uses(Recipe recipe, Set<String> ids) {
    return {
      for (final line in recipe.ingredients)
        if (ids.contains(line.ingredient.id)) line.ingredient.id,
    }.length;
  }

  /// Starts at another dish each day, so that equal ones take turns.
  static List<Recipe> _turned(List<Recipe> recipes, DateTime today) {
    if (recipes.isEmpty) return [];

    final day = DateTime.utc(today.year, today.month, today.day);
    final days = day.millisecondsSinceEpoch ~/ Duration.millisecondsPerDay;
    // A step over a whole suggestion, so tomorrow's is another one.
    final start = days * size % recipes.length;

    return [...recipes.sublist(start), ...recipes.sublist(0, start)];
  }

  static int _compare(List<int> a, List<int> b) {
    for (var i = 0; i < a.length; i++) {
      final difference = a[i].compareTo(b[i]);
      if (difference != 0) return difference;
    }

    return 0;
  }
}
