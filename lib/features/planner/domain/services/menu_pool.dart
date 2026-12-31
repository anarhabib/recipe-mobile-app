import 'package:nush/features/planner/domain/entities/menu_request.dart';
import 'package:nush/features/planner/domain/entities/menu_task.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_category.dart';
import 'package:nush/features/recipes/domain/services/healthy_check.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';

/// A recipe with one serving's nutrition, worked out once.
typedef MenuDish = ({Recipe recipe, Nutrition perServing});

/// The dishes a week menu may choose from.
class MenuPool {
  factory(List<Recipe> recipes, MenuRequest request) {
    final dishes = [
      for (final recipe in recipes)
        if (_isAllowed(recipe, request))
          (recipe: recipe, perServing: NutritionCalculator.perServing(recipe)),
    ];

    return MenuPool._(
      avoidsRepeats: request.avoidsRepeats,
      breakfasts: [
        for (final dish in dishes)
          if (dish.recipe.categories.contains(RecipeCategory.breakfast)) dish,
      ],
      mains: [
        for (final dish in dishes)
          if (_isMain(dish)) dish,
      ],
    );
  }

  const new _({
    required this._avoidsRepeats,
    required this._breakfasts,
    required this._mains,
  });

  final bool _avoidsRepeats;

  final List<MenuDish> _breakfasts;
  final List<MenuDish> _mains;

  /// A lunch or dinner with fewer kilocalories is only a side dish, such as
  /// a plain salad.
  static const _minMainCalories = 200.0;

  static const _mainCategories = <RecipeCategory>{.bowl, .hearty, .soup};

  /// The dishes [task] may get. When repeats are not wanted, those in
  /// [usedIds] are left out, unless no dish but [shownId] would be left:
  /// a repeated dish is better than an empty meal.
  List<MenuDish> dishesFor(
    MenuTask task, {
    required Set<String> usedIds,
    String? shownId,
  }) {
    final dishes = task.isBreakfast ? _breakfasts : _mains;
    if (!_avoidsRepeats) return dishes;

    final unused = [
      for (final dish in dishes)
        if (!usedIds.contains(dish.recipe.id)) dish,
    ];
    final hasOther = unused.any((dish) => dish.recipe.id != shownId);

    return hasOther ? unused : dishes;
  }

  static bool _isAllowed(Recipe recipe, MenuRequest request) {
    final diet = request.diet;
    if (diet != null && !recipe.diets.contains(diet)) return false;

    return !request.isHealthyOnly || HealthyCheck.isHealthy(recipe);
  }

  static bool _isMain(MenuDish dish) {
    return dish.recipe.categories.any(_mainCategories.contains) &&
        dish.perServing.calories >= _minMainCalories;
  }
}
