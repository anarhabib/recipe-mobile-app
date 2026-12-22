import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/recipes/domain/entities/diet.dart';
import 'package:mise/features/recipes/domain/entities/meal_category.dart';

part 'search_criteria.freezed.dart';

/// What the user is looking for: the typed words and the picked filters. A
/// filter that is null or empty doesn't narrow anything.
@freezed
abstract class SearchCriteria with _$SearchCriteria {
  const factory({
    @Default('') String query,

    /// One of [categoryChoices].
    MealCategory? category,
    String? kitchenId,

    /// The most kilocalories in one serving. One of [calorieChoices].
    int? maxCalories,

    /// A recipe must fit all of them.
    @Default(<Diet>{}) Set<Diet> diets,
  }) = _SearchCriteria;

  const new _();

  /// The categories to filter by. World kitchens have their own filter, and
  /// the pantry is a list of its own on Discover.
  static const categoryChoices = <MealCategory>[
    .bowl,
    .fit,
    .breakfast,
    .hearty,
    .fastFood,
    .sweets,
  ];

  /// The calorie limits to filter by, per serving.
  static const calorieChoices = [300, 500, 800];

  bool get hasFilters =>
      category != null ||
      kitchenId != null ||
      maxCalories != null ||
      diets.isNotEmpty;
}
