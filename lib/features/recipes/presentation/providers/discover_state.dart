import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/recipes/domain/entities/food_preferences.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/domain/entities/pantry_gap.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/category_filter.dart';
import 'package:nush/features/recipes/domain/services/food_safety.dart';
import 'package:nush/features/recipes/domain/services/healthy_check.dart';
import 'package:nush/features/recipes/domain/services/pantry_match.dart';

part 'discover_state.freezed.dart';

/// What Discover shows: every kitchen and recipe, the picked meal category
/// and, for [MealCategory.kitchens], the picked kitchen.
@freezed
abstract class DiscoverState with _$DiscoverState {
  const factory({
    required List<Kitchen> kitchens,
    required List<Recipe> recipes,
    required String selectedKitchenId,
    @Default(MealCategory.bowl) MealCategory category,

    /// The ids of the ingredients at home.
    @Default(<String>{}) Set<String> pantryIds,

    /// Whether only healthy dishes are offered.
    @Default(false) bool healthyOnly,

    /// What the user doesn't want to eat.
    @Default(FoodPreferences()) FoodPreferences preferences,

    /// What the people the user follows share, or null while the community is
    /// off.
    List<Recipe>? friends,

    /// What is left of today's goals, or null until it is known.
    Nutrition? left,
  }) = _DiscoverState;

  const new _();

  /// The recipes to choose from. [recipes] also has the ones the user doesn't
  /// want to be offered, because a favorite stays a favorite.
  List<Recipe> get offered {
    final suitable = FoodSafety.offered(recipes, preferences);

    return healthyOnly
        ? suitable.where(HealthyCheck.isHealthy).toList()
        : suitable;
  }

  /// The categories to choose from. Fast food and sweets are left out while
  /// there are none: with recipes saved before they came, or [healthyOnly].
  List<MealCategory> get offeredCategories {
    return MealCategory.values.where(_isOffered).toList();
  }

  bool _isOffered(MealCategory category) {
    return switch (category) {
      .friends => friends != null,
      .fastFood ||
      .sweets => CategoryFilter.recipesFor(offered, category).isNotEmpty,
      _ => true,
    };
  }

  /// The kitchens to choose from: with [healthyOnly], the ones that have a
  /// healthy dish.
  List<Kitchen> get offeredKitchens {
    if (!healthyOnly && preferences.isEmpty) return kitchens;

    final ids = {for (final recipe in offered) recipe.kitchenId};

    return kitchens.where((kitchen) => ids.contains(kitchen.id)).toList();
  }

  /// The kitchen that is open: the picked one, or the first when the picked
  /// one is no longer offered.
  String get openKitchenId {
    final ids = offeredKitchens.map((kitchen) => kitchen.id);

    return ids.contains(selectedKitchenId)
        ? selectedKitchenId
        : ids.firstOrNull ?? selectedKitchenId;
  }

  /// This state with what friends share. Once the community is off, their
  /// category is closed.
  DiscoverState withFriends(List<Recipe>? friends) {
    final isClosed = friends == null && category == MealCategory.friends;

    return copyWith(
      friends: friends,
      category: isClosed ? MealCategory.bowl : category,
    );
  }

  /// The recipe cards under the category row.
  List<Recipe> get shown {
    if (category == MealCategory.friends) {
      return FoodSafety.offered(friends ?? const [], preferences);
    }

    return CategoryFilter.recipesFor(
      offered,
      category,
      kitchenId: openKitchenId,
      pantryIds: pantryIds,
      left: left,
    );
  }

  /// The recipes that miss one or two ingredients. They never mix with
  /// [shown]: See all lists them under their own title. Empty outside
  /// [MealCategory.pantry].
  List<Recipe> get almostReady {
    if (category != MealCategory.pantry) return const [];

    return PantryMatch.almostReady(offered, pantryIds);
  }

  /// What [recipe] needs and is not at home. Null outside
  /// [MealCategory.pantry], where the cards don't say it.
  PantryGap? missingOf(Recipe recipe) {
    if (category != MealCategory.pantry) return null;

    return PantryMatch.gapOf(recipe, pantryIds);
  }

  /// The recipe whose photo stands for [choice] in the sheet of sections, or
  /// null when it has none. The pantry, friends and goals have an icon, and
  /// each kitchen has its own [kitchenCoverOf].
  ///
  /// A bowl can also be fit, so a category skips the covers of the ones
  /// before it and no photo is shown twice.
  Recipe? coverOf(MealCategory choice) {
    if (choice case .kitchens || .pantry || .friends || .goals) return null;

    final earlier = MealCategory.values.takeWhile((it) => it != choice);
    final taken = {for (final category in earlier) ?coverOf(category)?.id};
    final matching = CategoryFilter.recipesFor(offered, choice);

    return matching.where((it) => !taken.contains(it.id)).firstOrNull ??
        matching.firstOrNull;
  }

  /// The recipe whose photo stands for a world kitchen. It skips the covers
  /// of the categories, which stand in the same sheet.
  Recipe? kitchenCoverOf(String kitchenId) {
    final taken = {
      for (final category in MealCategory.values) ?coverOf(category)?.id,
    };
    final matching = CategoryFilter.recipesFor(
      offered,
      MealCategory.kitchens,
      kitchenId: kitchenId,
    );

    return matching.where((it) => !taken.contains(it.id)).firstOrNull ??
        matching.firstOrNull;
  }

  /// The kitchen picked under Mətbəxlər.
  Kitchen? get selectedKitchen => _kitchenById(openKitchenId);

  /// The kitchen [recipe] comes from, or null if the data doesn't have it.
  Kitchen? kitchenOf(Recipe recipe) => _kitchenById(recipe.kitchenId);

  Kitchen? _kitchenById(String id) {
    for (final kitchen in kitchens) {
      if (kitchen.id == id) return kitchen;
    }

    return null;
  }
}
