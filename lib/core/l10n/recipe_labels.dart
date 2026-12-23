import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/recipes/domain/entities/diet.dart';
import 'package:mise/features/recipes/domain/entities/difficulty.dart';
import 'package:mise/features/recipes/domain/entities/feedback_kind.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:mise/features/recipes/domain/entities/meal_category.dart';
import 'package:mise/features/recipes/domain/entities/recipe_category.dart';
import 'package:mise/features/recipes/domain/entities/search_facet.dart';

/// Turns recipe codes into words in the app's language.
///
/// Units and difficulty are stored as codes, and their words live in the
/// ARB files, because Russian amounts need plurals (1 лист, 2 листа).
abstract final class RecipeLabels {
  /// [amount] with its unit, such as `400 q` or `4,5 листа`.
  static String amount(
    AppLocalizations texts,
    IngredientUnit unit,
    double amount,
  ) {
    return switch (unit) {
      IngredientUnit.gram => texts.amountGrams(amount),
      IngredientUnit.piece => texts.amountPieces(amount),
      IngredientUnit.sheet => texts.amountSheets(amount),
      IngredientUnit.tablespoon => texts.amountTablespoons(amount),
      IngredientUnit.clove => texts.amountCloves(amount),
    };
  }

  static String difficulty(AppLocalizations texts, Difficulty difficulty) {
    return switch (difficulty) {
      Difficulty.easy => texts.difficultyEasy,
      Difficulty.medium => texts.difficultyMedium,
      Difficulty.hard => texts.difficultyHard,
    };
  }

  static String mealCategory(AppLocalizations texts, MealCategory category) {
    return switch (category) {
      MealCategory.pantry => texts.categoryPantry,
      MealCategory.friends => texts.categoryFriends,
      MealCategory.goals => texts.categoryGoals,
      MealCategory.bowl => texts.categoryBowl,
      MealCategory.fit => texts.categoryFit,
      MealCategory.breakfast => texts.categoryBreakfast,
      MealCategory.hearty => texts.categoryHearty,
      MealCategory.fastFood => texts.categoryFastFood,
      MealCategory.sweets => texts.categorySweets,
      MealCategory.kitchens => texts.categoryKitchens,
    };
  }

  /// A recipe's kind, in the same words as Discover's categories.
  static String recipeCategory(AppLocalizations texts, RecipeCategory kind) {
    return switch (kind) {
      RecipeCategory.bowl => texts.categoryBowl,
      RecipeCategory.breakfast => texts.categoryBreakfast,
      RecipeCategory.fastFood => texts.categoryFastFood,
      RecipeCategory.hearty => texts.categoryHearty,
      RecipeCategory.soup => texts.ownRecipeCategorySoup,
      RecipeCategory.sweets => texts.categorySweets,
    };
  }

  static String feedbackKind(AppLocalizations texts, FeedbackKind kind) {
    return switch (kind) {
      FeedbackKind.liked => texts.feedbackLiked,
      FeedbackKind.wrongAmount => texts.feedbackWrongAmount,
      FeedbackKind.unclearStep => texts.feedbackUnclearStep,
      FeedbackKind.textMistake => texts.feedbackTextMistake,
      FeedbackKind.wrongPhoto => texts.feedbackWrongPhoto,
      FeedbackKind.other => texts.feedbackOther,
    };
  }

  static String diet(AppLocalizations texts, Diet diet) {
    return switch (diet) {
      Diet.halal => texts.dietHalal,
      Diet.vegetarian => texts.dietVegetarian,
      Diet.glutenFree => texts.dietGlutenFree,
    };
  }

  static String searchFacet(AppLocalizations texts, SearchFacet facet) {
    return switch (facet) {
      SearchFacet.category => texts.searchFilterCategory,
      SearchFacet.kitchen => texts.searchFilterKitchen,
      SearchFacet.calories => texts.searchFilterCalories,
      SearchFacet.diet => texts.searchFilterDiet,
    };
  }
}
