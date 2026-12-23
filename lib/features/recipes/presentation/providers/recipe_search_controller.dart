import 'package:nush/features/recipes/domain/entities/diet.dart';
import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/domain/entities/search_criteria.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recipe_search_controller.g.dart';

/// What is typed and picked in search. It is forgotten when search closes.
///
/// Picking a filter's chosen value again removes it.
@riverpod
class RecipeSearchController extends _$RecipeSearchController {
  @override
  SearchCriteria build() => const SearchCriteria();

  void search(String query) => state = state.copyWith(query: query);

  void toggleCategory(MealCategory category) {
    state = state.copyWith(
      category: state.category == category ? null : category,
    );
  }

  void toggleKitchen(String kitchenId) {
    state = state.copyWith(
      kitchenId: state.kitchenId == kitchenId ? null : kitchenId,
    );
  }

  void toggleMaxCalories(int maxCalories) {
    state = state.copyWith(
      maxCalories: state.maxCalories == maxCalories ? null : maxCalories,
    );
  }

  void toggleDiet(Diet diet) {
    final diets = state.diets;

    state = state.copyWith(
      diets: diets.contains(diet) ? diets.difference({diet}) : {...diets, diet},
    );
  }

  /// Removes every filter and keeps the typed words.
  void clearFilters() => state = SearchCriteria(query: state.query);
}
