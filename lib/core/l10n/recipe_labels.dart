import 'package:intl/intl.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/utils/quarters.dart';
import 'package:nush/features/recipes/domain/entities/diet.dart';
import 'package:nush/features/recipes/domain/entities/difficulty.dart';
import 'package:nush/features/recipes/domain/entities/feedback_kind.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/domain/entities/recipe_category.dart';
import 'package:nush/features/recipes/domain/entities/search_facet.dart';
import 'package:nush/features/recipes/domain/services/kitchen_measure.dart';

/// Turns recipe codes into words in the app's language.
///
/// Units and difficulty are stored as codes, and their words live in the
/// ARB files, because Russian amounts need plurals (1 лист, 2 листа).
abstract final class RecipeLabels {
  /// [amount] of [ingredient] as a cook measures it, such as `3/4 ədəd`,
  /// `1 ç.q.` or a pinch.
  static String ingredientAmount(
    AppLocalizations texts,
    Ingredient ingredient,
    double amount,
  ) {
    final measure = KitchenMeasure.of(
      amount,
      ingredient.unit,
      ingredientId: ingredient.id,
    );

    return _measure(texts, ingredient.unit, measure);
  }

  /// [amount] with its unit, such as `400 q` or `1 1/2 листа`. Grams stay
  /// grams: use [ingredientAmount] for what a recipe needs.
  static String amount(
    AppLocalizations texts,
    IngredientUnit unit,
    double amount,
  ) {
    return _measure(texts, unit, KitchenMeasure.of(amount, unit));
  }

  static String _measure(
    AppLocalizations texts,
    IngredientUnit unit,
    KitchenMeasure measure,
  ) {
    return switch (measure) {
      PinchMeasure() => texts.amountPinch,
      TeaspoonMeasure(:final count) => texts.amountTeaspoons(
        Quarters.fraction(count) ??
            NumberFormat.decimalPattern(texts.localeName)
                .format(Quarters.round(count)),
      ),
      UnitMeasure(:final amount) when unit == IngredientUnit.gram =>
        texts.amountGrams(amount),
      UnitMeasure(:final amount) => _counted(texts, unit, amount),
    };
  }

  static String _counted(
    AppLocalizations texts,
    IngredientUnit unit,
    double amount,
  ) {
    final rounded = Quarters.round(amount);
    final fraction = Quarters.fraction(rounded);
    if (fraction == null) return _whole(texts, unit, rounded);

    // English says "3/4 clove" but "1 1/2 cloves".
    final kind = rounded < 1 ? 'part' : 'mixed';

    return switch (unit) {
      IngredientUnit.gram => texts.amountGrams(amount),
      IngredientUnit.piece => texts.amountFractionPieces(kind, fraction),
      IngredientUnit.sheet => texts.amountFractionSheets(kind, fraction),
      IngredientUnit.tablespoon => texts.amountFractionTablespoons(fraction),
      IngredientUnit.clove => texts.amountFractionCloves(kind, fraction),
    };
  }

  static String _whole(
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
