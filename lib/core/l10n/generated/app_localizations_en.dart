// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Mise';

  @override
  String get navDiscover => 'Discover';

  @override
  String get navDiary => 'Diary';

  @override
  String get navBasket => 'Basket';

  @override
  String get navProfile => 'Profile';

  @override
  String get navSearch => 'Search recipes';

  @override
  String get navSearchHint => 'Plov, lentils, basil…';

  @override
  String get navSearchClose => 'Close search';

  @override
  String navBackToTab(String tab) {
    return 'Back to $tab';
  }

  @override
  String get logoWordmark => 'mise';

  @override
  String get languageSwitchLabel => 'Language';

  @override
  String get welcomeSkip => 'Skip';

  @override
  String get welcomeHeadlineLine1 => 'Every kitchen,';

  @override
  String get welcomeHeadlineLine2 => 'one plate';

  @override
  String get welcomeHeadlineLine3 => 'at a time.';

  @override
  String get welcomeBody =>
      'Cook recipes from kitchens around the world, see what each plate gives your body, and get the ingredients delivered.';

  @override
  String welcomeTagProtein(int grams) {
    final intl.NumberFormat gramsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String gramsString = gramsNumberFormat.format(grams);

    return '$gramsString g protein';
  }

  @override
  String welcomeTagKcal(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString kcal';
  }

  @override
  String get welcomeTagKitchen => 'Azerbaijani kitchen';

  @override
  String get welcomeStartCooking => 'Start cooking';

  @override
  String welcomeStep(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get discoverGreeting => 'Hello!';

  @override
  String get discoverQuestion => 'What are we cooking tonight?';

  @override
  String get discoverKitchens => 'Kitchens';

  @override
  String discoverTonight(String kitchen) {
    return 'Tonight: $kitchen kitchen';
  }

  @override
  String get discoverNoRecipe => 'No recipes from this kitchen yet.';

  @override
  String get macroProtein => 'Protein';

  @override
  String get macroCarbs => 'Carbs';

  @override
  String gramsShort(int grams) {
    final intl.NumberFormat gramsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String gramsString = gramsNumberFormat.format(grams);

    return '$gramsString g';
  }

  @override
  String discoverRecipeMeta(int minutes, int kcal) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$minutesString min · $kcalString kcal';
  }

  @override
  String get discoverSaveRecipe => 'Save recipe';

  @override
  String get discoverCookThis => 'Cook this';

  @override
  String get discoverAddToBasket => 'Add ingredients to basket';

  @override
  String get discoverLoading => 'Loading recipes';

  @override
  String get discoverLoadError => 'Couldn\'t load the recipes.';

  @override
  String get retry => 'Try again';

  @override
  String get back => 'Back';

  @override
  String recipeMeta(String kitchen, int minutes, String difficulty) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$kitchen · $minutesString min · $difficulty';
  }

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyMedium => 'Medium';

  @override
  String get difficultyHard => 'Hard';

  @override
  String recipeServingsUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'servings',
      one: 'serving',
    );
    return '$_temp0';
  }

  @override
  String get recipeServingsLess => 'Fewer servings';

  @override
  String get recipeServingsMore => 'More servings';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get macroFat => 'Fat';

  @override
  String get recipeIngredients => 'Ingredients';

  @override
  String get recipeIngredientsHint => 'Tap what you have';

  @override
  String amountGrams(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString g';
  }

  @override
  String amountPieces(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    String _temp0 = intl.Intl.pluralLogic(
      amount,
      locale: localeName,
      other: '$amountString pcs',
      one: '$amountString pc',
    );
    return '$_temp0';
  }

  @override
  String amountSheets(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    String _temp0 = intl.Intl.pluralLogic(
      amount,
      locale: localeName,
      other: '$amountString sheets',
      one: '$amountString sheet',
    );
    return '$_temp0';
  }

  @override
  String amountTablespoons(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString tbsp';
  }

  @override
  String amountCloves(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    String _temp0 = intl.Intl.pluralLogic(
      amount,
      locale: localeName,
      other: '$amountString cloves',
      one: '$amountString clove',
    );
    return '$_temp0';
  }

  @override
  String get recipeHowToMake => 'How to make';

  @override
  String recipeAddMissing(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $countString items to basket',
      one: 'Add $countString item to basket',
    );
    return '$_temp0';
  }

  @override
  String get recipeAllAtHome => 'You have everything';

  @override
  String get recipeInBasket => 'In your basket · View';

  @override
  String get recipeLoading => 'Loading the recipe';

  @override
  String get recipeLoadError => 'Couldn\'t load the recipe.';

  @override
  String get recipeNotFound => 'This recipe wasn\'t found.';
}
