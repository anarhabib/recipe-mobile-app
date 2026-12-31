// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Nush';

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
  String get logoWordmark => 'nush';

  @override
  String get languageSwitchLabel => 'Language';

  @override
  String get welcomeSkip => 'Skip';

  @override
  String get welcomeRecipesLight => 'A recipe for';

  @override
  String get welcomeRecipesBold => 'every craving.';

  @override
  String get welcomeRecipesFind =>
      'Swipe through recipes from kitchens around the world.';

  @override
  String get welcomeRecipesCook =>
      'Cook step by step while the timer counts for you.';

  @override
  String get welcomeRecipesOwn =>
      'Write your own recipes and share them with friends.';

  @override
  String get welcomeDiaryLight => 'See what you eat';

  @override
  String get welcomeDiaryBold => 'in numbers.';

  @override
  String get welcomeDiaryNutrition =>
      'Calories, protein, fat and carbs for every serving.';

  @override
  String get welcomeDiaryLog => 'Add a meal to your diary with one tap.';

  @override
  String get welcomeDiaryPlan => 'Plan your meals for the week ahead.';

  @override
  String get welcomeBasketLight => 'All you need';

  @override
  String get welcomeBasketBold => 'is in the basket.';

  @override
  String get welcomeBasketList =>
      'Missing ingredients go into one shopping list.';

  @override
  String get welcomeBasketPantry =>
      'Pick what you have at home and see what you can cook.';

  @override
  String get welcomeBasketShare => 'Send the list to your family on WhatsApp.';

  @override
  String get welcomePlusLight => 'Even more';

  @override
  String get welcomePlusBold => 'with Nush Plus.';

  @override
  String get welcomePlusWeekMenu => 'Get a week menu made for your goal.';

  @override
  String get welcomePlusPlate =>
      'Take a photo of your plate and see its calories.';

  @override
  String get welcomePlusFridge =>
      'Take a photo of your fridge and let AI suggest a meal.';

  @override
  String get welcomeNext => 'Next';

  @override
  String get welcomeStart => 'Start';

  @override
  String welcomePage(int page, int count) {
    return 'Page $page of $count';
  }

  @override
  String get discoverGreeting => 'Hello!';

  @override
  String get discoverGreetingTo => 'Hello,';

  @override
  String get discoverHeadlineLight => 'For every craving,';

  @override
  String get discoverHeadlineBold => 'tasty recipes';

  @override
  String get discoverCategories => 'What do you feel like?';

  @override
  String get categoryPantry => 'From my pantry';

  @override
  String get categoryBowl => 'Bowls';

  @override
  String get categoryFit => 'Fit';

  @override
  String get categoryBreakfast => 'Breakfast';

  @override
  String get categoryHearty => 'Hearty';

  @override
  String get categoryFastFood => 'Fast food';

  @override
  String get categorySweets => 'Sweets';

  @override
  String get categoryKitchens => 'Kitchens';

  @override
  String get discoverWorldKitchens => 'World kitchens';

  @override
  String discoverCardKitchen(String kitchen) {
    return '$kitchen cuisine';
  }

  @override
  String discoverCardMeta(int kcal, int minutes, int protein) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);
    final intl.NumberFormat proteinNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String proteinString = proteinNumberFormat.format(protein);

    return '$kcalString kcal · $minutesString min · $proteinString g protein';
  }

  @override
  String get discoverNoRecipes => 'No recipes here yet.';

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
  String get discoverLoading => 'Loading recipes';

  @override
  String get discoverLoadError => 'Couldn\'t load the recipes.';

  @override
  String get openingOffline => 'No internet, or it is too slow.';

  @override
  String get discoverOffline => 'You need internet to load the recipes.';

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
  String amountFractionPieces(String kind, String amount) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'part': '$amount pc',
      'other': '$amount pcs',
    });
    return '$_temp0';
  }

  @override
  String amountFractionSheets(String kind, String amount) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'part': '$amount sheet',
      'other': '$amount sheets',
    });
    return '$_temp0';
  }

  @override
  String amountFractionTablespoons(String amount) {
    return '$amount tbsp';
  }

  @override
  String amountFractionCloves(String kind, String amount) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'part': '$amount clove',
      'other': '$amount cloves',
    });
    return '$_temp0';
  }

  @override
  String amountTeaspoons(String amount) {
    return '$amount tsp';
  }

  @override
  String get amountPinch => 'a pinch';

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
  String get recipeLogMeal => 'Log to diary · 1 serving';

  @override
  String get recipeInDiary => 'In your diary · View';

  @override
  String get recipeLoading => 'Loading the recipe';

  @override
  String get recipeLoadError => 'Couldn\'t load the recipe.';

  @override
  String recipeSourceBoth(String name) {
    return 'Recipe and photo: $name';
  }

  @override
  String recipeSourceRecipe(String name) {
    return 'Recipe: $name';
  }

  @override
  String recipeSourcePhoto(String name) {
    return 'Photo: $name';
  }

  @override
  String get feedbackButton => 'Give feedback';

  @override
  String get feedbackTitle => 'Your thoughts on this recipe';

  @override
  String get feedbackLiked => 'I liked it';

  @override
  String get feedbackWrongAmount => 'Wrong amount';

  @override
  String get feedbackUnclearStep => 'Unclear step';

  @override
  String get feedbackTextMistake => 'Mistake in the text';

  @override
  String get feedbackWrongPhoto => 'Photo doesn\'t match';

  @override
  String get feedbackOther => 'Something else';

  @override
  String get feedbackNote => 'Note (optional)';

  @override
  String get feedbackNoteHint => 'For example: step 2 leaves out the salt';

  @override
  String get feedbackSend => 'Send';

  @override
  String get feedbackThanks => 'Thank you!';

  @override
  String get feedbackThanksMore => 'We got your feedback.';

  @override
  String get feedbackFailed => 'Feedback wasn\'t sent';

  @override
  String get feedbackFailedMore => 'Check the internet and try again.';

  @override
  String get recipeNotFound => 'This recipe wasn\'t found.';

  @override
  String get cookOffline =>
      'You need internet to load the steps of this recipe.';

  @override
  String get cookClose => 'Close cooking';

  @override
  String cookStepOf(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Step $stepString of $totalString';
  }

  @override
  String cookStepCount(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$stepString / $totalString';
  }

  @override
  String cookMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$minutesString min';
  }

  @override
  String cookStepTag(int step, String tag) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);

    return 'Step $stepString · $tag';
  }

  @override
  String get cookTimerReady => 'Timer';

  @override
  String get cookTimerRunning => 'Cooking';

  @override
  String get cookTimerDone => 'Time\'s up';

  @override
  String get cookTimerStart => 'Start';

  @override
  String get cookTimerPause => 'Pause';

  @override
  String get cookTimerResume => 'Resume';

  @override
  String get cookTimerRestart => 'Again';

  @override
  String get cookNoticeTimerChannel => 'Cooking timer';

  @override
  String get cookNoticeAlarmChannel => 'Timer alarm';

  @override
  String cookNoticeDone(String step) {
    return 'Time\'s up: $step';
  }

  @override
  String get cookExactTitle => 'Ring right on time?';

  @override
  String get cookExactText =>
      'When the phone is locked, the alarm can be late. Turn on the permission for Nush on the next page.';

  @override
  String get cookExactAllow => 'Allow';

  @override
  String get cookExactLater => 'Not now';

  @override
  String get cookPrevious => 'Previous step';

  @override
  String get cookNext => 'Next step';

  @override
  String get cookDone => 'Done · log this meal';

  @override
  String get diaryTitle => 'Your plate';

  @override
  String get diaryAdd => 'Add';

  @override
  String get diaryWeek => 'Days of the week';

  @override
  String get diaryEaten => 'kcal eaten';

  @override
  String diaryKcal(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString kcal';
  }

  @override
  String get diaryEnergy => 'Energy';

  @override
  String get diaryFiber => 'Fiber';

  @override
  String diaryOfGoal(int goal) {
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return '/ $goalString';
  }

  @override
  String diaryGoalLabel(String name, String amount, int goal) {
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return '$name: $amount, daily goal $goalString';
  }

  @override
  String get diaryMeals => 'Meals';

  @override
  String diaryMealCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString entries',
      one: '$countString entry',
    );
    return '$_temp0';
  }

  @override
  String get diaryNoMeals => 'No meals logged yet.';

  @override
  String diaryRemoveMeal(String dish) {
    return 'Remove $dish from the diary';
  }

  @override
  String get mealBreakfast => 'Breakfast';

  @override
  String get mealLunch => 'Lunch';

  @override
  String get mealDinner => 'Dinner';

  @override
  String get mealSnack => 'Snack';

  @override
  String get diaryLoading => 'Loading the diary';

  @override
  String get diaryLoadError => 'Couldn\'t load the diary.';

  @override
  String basketSummary(int count, int recipes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'items to buy',
      one: 'item to buy',
    );
    String _temp1 = intl.Intl.pluralLogic(
      recipes,
      locale: localeName,
      other: ' · $recipes recipes',
      one: ' · $recipes recipe',
      zero: '',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get basketClear => 'Clear basket';

  @override
  String get basketClearTitle => 'Clear the basket?';

  @override
  String get basketClearText =>
      'Everything on the list will be removed, also what you typed in. What you have at home stays.';

  @override
  String get basketToBuy => 'To buy';

  @override
  String get basketBoughtHint => 'Tap what you bought';

  @override
  String get basketEstimates =>
      'Amounts marked ≈ are estimates. Packs in the shop may be different.';

  @override
  String basketKeepAtHome(int count) {
    return 'Now at home · $count';
  }

  @override
  String basketNeeded(String amount) {
    return '$amount needed';
  }

  @override
  String buyPacks(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count packs',
      one: '$count pack',
    );
    return '$_temp0 · $size';
  }

  @override
  String buyJars(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jars',
      one: '$count jar',
    );
    return '$_temp0 · $size';
  }

  @override
  String buyBottles(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bottles',
      one: '$count bottle',
    );
    return '$_temp0 · $size';
  }

  @override
  String get buyBunches => 'By the bunch';

  @override
  String amountKilograms(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString kg';
  }

  @override
  String amountMillilitres(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString ml';
  }

  @override
  String amountLitres(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString l';
  }

  @override
  String get basketEmpty => 'Your basket is empty.';

  @override
  String get basketFindRecipe => 'Pick a recipe';

  @override
  String get basketLoading => 'Loading your basket';

  @override
  String get basketLoadError => 'Couldn\'t load your basket.';

  @override
  String basketWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '$count item',
    );
    return 'Basket, $_temp0';
  }

  @override
  String get profileCredits => 'Photo credits';

  @override
  String get creditsIntro =>
      'The dish photos come from Wikimedia Commons. All were resized for the app.';

  @override
  String creditsAuthor(String author) {
    return 'By $author';
  }

  @override
  String get creditsOriginal => 'Original';

  @override
  String creditsOriginalLabel(String photo) {
    return '$photo: original photo';
  }

  @override
  String creditsLicenseLabel(String photo, String license) {
    return '$photo: $license license';
  }

  @override
  String get creditsLoading => 'Loading the photo credits';

  @override
  String get creditsLoadError => 'Couldn\'t load the photo credits.';

  @override
  String get linkOpenError => 'The link didn\'t open.';

  @override
  String get linkOpenErrorMore => 'Check that your phone has a browser.';

  @override
  String get sectionsTitle => 'What shall we cook?';

  @override
  String get sectionsForYou => 'For you';

  @override
  String get sectionsTypes => 'Type';

  @override
  String get sectionsKitchens => 'Cuisine';

  @override
  String get sectionsAllKitchens => 'All';

  @override
  String get sectionsAllKitchensTitle => 'All cuisines';

  @override
  String get kitchensOnly => 'Only these';

  @override
  String get kitchensWithout => 'Not these';

  @override
  String get kitchensNoneHint => 'With nothing picked, every cuisine is shown.';

  @override
  String get seeAll => 'See all';

  @override
  String get discoverMore => 'From this category';

  @override
  String get swipeSave => 'Favorite';

  @override
  String get swipeSkip => 'Skip';

  @override
  String get nextRecipe => 'Next recipe';

  @override
  String get favoriteButton => 'In favorites';

  @override
  String get favorites => 'Favorites';

  @override
  String favoritesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipes',
      one: '$count recipe',
      zero: 'Nothing yet',
    );
    return '$_temp0';
  }

  @override
  String get favoritesEmpty =>
      'No favorites yet. On Discover, swipe a card to the right.';

  @override
  String get pantry => 'My pantry';

  @override
  String pantryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '$count item',
      zero: 'Nothing yet',
    );
    return '$_temp0';
  }

  @override
  String get pantryIntro =>
      'What is at home is ticked in recipes and left out of the basket.';

  @override
  String get pantrySearch => 'Find an ingredient';

  @override
  String get pantrySearchClear => 'Clear the search';

  @override
  String get pantryNotFound => 'No such ingredient.';

  @override
  String get pantryLoading => 'Loading ingredients';

  @override
  String get pantryLoadError => 'Couldn\'t load the ingredients.';

  @override
  String pantryMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items missing',
      one: '$count item missing',
      zero: 'Everything is at home',
    );
    return '$_temp0';
  }

  @override
  String get pantryNotPicked =>
      'Pick what you have at home to see what you can cook.';

  @override
  String get pantryNoMatch =>
      'No recipe is close enough yet. Add more of what you have at home.';

  @override
  String get pantryNoneReady =>
      'Nothing you can cook with just what you have yet. Recipes missing 1–2 items are under “See all”.';

  @override
  String get pantryNothingReady =>
      'Nothing you can cook with just what you have yet.';

  @override
  String get pantryAlmostReady => 'Missing 1–2 items';

  @override
  String pantryNoBasics(String names) {
    return 'Missing: $names';
  }

  @override
  String get pantryChoose => 'Choose ingredients';

  @override
  String recipeKeepAtHome(int count) {
    return 'Remember · $count';
  }

  @override
  String recipeKeepAtHomeLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Keep $count items in my pantry',
      one: 'Keep $count item in my pantry',
    );
    return '$_temp0';
  }

  @override
  String get recipeKeptAtHome => 'Saved.';

  @override
  String get recipeKeptAtHomeMore =>
      'Other recipes will have them ticked too. The list is in Profile.';

  @override
  String get shareList => 'Share the list';

  @override
  String get shareListWhatsApp => 'Share on WhatsApp';

  @override
  String get shareListEstimates => '≈ estimated amount';

  @override
  String get shareListError => 'Couldn\'t share the list.';

  @override
  String get shareListErrorMore => 'Try again in a moment.';

  @override
  String get ownItemHint => 'For example: 2 lemons';

  @override
  String amountPacks(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    String _temp0 = intl.Intl.pluralLogic(
      amount,
      locale: localeName,
      other: '$amountString packs',
      one: '$amountString pack',
    );
    return '$_temp0';
  }

  @override
  String get ownItemAdd => 'Add to the list';

  @override
  String ownItemRemove(String item) {
    return 'Remove $item from the list';
  }

  @override
  String searchResults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString recipes',
      one: '$countString recipe',
    );
    return '$_temp0';
  }

  @override
  String get searchNothingFound => 'No matching recipes.';

  @override
  String get searchClearFilters => 'Clear filters';

  @override
  String get searchFilterCategory => 'Category';

  @override
  String get searchFilterKitchen => 'Kitchen';

  @override
  String get searchFilterCalories => 'Calories';

  @override
  String get searchFilterDiet => 'Diet';

  @override
  String searchMaxCalories(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Up to $kcalString kcal';
  }

  @override
  String get dietHalal => 'Halal';

  @override
  String get dietVegetarian => 'Vegetarian';

  @override
  String get dietGlutenFree => 'Gluten-free';

  @override
  String get account => 'Account';

  @override
  String get accountLogIn => 'Log in';

  @override
  String get accountPickName => 'Pick a name';

  @override
  String get signInIntro =>
      'With an account, your favorites, basket, diary and pantry are on all your phones. Nush also works without one.';

  @override
  String get signInGoogle => 'Continue with Google';

  @override
  String get signInApple => 'Continue with Apple';

  @override
  String get signInOr => 'or with email';

  @override
  String get signUpTitle => 'Sign up';

  @override
  String get signUpButton => 'Create account';

  @override
  String get signInToSignUp => 'No account? Sign up';

  @override
  String get signInToLogIn => 'Have an account? Log in';

  @override
  String get signInForgot => 'Forgot your password?';

  @override
  String get forgotTitle => 'Reset password';

  @override
  String get forgotIntro =>
      'Enter your email and we\'ll send a link for a new password.';

  @override
  String get forgotButton => 'Send the link';

  @override
  String get fieldEmail => 'Email';

  @override
  String get fieldPassword => 'Password';

  @override
  String get fieldNewPassword => 'Password, at least 8 characters';

  @override
  String get passwordShow => 'Show the password';

  @override
  String get passwordHide => 'Hide the password';

  @override
  String get emailSentTitle => 'Check your email';

  @override
  String emailSentText(String email) {
    return 'We sent a link to $email. Open it on this phone.';
  }

  @override
  String get handleTitle => 'Pick your name';

  @override
  String get handleIntro =>
      'This name will be yours alone: 3–20 small Latin letters, digits or _. Start with a letter.';

  @override
  String get handleHint => 'yourname';

  @override
  String get handleSave => 'Save';

  @override
  String get handleSavedMore => 'Your account is ready.';

  @override
  String get newPasswordTitle => 'New password';

  @override
  String get accountLogOut => 'Log out';

  @override
  String get accountDelete => 'Delete account';

  @override
  String get accountDeleteTitle => 'Delete your account?';

  @override
  String get accountDeleteText =>
      'Your account and everything saved in it will be gone for good. Favorites, basket, diary and pantry stay on this phone.';

  @override
  String get accountDeleted => 'Account deleted.';

  @override
  String get accountDeletedMore => 'Nush also works without an account.';

  @override
  String get cancel => 'Cancel';

  @override
  String get accountError => 'That didn\'t work.';

  @override
  String get problemBadEmail => 'Check the email address.';

  @override
  String get problemShortPassword =>
      'The password needs at least 8 characters.';

  @override
  String get problemWrongLogin => 'Wrong email or password.';

  @override
  String get problemNotConfirmed =>
      'First open the link we sent to your email.';

  @override
  String get problemEmailTaken =>
      'There is an account with this email. Log in.';

  @override
  String get problemEmailNotAllowed =>
      'We can\'t send emails to this address yet.';

  @override
  String get problemWeakPassword =>
      'This password is easy to guess. Try another.';

  @override
  String get problemSamePassword =>
      'That\'s your old password. Choose a new one.';

  @override
  String get problemBadHandle => 'Use 3–20 characters and start with a letter.';

  @override
  String get problemHandleTaken => 'This name is taken. Pick another.';

  @override
  String get problemTooMany => 'Too many tries. Try again later.';

  @override
  String get problemLinkExpired => 'The link has expired. Ask for a new one.';

  @override
  String get problemOffline => 'No internet. Try again.';

  @override
  String get problemUnknown => 'Something went wrong. Try again.';

  @override
  String get goals => 'Daily goals';

  @override
  String get goalsIntro =>
      'How much you want to eat in a day. Work it out from your height and weight, or change it yourself.';

  @override
  String get goalsCalculate => 'Work it out for me';

  @override
  String get goalsReset => 'Back to the standard goals';

  @override
  String get goalCalories => 'Calories';

  @override
  String get gramsUnit => 'g';

  @override
  String goalLess(String name) {
    return '$name: less';
  }

  @override
  String goalMore(String name) {
    return '$name: more';
  }

  @override
  String get bodyTitle => 'Make it yours, if you like';

  @override
  String get bodyIntro =>
      'You don\'t have to: Nush has food for every taste. If you like, we work out how many calories you need in a day. Your answers stay on this phone.';

  @override
  String get bodySex => 'Sex';

  @override
  String get bodyFemale => 'Female';

  @override
  String get bodyMale => 'Male';

  @override
  String get bodyAge => 'Age';

  @override
  String get bodyYears => 'years';

  @override
  String get bodyHeight => 'Height';

  @override
  String get bodyCm => 'cm';

  @override
  String get bodyWeight => 'Weight';

  @override
  String get bodyKg => 'kg';

  @override
  String get bodyActivity => 'How often do you do sport?';

  @override
  String get activityNone => 'I don\'t do sport';

  @override
  String get activityNoneMore => 'I sit most of the day';

  @override
  String get activitySome => '1–2 times a week';

  @override
  String get activitySomeMore => 'Gym, running, football: about an hour';

  @override
  String get activityRegular => '3–4 times a week';

  @override
  String get activityDaily => '5–7 times a week';

  @override
  String get activityHard => 'Hard physical work';

  @override
  String get activityHardMore => 'Or training twice a day';

  @override
  String get healthyOnly => 'Only healthy dishes';

  @override
  String get healthyOnlyMore =>
      'Dishes with plenty of vegetables. If one has a lot of salt, sugar or fat, the recipe says so. Salt you add yourself is not counted';

  @override
  String get bodyAim => 'Aim';

  @override
  String get aimLose => 'Lose weight';

  @override
  String aimLoseMore(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Deficit: up to $kcalString kcal a day less';
  }

  @override
  String get aimKeep => 'Keep my weight';

  @override
  String get aimKeepMore => 'As much as you burn';

  @override
  String get aimGain => 'Gain weight';

  @override
  String aimGainMore(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Surplus: $kcalString kcal a day more';
  }

  @override
  String bodyResult(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '≈ $kcalString kcal a day';
  }

  @override
  String bodyMaintenance(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'To keep your weight: ≈ $kcalString kcal';
  }

  @override
  String get bodyUnderweight =>
      'Your weight is low for your height, so we don\'t suggest a deficit.';

  @override
  String get bodyProblem =>
      'Answer every question. Age 18–80, height 120–230 cm, weight 35–250 kg.';

  @override
  String get bodySave => 'Set my goals';

  @override
  String get bodySkip => 'Not now';

  @override
  String get bodyNote =>
      'This is an estimate with the Mifflin–St Jeor formula, not medical advice. If you are pregnant, breastfeeding or ill, talk to a doctor first.';

  @override
  String get goalNotices => 'Goal notifications';

  @override
  String get goalNoticesMore =>
      'When you pass the goal, or are short of it in the evening';

  @override
  String get goalPassedTitle => 'You passed today\'s goal';

  @override
  String goalPassedBody(int eaten, int goal) {
    final intl.NumberFormat eatenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String eatenString = eatenNumberFormat.format(eaten);
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return '$eatenString kcal today, and your goal is $goalString. One day changes nothing.';
  }

  @override
  String goalShortTitle(int left) {
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String leftString = leftNumberFormat.format(left);

    return '$leftString kcal left to your goal';
  }

  @override
  String get goalShortBody =>
      'If you forgot to write something down, add it to the diary.';

  @override
  String get goalEmptyTitle => 'What did you eat today?';

  @override
  String get goalEmptyBody =>
      'Write it in the diary and see how far your goal is.';

  @override
  String get jokeMeatTitle1 => 'Sausage, huh? 👀';

  @override
  String get jokeMeatBody1 => 'Fine, I didn\'t see a thing.';

  @override
  String get jokeMeatTitle2 => 'Caught the sausage 😄';

  @override
  String get jokeMeatBody2 => 'Chicken next time, deal?';

  @override
  String get jokeSaltTitle1 => 'That\'s salty!';

  @override
  String get jokeSaltBody1 => 'Don\'t forget to drink water 💧';

  @override
  String get jokeSaltTitle2 => 'Who spilled the salt here? 😅';

  @override
  String get jokeSaltBody2 => 'Have a glass of water.';

  @override
  String get jokeSaltTitle3 => 'That was a bit too much salt.';

  @override
  String get jokeSaltBody3 => 'Keep some water close 💧';

  @override
  String get jokeFatTitle1 => 'Tasty, wasn\'t it? 😋';

  @override
  String get jokeFatBody1 => 'Let\'s go a bit lighter now.';

  @override
  String jokeFatTitle2(String dish) {
    return '$dish 1 : 0 Salad ⚽';
  }

  @override
  String get jokeFatBody2 => 'Level the score at the next meal.';

  @override
  String get jokeSugarTitle1 => 'That was a sweet one 🍰';

  @override
  String get jokeSugarBody1 => 'Fruit next, deal?';

  @override
  String get jokeSugarTitle2 => 'With this much sugar, your tea needs none 😄';

  @override
  String get jokeGreensTitle1 => 'So where\'s the salad? 🥗';

  @override
  String get jokeGreensTitle2 => 'Tasty, no argument.';

  @override
  String get jokeGreensBody2 => 'But slice a cucumber too 🥒';

  @override
  String goalWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks on target',
      one: '1 week on target',
    );
    return '$_temp0';
  }

  @override
  String get dayReached => 'goal reached';

  @override
  String get dayMissed => 'goal missed';

  @override
  String dayNoteReached(int eaten, int goal) {
    final intl.NumberFormat eatenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String eatenString = eatenNumberFormat.format(eaten);
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return 'Goal reached: $eatenString / $goalString kcal';
  }

  @override
  String dayNoteOver(int eaten, int goal) {
    final intl.NumberFormat eatenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String eatenString = eatenNumberFormat.format(eaten);
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return 'Over your goal: $eatenString / $goalString kcal';
  }

  @override
  String dayNoteUnder(int eaten, int goal) {
    final intl.NumberFormat eatenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String eatenString = eatenNumberFormat.format(eaten);
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return 'Under your goal: $eatenString / $goalString kcal';
  }

  @override
  String get dayLegendReached => 'goal reached';

  @override
  String get dayLegendMissed => 'goal missed';

  @override
  String noteSalt(String grams) {
    return 'A lot of salt: $grams g per serving';
  }

  @override
  String noteSaturates(String grams) {
    return 'A lot of saturated fat: $grams g per serving';
  }

  @override
  String noteLess(String what) {
    return 'For a healthier dish, use less of this: $what';
  }

  @override
  String noteSugar(String grams) {
    return 'A lot of sugar: $grams g per serving';
  }

  @override
  String get diaryAddTitle => 'What shall we add?';

  @override
  String get diaryAddRecipes => 'From recipes';

  @override
  String get diaryAddRecipesText => 'Pick a dish on Discover';

  @override
  String get diaryAddSnack => 'Snack';

  @override
  String get diaryAddSnackText => 'Nuts, fruit, dried fruit and more';

  @override
  String get diaryAddOwn => 'My own meal';

  @override
  String get diaryAddOwnText => 'Put it together from ingredients';

  @override
  String get ownMealsTitle => 'My meals';

  @override
  String ownMealHide(String meal) {
    return '$meal: take off the list';
  }

  @override
  String ownMealPerServing(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString kcal · 1 serving';
  }

  @override
  String ownMealPerServingApprox(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '≈$kcalString kcal · 1 serving';
  }

  @override
  String ownMealLogOne(String meal) {
    return '$meal: log 1 serving';
  }

  @override
  String diaryKcalApprox(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '≈$kcalString kcal';
  }

  @override
  String diaryOwnSlot(String slot) {
    return '$slot · My own meal';
  }

  @override
  String get ownMealTitleLight => 'My own';

  @override
  String get ownMealTitleBold => 'meal';

  @override
  String get ownMealName => 'Meal name';

  @override
  String get ownMealNameHint => 'For example, morning oats';

  @override
  String get approxSign => '≈';

  @override
  String approxBefore(String text) {
    return '≈ $text';
  }

  @override
  String get ownMealKcalServing => 'kcal · per serving';

  @override
  String ownMealGrams(int grams) {
    return '$grams g';
  }

  @override
  String get ownMealServings => 'How many servings it makes';

  @override
  String ownMealTotal(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString kcal in all';
  }

  @override
  String ownMealTotalApprox(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '≈$kcalString kcal in all';
  }

  @override
  String ownMealServingsUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'servings',
      one: 'serving',
    );
    return '$_temp0';
  }

  @override
  String get ownMealServingsLess => 'One serving less';

  @override
  String get ownMealServingsMore => 'One serving more';

  @override
  String get ownMealIngredients => 'Ingredients';

  @override
  String ownMealChangeAmount(String ingredient, String amount) {
    return '$ingredient, $amount. Change the amount';
  }

  @override
  String ownMealApproxName(String ingredient) {
    return '$ingredient ≈';
  }

  @override
  String ownMealRemoveIngredient(String ingredient) {
    return '$ingredient: take out of the meal';
  }

  @override
  String ownMealApproxNote(String ingredients) {
    return '≈ $ingredients: USDA has no values, so a similar food\'s are used.';
  }

  @override
  String get ownMealAddIngredient => 'Add an ingredient';

  @override
  String ownMealPer100g(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString kcal / 100 g';
  }

  @override
  String ownMealPer100gApprox(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '≈$kcalString kcal / 100 g';
  }

  @override
  String get ownMealSearch => 'Search ingredients';

  @override
  String get ownMealNotFound => 'No such ingredient.';

  @override
  String get ingredientMissing => 'Not in the list?';

  @override
  String get ingredientRequestTitle => 'Which ingredient is missing?';

  @override
  String get ingredientRequestName => 'Ingredient name';

  @override
  String get ingredientRequestSent =>
      'We will see about adding it to the list.';

  @override
  String get ingredientRequestFailed => 'The name was not sent';

  @override
  String get ownMealAmountLess => 'Less';

  @override
  String get ownMealAmountMore => 'More';

  @override
  String get ownMealAmountDone => 'Done';

  @override
  String ownMealUnitWeighs(String unit, int grams) {
    return '1 $unit ≈ $grams g';
  }

  @override
  String ownMealAmountNumbers(int kcal, int protein, int carbs, int fat) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString kcal · protein $protein g · carbs $carbs g · fat $fat g';
  }

  @override
  String get unitShortGram => 'g';

  @override
  String get unitShortPiece => 'pcs';

  @override
  String get unitShortSheet => 'sheets';

  @override
  String get unitShortTablespoon => 'tbsp';

  @override
  String get unitShortClove => 'cloves';

  @override
  String get ownMealProblem =>
      'Give the meal a name and add at least one ingredient.';

  @override
  String get ownMealLog => 'Add to diary';

  @override
  String get ownMealSave => 'Save';

  @override
  String get ownMealLoadFailed =>
      'The ingredients didn\'t load. Connect to the internet and open this again.';

  @override
  String diaryPlanSlot(String slot) {
    return '$slot · Plan';
  }

  @override
  String get diaryHasPlan => 'has a plan';

  @override
  String get diaryWeekBack => 'Previous week';

  @override
  String get diaryWeekAhead => 'Next week';

  @override
  String get diaryPlanTotal => 'Planned for the day';

  @override
  String diaryPlanGoal(int goal) {
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return '/ $goalString kcal';
  }

  @override
  String get diaryAddPlan => 'Plan';

  @override
  String diaryAddPlanTitle(String day) {
    return 'Plan for $day';
  }

  @override
  String get diaryPlans => 'Plan';

  @override
  String diaryPlanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString meals',
      one: '$countString meal',
    );
    return '$_temp0';
  }

  @override
  String get diaryNoPlans => 'Nothing planned yet. Add a dish with Plan.';

  @override
  String get diaryAteIt => 'Ate it';

  @override
  String diaryAteItLabel(String dish) {
    return 'Mark $dish as eaten';
  }

  @override
  String diaryRemovePlan(String dish) {
    return 'Remove $dish from the plan';
  }

  @override
  String get planSheetTitle => 'Add to plan';

  @override
  String get planSheetButton => 'Add to plan';

  @override
  String get planToday => 'Today';

  @override
  String get recipePlan => 'Add to plan';

  @override
  String get planAdded => 'Added to the plan';

  @override
  String planAddedWhen(String day, String slot) {
    return '$day, $slot';
  }

  @override
  String get categoryGoals => 'For my goals';

  @override
  String goalsLeft(int kcal, int protein) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);
    final intl.NumberFormat proteinNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String proteinString = proteinNumberFormat.format(protein);

    return 'Left today: $kcalString kcal · $proteinString g protein';
  }

  @override
  String get goalsDayDone =>
      'You\'ve reached today\'s calorie goal. New ideas tomorrow.';

  @override
  String goalsNoneFit(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'No dish fits the $kcalString kcal left.';
  }

  @override
  String get planToBasketTitle => 'For the dishes in your plan';

  @override
  String planToBasketText(int dishes, int items) {
    final intl.NumberFormat dishesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String dishesString = dishesNumberFormat.format(dishes);
    final intl.NumberFormat itemsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String itemsString = itemsNumberFormat.format(items);

    String _temp0 = intl.Intl.pluralLogic(
      dishes,
      locale: localeName,
      other: '$dishesString dishes',
      one: '$dishesString dish',
    );
    String _temp1 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$itemsString things',
      one: '$itemsString thing',
    );
    return '$_temp0 · $_temp1 to buy';
  }

  @override
  String get planToBasketAdd => 'Add';

  @override
  String get storyCooked => 'I cooked it';

  @override
  String storyCookedDate(String date) {
    return 'Cooked at home today · $date';
  }

  @override
  String get storyMinutes => 'min';

  @override
  String get storyKcalPerServing => 'kcal / serving';

  @override
  String get storyProtein => 'protein';

  @override
  String get shareDoneTitle => 'Enjoy your meal!';

  @override
  String shareDoneSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Done · $count steps',
      one: 'Done · $count step',
    );
    return '$_temp0';
  }

  @override
  String get shareTitleStart => 'Share to ';

  @override
  String get shareTitleEnd => 'your story';

  @override
  String get shareInstagram => 'Instagram Story';

  @override
  String get shareOtherApp => 'Other app';

  @override
  String get shareSave => 'Save picture';

  @override
  String get shareSavedTitle => 'Picture saved';

  @override
  String get shareSavedText => 'You\'ll find it in your photos.';

  @override
  String get shareFailedTitle => 'That didn\'t work';

  @override
  String get shareFailedText => 'Try again in a moment.';

  @override
  String get shareClose => 'Close';

  @override
  String sharePreview(String dish) {
    return 'Story card: $dish';
  }

  @override
  String get shareOwnPhoto => 'Take my own photo';

  @override
  String get shareRecipePhoto => 'Back to the recipe\'s photo';

  @override
  String get shareCameraTitle => 'The camera didn\'t open';

  @override
  String get shareCameraText =>
      'Allow the camera for Nush in your phone\'s settings.';

  @override
  String get shareDay => 'Share the result';

  @override
  String get shareRecipe => 'Share the recipe';

  @override
  String get shareShowCalories => 'Show calories';

  @override
  String get shareShowCaloriesMore => 'Off, the card shows only your protein.';

  @override
  String get storyToday => 'Today';

  @override
  String get storyDayResult => 'The day\'s result';

  @override
  String get storyCalories => 'Calories';

  @override
  String get storyProteinName => 'Protein';

  @override
  String storyCaloriesGoal(String goal) {
    return ' / $goal kcal';
  }

  @override
  String storyProteinGoal(int goal) {
    return ' / $goal g';
  }

  @override
  String storyProteinReached(int goal) {
    return ' / $goal g, goal reached';
  }

  @override
  String storyMeal(String slot, int grams) {
    return '$slot · $grams g';
  }

  @override
  String get storyTryStart => 'You have to';

  @override
  String get storyTryEnd => 'try this';

  @override
  String storyRecipeNumbers(int kcal, int protein) {
    return '$kcal kcal · $protein g protein';
  }

  @override
  String get storyOpenRecipe => 'Open the recipe in Nush';

  @override
  String get storyProteinEaten => 'protein';

  @override
  String get plusMark => 'Plus';

  @override
  String get diaryAddPhoto => 'Take a photo';

  @override
  String get diaryAddPhotoText =>
      'AI reads the plate, Nush counts the calories';

  @override
  String get aiPhotoTake => 'Take a photo';

  @override
  String get aiPhotoPrivacy =>
      'The photo is sent to Google\'s AI service, and Google may use it to improve its products. Nush doesn\'t keep it. Leave people and documents out of the photo.';

  @override
  String get platePhotoLight => 'Photo of';

  @override
  String get platePhotoBold => 'your plate';

  @override
  String get platePhotoHintWhole =>
      'Take the whole plate, a little from above.';

  @override
  String get platePhotoHintGuess =>
      'AI guesses the food and the grams. You correct and confirm them.';

  @override
  String get platePhotoHintKcal =>
      'The calories always come from Nush\'s own table.';

  @override
  String get platePhotoLooking => 'Looking at the plate';

  @override
  String get platePhotoManual => 'Add it by hand';

  @override
  String get platePhotoFoundLight => 'Found in';

  @override
  String get platePhotoFoundBold => 'the photo';

  @override
  String get ourPortion => 'Our 1 serving';

  @override
  String get fixResult => 'Fix result';

  @override
  String get fixResultTitle => 'What is wrong?';

  @override
  String get fixResultHint =>
      'For example: there is no sauce, there is yogurt.';

  @override
  String get fixResultSend => 'Send';

  @override
  String get fixResultLooking => 'Fixing it…';

  @override
  String get platePortion => 'How much you ate';

  @override
  String get platePortionNote => 'The portion is guessed from the photo';

  @override
  String get platePortionLess => 'Half a serving less';

  @override
  String get platePortionMore => 'Half a serving more';

  @override
  String get plateMissingTitle => 'These aren\'t in our list';

  @override
  String get plateMissingNote =>
      'They aren\'t in the calories. You can pick what to add instead.';

  @override
  String get plateMissingContinue => 'Continue';

  @override
  String get todayRow => 'Picked for you today';

  @override
  String get todayRowText => '3 dishes for your goal and pantry';

  @override
  String get todayLight => 'Today,';

  @override
  String get todayBold => 'for you';

  @override
  String get todayNote =>
      'Picked for your daily goal, what should be used soon and what you ate lately.';

  @override
  String get todayFreeNote =>
      'One suggestion a day is free. Nush Plus has more.';

  @override
  String get todayAnother => '3 other dishes';

  @override
  String get todayEmpty => 'We found no recipe that suits you.';

  @override
  String get todayWant => 'I want this dish';

  @override
  String get todayFailed => 'The recipes didn\'t load.';

  @override
  String get todayRetry => 'Try again';

  @override
  String get dishRequestTitle => 'Which dish do you want?';

  @override
  String get dishRequestName => 'Name of the dish';

  @override
  String get dishRequestSentTitle => 'Sent';

  @override
  String get dishRequestSentText =>
      'We got your request and we\'ll look at it.';

  @override
  String get fridgePhoto => 'Photo of the fridge';

  @override
  String get fridgePhotoText => 'AI names the foods, you confirm them';

  @override
  String get fridgePhotoLight => 'Photo of';

  @override
  String get fridgePhotoBold => 'your fridge';

  @override
  String get fridgePhotoHintNear => 'Take the shelves up close, in good light.';

  @override
  String get fridgePhotoHintGuess =>
      'AI lists the foods it sees. You take out what is wrong.';

  @override
  String get fridgePhotoLooking => 'Looking at the shelves';

  @override
  String get fridgeFoundLight => 'In the fridge';

  @override
  String get fridgeFoundBold => 'there is this';

  @override
  String get fridgeFoundNote =>
      'What a photo misses stays. You can shoot shelves and the door separately.';

  @override
  String fridgeAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count foods',
      one: 'Add $count food',
    );
    return '$_temp0';
  }

  @override
  String get fridgeAddedTitle => 'Added';

  @override
  String fridgeAddedText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foods are now in your pantry.',
      one: '$count food is now in your pantry.',
    );
    return '$_temp0';
  }

  @override
  String get aiLimitTitle => 'Today\'s limit is used up';

  @override
  String get aiLimitText =>
      'AI will answer again tomorrow. Everything else works.';

  @override
  String get aiNotFoundTitle => 'I see no food';

  @override
  String get aiNotFoundText => 'Try again up close, in better light.';

  @override
  String get aiBusyTitle => 'AI isn\'t answering now';

  @override
  String get aiBusyText => 'Try again in a little while.';

  @override
  String get aiNotAllowedTitle => 'This isn\'t open yet';

  @override
  String get aiNotAllowedText =>
      'This feature isn\'t switched on for your account yet.';

  @override
  String get aiOfflineTitle => 'No internet';

  @override
  String get aiOfflineText => 'Connect to the internet and try again.';

  @override
  String get macroCarbsShort => 'Carbs';

  @override
  String get weekMenuTitle => 'Week menu';

  @override
  String get weekMenuText =>
      'We pick 7 days of meals for your goal and put the shopping in your basket.';

  @override
  String get weekMenuStart => 'Make a menu';

  @override
  String weekMenuFor(String days, String kcal) {
    return '$days · $kcal kcal a day';
  }

  @override
  String get weekMenuAllDishes => 'Everything';

  @override
  String get weekMenuCookAhead => 'Cook once, eat twice';

  @override
  String get weekMenuCookAheadMore => 'Dinner is also tomorrow\'s lunch';

  @override
  String get weekMenuNoRepeats => 'No repeated dishes';

  @override
  String get weekMenuNoRepeatsMore =>
      'Each dish is picked once, unless there aren’t enough';

  @override
  String get weekMenuPantry => 'Use what\'s at home';

  @override
  String weekMenuPantryMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dishes with the $count things at home come first',
      one: 'Dishes with the 1 thing at home come first',
    );
    return '$_temp0';
  }

  @override
  String get weekMenuPantryEmpty => 'First pick what you have at home';

  @override
  String get weekMenuKeeps =>
      'What you have planned stays. Only the empty places are filled.';

  @override
  String get weekMenuBuild => 'Make the menu';

  @override
  String get weekMenuHeadlineStart => 'Your menu';

  @override
  String get weekMenuHeadlineEnd => 'for the week';

  @override
  String get weekMenuOther => 'Another one';

  @override
  String get weekMenuKcal => 'kcal a day';

  @override
  String weekMenuGrams(int grams) {
    return '$grams g';
  }

  @override
  String get weekMenuProtein => 'protein a day';

  @override
  String get weekMenuDishes => 'different dishes';

  @override
  String weekMenuReady(String slot) {
    return '$slot · ready from yesterday';
  }

  @override
  String mealServings(num count, String servings) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$servings servings',
      one: '$servings serving',
    );
    return '$_temp0';
  }

  @override
  String weekMenuSwap(String dish) {
    return '$dish: swap for another';
  }

  @override
  String get weekMenuSave => 'Add to plan and basket';

  @override
  String get weekMenuSavePlan => 'Add only to the plan';

  @override
  String get weekMenuSaved => 'The menu is planned';

  @override
  String weekMenuSavedBasket(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items added to your basket',
      one: '1 item added to your basket',
      zero: 'Nothing new to buy',
    );
    return '$_temp0';
  }

  @override
  String get weekMenuSavedPlan =>
      'The dishes are in your Diary, each on its day';

  @override
  String get weekMenuNothing =>
      'No dish fits these choices. Go back and change them.';

  @override
  String get weekMenuError => 'The menu couldn\'t be made.';

  @override
  String get ownRecipes => 'My recipes';

  @override
  String get ownRecipesLight => 'My';

  @override
  String get ownRecipesBold => 'recipes';

  @override
  String get ownRecipesPrivate => 'Only you can see them';

  @override
  String get ownRecipesEmpty =>
      'You have no recipes of your own yet. Start with a dish you cook at home.';

  @override
  String get ownRecipeNew => 'New recipe';

  @override
  String get ownRecipeDraft => 'Draft';

  @override
  String get ownRecipeNoName => 'Untitled recipe';

  @override
  String get ownRecipeNewLight => 'New';

  @override
  String get ownRecipeNewBold => 'recipe';

  @override
  String get ownRecipeEditLight => 'Change';

  @override
  String get ownRecipeEditBold => 'the recipe';

  @override
  String get ownRecipeEdit => 'Change the recipe';

  @override
  String get ownRecipePhotoAdd => 'Add a photo';

  @override
  String get ownRecipePhotoChange => 'Change';

  @override
  String get ownRecipePhotoChangeLabel => 'Change the photo';

  @override
  String get ownRecipePhotoTitle => 'Photo of the dish';

  @override
  String get ownRecipePhotoCamera => 'Take a photo';

  @override
  String get ownRecipePhotoCameraMore => 'With the camera, now';

  @override
  String get ownRecipePhotoGallery => 'Choose from the gallery';

  @override
  String get ownRecipePhotoGalleryMore => 'From the photos you have';

  @override
  String get ownRecipePhotoFailed => 'The photo didn\'t open';

  @override
  String get ownRecipePhotoFailedMore =>
      'Check Nush\'s permission in the phone\'s settings, or choose another photo.';

  @override
  String get ownRecipeName => 'Name of the recipe';

  @override
  String get ownRecipeNameHint => 'Such as grandma\'s qutab';

  @override
  String get ownRecipeKitchen => 'Kitchen';

  @override
  String get ownRecipeKitchenOther => 'Other';

  @override
  String get ownRecipeCategory => 'Kind';

  @override
  String get ownRecipeOptional => 'optional';

  @override
  String get ownRecipeCategorySoup => 'Soup';

  @override
  String get ownRecipeDifficulty => 'Difficulty';

  @override
  String get ownRecipeTime => 'Cooking time';

  @override
  String get ownRecipeMinutes => 'min';

  @override
  String get ownRecipeTimeLess => 'Less time';

  @override
  String get ownRecipeTimeMore => 'More time';

  @override
  String get ownRecipeSteps => 'Steps';

  @override
  String get ownRecipeAddStep => 'Add a step';

  @override
  String get ownRecipeMoveStep => 'Move the step';

  @override
  String get ownRecipeStepText => 'What is there to do?';

  @override
  String get ownRecipeTimer => 'Timer';

  @override
  String get ownRecipeTimerMore => 'It counts the time while you cook';

  @override
  String get ownRecipeTimerNone => 'none';

  @override
  String get ownRecipeProblem =>
      'Name the recipe, and add at least one ingredient and one step.';

  @override
  String get ownRecipeDraftSaved => 'Draft saved';

  @override
  String get ownRecipeDraftSavedMore => 'You can go on from My recipes.';

  @override
  String get ownRecipeSaveFailed => 'The recipe wasn\'t saved';

  @override
  String get ownRecipeLeaveTitle => 'Changes aren\'t saved';

  @override
  String get ownRecipeLeaveText => 'If you leave, the recipe stays as it was.';

  @override
  String get ownRecipeStay => 'Keep editing';

  @override
  String get ownRecipeLeave => 'Leave without saving';

  @override
  String get ownRecipeDelete => 'Delete the recipe';

  @override
  String get ownRecipeDeleteTitle => 'Delete the recipe?';

  @override
  String get ownRecipeDeleteText =>
      'The recipe and its photo will be deleted. Past meals in your diary stay.';

  @override
  String ownRecipeStepNumber(int step) {
    return 'Step $step';
  }

  @override
  String ownRecipeStepTimer(int minutes) {
    return '$minutes min';
  }

  @override
  String ownRecipeRemoveStep(int step) {
    return 'Remove step $step';
  }

  @override
  String get categoryFriends => 'From friends';

  @override
  String get friends => 'Friends';

  @override
  String get friendsDetail => 'Follow and share';

  @override
  String get friendsLight => 'Find';

  @override
  String get friendsBold => 'your friends';

  @override
  String get friendsSearch => 'Name or @name';

  @override
  String get friendsFollowing => 'Following';

  @override
  String get friendsFollowers => 'Followers';

  @override
  String get friendsBlocked => 'Blocked';

  @override
  String get friendsNobodyFollowing =>
      'You don\'t follow anyone yet. Search for a friend by name above.';

  @override
  String get friendsNobodyFollowers =>
      'Nobody follows you yet. Tell your friends your @name.';

  @override
  String get friendsNobodyBlocked => 'You haven\'t blocked anyone.';

  @override
  String get friendsNobodyFound => 'Nobody found.';

  @override
  String get friendsLoadFailed =>
      'It didn\'t load. Check your internet and try again.';

  @override
  String get friendsMyProfile => 'My profile';

  @override
  String get friendsNeedAccount =>
      'To follow friends you need an account and a @name.';

  @override
  String get friendsFind => 'Find friends';

  @override
  String get friendsDeckNobody =>
      'You don\'t follow anyone yet. Recipes of the people you follow will show up here.';

  @override
  String get friendsDeckEmpty =>
      'The people you follow haven\'t shared a recipe yet.';

  @override
  String get follow => 'Follow';

  @override
  String get following => 'Following';

  @override
  String followLabel(String name) {
    return 'Follow $name';
  }

  @override
  String get communityFailed => 'That didn\'t work.';

  @override
  String get communityFailedMore => 'Check your internet and try again.';

  @override
  String get authorRecipes => 'Recipes';

  @override
  String get authorFollowers => 'Followers';

  @override
  String get authorRecipesTitle => 'Recipes';

  @override
  String get authorFollowToSee => 'Follow to see the recipes.';

  @override
  String get authorNoRecipes => 'No shared recipes yet.';

  @override
  String get authorNoOwnRecipes =>
      'You haven\'t shared a recipe yet. Open one of yours and pick Followers under Who sees it.';

  @override
  String get authorNotFound => 'This profile wasn\'t found.';

  @override
  String get authorMore => 'More';

  @override
  String get authorBlock => 'Block';

  @override
  String get authorUnblock => 'Unblock';

  @override
  String get authorBlockText =>
      'You will no longer follow each other or see each other\'s recipes. We don\'t tell them.';

  @override
  String get authorBlocked => 'Blocked.';

  @override
  String get authorBlockedMore => 'You can unblock them on the Friends page.';

  @override
  String get profileEdit => 'Edit profile';

  @override
  String get profileName => 'Your name';

  @override
  String get profileNameHint => 'What do your friends call you?';

  @override
  String get profileBio => 'About you';

  @override
  String get profileBioHint => 'For example, I cook my grandma\'s recipes';

  @override
  String get profilePublicNote =>
      'Everyone on Nush can see your name, photo and these words.';

  @override
  String get profileSave => 'Save';

  @override
  String get avatarTitle => 'Profile photo';

  @override
  String get avatarAdd => 'Add a profile photo';

  @override
  String get avatarChange => 'Change the profile photo';

  @override
  String get avatarRemove => 'Remove the photo';

  @override
  String get avatarRemoveMore => 'The first letter of your name stays';

  @override
  String get avatarFailed => 'The photo wasn\'t saved.';

  @override
  String get ownRecipeAudience => 'Who sees it';

  @override
  String get ownRecipeOnlyMe => 'Only me';

  @override
  String get ownRecipeFollowers => 'Followers';

  @override
  String get ownRecipeFollowersNote =>
      'Everyone who follows you sees it. Anyone can follow you.';

  @override
  String get ownRecipeNeedsPhoto => 'Add a photo of the dish to share it.';

  @override
  String ownRecipesShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Others see $count recipes',
      one: 'Others see $count recipe',
    );
    return '$_temp0';
  }

  @override
  String get sharedJustNow => 'just now';

  @override
  String sharedMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '$count minute ago',
    );
    return '$_temp0';
  }

  @override
  String sharedHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '$count hour ago',
    );
    return '$_temp0';
  }

  @override
  String sharedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: 'yesterday',
    );
    return '$_temp0';
  }

  @override
  String friendCardLine(String handle, String when) {
    return '@$handle · $when';
  }

  @override
  String get report => 'Report';

  @override
  String get reportTitle => 'What is wrong?';

  @override
  String get reportNotFood => 'It isn\'t food';

  @override
  String get reportOffensive => 'Offensive or indecent';

  @override
  String get reportSpam => 'Spam or an ad';

  @override
  String get reportStolenPhoto => 'Stolen photo';

  @override
  String get reportNoteHint => 'Tell us more if you like';

  @override
  String get reportThanks => 'Thank you, we will look at it.';

  @override
  String get reportThanksMore => 'You won\'t see this recipe any more.';

  @override
  String get reportProfileThanksMore => 'We also blocked them for you.';

  @override
  String get reportProfileText =>
      'You tell us and block them. We never say who reported.';

  @override
  String get hiddenWords => 'Hidden: it has a word that isn\'t allowed';

  @override
  String get hiddenReports => 'Hidden: we are looking at reports';

  @override
  String get hiddenRemoved => 'Hidden: it breaks the rules';

  @override
  String get hiddenWordsMore =>
      'Others don\'t see this because it has a word that isn\'t allowed. Change it and it shows again.';

  @override
  String get hiddenReportsMore =>
      'Several people reported this. Others don\'t see it until we have looked.';

  @override
  String get hiddenRemovedMore =>
      'We looked: this breaks the rules, so others don\'t see it.';

  @override
  String get profileBadWords =>
      'There is a word here that isn\'t allowed. Change it.';

  @override
  String get ownRecipeNoFood =>
      'There is no food in the photo. Pick another one, or choose \"Only me\".';

  @override
  String get authorCooked => 'Cooked';

  @override
  String get cookedTitle => 'Cooked this?';

  @override
  String cookedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people cooked it',
      one: '$count person cooked it',
    );
    return '$_temp0';
  }

  @override
  String get cookedMe => 'I cooked it too';

  @override
  String get cookedPhotoMine => 'Your photo';

  @override
  String cookedPhotoBy(String handle) {
    return 'Cooked by @$handle';
  }

  @override
  String get cookedOnlyFriends => 'You only see photos from people you follow.';

  @override
  String get cookedShare => 'Share on Nush';

  @override
  String get cookedShared => 'Shared on Nush';

  @override
  String get cookedSharedMore => 'Your photo is under the recipe.';

  @override
  String get cookedWhoSees =>
      'Only your followers see the photo. Everyone sees how many people cooked it.';

  @override
  String get cookedSending => 'Sharing…';

  @override
  String get cookedNoFood => 'There is no food in the photo. Pick another one.';

  @override
  String get cookedNeedAccountTitle => 'You need an account';

  @override
  String get cookedNeedAccount =>
      'To share your photo you need an account and a @name.';

  @override
  String get cookedNotNow => 'Not now';

  @override
  String get cookedRemove => 'Remove the photo';

  @override
  String get cookedRemoveMore => 'It disappears from the recipe';

  @override
  String get cookedChangeMore => 'The new one takes its place';

  @override
  String get cookedReportThanks => 'You won\'t see this photo any more.';

  @override
  String get family => 'Family';

  @override
  String get familyDetail => 'Only family sees it';

  @override
  String get familyLight => 'Family';

  @override
  String get familyBold => 'recipes';

  @override
  String get familyOurs => 'Our family';

  @override
  String get familyAbout =>
      'Keep grandma\'s dolma in the family. Start a family and invite your close ones: only they see the recipes you share with \"Family\".';

  @override
  String get familyNeedAccount =>
      'A family needs an account with a @name. If you came with an invite link, tap it again afterwards.';

  @override
  String get familyName => 'Family name';

  @override
  String get familyNameHint => 'For example, Grandma\'s';

  @override
  String get familyNameMissing => 'Give the family a name.';

  @override
  String get familyCreate => 'Start a family';

  @override
  String get familyCodeTitle => 'Were you invited?';

  @override
  String get familyCodeLabel => 'Invite code';

  @override
  String get familyCodeHint => '10 letters and digits';

  @override
  String get familyCodeMissing => 'The code has 10 letters and digits.';

  @override
  String get familyJoin => 'Join';

  @override
  String familyJoinTitle(String name) {
    return 'Join the family \"$name\"?';
  }

  @override
  String familyJoinText(String handle, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people are',
      one: '$count person is',
    );
    return 'Invited by @$handle. $_temp0 in it now. They will see the recipes you share with \"Family\".';
  }

  @override
  String get familyNotNow => 'Not now';

  @override
  String get familyCodeFailed => 'This code doesn\'t work.';

  @override
  String get familyCodeFailedMore =>
      'It is wrong or too old. Ask your family for a new one.';

  @override
  String get familyFull => 'This family is full.';

  @override
  String familyFullMore(int count) {
    return 'A family can have at most $count people.';
  }

  @override
  String get familyAlready => 'You already have a family.';

  @override
  String get familyAlreadyMore => 'Leave this one before you join another.';

  @override
  String get familyInvite => 'Invite family';

  @override
  String get familyInviteNote =>
      'The code works for 7 days. Send it only to your family.';

  @override
  String familyInviteText(String name, String code) {
    return 'Join our family \"$name\" on Nush, so our recipes are in one place. In the app open Profile, then Family, and type this code: $code';
  }

  @override
  String get familyOwner => 'Owner';

  @override
  String get familyMe => 'You';

  @override
  String get familyNoRecipes =>
      'No recipes yet. Open one of yours and choose \"Family\" under \"Who sees it\".';

  @override
  String get familyLeave => 'Leave the family';

  @override
  String get familyLeaveTitle => 'Leave the family?';

  @override
  String get familyLeaveText =>
      'You won\'t see the family\'s recipes any more, and only you will see the ones you shared with it.';

  @override
  String get familyRemove => 'Remove from the family';

  @override
  String get familyRemoveText =>
      'They won\'t see the family\'s recipes any more. The old invite code stops working too.';

  @override
  String get familySeeProfile => 'See profile';

  @override
  String get familySeeProfileText => 'Their name, words and recipes';

  @override
  String get ownRecipeFamily => 'Family';

  @override
  String get ownRecipeFamilyNote => 'Only the members of your family see it.';

  @override
  String dishOfWeek(String dish) {
    return 'This week: $dish';
  }

  @override
  String get dishOfWeekFirst => 'Be the first to cook it';

  @override
  String get badgeFirstCook => 'First dish';

  @override
  String get badgeTenCooks => '10 dishes';

  @override
  String get badgeFirstRecipe => 'First recipe';

  @override
  String get badgePopular => 'Cooked 10 times';

  @override
  String get authorFollowThem => 'Follow';

  @override
  String get inviteFriend => 'Invite a friend';

  @override
  String get inviteFriendDetail => 'Send your link';

  @override
  String inviteText(String link) {
    return 'Follow me on Nush to see my recipes: $link';
  }

  @override
  String get linkShare => 'Send the link';

  @override
  String linkShareText(String dish, String link) {
    return '$dish: $link';
  }

  @override
  String get linkCopiedTitle => 'Link copied';

  @override
  String get linkCopiedText => 'Paste it into Instagram\'s Link sticker.';

  @override
  String get linkFailedTitle => 'The link didn\'t open';

  @override
  String get privacyPolicy => 'Privacy';

  @override
  String get termsOfUse => 'Terms';

  @override
  String get remix => 'Remix';

  @override
  String get remixText => 'Change the recipe your way and keep it as yours';

  @override
  String get remixNewLight => 'Your';

  @override
  String get remixNewBold => 'remix';

  @override
  String remixOfPerson(String handle) {
    return 'Remix of @$handle';
  }

  @override
  String get remixOfNush => 'Remix of a Nush recipe';

  @override
  String get remixOfOther => 'Remix of another recipe';

  @override
  String get remixSaved => 'Remix saved.';

  @override
  String get remixSavedMore => 'You will find it in My recipes.';

  @override
  String get shareRecipeText => 'A card for a story or a message';

  @override
  String get reportRecipeText =>
      'You tell us and don\'t see the recipe any more. We never say who reported.';

  @override
  String get pantryTabToBuy => 'To buy';

  @override
  String get pantryTabHome => 'At home';

  @override
  String get placeFridge => 'Fridge';

  @override
  String get placeFreezer => 'Freezer';

  @override
  String get placeShelf => 'Shelf';

  @override
  String get levelHave => 'Have';

  @override
  String get levelLow => 'Low';

  @override
  String get levelOut => 'Used up';

  @override
  String get pantryUseSoon => 'Use soon';

  @override
  String get pantryWhatCook => 'What to cook?';

  @override
  String get pantryAdd => 'Add';

  @override
  String get pantryAddTitle => 'What is at home?';

  @override
  String get pantryCommon => 'Often at home';

  @override
  String pantryAddCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count items',
      one: 'Add $count item',
    );
    return '$_temp0';
  }

  @override
  String get pantryEmpty =>
      'Nothing here yet. Add what you have, so recipes know about it.';

  @override
  String pantryDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days ago',
      one: 'yesterday',
      zero: 'today',
    );
    return '$_temp0';
  }

  @override
  String pantrySoonDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '$days day',
    );
    return '$_temp0 · use soon';
  }

  @override
  String get pantryWhere => 'Where is it kept?';

  @override
  String get pantryRemove => 'Not at home';

  @override
  String get usedUpTitle => 'Did anything run out?';

  @override
  String get usedUpHint => 'One tap: running low. Two: used up.';

  @override
  String get usedUpToBasket => 'Add to basket';

  @override
  String get usedUpToBasketDetail => 'What is low or used up';

  @override
  String get fridgeAnotherPhoto => 'Another photo';

  @override
  String get fridgeAddByHand => 'Add by hand';

  @override
  String get fridgeUnsure => 'Not sure about these. Tap what you have.';

  @override
  String get fridgeNothingMoreTitle => 'Nothing new';

  @override
  String get fridgeNothingMoreText => 'Your list is still here';

  @override
  String get allergyTitle => 'My food choices';

  @override
  String get allergyNone => 'Nothing picked';

  @override
  String get allergyIntro =>
      'Recipes with what you pick are not offered. This goes by the ingredient list. Always check the label of ready-made products.';

  @override
  String get allergyHideUncertain => 'Hide uncertain recipes';

  @override
  String get allergyHideUncertainMore =>
      'Products where only some brands have the allergen, and recipes users wrote';

  @override
  String get allergyAllergens => 'Allergens';

  @override
  String get allergyOthers => 'Foods I leave out';

  @override
  String get allergyAdd => 'Add a food';

  @override
  String get allergyGluten => 'Gluten';

  @override
  String get allergyMilk => 'Milk';

  @override
  String get allergyEggs => 'Eggs';

  @override
  String get allergyFish => 'Fish';

  @override
  String get allergyCrustaceans => 'Crustaceans';

  @override
  String get allergyMolluscs => 'Molluscs';

  @override
  String get allergyPeanuts => 'Peanuts';

  @override
  String get allergyTreeNuts => 'Tree nuts';

  @override
  String get allergySoy => 'Soy';

  @override
  String get allergySesame => 'Sesame';

  @override
  String get allergyCelery => 'Celery';

  @override
  String get allergyMustard => 'Mustard';

  @override
  String get allergySulphites => 'Sulphites';

  @override
  String get allergyLupin => 'Lupin';

  @override
  String allergyContains(String names) {
    return 'Contains: $names';
  }

  @override
  String allergyMay(String names) {
    return 'Check the label, may have: $names';
  }

  @override
  String get allergyUnknown => 'Allergen data is incomplete';

  @override
  String get allergyUnchecked =>
      'Read the text yourself: this recipe is not checked';

  @override
  String allergyCookWithout(String name) {
    return 'Cook without: $name';
  }

  @override
  String allergyCookWithoutMore(String name) {
    return 'You can cook it without: $name. Check the labels of the rest and use clean pots.';
  }

  @override
  String draftTotalGrams(int grams) {
    return '≈$grams g';
  }

  @override
  String ownMealSimilarTo(String name) {
    return 'Similar to $name';
  }

  @override
  String ownMealSwapIngredient(String name) {
    return '$name: swap';
  }
}
